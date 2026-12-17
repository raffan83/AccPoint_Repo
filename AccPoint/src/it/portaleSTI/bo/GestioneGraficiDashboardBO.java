package it.portaleSTI.bo;

import java.sql.Connection;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import it.portaleSTI.DAO.DirectMySqlDAO;
import it.portaleSTI.DTO.GraficoDashboardDTO;

public class GestioneGraficiDashboardBO {
	
	public static class ItemMagazzinoDTO {

	    private int id_item;
	    private int id_pacco;
	    private int quantita;
	    private int id_stato_lavorazione;
	    private int stato_item;
	    private String origine;
	    private int id_tipo;
	    private int id_stato_rilievo;
	    private int id_strumento;
	
	    public int getId_item() {
	        return id_item;
	    }

	    public void setId_item(int id_item) {
	        this.id_item = id_item;
	    }

	    public int getId_pacco() {
	        return id_pacco;
	    }

	    public void setId_pacco(int id_pacco) {
	        this.id_pacco = id_pacco;
	    }

	    public int getQuantita() {
	        return quantita;
	    }

	    public void setQuantita(int quantita) {
	        this.quantita = quantita;
	    }

	    public int getId_stato_lavorazione() {
	        return id_stato_lavorazione;
	    }

	    public void setId_stato_lavorazione(int id_stato_lavorazione) {
	        this.id_stato_lavorazione = id_stato_lavorazione;
	    }

	    public int getStato_item() {
	        return stato_item;
	    }

	    public void setStato_item(int stato_item) {
	        this.stato_item = stato_item;
	    }

	    public String getOrigine() {
	        return origine;
	    }

	    public void setOrigine(String origine) {
	        this.origine = origine;
	    }

	    public int getId_tipo() {
	        return id_tipo;
	    }

	    public void setId_tipo(int id_tipo) {
	        this.id_tipo = id_tipo;
	    }

	    public int getId_stato_rilievo() {
	        return id_stato_rilievo;
	    }

	    public void setId_stato_rilievo(int id_stato_rilievo) {
	        this.id_stato_rilievo = id_stato_rilievo;
	    }
	    public int getId_strumento() {
	        return id_strumento;
	    }

	    public void setId_strumento(int id_strumento) {
	        this.id_strumento = id_strumento;
	    }

	}


	public static GraficoDashboardDTO getGraficiDash() throws Exception {
		Connection con=null;
	 GraficoDashboardDTO graficoDash = new GraficoDashboardDTO();
			 try {
			 con = DirectMySqlDAO.getConnection();
			 
			 ArrayList<ItemMagazzinoDTO> listaItemMagazzino =
				        DirectMySqlDAO.getListaItemUltimoPaccoApertoMag(con);
			 
			 int itemInLavorazioneInt = 0;
			 int itemFornitoriInt = 0;
			 int itemLavoratiInMagazzinoInt = 0;
			 int itemLavoratiInSpedizioneInt = 0;
			 int itemSpeditiInt = 0;
			
			 
 			 for(ItemMagazzinoDTO im : listaItemMagazzino) {
				 if(im.getId_stato_lavorazione()==1 ||im.getId_stato_lavorazione()==2  ||im.getId_stato_lavorazione()==5) {  //IN MAGAZZINO
					 if(im.getStato_item()==2 || im.getId_stato_rilievo()==2) {
						
						 itemLavoratiInMagazzinoInt += im.getQuantita();
					 } else {
						 itemInLavorazioneInt += im.getQuantita();
					 }
					
				 } else if(im.getId_stato_lavorazione()==3) { //SPEDITI
					 itemLavoratiInSpedizioneInt +=  im.getQuantita() ;
				 } else if(im.getId_stato_lavorazione()==4) { //FORNITORE
					 itemFornitoriInt += im.getQuantita();
				 } else if(im.getId_stato_lavorazione()==6) { //FORNITORE
					 itemSpeditiInt += im.getQuantita();
				 }
			 }
			 graficoDash.setItemInLavorazione(itemInLavorazioneInt);
				
			   graficoDash.setItemFornitori(itemFornitoriInt);

			   graficoDash.setItemLavoratiInMagazzino(itemLavoratiInMagazzinoInt);
			
			   graficoDash.setItemLavoratiInSpedizione(itemLavoratiInSpedizioneInt);
			   
			   graficoDash.setItemSpediti(itemSpeditiInt);
			
		/*
			 graficoDash.setItemInLavorazione(DirectMySqlDAO.getListaItemInLavorazioneMag(1,con));
			
		   graficoDash.setItemFornitori(DirectMySqlDAO.getListaItemFornitori(con));

		   graficoDash.setItemLavoratiInIngresso(DirectMySqlDAO.getListaItemLavorati(2,con));
		
		   graficoDash.setItemLavoratiInSpedizione(DirectMySqlDAO.getListaItemLavoratiInSpedizione(2,con));
		*/
		  List<String> listaCertificatiMese = new ArrayList<>();
		  List<Integer> listaCertificatiLATs = new ArrayList<>();
		  List<Integer> listaCertificatiSVTs = new ArrayList<>();
			List<Integer> listaCertificatiRDTs = new ArrayList<>();
			List<Integer> listaCertificatiRDPs = new ArrayList<>();
			List<Integer> listaCertificatiSEs = new ArrayList<>();
			List<Integer> listaCertificatiAltro = new ArrayList<>();
		
			for (int i = 0; i > -6; i--) {

			    listaCertificatiMese =DirectMySqlDAO.getListaCertificatiString(i, con);

			    int countLAT = 0;
			    int countSVT = 0;
			    int countRDP = 0;
			    int countRDT = 0;
			    int countSE = 0;
			    int countAltro = 0;

			    for (String s : listaCertificatiMese) {

			        if (s.contains("LAT")) {

			            countLAT++;

			        } else if (s.contains("SVT")) {

			            countSVT++;

			        } else if (s.contains("RDT")) {

			            countRDT++;

			        } else if (s.contains("RDP")) {

			            countRDP++;

			        } else if (s.contains("SSEE")) {

			            countSE++;

			        } else {

			            countAltro++;
			        }
			    }

			    listaCertificatiLATs.add(countLAT);
			    listaCertificatiSVTs.add(countSVT);
			    listaCertificatiRDTs.add(countRDT);
			    listaCertificatiRDPs.add(countRDP);
			    listaCertificatiSEs.add(countSE);
			    listaCertificatiAltro.add(countAltro);
			}
			
			graficoDash.setListaCertificatiLAT(listaCertificatiLATs);
			graficoDash.setListaCertificatiSVT(listaCertificatiSVTs);
			graficoDash.setListaCertificatiRDT(listaCertificatiRDTs);
			graficoDash.setListaCertificatiRDP(listaCertificatiRDPs);
			graficoDash.setListaCertificatiSE(listaCertificatiSEs);
			graficoDash.setListaCertificatiAltro(listaCertificatiAltro);

			
		
		}  catch (Exception e) {
			  e.printStackTrace();
		        throw e;
		}finally {

	        if (con != null)
	            con.close();
		}
		
		return graficoDash;
	}

}
