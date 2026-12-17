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
    <section class="content-header"><h1>Dashboard</h1></section>

    <section class="content">
      <h2 class="titolo-sezione">
    Item
    <span class="totale-item">
        Totale <strong id="totaleItem">0</strong>
    </span>
</h2>

<div class="kpi-griglia">

    <div class="riquadro kpi">
        <span class="kpi-etichetta">In lavorazione</span>
        <div class="kpi-valori">
            <strong class="item">${empty itemInLavorazione ? 0 : itemInLavorazione}</strong>
            <span class="kpi-percentuale"></span>
        </div>
    </div>

    <div class="riquadro kpi">
        <span class="kpi-etichetta">Presso fornitori</span>
        <div class="kpi-valori">
            <strong class="item">${empty itemFornitori ? 0 : itemFornitori}</strong>
            <span class="kpi-percentuale"></span>
        </div>
    </div>

    <div class="riquadro kpi">
        <span class="kpi-etichetta">Lavorati in magazzino</span>
        <div class="kpi-valori">
            <strong class="item">${empty itemLavoratiInMagazzino ? 0 : itemLavoratiInMagazzino}</strong>
            <span class="kpi-percentuale"></span>
        </div>
    </div>

    <div class="riquadro kpi">
        <span class="kpi-etichetta">Lavorati in spedizione</span>
        <div class="kpi-valori">
            <strong class="item">${empty itemLavoratiInSpedizione ? 0 : itemLavoratiInSpedizione}</strong>
            <span class="kpi-percentuale"></span>
        </div>
    </div>

    <div class="riquadro kpi">
        <span class="kpi-etichetta">Spediti</span>
        <div class="kpi-valori">
            <strong class="item">${empty itemSpediti ? 0 : itemSpediti}</strong>
            <span class="kpi-percentuale"></span>
        </div>
    </div>

</div>

      <h2 class="titolo-sezione">Certificati</h2>
      <div class="riga-certificati" id="rigaCertificati">
        <div class="riquadro">
          <h2>Emessi per mese</h2>
          <div class="grafico"><canvas id="graficoCertificati"></canvas></div>
        </div>
        <div class="riquadro">
          <h2><label for="meseScelto">Dettaglio del mese</label></h2>
          <select id="meseScelto" class="form-control"></select>
          <div class="totale-mese">Totale certificati <strong id="totaleCertificati">0</strong></div>
          <div id="dettaglio"></div>
        </div>
      </div>

      <div class="griglia-trend">
        <c:forEach items="${tipoTrend}" var="val">
          <div class="riquadro" id="box_trend_${val.id}">
            <h2><c:out value="${val.descrizione}"/></h2>
            <div class="grafico"><canvas id="trend_${val.id}"></canvas></div>
          </div>
        </c:forEach>
  

      <div class="riquadro">
        <h2>Bacheca messaggi</h2>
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
    
<c:if test="${userObj.id == 3}">
  <div id="modaleIncredibile" class="modal fade" role="dialog" aria-labelledby="titoloIncredibile">
    <div class="modal-dialog" role="document">
      <div class="modal-content">
        <button type="button" class="close" data-dismiss="modal" aria-label="Chiudi">&times;</button>
        <div class="inc-testata"><div class="inc-icona">&#127881;</div></div>
        <div class="inc-corpo">
          <h3 id="titoloIncredibile">Incredibile</h3>
          <button type="button" class="btn inc-bottone" data-dismiss="modal">Fantastico!</button>
        </div>
      </div>
    </div>
  </div>
</c:if>
    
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
<style>


