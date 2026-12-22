<%@ page language="java" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@taglib prefix="t" tagdir="/WEB-INF/tags"%>

<c:choose>
  <c:when test="${userObj.getListaRuoli().size()==1 && (userObj.checkRuolo('F1') || userObj.checkRuolo('F2')) }">
    <c:set var="calver_color" value="blue"></c:set>
  </c:when>
  <c:when test="${userObj.getListaRuoli().size()==1 && (userObj.checkRuolo('D1') || userObj.checkRuolo('D2')) }">
    <c:set var="calver_color" value="green"></c:set>
  </c:when>
  <c:otherwise>
    <c:set var="calver_color" value="red"></c:set>
  </c:otherwise>
</c:choose>

<t:layout title="Calver" bodyClass="skin-${calver_color }-light sidebar-mini wysihtml5-supported">

<jsp:attribute name="body_area">
<div class="wrapper">
  <t:main-header />
  <t:main-sidebar />

  <div id="corpoframe" class="content-wrapper">
    <section class="content-header">
      <div class="testata">
        <div><h1 class="testata-titolo">Dashboard</h1></div>
        <div class="testata-strumenti">
          <div class="orologio" aria-hidden="true">
            <strong id="orologio">--:--:--</strong>
            <span id="dataOggi"></span>
          </div>
          <button type="button" class="btn-tech" id="aggiorna" title="Ricarica i dati">Aggiorna</button>
        </div>
      </div>
    </section>

    <section class="content">

      <%-- ITEM --%>
      <div class="sezione">
        <h2 class="titolo-sezione">
          Item
          <span class="totale-item">Totale <strong id="totaleItem">0</strong></span>
        </h2>
        <div class="pannello">
          <div class="hero">
            <div class="hero-grafico">
              <canvas id="graficoItem" role="img" aria-label="Ripartizione degli item per fase"></canvas>
            </div>
            <div class="fasi">
              <p class="suggerimento">Passa su una fase per evidenziarla, clicca per bloccarla.</p>
              <button type="button" class="stato">
                <span class="stato-riga">
                  <span class="stato-nome"><span class="stato-punto"></span>In lavorazione</span>
                  <span class="stato-numeri">
                    <strong class="item">${empty itemInLavorazione ? 0 : itemInLavorazione}</strong>
                    <span class="kpi-percentuale">0,0%</span>
                  </span>
                </span>
                <span class="stato-barra"><i></i></span>
              </button>
              <button type="button" class="stato">
                <span class="stato-riga">
                  <span class="stato-nome"><span class="stato-punto"></span>Presso fornitori</span>
                  <span class="stato-numeri">
                    <strong class="item">${empty itemFornitori ? 0 : itemFornitori}</strong>
                    <span class="kpi-percentuale">0,0%</span>
                  </span>
                </span>
                <span class="stato-barra"><i></i></span>
              </button>
              <button type="button" class="stato">
                <span class="stato-riga">
                  <span class="stato-nome"><span class="stato-punto"></span>Lavorati in magazzino</span>
                  <span class="stato-numeri">
                    <strong class="item">${empty itemLavoratiInMagazzino ? 0 : itemLavoratiInMagazzino}</strong>
                    <span class="kpi-percentuale">0,0%</span>
                  </span>
                </span>
                <span class="stato-barra"><i></i></span>
              </button>
              <button type="button" class="stato">
                <span class="stato-riga">
                  <span class="stato-nome"><span class="stato-punto"></span>Lavorati in spedizione</span>
                  <span class="stato-numeri">
                    <strong class="item">${empty itemLavoratiInSpedizione ? 0 : itemLavoratiInSpedizione}</strong>
                    <span class="kpi-percentuale">0,0%</span>
                  </span>
                </span>
                <span class="stato-barra"><i></i></span>
              </button>
              <button type="button" class="stato">
                <span class="stato-riga">
                  <span class="stato-nome"><span class="stato-punto"></span>Spediti</span>
                  <span class="stato-numeri">
                    <strong class="item">${empty itemSpediti ? 0 : itemSpediti}</strong>
                    <span class="kpi-percentuale">0,0%</span>
                  </span>
                </span>
                <span class="stato-barra"><i></i></span>
              </button>
            </div>
          </div>
        </div>
      </div>

      <%-- CERTIFICATI --%>
      <div class="sezione">
        <h2 class="titolo-sezione">Certificati</h2>
        <div class="cert" id="rigaCertificati">
          <div class="pannello">
            <div class="pannello-testa">
              <h3 class="pannello-titolo">Emessi per mese</h3>
              <div class="seg" id="modoCert" role="group" aria-label="Modalit&agrave; del grafico">
                <button type="button" data-modo="impilato" aria-pressed="true">Impilato</button>
                <button type="button" data-modo="affiancato" aria-pressed="false">Affiancato</button>
                <button type="button" data-modo="percento" aria-pressed="false">Quote %</button>
              </div>
            </div>
            <div class="legenda" id="legendaCert" role="group" aria-label="Tipi di certificato"></div>
            <div class="grafico"><canvas id="graficoCertificati" role="img" aria-label="Certificati emessi per mese e per tipo"></canvas></div>
          </div>
          <div class="pannello">
            <label for="meseScelto" class="pannello-titolo">Dettaglio del mese</label>
            <div class="navmese">
              <button type="button" class="btn-tech" id="mesePrecedente" aria-label="Mese precedente">&lsaquo;</button>
              <select id="meseScelto"></select>
              <button type="button" class="btn-tech" id="meseSeguente" aria-label="Mese successivo">&rsaquo;</button>
            </div>
            <div class="totale-mese"><span>Totale certificati</span><strong id="totaleCertificati">0</strong></div>
            <p class="delta" id="deltaCert"></p>
            <p class="primo" id="primoCert"></p>
            <div id="dettaglio"></div>
          </div>
        </div>

        <div class="trend-griglia">
          <c:forEach items="${tipoTrend}" var="val">
            <div class="pannello trend" id="box_trend_${val.id}">
              <div class="pannello-testa">
                <h3 class="trend-titolo"><c:out value="${val.descrizione}"/></h3>
                <div class="trend-azioni"></div>
              </div>
              <div class="trend-stat"></div>
              <div class="grafico"><canvas id="trend_${val.id}" role="img" aria-label="<c:out value="${val.descrizione}"/>"></canvas></div>
            </div>
          </c:forEach>
        </div>
      </div>

      <%-- BACHECA MESSAGGI --%>
      <div class="sezione">
        <h2 class="titolo-sezione">Bacheca messaggi</h2>
        <div class="pannello bacheca-pannello">
          <div class="table-responsive mailbox-messages">
            <table id="tabBacheca" class="table table-hover" width="100%">
              <thead>
                <tr class="active"><th>Mittente</th><th>Oggetto</th><th>Data</th></tr>
              </thead>
              <tbody id="tbodyitem">
                <c:forEach items="${lista_messaggi}" var="messaggio">
                  <tr class="${messaggio.letto_da_me==1 ? '' : 'non-letto'}">
                    <td><c:out value="${messaggio.utente.nominativo}"/></td>
                    <td><a href="#" class="mailbox-name" onClick="dettaglioMessaggio('${messaggio.id}','${messaggio.letto_da_me}')"><c:out value="${messaggio.titolo}"/></a></td>
                    <td><fmt:formatDate pattern="dd/MM/yyyy HH:mm:ss" value="${messaggio.data}" /></td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <div id="myModalMessaggio" class="modal" role="dialog" aria-labelledby="myModalLabel">
        <div class="modal-dialog modal-lg" role="document">
          <div class="modal-content">
            <div class="modal-header">
              <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
              <h4 class="modal-title" id="myModalLabel">Dettaglio messaggio</h4>
            </div>
            <div class="modal-body" id="messaggio_body"><div id="empty" class="testo12"></div></div>
            <div class="modal-footer"></div>
          </div>
        </div>
      </div>
    </section>
  </div>

  <t:dash-footer />
  <t:control-sidebar />
