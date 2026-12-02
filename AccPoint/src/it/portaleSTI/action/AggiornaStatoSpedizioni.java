package it.portaleSTI.action;

import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;

import org.apache.log4j.Logger;
import org.hibernate.Session;
import org.quartz.ExecuteInJTATransaction;
import org.quartz.Job;
import org.quartz.JobExecutionContext;
import org.quartz.JobExecutionException;

import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

import it.portaleSTI.DAO.GestioneAM_DAO;
import it.portaleSTI.DAO.GestioneCampioneDAO;
import it.portaleSTI.DAO.GestioneStrumentoDAO;
import it.portaleSTI.DAO.SessionFacotryDAO;
import it.portaleSTI.DTO.InterventoDTO;
import it.portaleSTI.DTO.MagSpedizioneDTO;
import it.portaleSTI.DTO.MagStatoSpedizioneDTO;
import it.portaleSTI.Util.Costanti;
import it.portaleSTI.bo.GestioneFormazioneBO;
import it.portaleSTI.bo.GestioneSpedizioneBO;

import java.net.ConnectException;
import java.net.NoRouteToHostException;
import java.net.SocketTimeoutException;
import java.net.UnknownHostException;

public class AggiornaStatoSpedizioni implements Job {
	
	static final public Logger logger = Logger.getLogger(AggiornaStatoSpedizioni.class);

	@Override
	 public void execute(JobExecutionContext arg0)
	            throws JobExecutionException {

	        Session session = null;

	        List<Integer> spedizione_errate = new ArrayList<>();
	        int spedizioni_aggiornate = 0;
	        String erroreCondiviso = null;

	        try {

	            session = SessionFacotryDAO.get().openSession();
	            session.beginTransaction();

	            List<MagSpedizioneDTO> lista_spedizioni =
	                    GestioneSpedizioneBO.getListaSpedizioni(session);

	            if (lista_spedizioni != null && !lista_spedizioni.isEmpty()) {

	                Path caPem = Paths.get(
	                        Costanti.PATH_FOLDER_CERT,
	                        "sti-erp-api-ca.crt"
	                );

	                for (MagSpedizioneDTO spedizione : lista_spedizioni) {

	                    String stato = null;

	                    // Chiamata API e lettura della risposta
	                    try {

	                        String risp = GestioneSpedizioneBO.send(
	                                spedizione,
	                                Costanti.URL_STI_ETICHETTA,
	                                Costanti.TOKEN_API_ETICHETTA,
	                                caPem,
	                                "stato_spedizione"
	                        );

	                        JsonObject risposta =
	                                new JsonParser().parse(risp).getAsJsonObject();

	                        JsonElement campoStato = risposta.get("stato");

	                        stato = campoStato != null && !campoStato.isJsonNull()
	                                ? campoStato.getAsString()
	                                : null;

	                    } catch (Exception e) {
	                        String messaggio = e.getMessage();

	                        boolean erroreConfigurazione =
	                                "Token API mancante".equals(messaggio)
	                                || "Indirizzo API mancante".equals(messaggio);

	                        boolean erroreAccesso = messaggio != null
	                                && (messaggio.startsWith("STI Etichette (HTTP 401).")
	                                    || messaggio.startsWith("STI Etichette (HTTP 403)."));

	                        boolean erroreRete = e instanceof ConnectException
	                                || e instanceof NoRouteToHostException
	                                || e instanceof SocketTimeoutException
	                                || e instanceof UnknownHostException;

	                        if (erroreConfigurazione || erroreAccesso || erroreRete) {
	                            erroreCondiviso = messaggio != null
	                                    ? messaggio
	                                    : e.getClass().getSimpleName();
	                            break;
	                        }

	                        spedizione_errate.add(spedizione.getId());
	                        continue;
	                    }
	                    Integer idNuovoStato = null;

	                    if ("consegnato".equals(stato)) {
	                        idNuovoStato = 4;
	                    } else if ("in_corso".equals(stato)) {
	                        idNuovoStato = 1;
	                    } else if ("annullato".equals(stato)) {
	                        idNuovoStato = 6;
	                    } else {
	                        idNuovoStato = 7;
	                    }

	                    // Stato non riconosciuto
	                    if (idNuovoStato == 7) {

	                        logger.warn(
	                                "Stato non riconosciuto per la spedizione "
	                                + spedizione.getId() + ": " + stato
	                        );

	                        spedizione_errate.add(spedizione.getId());

	                        continue;
	                    }

	                    MagStatoSpedizioneDTO statoAttuale =
	                            spedizione.getStato();

	                    boolean cambiato = statoAttuale == null
	                            || !idNuovoStato.equals(statoAttuale.getId());

	                    if (cambiato) {

	                        MagStatoSpedizioneDTO nuovoStato =
	                                (MagStatoSpedizioneDTO) session.get(
	                                        MagStatoSpedizioneDTO.class,
	                                        idNuovoStato
	                                );

	                        if (nuovoStato == null) {

	                            logger.error(
	                                    "Stato spedizione non trovato: "
	                                    + idNuovoStato
	                                    + " - Spedizione ID: "
	                                    + spedizione.getId()
	                            );

	                            spedizione_errate.add(spedizione.getId());

	                            continue;
	                        }

	                        spedizione.setStato(nuovoStato);

	                        GestioneSpedizioneBO.updateSpedizone(
	                                spedizione,
	                                session
	                        );

	                        spedizioni_aggiornate++;
	                    }
	                }

	         
	            session.getTransaction().commit();

	            if (erroreCondiviso != null) {
	                logger.error("ERRORE! Aggiornamento stato spedizioni interrotto. Motivo: "
	                        + erroreCondiviso
	                        + " - Spedizioni aggiornate: " + spedizioni_aggiornate
	                        + " - ID con errori precedenti: " + spedizione_errate);
	            } else if (!spedizione_errate.isEmpty()) {
	                logger.error("ATTENZIONE! Aggiornamento stato spedizioni completato con errori. "
	                        + "Spedizioni errate: " + spedizione_errate.size()
	                        + " - ID: " + spedizione_errate);
	            } else {
	                logger.error("Aggiornamento stato spedizioni completato. "
	                        + "Spedizioni aggiornate: " + spedizioni_aggiornate);
	            }
	            } else {

	                logger.error("Nessuna spedizione trovata.");

	            }


	        } catch (Exception e) {

	            try {

	                if (session != null
	                        && session.getTransaction().isActive()) {

	                    session.getTransaction().rollback();

	                }

	            } catch (RuntimeException erroreRollback) {

	                e.addSuppressed(erroreRollback);

	            }

	            logger.error(
	                    "Errore generale durante l'aggiornamento "
	                    + "dello stato delle spedizioni.", e
	            );

	            throw new JobExecutionException(e);

	        } finally {

	            if (session != null && session.isOpen()) {
	                session.close();
	            }

	        }
	    }
}
		