#modaleIncredibile .modal-dialog { max-width: 420px; margin: 15vh auto; }
#modaleIncredibile .modal-content { position: relative; overflow: hidden; border: 0; border-radius: 20px; box-shadow: 0 25px 60px rgba(0,0,0,.35); text-align: center; }
#modaleIncredibile.in .modal-dialog { animation: inc-entra .6s cubic-bezier(.2,1.5,.4,1); }
#modaleIncredibile .close { position: absolute; top: 10px; right: 16px; z-index: 2; color: #fff; opacity: .9; font-size: 28px; }
.inc-testata { padding: 30px; background: linear-gradient(135deg, var(--accento), #7c3aed); }
.inc-icona { width: 90px; height: 90px; margin: 0 auto; border-radius: 50%; background: #fff; font-size: 48px; line-height: 90px; }
.inc-corpo { padding: 24px; }
.inc-corpo h3 { margin: 0 0 20px; font-size: 26px; font-weight: 700; }
.inc-bottone, .inc-bottone:hover, .inc-bottone:focus { padding: 10px 34px; border-radius: 30px; background: var(--accento); color: #fff; font-weight: 600; }
.coriandolo { position: absolute; top: -12px; width: 8px; height: 12px; opacity: 0; pointer-events: none; animation: inc-cade 2.2s ease-in forwards; }
@keyframes inc-entra { from { transform: scale(.5); opacity: 0; } to { transform: scale(1); opacity: 1; } }
@keyframes inc-cade { 0% { opacity: 1; transform: translateY(0) rotate(0); } 100% { opacity: 0; transform: translateY(320px) rotate(540deg); } }
@media (prefers-reduced-motion: reduce) {
  #modaleIncredibile.in .modal-dialog { animation: none; }
  .coriandolo { display: none; }
}


  .content-wrapper { --accento: #dd4b39; }
  .skin-blue-light .content-wrapper { --accento: #3c8dbc; }
  .skin-green-light .content-wrapper { --accento: #00a65a; }

  .riquadro { background: #fff; border: 1px solid #dde1e7; border-radius: 10px; padding: 16px; min-width: 0; }
  .riquadro h2 { font-size: 17px; font-weight: 600; margin: 0 0 12px; }
  .riquadro h2 label { margin: 0; }
  .kpi-griglia, .riga-certificati, .griglia-trend { display: grid; gap: 16px; margin-bottom: 16px; }
  .kpi-griglia { grid-template-columns: repeat(auto-fit, minmax(170px, 1fr)); }
  .kpi-etichetta { display: block; color: #6b7280; }
  .kpi-valori { display: flex; flex-wrap: wrap; align-items: baseline; gap: 0 10px; }
  .kpi .item { font-size: 34px; line-height: 1.3; }
  .kpi-percentuale { font-size: 16px; font-weight: 600; color: #4b5563; }
  .riga-certificati { grid-template-columns: minmax(0, 2fr) minmax(0, 1fr); }
  .griglia-trend { grid-template-columns: repeat(2, minmax(0, 1fr)); }
  .titolo-sezione { font-size: 18px !important; font-weight: 600; margin: 4px 0 12px !important; }
  .totale-item { display: inline-flex; align-items: baseline; gap: 6px; margin-left: 8px; font-size: 16px; }
  .totale-item strong { font-size: 26px; }
  .totale-mese { display: flex; justify-content: space-between; align-items: baseline; margin-top: 14px; padding-bottom: 8px; border-bottom: 1px solid #dde1e7; }
  .totale-mese strong { font-size: 30px; }
  .grafico { position: relative; height: 320px; }
  .tipo { display: grid; grid-template-columns: 55px 1fr 45px; align-items: center; gap: 10px; margin-top: 14px; }
  .tipo .progress { height: 9px; margin: 0; }
  .tipo strong { text-align: right; }
  #tabBacheca .non-letto td, #tabBacheca .non-letto a { color: #c0392b; font-weight: bold; }
  .dt-piede { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; }
  @media (max-width: 991px) {
    .riga-certificati, .griglia-trend { grid-template-columns: minmax(0, 1fr); }
  }
</style>
<c:if test="${userObj.checkRuolo('F1')|| userObj.checkRuolo('F2') }">
  <style>.table th { background-color: #3c8dbc !important; }</style>
</c:if>
</jsp:attribute>

<jsp:attribute name="extra_js_footer">
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.js"></script>
<script src="https://cdn.datatables.net/plug-ins/1.10.16/sorting/date-euro.js"></script>
<script type="text/javascript">
$(document).ready(function () {
  var tipoTrend = ${empty tipoTrendJson ? '[]' : tipoTrendJson};
  var trend = ${empty trendJson ? '[]' : trendJson};
  var serie = [
    ${empty certificatiLATJson ? '[0,0,0,0,0,0]' : certificatiLATJson},
    ${empty certificatiSVTJson ? '[0,0,0,0,0,0]' : certificatiSVTJson},
    ${empty certificatiRDTJson ? '[0,0,0,0,0,0]' : certificatiRDTJson},
    ${empty certificatiRDPJson ? '[0,0,0,0,0,0]' : certificatiRDPJson},
    ${empty certificatiSEJson ? '[0,0,0,0,0,0]' : certificatiSEJson},
    ${empty certificatiAltroJson ? '[0,0,0,0,0,0]' : certificatiAltroJson}
  ];
  var nomi = ['LAT', 'SVT', 'RDT', 'RDP', 'SE', 'ALTRO'];
  var tinte = ['#10a37f', '#e8a317', '#3b82f6', '#0ea5b7', '#e0526e', '#94a3b8'];

  function somma(valori) {
    return valori.reduce(function (a, b) { return a + Number(b); }, 0);
  }
  function percento(v, totale) {
    return totale ? v / totale * 100 : 0;
  }

  var formatoPercentuale = new Intl.NumberFormat('it-IT', {
    style: 'percent',
    minimumFractionDigits: 1,
    maximumFractionDigits: 1
  });
  function percentuale(v, totale) {
    return formatoPercentuale.format(percento(v, totale) / 100);
  }

  var schedeItem = $('.kpi-griglia .kpi');
  var quantitaItem = schedeItem.map(function () {
    return Number($(this).find('.item').text());
  }).get();
  var totaleItem = somma(quantitaItem);
  $('#totaleItem').text(totaleItem);
  schedeItem.each(function (indice) {
    $(this).find('.kpi-percentuale').text(percentuale(quantitaItem[indice], totaleItem));
  });

  $('#tabBacheca').on('init.dt', function () {
    $('#tabBacheca_filter input').attr('placeholder', 'Cerca un messaggio');
  });
  table = $('#tabBacheca').DataTable({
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
  $('#myModalMessaggio, #modaleIncredibile').on('hidden.bs.modal', function () {
	  $(document.body).css('padding-right', '0px');
	});
  $('#modaleIncredibile').on('shown.bs.modal', function () {
	  var contenuto = $(this).find('.modal-content');
	  contenuto.find('.coriandolo').remove();
	  for (var i = 0; i < 40; i++) {
	    $('<span class="coriandolo">').css({
	      left: Math.random() * 100 + '%',
	      backgroundColor: tinte[i % tinte.length],
	      animationDelay: Math.random() * 0.8 + 's'
	    }).appendTo(contenuto);
	  }
	}).modal('show');

  // Indice 0 = mese corrente, 1 = mese precedente, e cosi' via.
  var numeroMesi = Math.min.apply(null, serie.map(function (s) { return s.length; }));
  var oggi = new Date();
  var formato = new Intl.DateTimeFormat('it-IT', { month: 'long', year: 'numeric' });
  var mesi = [];
  for (var i = 0; i < numeroMesi; i++) {
    mesi.push(formato.format(new Date(oggi.getFullYear(), oggi.getMonth() - i, 1)));
    $('#meseScelto').append(new Option(mesi[i], i));
  }

  function mostraMese(indice) {
    var valori = serie.map(function (s) { return Number(s[indice] || 0); });
    var totale = somma(valori);
    $('#meseScelto').val(indice);
    $('#totaleCertificati').text(totale);
    $('#dettaglio').empty();
    valori.forEach(function (v, n) {
      var barra = $('<div class="progress-bar">')
        .css({ width: percento(v, totale) + '%', backgroundColor: tinte[n] });
      $('<div class="tipo">')
        .append($('<span>').text(nomi[n]), $('<div class="progress">').append(barra), $('<strong>').text(v))
        .appendTo('#dettaglio');
    });
  }
  $('#meseScelto').on('change', function () { mostraMese(Number(this.value)); });

  if (numeroMesi) {
    mostraMese(0);
    new Chart(document.getElementById('graficoCertificati'), {
      type: 'bar',
      data: {
        labels: mesi.slice().reverse(),
        datasets: nomi.map(function (nome, n) {
          return { label: nome, data: serie[n].slice(0, numeroMesi).reverse(), backgroundColor: tinte[n] };
        })
      },
      options: {
        maintainAspectRatio: false,
        interaction: { mode: 'index', intersect: false },
        scales: { x: { stacked: true }, y: { stacked: true, beginAtZero: true } },
        plugins: {
          legend: { position: 'bottom' },
          tooltip: {
            callbacks: {
              label: function (contesto) {
                var indiceMese = numeroMesi - 1 - contesto.dataIndex;
                var totaleMese = somma(serie.map(function (s) { return Number(s[indiceMese] || 0); }));
                var valore = contesto.parsed.y;
                return contesto.dataset.label + ': ' + valore + ' (' + percentuale(valore, totaleMese) + ')';
              }
            }
          }
        },
        onClick: function (evento, elementi) {
          if (elementi.length) mostraMese(numeroMesi - 1 - elementi[0].index);
        }
      }
    });
  } else {
    $('#rigaCertificati').hide();
  }

  var righe = $.map(trend || [], function (v) { return v; });

  tipoTrend.forEach(function (item) {
    var canvas = document.getElementById('trend_' + item.id);
    if (!canvas) return;
    var dati = righe.filter(function (v) { return v.tipoTrend && v.tipoTrend.id == item.id; });
    if (!dati.length) {
      $('#box_trend_' + item.id).hide();
      return;
    }
    var tipo = Number(dati[0].tipoTrend.tipo_grafico);
    var torta = tipo !== 1 && tipo !== 2 && tipo !== 3;
    var ciambella = torta && dati.length <= 5;
    var orizzontale = tipo === 3 || (torta && !ciambella);
    var valori = dati.map(function (v) { return Number(v.val); });
    var totale = somma(valori);
    if (orizzontale) {
      $(canvas).parent().height(Math.max(320, dati.length * 28));
    }

    new Chart(canvas, {
      type: tipo === 1 ? 'line' : (ciambella ? 'doughnut' : 'bar'),
      data: {
        labels: dati.map(function (v) { return String(v.data != null ? v.data : v.asse_x); }),
        datasets: [{
          label: item.descrizione,
          data: valori,
          backgroundColor: ciambella ? tinte : '#3b6ea8',
          borderColor: ciambella ? '#fff' : '#3b6ea8',
          borderRadius: 4,
          tension: 0.3
        }]
      },
      options: {
        maintainAspectRatio: false,
        indexAxis: orizzontale ? 'y' : 'x',
        scales: ciambella ? {} : (orizzontale
          ? { x: { beginAtZero: true }, y: { ticks: { autoSkip: false } } }
          : { y: { beginAtZero: true } }),
        plugins: {
          legend: { display: ciambella, position: 'bottom' },
          tooltip: torta ? {
            callbacks: {
              label: function (c) {
                var v = valori[c.dataIndex];
                return c.label + ': ' + v + ' (' + percento(v, totale).toFixed(1) + '%)';
              }
            }
          } : {}
        }
      }
    });
  });
});
</script>
</jsp:attribute>
</t:layout>