</div>
</jsp:attribute>

<jsp:attribute name="extra_css">
<link rel="stylesheet" href="https://cdn.datatables.net/select/1.2.2/css/select.dataTables.min.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Chakra+Petch:wght@400;500;600;700&display=swap">
<style>
   /* Colori legacy AdminLTE 2, limitati alla dashboard.
      La skin del body continua a essere scelta in base ai ruoli. */
   #corpoframe {
       --fondo: #ecf0f5;
       --pannello: #ffffff;
       --linea: #d2d6de;
       --testo: #333333;
       --tenue: #777777;
       --a1: #dd4b39;
       --a2: #d73925;
       --su-a: #ffffff;
       --velo: rgba(0, 0, 0, .03);
       --velo2: rgba(0, 0, 0, .06);
       --ombra: rgba(0, 0, 0, .16);
       --tooltip: #ffffff;
       --non-letto: #dd4b39;
       --c1: #dd4b39;
       --c2: #f39c12;
       --c3: #00a65a;
       --c4: #3c8dbc;
       --c5: #605ca8;
       --c6: #00c0ef;
   }

   body.skin-blue-light #corpoframe {
       --a1: #3c8dbc;
       --a2: #367fa9;
   }

   body.skin-green-light #corpoframe {
       --a1: #00a65a;
       --a2: #008d4c;
   }

   /* ---------- Base: area principale ---------- */
   #corpoframe {
       position: relative;
       color: var(--testo);
       font-family: 'Chakra Petch', system-ui, -apple-system, 'Segoe UI', sans-serif;
       background: var(--fondo);
   }
   #corpoframe .content-header { padding: 20px 15px 0; }
   #corpoframe button { font-family: inherit; }
   #corpoframe :focus-visible { outline: 2px solid var(--a1); outline-offset: 2px; }

   /* ---------- Testata ---------- */
   .testata { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 16px; }
   .testata-titolo { font-size: 32px; font-weight: 700; letter-spacing: .01em; margin: 0 !important; color: var(--testo); }
   .testata-sotto { color: var(--tenue); }
   .testata-strumenti { display: flex; flex-wrap: wrap; align-items: center; gap: 14.4px 17.6px; }
   .orologio { text-align: right; line-height: 1.2; }
   .orologio strong { display: block; font-size: 24px; font-weight: 600; font-variant-numeric: tabular-nums; }
   .orologio span { color: var(--tenue); font-size: 13.6px; text-transform: capitalize; }

   /* ---------- Controlli ---------- */
   .btn-tech {
       display: inline-flex; align-items: center; justify-content: center; gap: 6.4px;
       min-height: 38.4px; padding: 5.6px 13.6px;
       color: var(--testo); background: var(--velo);
       border: 1px solid var(--linea); border-radius: 10px; cursor: pointer;
       transition: background .2s, border-color .2s, opacity .2s;
   }
   .btn-tech:hover:not(:disabled) {
       background: color-mix(in srgb, var(--a1) 14%, transparent);
       border-color: color-mix(in srgb, var(--a1) 55%, transparent);
   }
   .btn-tech:disabled { opacity: .35; cursor: default; }
   .seg { display: inline-flex; padding: 3px; gap: 2px; background: var(--velo); border: 1px solid var(--linea); border-radius: 11px; }
   .seg button {
       color: var(--tenue); background: transparent; border: 0; border-radius: 8px;
       padding: 4.5px 11.2px; font-size: 13.6px; cursor: pointer; transition: background .2s, color .2s;
   }
   .seg button:hover { color: var(--testo); }
   .seg button[aria-pressed="true"] { color: var(--su-a); background: linear-gradient(135deg, var(--a1), var(--a2)); font-weight: 600; }

   /* ---------- Pannelli con bordo luminoso che segue il puntatore ---------- */
   .pannello {
       position: relative; overflow: hidden;
       padding: 20px 21.6px;
       background: var(--pannello);
       -webkit-backdrop-filter: blur(14px); backdrop-filter: blur(14px);
       border: 1px solid var(--linea); border-radius: 18px;
       box-shadow: 0 18px 50px -24px var(--ombra);
   }
   .pannello > * { position: relative; z-index: 1; }
   .pannello::after {
       content: ''; position: absolute; inset: 0; z-index: 2; pointer-events: none; opacity: 0; transition: opacity .3s;
       border-radius: inherit; padding: 1px;
       background: radial-gradient(280px circle at var(--mx, 50%) var(--my, 50%), var(--a1), color-mix(in srgb, var(--a2) 55%, transparent) 45%, transparent 70%);
       -webkit-mask: linear-gradient(#000 0 0) content-box, linear-gradient(#000 0 0);
       -webkit-mask-composite: xor;
       mask: linear-gradient(#000 0 0) content-box exclude, linear-gradient(#000 0 0);
   }
   .pannello:hover::after { opacity: 1; }
   .pannello[hidden] { display: none !important; }
   .pannello-testa { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px; margin-bottom: 16px; }
   .pannello-titolo { font-size: 16.8px; font-weight: 600; margin: 0 !important; color: var(--testo); max-width: none; }

   /* ---------- Sezioni ---------- */
   .sezione { margin-bottom: 28px; }
   .titolo-sezione { display: flex; align-items: center; gap: 12.8px; font-size: 20.8px !important; font-weight: 600; margin: 0 0 14.4px !important; color: var(--testo); }
   .totale-item {
       display: inline-flex; align-items: baseline; gap: 7.2px;
       padding: 2.4px 12.8px; font-size: 15.2px; font-weight: 400; color: var(--tenue);
       border: 1px solid var(--linea); border-radius: 99px; background: var(--velo);
   }
   .totale-item strong { font-size: 20px; font-weight: 600; color: var(--testo); font-variant-numeric: tabular-nums; }
   .grafico { position: relative; height: 320px; }

   /* ---------- Item: anello + fasi ---------- */
   .hero { display: grid; grid-template-columns: minmax(260px, 380px) minmax(0, 1fr); gap: 28px; align-items: center; }
   .hero-grafico { position: relative; height: 330px; }
   .fasi { display: flex; flex-direction: column; gap: 8.8px; }
   .suggerimento { margin: 0 0 5.6px; color: var(--tenue); font-size: 13.6px; }
   .stato {
       --tinta: #38bdf8;
       display: block; width: 100%; text-align: left; color: inherit;
       background: var(--velo); border: 1px solid transparent; border-radius: 13px;
       padding: 12px 16px; cursor: pointer;
       transition: background .2s, border-color .2s, transform .25s;
   }
   .stato.attivo, .stato:focus-visible {
       background: color-mix(in srgb, var(--tinta) 13%, transparent);
       border-color: color-mix(in srgb, var(--tinta) 60%, transparent);
       outline: none;
   }
   .stato.attivo { transform: translateX(5px); }
   .stato-riga { display: flex; align-items: baseline; justify-content: space-between; gap: 16px; }
   .stato-nome { display: flex; align-items: center; gap: 10.4px; }
   .stato-punto { width: 11.2px; height: 11.2px; border-radius: 50%; background: var(--tinta); box-shadow: 0 0 12px var(--tinta); flex: none; }
   .stato-numeri { display: flex; align-items: baseline; gap: 11.2px; }
   .stato .item { font-size: 27.2px; font-weight: 600; line-height: 1.2; font-variant-numeric: tabular-nums; }
   .kpi-percentuale { min-width: 60.8px; text-align: right; font-size: 15.2px; font-weight: 500; color: var(--tenue); font-variant-numeric: tabular-nums; }
   .stato-barra { height: 6px; margin-top: 8.8px; overflow: hidden; border-radius: 99px; background: var(--velo2); }
   .stato-barra i {
       display: block; height: 100%; width: 0; border-radius: inherit;
       background: linear-gradient(90deg, color-mix(in srgb, var(--tinta) 45%, transparent), var(--tinta));
       box-shadow: 0 0 12px var(--tinta);
       transition: width .9s cubic-bezier(.2, .8, .2, 1);
   }

   /* ---------- Certificati ---------- */
   .cert { display: grid; grid-template-columns: minmax(0, 1fr) 350px; gap: 16px; margin-bottom: 16px; }
   .legenda { display: flex; flex-wrap: wrap; gap: 7.2px; margin-bottom: 12px; }
   .chip {
       --tinta: #22d3ee;
       display: inline-flex; align-items: center; gap: 7.2px;
       padding: 3.2px 11.2px; font-size: 13.6px; color: var(--testo);
       background: var(--velo); border: 1px solid var(--linea); border-radius: 99px; cursor: pointer;
       transition: opacity .2s, border-color .2s;
   }
   .chip::before { content: ''; width: 9.6px; height: 9.6px; border-radius: 50%; background: var(--tinta); box-shadow: 0 0 8px var(--tinta); }
   .chip:hover { border-color: var(--tinta); }
   .chip[aria-pressed="false"] { opacity: .45; }
   .chip[aria-pressed="false"]::before { background: transparent; box-shadow: inset 0 0 0 1.5px var(--tenue); }
   .navmese { display: grid; grid-template-columns: auto 1fr auto; gap: 8px; margin-top: 9.6px; }
   .navmese select {
       min-width: 0; padding: 5.6px 9.6px; color: var(--testo); font-family: inherit;
       background: var(--velo); border: 1px solid var(--linea); border-radius: 10px;
       text-transform: capitalize;
   }
   .navmese select option { background: var(--fondo); color: var(--testo); }
   .totale-mese { display: flex; justify-content: space-between; align-items: baseline; margin-top: 17.6px; }
   .totale-mese span { color: var(--tenue); }
   .totale-mese strong { font-size: 41.6px; font-weight: 700; line-height: 1.1; font-variant-numeric: tabular-nums; }
   .delta { min-height: 22.4px; margin: 1.6px 0 0; font-size: 14.4px; color: var(--tenue); }
   .delta.su { color: #22a45d; }
   .delta.giu { color: #e5484d; }
   .primo { margin: 0 0 14.4px; padding-bottom: 12.8px; font-size: 14.4px; color: var(--tenue); border-bottom: 1px solid var(--linea); }
   .tipo { --tinta: #22d3ee; display: grid; grid-template-columns: 54.4px 1fr 41.6px 59.2px; align-items: center; gap: 10.4px; margin-top: 12.8px; }
   .tipo-nome { display: flex; align-items: center; gap: 7.2px; }
   .tipo-nome::before { content: ''; width: 8px; height: 8px; border-radius: 50%; background: var(--tinta); box-shadow: 0 0 8px var(--tinta); }
   .tipo-barra { height: 8.8px; overflow: hidden; border-radius: 99px; background: var(--velo2); }
   .tipo-barra i {
       display: block; height: 100%; width: 0; border-radius: inherit; background: var(--tinta); box-shadow: 0 0 10px var(--tinta);
       transition: width .7s cubic-bezier(.2, .8, .2, 1);
   }
   .tipo strong { text-align: right; font-weight: 600; font-variant-numeric: tabular-nums; }
   .tipo .kpi-percentuale { min-width: 0; font-size: 13.6px; }

   /* ---------- Trend ---------- */
   .trend-griglia { display: grid; grid-template-columns: repeat(auto-fit, minmax(min(100%, 440px), 1fr)); gap: 16px; }
   .trend.esteso { grid-column: 1 / -1; }
   .trend-titolo { font-size: 16.8px; font-weight: 600; margin: 0 !important; color: var(--testo); }
   .trend-azioni { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }
   .trend-stat { display: flex; flex-wrap: wrap; gap: 8px 25.6px; margin-bottom: 13.6px; }
   .mini span { display: block; font-size: 12.8px; color: var(--tenue); }
   .mini strong { font-size: 20px; font-weight: 600; font-variant-numeric: tabular-nums; }

   @media (max-width: 1199.98px) { .cert { grid-template-columns: 1fr; } }
   @media (max-width: 899.98px) {
       .hero { grid-template-columns: 1fr; }
       .testata-titolo { font-size: 25.6px; }
   }
   @media (prefers-reduced-motion: reduce) {
       #corpoframe *, #corpoframe *::before, #corpoframe *::after { transition: none !important; }
   }


   /* ---------- Adattamenti AdminLTE 2 / Bootstrap 3 ---------- */
   #corpoframe { min-height: 100%; }
   #corpoframe .content { padding: 15px 15px 40px; }
   #corpoframe label { font-weight: 600; margin-bottom: 0; max-width: none; }
   #corpoframe a { color: inherit; }
   #corpoframe .modal a { color: #3c8dbc; }

   /* ---------- Bacheca messaggi (DataTables) ---------- */
   .bacheca-pannello { margin-bottom: 8px; }
   #corpoframe .dataTables_wrapper { color: var(--tenue); }
   #corpoframe .dataTables_wrapper .dataTables_filter { margin-bottom: 12px; }
   #corpoframe .dataTables_wrapper .dataTables_filter label { color: var(--tenue); font-weight: 400; }
   #corpoframe .dataTables_wrapper .dataTables_filter input {
       margin-left: 8px; padding: 5px 10px; color: var(--testo);
       background: var(--velo); border: 1px solid var(--linea); border-radius: 10px; outline: none;
   }
   #corpoframe .dataTables_wrapper .dataTables_filter input:focus { border-color: var(--a1); }
   #corpoframe .dataTables_wrapper .dataTables_info { color: var(--tenue); padding-top: 10px; }
   #corpoframe .dataTables_wrapper .dataTables_paginate { padding-top: 6px; }
   /* DataTables con Bootstrap 3: il pulsante visibile e' il link, non il suo li.
      Evita che i contenitori dei link disegnino quadratini vuoti aggiuntivi. */
   #tabBacheca_paginate ul.pagination > li.paginate_button,
   #tabBacheca_paginate ul.pagination > li.paginate_button:hover {
       display: inline !important;
       padding: 0 !important;
       margin: 0 !important;
       border: 0 !important;
       border-radius: 0 !important;
       background: transparent !important;
       box-shadow: none !important;
       opacity: 1;
   }
   #tabBacheca_paginate .pagination > li > a,
   #tabBacheca_paginate .pagination > li > span {
       color: var(--testo); background: var(--velo); border-color: var(--linea);
   }
   #tabBacheca_paginate .pagination > li > a:hover {
       color: var(--testo); background: var(--velo2);
   }
   #tabBacheca_paginate .pagination > .active > a,
   #tabBacheca_paginate .pagination > .active > a:hover {
       color: var(--su-a); background: var(--a1); border-color: var(--a1);
   }
   #tabBacheca_paginate .pagination > .disabled > a,
   #tabBacheca_paginate .pagination > .disabled > a:hover {
       color: var(--tenue); background: var(--velo); opacity: .45;
   }
   #tabBacheca { color: var(--testo); background: transparent; margin-bottom: 0; }
   #tabBacheca thead tr, #tabBacheca thead tr.active > th { background: transparent !important; }
   #corpoframe #tabBacheca > thead > tr > th {
       color: var(--tenue); font-weight: 600; background: transparent !important;
       border-top: 0; border-bottom: 1px solid var(--linea) !important;
   }
   #corpoframe #tabBacheca > tbody > tr > td { border-top: 1px solid var(--linea); background: transparent; }
   #corpoframe #tabBacheca.table-hover > tbody > tr:hover > td,
   #corpoframe #tabBacheca.table-hover > tbody > tr:hover { background: var(--velo2); }
   #corpoframe #tabBacheca a.mailbox-name { color: var(--testo); }
   #corpoframe #tabBacheca a.mailbox-name:hover { color: var(--a1); }
   #corpoframe #tabBacheca .non-letto > td, #corpoframe #tabBacheca .non-letto a.mailbox-name { color: var(--non-letto); font-weight: 700; }
   .dt-piede { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; }
