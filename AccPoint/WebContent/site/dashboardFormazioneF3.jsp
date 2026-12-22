<%@ page language="java" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib prefix="t" tagdir="/WEB-INF/tags"%>

<c:choose>
  <c:when test="${userObj.getListaRuoli().size()==1 && (userObj.checkRuolo('F1') || userObj.checkRuolo('F2') || userObj.checkRuolo('F3')) }">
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
      <h1 class="pull-left">Dashboard</h1>
      <a class="btn btn-default pull-right" href="/"><i class="fa fa-home"></i> Home</a>
    </section>
    <div style="clear: both;"></div>

    <section class="content">
      <h2 class="titolo-sezione">Corsi</h2>
      <div class="griglia">
        <div class="riquadro">
          <div class="testa"><h3>Corsi per categoria</h3><strong id="totaleCorsi">0</strong></div>
          <div class="grafico"><canvas id="graficoCategoria"></canvas></div>
          <p class="text-muted" hidden>Nessun corso presente</p>
        </div>
        <div class="riquadro">
          <div class="testa"><h3>Iscrizioni per categoria</h3><strong id="totalePartCat">0</strong></div>
          <div class="grafico"><canvas id="graficoPartCat"></canvas></div>
          <p class="text-muted" hidden>Nessuna iscrizione presente</p>
        </div>
      </div>

      <h2 class="titolo-sezione">Persone</h2>
      <div class="griglia">
        <c:if test="${userObj.checkRuolo('F3')}">
          <div class="riquadro">
            <div class="testa"><h3>Partecipanti per sede</h3><strong id="totalePartecipanti">0</strong></div>
            <div class="grafico"><canvas id="graficoSede"></canvas></div>
            <p class="text-muted" hidden>Nessun partecipante presente</p>
          </div>
        </c:if>
        <div class="riquadro">
          <div class="testa"><h3>Dipendenti per fascia d'et&agrave;</h3><strong id="totalePartEta">0</strong></div>
          <div class="grafico"><canvas id="graficoEta"></canvas></div>
          <p class="text-muted" hidden>Nessun dipendente presente</p>
        </div>
      </div>
    </section>
  </div>

  <t:dash-footer />
  <t:control-sidebar />
</div>
</jsp:attribute>

