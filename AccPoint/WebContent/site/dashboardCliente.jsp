<%@ page language="java" %>
<%@taglib prefix="t" tagdir="/WEB-INF/tags"%>

<t:layout title="Dashboard" bodyClass="skin-red-light sidebar-mini wysihtml5-supported">

<jsp:attribute name="body_area">
<div class="wrapper">
  <t:main-header />
  <t:main-sidebar />

  <div id="corpoframe" class="content-wrapper">
    <section class="content-header">
      <h1>Dashboard</h1>
      <ol class="breadcrumb">
        <li><a href="/"><i class="fa fa-dashboard" aria-hidden="true"></i> Home</a></li>
      </ol>
    </section>

    <section class="content">
      <h2 class="titolo-sezione">Strumenti</h2>
      <div id="grafici" class="griglia-trend">
        <div class="riquadro grafico1">
          <div class="intestazione-riquadro">
            <h2 id="titoloGrafico1">Numero strumenti in servizio/fuori servizio</h2>
            <div class="azioni-riquadro">
              <button type="button" class="btn btn-box-tool comprimi-grafico"
                      aria-controls="contenitoreGrafico1" aria-expanded="true" aria-label="Comprimi grafico">
                <i class="fa fa-minus" aria-hidden="true"></i>
              </button>
              <button type="button" class="btn btn-box-tool rimuovi-grafico" aria-label="Rimuovi grafico">
                <i class="fa fa-times" aria-hidden="true"></i>
              </button>
            </div>
          </div>
          <div id="contenitoreGrafico1" class="grafico">
            <canvas id="grafico1" role="img" aria-labelledby="titoloGrafico1"></canvas>
          </div>
        </div>
        <div class="riquadro grafico2">
          <div class="intestazione-riquadro">
            <h2 id="titoloGrafico2">Numero strumenti per tipologia</h2>
            <div class="azioni-riquadro">
              <button type="button" class="btn btn-box-tool comprimi-grafico"
                      aria-controls="contenitoreGrafico2" aria-expanded="true" aria-label="Comprimi grafico">
                <i class="fa fa-minus" aria-hidden="true"></i>
              </button>
              <button type="button" class="btn btn-box-tool rimuovi-grafico" aria-label="Rimuovi grafico">
                <i class="fa fa-times" aria-hidden="true"></i>
              </button>
            </div>
          </div>
          <div id="contenitoreGrafico2" class="grafico">
            <canvas id="grafico2" role="img" aria-labelledby="titoloGrafico2"></canvas>
          </div>
        </div>
        <div class="riquadro grafico4">
          <div class="intestazione-riquadro">
            <h2 id="titoloGrafico4">Numero strumenti per frequenza taratura</h2>
            <div class="azioni-riquadro">
              <button type="button" class="btn btn-box-tool comprimi-grafico"
                      aria-controls="contenitoreGrafico4" aria-expanded="true" aria-label="Comprimi grafico">
                <i class="fa fa-minus" aria-hidden="true"></i>
              </button>
              <button type="button" class="btn btn-box-tool rimuovi-grafico" aria-label="Rimuovi grafico">
                <i class="fa fa-times" aria-hidden="true"></i>
              </button>
            </div>
          </div>
          <div id="contenitoreGrafico4" class="grafico">
            <canvas id="grafico4" role="img" aria-labelledby="titoloGrafico4"></canvas>
          </div>
        </div>
        <div class="riquadro grafico5">
          <div class="intestazione-riquadro">
            <h2 id="titoloGrafico5">Numero strumenti per reparto</h2>
            <div class="azioni-riquadro">
              <button type="button" class="btn btn-box-tool comprimi-grafico"
                      aria-controls="contenitoreGrafico5" aria-expanded="true" aria-label="Comprimi grafico">
                <i class="fa fa-minus" aria-hidden="true"></i>
              </button>
              <button type="button" class="btn btn-box-tool rimuovi-grafico" aria-label="Rimuovi grafico">
                <i class="fa fa-times" aria-hidden="true"></i>
              </button>
            </div>
          </div>
          <div id="contenitoreGrafico5" class="grafico">
            <canvas id="grafico5" role="img" aria-labelledby="titoloGrafico5"></canvas>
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
<style>
  #grafici.griglia-trend {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    align-items: start;
    gap: 16px;
    margin-bottom: 16px;
  }
  #grafici .riquadro {
    background: #fff;
    border: 1px solid #dde1e7;
    border-radius: 10px;
    padding: 16px;
    min-width: 0;
  }
  #grafici .intestazione-riquadro {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 8px;
  }
  #grafici .riquadro h2 { font-size: 17px; font-weight: 600; margin: 0 0 12px; }
  #grafici .azioni-riquadro { display: flex; }
  #grafici .grafico { position: relative; height: 320px; }
  #corpoframe .titolo-sezione { font-size: 18px !important; font-weight: 600; margin: 4px 0 12px !important; }
  @media (max-width: 991px) {
    #grafici.griglia-trend { grid-template-columns: minmax(0, 1fr); }
  }