</style>
</jsp:attribute>

<jsp:attribute name="extra_js_footer">
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.js"></script>
<script src="https://cdn.datatables.net/plug-ins/1.10.16/sorting/date-euro.js"></script>
<script type="text/javascript">
$(document).ready(function () {

   /* ---------- Utilita ---------- */
   const tipoTrend = ${empty tipoTrendJson ? '[]' : tipoTrendJson};
   const trend = ${empty trendJson ? '[]' : trendJson};
   const righeTrend = $.map(trend || [], v => v);
   const riduci = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
   const somma = valori => valori.reduce((a, b) => a + b, 0);
   const percento = (v, totale) => totale ? v / totale * 100 : 0;
   const nf = new Intl.NumberFormat('it-IT');
   const nf1 = new Intl.NumberFormat('it-IT', { maximumFractionDigits: 1 });
   const formatoPercentuale = new Intl.NumberFormat('it-IT', {
       style: 'percent',
       minimumFractionDigits: 1,
       maximumFractionDigits: 1
   });
   const percentuale = (v, totale) => formatoPercentuale.format(percento(v, totale) / 100);
   const hexA = (hex, a) => {
       const n = parseInt(hex.slice(1), 16);
       return 'rgba(' + (n >> 16 & 255) + ',' + (n >> 8 & 255) + ',' + (n & 255) + ',' + a + ')';
   };

   // Anima un numero dal valore mostrato a quello nuovo.
   function anima(el, a, ms) {
       const da = Number(el.dataset.v || 0);
       el.dataset.v = a;
       el._tk = (el._tk || 0) + 1;
       const tk = el._tk;
       if (riduci || da === a) { el.textContent = nf.format(a); return; }
       const t0 = performance.now();
       (function passo(t) {
           if (el._tk !== tk) return;
           const k = Math.min(1, (t - t0) / (ms || 700));
           const e = 1 - Math.pow(1 - k, 3);
           el.textContent = nf.format(Math.round(da + (a - da) * e));
           if (k < 1) requestAnimationFrame(passo);
       })(t0);
   }

   // Bordo luminoso che segue il puntatore.
   document.addEventListener('pointermove', evento => {
       const p = evento.target.closest ? evento.target.closest('.pannello') : null;
       if (!p) return;
       const r = p.getBoundingClientRect();
       p.style.setProperty('--mx', (evento.clientX - r.left) + 'px');
       p.style.setProperty('--my', (evento.clientY - r.top) + 'px');
   });

   // Orologio e ricarica.
   const orologio = document.getElementById('orologio');
   const dataOggi = document.getElementById('dataOggi');
   function ticchetta() {
       const ora = new Date();
       orologio.textContent = ora.toLocaleTimeString('it-IT');
       dataOggi.textContent = ora.toLocaleDateString('it-IT', { weekday: 'long', day: 'numeric', month: 'long' });
   }
   ticchetta();
   setInterval(ticchetta, 1000);
   document.getElementById('aggiorna').addEventListener('click', () => location.reload());

   /* ---------- Colori dei grafici dalle variabili CSS della dashboard ---------- */
   const radice = document.getElementById('corpoframe');
   const cs = getComputedStyle(radice);
   const v = nome => cs.getPropertyValue(nome).trim();
   const T = {
       fondo: v('--fondo'), testo: v('--testo'), tenue: v('--tenue'), linea: v('--linea'), tooltip: v('--tooltip'),
       c: [1, 2, 3, 4, 5, 6].map(i => v('--c' + i))
   };

   /* ---------- ITEM: totale, percentuali e fasi ---------- */
   const nomiItem = ['In lavorazione', 'Presso fornitori', 'Lavorati in magazzino', 'Lavorati in spedizione', 'Spediti'];
   const tinteItem = ['#fbbf24', '#a78bfa', '#38bdf8', '#2dd4bf', '#a3e635'];
   const schedeItem = Array.from(document.querySelectorAll('.stato'));
   const quantitaItem = schedeItem.map(scheda =>
       Number(scheda.querySelector('.item').textContent.trim()) || 0);
   const totaleItem = somma(quantitaItem);
   let fasePassaggio = -1;
   let faseBloccata = -1;
   let graficoItem = null;

   const totaleItemEl = document.getElementById('totaleItem');
   anima(totaleItemEl, totaleItem, 900);
   schedeItem.forEach((scheda, indice) => {
       scheda.style.setProperty('--tinta', tinteItem[indice]);
       const valoreEl = scheda.querySelector('.item');
       valoreEl.dataset.v = 0;
       anima(valoreEl, quantitaItem[indice], 900);
       scheda.querySelector('.kpi-percentuale').textContent = percentuale(quantitaItem[indice], totaleItem);
       const barra = scheda.querySelector('.stato-barra i');
       requestAnimationFrame(() => requestAnimationFrame(() => {
           barra.style.width = percento(quantitaItem[indice], totaleItem) + '%';
       }));
   });

   function faseAttiva() { return faseBloccata >= 0 ? faseBloccata : fasePassaggio; }
   function evidenziaFase() {
       const attiva = faseAttiva();
       schedeItem.forEach((scheda, i) => {
           scheda.classList.toggle('attivo', i === attiva);
           scheda.setAttribute('aria-pressed', String(i === faseBloccata));
       });
       if (graficoItem && totaleItem) {
           graficoItem.setActiveElements(attiva >= 0 ? [{ datasetIndex: 0, index: attiva }] : []);
           graficoItem.update('none');
       } else if (graficoItem) {
           graficoItem.draw();
       }
   }
   schedeItem.forEach((scheda, i) => {
       const entra = () => { fasePassaggio = i; evidenziaFase(); };
       const esce = () => { fasePassaggio = -1; evidenziaFase(); };
       scheda.addEventListener('mouseenter', entra);
       scheda.addEventListener('focus', entra);
       scheda.addEventListener('mouseleave', esce);
       scheda.addEventListener('blur', esce);
       scheda.addEventListener('click', () => {
           faseBloccata = faseBloccata === i ? -1 : i;
           evidenziaFase();
       });
   });

   /* ---------- Bacheca messaggi ---------- */
   $('#tabBacheca').on('init.dt', function () {
       $('#tabBacheca_filter input').attr('placeholder', 'Cerca un messaggio');
   });
   window.table = $('#tabBacheca').DataTable({
       language: {
           emptyTable: 'Nessun dato presente nella tabella',
           info: 'Vista da _START_ a _END_ di _TOTAL_ elementi',
           infoEmpty: 'Vista da 0 a 0 di 0 elementi',
           infoFiltered: '(filtrati da _MAX_ elementi totali)',
           search: 'Cerca:',
           zeroRecords: 'La ricerca non ha portato alcun risultato.',
           paginate: { previous: 'Prec.', next: 'Succ.' }
       },
       pageLength: 5,
       lengthChange: false,
       order: [2, 'desc'],
       stateSave: true,
       stateLoadParams: function (settings, stato) {
           stato.columns.forEach(function (colonna) { colonna.search.search = ''; });
       },
       responsive: true,
       dom: "ft<'dt-piede'ip>",
       columnDefs: [
           { responsivePriority: 1, targets: 0 },
           { responsivePriority: 3, targets: 2, type: 'date-euro' }
       ]
   });
   $('#myModalMessaggio')
   .appendTo('body')
   .on('hidden.bs.modal', function () {
       $(document.body).css('padding-right', '0px');
   });

   /* ---------- CERTIFICATI: dati ---------- */
   const nomi = ['LAT', 'SVT', 'RDT', 'RDP', 'SE', 'ALTRO'];
   const tinte = ['#22d3ee', '#fbbf24', '#8b5cf6', '#34d399', '#fb7185', '#94a3b8'];
   const serie = [
       ${empty certificatiLATJson ? '[0,0,0,0,0,0]' : certificatiLATJson},
       ${empty certificatiSVTJson ? '[0,0,0,0,0,0]' : certificatiSVTJson},
       ${empty certificatiRDTJson ? '[0,0,0,0,0,0]' : certificatiRDTJson},
       ${empty certificatiRDPJson ? '[0,0,0,0,0,0]' : certificatiRDPJson},
       ${empty certificatiSEJson ? '[0,0,0,0,0,0]' : certificatiSEJson},
       ${empty certificatiAltroJson ? '[0,0,0,0,0,0]' : certificatiAltroJson}
   ].map(s => s.map(Number));
   // Indice 0 = mese corrente, 1 = mese precedente, e cosi' via.
   const numeroMesi = Math.min(...serie.map(s => s.length));
   const oggi = new Date();
   const formatoLungo = new Intl.DateTimeFormat('it-IT', { month: 'long', year: 'numeric' });
   const formatoBreve = new Intl.DateTimeFormat('it-IT', { month: 'short', year: '2-digit' });
   const dataMese = i => new Date(oggi.getFullYear(), oggi.getMonth() - i, 1);
   const mesi = Array.from({ length: numeroMesi }, (_, i) => formatoLungo.format(dataMese(i)));
   const mesiBrevi = Array.from({ length: numeroMesi }, (_, i) => formatoBreve.format(dataMese(i)));

   const scelta = document.getElementById('meseScelto');
   const precedente = document.getElementById('mesePrecedente');
   const seguente = document.getElementById('meseSeguente');
   const totaleCertEl = document.getElementById('totaleCertificati');
   const deltaEl = document.getElementById('deltaCert');
   const primoEl = document.getElementById('primoCert');
   const dettaglio = document.getElementById('dettaglio');
   mesi.forEach((nome, i) => scelta.add(new Option(nome, i)));

   // Righe di dettaglio create una volta sola e poi aggiornate.
   const righe = nomi.map((nome, i) => {
       const riga = document.createElement('div');
       riga.className = 'tipo';
       riga.style.setProperty('--tinta', tinte[i]);
       riga.innerHTML = '<span class="tipo-nome"></span><div class="tipo-barra" aria-hidden="true"><i></i></div>' +
           '<strong></strong><span class="kpi-percentuale"></span>';
       riga.querySelector('.tipo-nome').textContent = nome;
       dettaglio.appendChild(riga);
       return {
           val: riga.querySelector('strong'),
           barra: riga.querySelector('.tipo-barra i'),
           perc: riga.querySelector('.kpi-percentuale')
       };
   });

   let meseCorrente = 0;
   let grafCert = null;
   let modo = 'impilato';
   const nascosti = new Set();
   const indiceColonna = mese => numeroMesi - 1 - mese;

   function mostraMese(indice) {
       indice = Math.max(0, Math.min(numeroMesi - 1, indice));
       meseCorrente = indice;
       scelta.value = indice;
       precedente.disabled = indice >= numeroMesi - 1;
       seguente.disabled = indice <= 0;
       const valori = serie.map(s => s[indice] || 0);
       const totale = somma(valori);
       anima(totaleCertEl, totale, 650);
       righe.forEach((r, i) => {
           anima(r.val, valori[i], 650);
           r.barra.style.width = percento(valori[i], totale) + '%';
           r.perc.textContent = percentuale(valori[i], totale);
       });
       if (indice + 1 < numeroMesi) {
           const prec = somma(serie.map(s => s[indice + 1] || 0));
           const d = totale - prec;
           deltaEl.className = 'delta' + (d > 0 ? ' su' : (d < 0 ? ' giu' : ''));
           if (d === 0) {
               deltaEl.textContent = 'Invariato rispetto al mese precedente';
           } else {
               deltaEl.textContent = (d > 0 ? '\u25B2 +' : '\u25BC \u2212') + nf.format(Math.abs(d)) +
                   (prec ? ' (' + formatoPercentuale.format(Math.abs(d) / prec) + ')' : '') +
                   ' sul mese precedente';
           }
       } else {
           deltaEl.className = 'delta';
           deltaEl.textContent = '';
       }
       if (totale > 0) {
           const massimo = Math.max(...valori);
           primoEl.textContent = 'Pi\u00F9 emesso: ' + nomi[valori.indexOf(massimo)] + ' (' + percentuale(massimo, totale) + ')';
       } else {
           primoEl.textContent = 'Nessun certificato emesso in questo mese.';
       }
       if (grafCert) grafCert.update();
   }
   scelta.addEventListener('change', () => mostraMese(Number(scelta.value)));
   precedente.addEventListener('click', () => mostraMese(meseCorrente + 1));
   seguente.addEventListener('click', () => mostraMese(meseCorrente - 1));
   if (numeroMesi) mostraMese(0);
   else document.getElementById('rigaCertificati').hidden = true;

   // Valori da disegnare: reali oppure normalizzati sulle serie visibili.
   function valoriGrafico(i) {
       const crono = serie[i].slice(0, numeroMesi).reverse();
       if (modo !== 'percento') return crono;
       return crono.map((v, k) => {
           const m = numeroMesi - 1 - k;
           const tot = somma(serie.filter((s, j) => !nascosti.has(j)).map(s => s[m] || 0));
           return tot ? (serie[i][m] || 0) / tot * 100 : 0;
       });
   }
   function aggiornaModo() {
       if (!grafCert) return;
       const impilato = modo !== 'affiancato';
       grafCert.options.scales.x.stacked = impilato;
       grafCert.options.scales.y.stacked = impilato;
       grafCert.options.scales.y.max = modo === 'percento' ? 100 : undefined;
       grafCert.data.datasets.forEach((d, i) => { d.data = valoriGrafico(i); });
       grafCert.update();
   }
   document.querySelectorAll('#modoCert button').forEach(bottone => {
       bottone.addEventListener('click', () => {
           modo = bottone.dataset.modo;
           document.querySelectorAll('#modoCert button').forEach(b =>
               b.setAttribute('aria-pressed', String(b === bottone)));
           aggiornaModo();
       });
   });
   const legenda = document.getElementById('legendaCert');
   nomi.forEach((nome, i) => {
       const chip = document.createElement('button');
       chip.type = 'button';
       chip.className = 'chip';
       chip.style.setProperty('--tinta', tinte[i]);
       chip.setAttribute('aria-pressed', 'true');
       chip.textContent = nome;
       chip.addEventListener('click', () => {
           const visibile = nascosti.has(i);
           if (visibile) nascosti.delete(i); else nascosti.add(i);
           chip.setAttribute('aria-pressed', String(visibile));
           if (grafCert) {
               grafCert.setDatasetVisibility(i, visibile);
               aggiornaModo();
           }
       });
       legenda.appendChild(chip);
   });

   /* ---------- Grafici ---------- */
   if (typeof Chart === 'undefined') return;

   function impostaDefaults() {
       Chart.defaults.font.family = "'Chakra Petch', system-ui, sans-serif";
       Chart.defaults.color = T.tenue;
       Chart.defaults.borderColor = T.linea;
       // Si modificano solo le singole proprieta: sostituire l'intero oggetto rompe le animazioni dei colori.
       Chart.defaults.animation.duration = riduci ? 0 : 900;
       Chart.defaults.plugins.legend.labels.usePointStyle = true;
       Chart.defaults.plugins.legend.labels.boxWidth = 8;
       const t = Chart.defaults.plugins.tooltip;
       t.backgroundColor = T.tooltip;
       t.borderColor = T.linea;
       t.borderWidth = 1;
       t.titleColor = T.testo;
       t.bodyColor = T.testo;
       t.footerColor = T.tenue;
       // Tooltip piu leggibili su tutti i grafici (item, certificati e trend).
       t.titleFont.size = 20;
       t.bodyFont.size = 20;
       t.bodyFont.weight = '600';
       t.footerFont.size = 20;
       t.padding = 14;
       t.cornerRadius = 10;
       t.titleMarginBottom = 8;
       t.bodySpacing = 6;
       t.footerMarginTop = 10;
       t.boxWidth = 12;
       t.boxHeight = 12;
       t.boxPadding = 6;
       t.usePointStyle = true;
   }

   // Anello degli item con il totale (o la fase scelta) al centro.
   const pluginCentro = {
       id: 'centro',
       afterDraw(chart) {
           const a = chart.chartArea;
           const ctx = chart.ctx;
           const cx = (a.left + a.right) / 2;
           const cy = (a.top + a.bottom) / 2;
           const attiva = faseAttiva();
           const valore = attiva >= 0 ? quantitaItem[attiva] : totaleItem;
           const testo = attiva >= 0 ? nomiItem[attiva] : 'Item totali';
           const base = Math.min(a.right - a.left, a.bottom - a.top);
           ctx.save();
           ctx.textAlign = 'center';
           ctx.textBaseline = 'middle';
           ctx.fillStyle = attiva >= 0 ? tinteItem[attiva] : T.testo;
           ctx.font = '700 ' + Math.round(base * (attiva >= 0 ? 0.19 : 0.17)) + 'px "Chakra Petch", sans-serif';
           ctx.fillText(nf.format(valore), cx, cy - base * 0.04, base * 0.65);
           ctx.fillStyle = T.tenue;
           ctx.font = '500 ' + Math.round(base * 0.06) + 'px "Chakra Petch", sans-serif';
           ctx.fillText(testo, cx, cy + base * 0.1, base * 0.65);
           if (attiva >= 0) {
               ctx.font = '600 ' + Math.round(base * 0.072) + 'px "Chakra Petch", sans-serif';
               ctx.fillText(percentuale(valore, totaleItem), cx, cy + base * 0.19, base * 0.57);
           }
           ctx.restore();
       }
   };

   function creaGraficoItem() {
       if (graficoItem) graficoItem.destroy();
       graficoItem = new Chart(document.getElementById('graficoItem'), {
           type: 'doughnut',
           data: {
               labels: nomiItem,
               datasets: [{
                   data: totaleItem ? quantitaItem : [1],
                   backgroundColor: totaleItem ? tinteItem : ['rgba(148,163,184,.25)'],
                   borderColor: T.fondo,
                   borderWidth: 3,
                   hoverOffset: 12,
                   spacing: 2
               }]
           },
           options: {
               maintainAspectRatio: false,
               cutout: '72%',
               plugins: {
                   legend: { display: false },
                   // I valori degli Item sono gia visibili al centro dell'anello.
                   tooltip: { enabled: false }
               },
               onHover: (evento, elementi) => {
                   const nuovo = elementi.length && totaleItem ? elementi.at(0).index : -1;
                   if (nuovo !== fasePassaggio) {
                       fasePassaggio = nuovo;
                       schedeItem.forEach((scheda, i) => scheda.classList.toggle('attivo', i === faseAttiva()));
                   }
                   evento.native.target.style.cursor = nuovo >= 0 ? 'pointer' : 'default';
               },
               onClick: (evento, elementi) => {
                   if (!elementi.length || !totaleItem) return;
                   const i = elementi.at(0).index;
                   faseBloccata = faseBloccata === i ? -1 : i;
                   evidenziaFase();
               }
           },
           plugins: [pluginCentro]
       });
       if (faseAttiva() >= 0) evidenziaFase();
   }

   // Certificati per mese.
   function creaGraficoCert() {
       if (!numeroMesi) return;
       if (grafCert) grafCert.destroy();
       const colonnaScelta = ctx => ctx.dataIndex === indiceColonna(meseCorrente);
       grafCert = new Chart(document.getElementById('graficoCertificati'), {
           type: 'bar',
           data: {
               labels: mesiBrevi.slice().reverse(), // dal meno recente al piu recente
               datasets: nomi.map((nome, i) => ({
                   label: nome,
                   data: valoriGrafico(i),
                   backgroundColor: ctx => colonnaScelta(ctx) ? tinte[i] : hexA(tinte[i], .5),
                   borderColor: T.fondo,
                   borderWidth: 1,
                   borderRadius: 4,
                   borderSkipped: false
               }))
           },
           options: {
               maintainAspectRatio: false,
               interaction: { mode: 'index', intersect: false },
               scales: {
                   x: { stacked: modo !== 'affiancato', grid: { display: false } },
                   y: {
                       stacked: modo !== 'affiancato',
                       beginAtZero: true,
                       max: modo === 'percento' ? 100 : undefined,
                       ticks: { callback: v => modo === 'percento' ? v + '%' : v }
                   }
               },
               plugins: {
                   legend: { display: false },
                   tooltip: {
                       callbacks: {
                           title: voci => mesi[indiceColonna(voci.at(0).dataIndex)],
                           label: contesto => {
                               // Le colonne del grafico sono in ordine cronologico inverso rispetto alle serie.
                               const indiceMese = indiceColonna(contesto.dataIndex);
                               const totaleMese = somma(serie.map(s => Number(s[indiceMese] || 0)));
                               const valore = Number(serie[contesto.datasetIndex][indiceMese] || 0);
                               return ' ' + contesto.dataset.label + ': ' + valore +
                                   ' (' + percentuale(valore, totaleMese) + ')';
                           },
                           footer: voci => 'Totale ' + nf.format(somma(serie.map(s => Number(s[indiceColonna(voci.at(0).dataIndex)] || 0))))
                       }
                   }
               },
               onHover: (evento, elementi) => {
                   evento.native.target.style.cursor = elementi.length ? 'pointer' : 'default';
               },
               onClick: (evento, elementi) => {
                   if (elementi.length) mostraMese(indiceColonna(elementi.at(0).index));
               }
           }
       });
       nascosti.forEach(i => grafCert.setDatasetVisibility(i, false));
       if (nascosti.size) grafCert.update();
   }

   impostaDefaults();
   creaGraficoItem();
   creaGraficoCert();

   /* ---------- Trend: ogni grafico puo cambiare vista ---------- */
   const tavolozza = ['#22d3ee', '#8b5cf6', '#34d399', '#fbbf24', '#fb7185', '#60a5fa', '#f472b6', '#a3e635', '#2dd4bf', '#fb923c'];
   const viste = [
       { id: 'line', nome: 'Linea' },
       { id: 'bar', nome: 'Barre' },
       { id: 'hbar', nome: 'Orizz.' },
       { id: 'doughnut', nome: 'Torta' }
   ];

   function sfumatura(ctx, da, a, orizzontale) {
       const area = ctx.chart.chartArea;
       if (!area) return a;
       const g = orizzontale
           ? ctx.chart.ctx.createLinearGradient(area.left, 0, area.right, 0)
           : ctx.chart.ctx.createLinearGradient(0, area.bottom, 0, area.top);
       g.addColorStop(0, da);
       g.addColorStop(1, a);
       return g;
   }

   function costruisciTrend(s) {
       if (s.grafico) s.grafico.destroy();
       const v = s.vista;
       const accento = T.c[s.indice % T.c.length];
       const ciambella = v === 'doughnut';
       const orizzontale = v === 'hbar';
       s.canvas.parentElement.style.height = orizzontale ? Math.max(320, s.n * 28) + 'px' : '';
       const dataset = { label: s.descrizione, data: s.valori };
       if (ciambella) {
           dataset.backgroundColor = s.valori.map((x, i) => tavolozza[i % tavolozza.length]);
           dataset.borderColor = T.fondo;
           dataset.borderWidth = 2;
           dataset.hoverOffset = 8;
       } else if (v === 'line') {
           dataset.borderColor = accento;
           dataset.borderWidth = 2.5;
           dataset.tension = .35;
           dataset.fill = true;
           dataset.pointRadius = s.n > 40 ? 0 : 3;
           dataset.pointHoverRadius = 6;
           dataset.pointBackgroundColor = accento;
           dataset.backgroundColor = ctx => {
               const area = ctx.chart.chartArea;
               if (!area) return hexA(accento, .2);
               const g = ctx.chart.ctx.createLinearGradient(0, area.top, 0, area.bottom);
               g.addColorStop(0, hexA(accento, .38));
               g.addColorStop(1, hexA(accento, 0));
               return g;
           };
       } else {
           dataset.backgroundColor = ctx => sfumatura(ctx, hexA(accento, .25), accento, orizzontale);
           dataset.borderRadius = 6;
           dataset.borderSkipped = false;
       }
       s.grafico = new Chart(s.canvas, {
           type: v === 'line' ? 'line' : (ciambella ? 'doughnut' : 'bar'),
           data: { labels: s.etichette, datasets: [dataset] },
           options: {
               maintainAspectRatio: false,
               indexAxis: orizzontale ? 'y' : 'x',
               cutout: ciambella ? '62%' : undefined,
               interaction: v === 'line' ? { mode: 'index', intersect: false } : undefined,
               scales: ciambella ? {} : (orizzontale
                   ? { x: { beginAtZero: true }, y: { ticks: { autoSkip: false }, grid: { display: false } } }
                   : { x: { grid: { display: false } }, y: { beginAtZero: true } }),
               plugins: {
                   legend: { display: ciambella, position: 'bottom' },
                   tooltip: {
                       callbacks: {
                           label: c => {
                               const x = Number(c.raw);
                               return ' ' + (ciambella ? c.label + ': ' : '') + nf1.format(x) +
                                   (v === 'line' ? '' : ' (' + percentuale(x, s.totale) + ')');
                           }
                       }
                   }
               }
           }
       });
   }

   tipoTrend.forEach((item, idx) => {
       const box = document.getElementById('box_trend_' + item.id);
       const canvas = document.getElementById('trend_' + item.id);
       if (!box || !canvas) return;
       const dati = righeTrend.filter(v => v.tipoTrend && String(v.tipoTrend.id) === String(item.id));
       if (!dati.length) {
           box.hidden = true;
           return;
       }
       const tipo = Number(dati[0].tipoTrend.tipo_grafico);
       const torta = !(tipo === 1 || tipo === 2 || tipo === 3);
       const ciambellaIniziale = torta && dati.length <= 5;
       const orizzontaleIniziale = tipo === 3 || (torta && !ciambellaIniziale);
       const valori = dati.map(v => Number(v.val));
       const totale = somma(valori);
       const s = {
           canvas: canvas,
           grafico: null,
           descrizione: item.descrizione,
           valori: valori,
           totale: totale,
           n: dati.length,
           etichette: dati.map(v => String(v.data != null ? v.data : v.asse_x)),
           indice: idx,
           vista: tipo === 1 ? 'line' : (ciambellaIniziale ? 'doughnut' : (orizzontaleIniziale ? 'hbar' : 'bar'))
       };

       // Riepilogo numerico.
       const stat = box.querySelector('.trend-stat');
       [
           { nome: 'Totale', valore: totale },
           { nome: 'Media', valore: totale / dati.length },
           { nome: 'Massimo', valore: Math.max(...valori) }
       ].forEach(voce => {
           const mini = document.createElement('div');
           mini.className = 'mini';
           mini.innerHTML = '<span></span><strong></strong>';
           mini.querySelector('span').textContent = voce.nome;
           mini.querySelector('strong').textContent = nf1.format(voce.valore);
           stat.appendChild(mini);
       });

       // Selettore di vista ed espansione.
       const azioni = box.querySelector('.trend-azioni');
       const seg = document.createElement('div');
       seg.className = 'seg';
       seg.setAttribute('role', 'group');
       seg.setAttribute('aria-label', 'Tipo di grafico');
       viste.forEach(vista => {
           const b = document.createElement('button');
           b.type = 'button';
           b.textContent = vista.nome;
           b.setAttribute('aria-pressed', String(vista.id === s.vista));
           b.addEventListener('click', () => {
               s.vista = vista.id;
               seg.querySelectorAll('button').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
               costruisciTrend(s);
           });
           seg.appendChild(b);
       });
       azioni.appendChild(seg);
       const espandi = document.createElement('button');
       espandi.type = 'button';
       espandi.className = 'btn-tech';
       espandi.textContent = 'Espandi';
       espandi.setAttribute('aria-pressed', 'false');
       espandi.addEventListener('click', () => {
           const aperto = box.classList.toggle('esteso');
           espandi.textContent = aperto ? 'Riduci' : 'Espandi';
           espandi.setAttribute('aria-pressed', String(aperto));
           requestAnimationFrame(() => s.grafico && s.grafico.resize());
       });
       azioni.appendChild(espandi);

       costruisciTrend(s);
   });

});
</script>
</jsp:attribute>
</t:layout>