<jsp:attribute name="extra_css">
<style>
  .content-wrapper { --accento: #dd4b39; }
  .skin-blue-light .content-wrapper { --accento: #3c8dbc; }
  .skin-green-light .content-wrapper { --accento: #00a65a; }

  .titolo-sezione { font-size: 18px; font-weight: 600; margin: 4px 0 12px; }
  .griglia { display: grid; gap: 16px; margin-bottom: 20px; grid-template-columns: repeat(auto-fit, minmax(420px, 1fr)); }
  .riquadro { background: #fff; border: 1px solid #dde1e7; border-radius: 10px; padding: 16px; min-width: 0; }
  .testa { display: flex; justify-content: space-between; align-items: center; gap: 12px; margin-bottom: 12px; }
  .testa h3 { font-size: 16px; font-weight: 600; margin: 0; }
  .testa strong { font-size: 28px; line-height: 1; }
  .grafico { position: relative; height: 300px; }
  @media (max-width: 991px) {
    .griglia { grid-template-columns: minmax(0, 1fr); }
  }
</style>
</jsp:attribute>

<jsp:attribute name="extra_js_footer">
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.js"></script>
<script type="text/javascript">
window.addEventListener('pageshow', function (event) {
  if (event.persisted) window.location.reload();
});

$(document).ready(function () {
  var accento = getComputedStyle(document.querySelector('.content-wrapper'))
    .getPropertyValue('--accento').trim();

  // Scrive il valore accanto a ogni barra.
  var valoriSulleBarre = {
    id: 'valoriSulleBarre',
    afterDatasetsDraw: function (chart) {
      var ctx = chart.ctx;
      var orizzontale = chart.options.indexAxis === 'y';
      ctx.save();
      ctx.fillStyle = '#374151';
      ctx.textAlign = orizzontale ? 'left' : 'center';
      ctx.textBaseline = orizzontale ? 'middle' : 'bottom';
      chart.getDatasetMeta(0).data.forEach(function (barra, i) {
        ctx.fillText(chart.data.datasets[0].data[i],
          barra.x + (orizzontale ? 6 : 0), barra.y - (orizzontale ? 0 : 4));
      });
      ctx.restore();
    }
  };

  function coppie(etichette, valori) {
    return etichette.map(function (e, i) { return { nome: String(e), valore: Number(valori[i]) }; });
  }
  function perValore(a, b) { return b.valore - a.valore; }

  // "< 25" va per prima, poi in base al primo numero; senza numeri in fondo.
  function chiaveEta(nome) {
    if (nome.indexOf('<') === 0) return -1;
    var m = nome.match(/\d+/);
    return m ? parseInt(m[0], 10) : Number.MAX_VALUE;
  }

  function disegna(idCanvas, idTotale, dati, etichetta, orizzontale) {
    var canvas = document.getElementById(idCanvas);
    if (!canvas) return; // riquadro non previsto per il ruolo

    var totale = dati.reduce(function (s, d) { return s + d.valore; }, 0);
    $('#' + idTotale).text(totale);
    if (!totale) {
      $(canvas).parent().prop('hidden', true).next('p').prop('hidden', false);
      return;
    }
    if (orizzontale) {
      $(canvas).parent().height(Math.max(300, dati.length * 30));
    }

    var assi = {};
    assi[orizzontale ? 'x' : 'y'] = { beginAtZero: true, grace: '10%', ticks: { precision: 0 } };
    assi[orizzontale ? 'y' : 'x'] = {
      grid: { display: false },
      ticks: {
        autoSkip: false,
        callback: function (v) {
          var testo = this.getLabelForValue(v);
          return testo.length > 32 ? testo.substring(0, 31) + '...' : testo;
        }
      }
    };

    new Chart(canvas, {
      type: 'bar',
      data: {
        labels: dati.map(function (d) { return d.nome; }),
        datasets: [{
          label: etichetta,
          data: dati.map(function (d) { return d.valore; }),
          backgroundColor: accento,
          borderRadius: 4,
          maxBarThickness: orizzontale ? 48 : 100,
                  categoryPercentage: orizzontale ? 0.8 : 0.9,
                  barPercentage: orizzontale ? 0.9 : 0.95
        }]
      },
      options: {
        maintainAspectRatio: false,
        indexAxis: orizzontale ? 'y' : 'x',
        scales: assi,
        plugins: {
            legend: { display: false },
            tooltip: {
              callbacks: {
                label: function (context) {
                  var percentuale = (context.raw / totale * 100)
                    .toLocaleString('it-IT', { maximumFractionDigits: 1 });
                  return etichetta + ': ' + context.raw + ' (' + percentuale + '%)';
                }
              }
            }
          }
      },
      plugins: [valoriSulleBarre]
    });
  }

  disegna('graficoCategoria', 'totaleCorsi',
    coppie(${empty CatJson ? '[]' : CatJson}, ${empty CountCorsoJson ? '[]' : CountCorsoJson}).sort(perValore),
    'Corsi', true);

  disegna('graficoPartCat', 'totalePartCat',
    coppie(${empty PartecipantiCatJson ? '[]' : PartecipantiCatJson}, ${empty CountPartecipantiCatJson ? '[]' : CountPartecipantiCatJson}).sort(perValore),
    'Iscrizioni', true);

  disegna('graficoSede', 'totalePartecipanti',
    coppie(${empty sedeLabelsJson ? '[]' : sedeLabelsJson}, ${empty sedeValuesJson ? '[]' : sedeValuesJson}).sort(perValore),
    'Partecipanti', true);

  disegna('graficoEta', 'totalePartEta',
    coppie(${empty PartecipantiEtaJson ? '[]' : PartecipantiEtaJson}, ${empty CountPartecipantiEtaJson ? '[]' : CountPartecipantiEtaJson})
      .sort(function (a, b) { return chiaveEta(a.nome) - chiaveEta(b.nome); }),
    'Dipendenti', false);
});
</script>
</jsp:attribute>
</t:layout>