</style>
</jsp:attribute>

<jsp:attribute name="extra_js_footer">
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.js"></script>
<script type="text/javascript">
$(document).ready(function () {
  var statoStrumentiJson = ${empty statoStrumentiJson ? '{}' : statoStrumentiJson};
  var tipoStrumentiJson = ${empty tipoStrumentiJson ? '{}' : tipoStrumentiJson};
  var freqStrumentiJson = ${empty freqStrumentiJson ? '{}' : freqStrumentiJson};
  var repartoStrumentiJson = ${empty repartoStrumentiJson ? '{}' : repartoStrumentiJson};

  var tinte = ['#10a37f', '#e8a317', '#3b82f6', '#0ea5b7', '#e0526e', '#94a3b8'];

  function disegnaGrafico(id, dati, titolo, impostazioni) {
    var canvas = document.getElementById(id);
    var contenitore = $(canvas).parent();
    var riquadro = contenitore.closest('.riquadro');
    var etichette = Object.keys(dati || {});

    if (!etichette.length) {
      riquadro.hide();
      return;
    }

    var valori = etichette.map(function (etichetta) { return Number(dati[etichetta]); });
    var totale = valori.reduce(function (somma, valore) { return somma + valore; }, 0);
    var ciambella = Boolean(impostazioni.sempreCiambella) || etichette.length < 5;
    var orizzontale = !ciambella && impostazioni.barreOrizzontali;

    if (orizzontale) {
      contenitore.height(Math.max(320, etichette.length * 28));
    }

    var grafico = new Chart(canvas, {
      type: ciambella ? 'doughnut' : 'bar',
      data: {
        labels: etichette,
        datasets: [{
          label: titolo,
          data: valori,
          backgroundColor: ciambella ? tinte : '#3b6ea8',
          borderColor: ciambella ? '#fff' : '#3b6ea8',
          borderRadius: 4
        }]
      },
      options: {
        maintainAspectRatio: false,
        indexAxis: orizzontale ? 'y' : 'x',
        scales: ciambella ? {} : (orizzontale
          ? { x: { beginAtZero: true }, y: { ticks: { autoSkip: false } } }
          : { x: { ticks: { autoSkip: false } }, y: { beginAtZero: true } }),
        plugins: {
          legend: { display: ciambella, position: 'bottom' },
          tooltip: impostazioni.mostraPercentuale ? {
            callbacks: {
              label: function (elemento) {
                var valore = valori[elemento.dataIndex];
                var percentuale = totale ? valore / totale * 100 : 0;
                return elemento.label + ': ' + valore + ' (' + percentuale.toFixed(2) + '%)';
              }
            }
          } : {}
        }
      }
    });

    riquadro.find('.comprimi-grafico').on('click', function () {
      var pulsante = $(this);
      var espandi = pulsante.attr('aria-expanded') === 'false';
      contenitore.toggle(espandi);
      pulsante.attr({
        'aria-expanded': espandi ? 'true' : 'false',
        'aria-label': espandi ? 'Comprimi grafico' : 'Espandi grafico'
      });
      pulsante.find('i').toggleClass('fa-minus', espandi).toggleClass('fa-plus', !espandi);
      if (espandi) {
        grafico.resize();
      }
    });

    riquadro.find('.rimuovi-grafico').on('click', function () {
      grafico.destroy();
      riquadro.remove();
    });
  }

  disegnaGrafico('grafico1', statoStrumentiJson, 'Strumenti per stato', { mostraPercentuale: true });
  disegnaGrafico('grafico2', tipoStrumentiJson, 'Strumenti per tipologia', {});
  disegnaGrafico('grafico4', freqStrumentiJson, 'Strumenti per frequenza taratura', {
    sempreCiambella: true,
    mostraPercentuale: true
  });
  disegnaGrafico('grafico5', repartoStrumentiJson, 'Strumenti per reparto', { barreOrizzontali: true });
});
</script>
</jsp:attribute>
</t:layout>
