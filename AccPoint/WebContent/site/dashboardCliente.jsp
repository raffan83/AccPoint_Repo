<%@ page language="java" pageEncoding="UTF-8" %>
<%@taglib prefix="t" tagdir="/WEB-INF/tags"%>


<t:layout title="Calver - Dashboard" bodyClass="skin-red-light sidebar-mini wysihtml5-supported">
<jsp:attribute name="body_area">
<div class="wrapper">
  <t:main-header />
  <t:main-sidebar />
  <div id="corpoframe" class="content-wrapper accpoint-dash-page">
    <section class="content-header dash-testata">
      <h1>Dashboard</h1>
      <div class="dash-azioni">
        <a class="btn-tech" href="${pageContext.request.contextPath}/"><i class="fa fa-home" aria-hidden="true"></i> Home</a>
      </div>
    </section>
    <section class="content">
      <h2 class="titolo-sezione">Strumenti</h2>
      <div id="grafici" class="griglia-trend">
        <div class="riquadro grafico1">
          <div class="intestazione-riquadro">
            <h2 id="titoloGrafico1">Numero strumenti in servizio/fuori servizio</h2>
            <div class="azioni-riquadro">
              <button type="button" class="btn-tech comprimi-grafico" aria-controls="contenitoreGrafico1" aria-expanded="true" aria-label="Comprimi grafico" title="Comprimi grafico"><i class="fa fa-minus" aria-hidden="true"></i></button>
              <button type="button" class="btn-tech rimuovi-grafico" aria-label="Rimuovi grafico" title="Rimuovi grafico"><i class="fa fa-times" aria-hidden="true"></i></button>
            </div>
          </div>
          <div class="trend-azioni"></div>
          <div id="contenitoreGrafico1" class="grafico">
            <canvas id="grafico1" role="img" aria-labelledby="titoloGrafico1"></canvas>
          </div>
        </div>
        <div class="riquadro grafico2">
          <div class="intestazione-riquadro">
            <h2 id="titoloGrafico2">Numero strumenti per tipologia</h2>
            <div class="azioni-riquadro">
              <button type="button" class="btn-tech comprimi-grafico" aria-controls="contenitoreGrafico2" aria-expanded="true" aria-label="Comprimi grafico" title="Comprimi grafico"><i class="fa fa-minus" aria-hidden="true"></i></button>
              <button type="button" class="btn-tech rimuovi-grafico" aria-label="Rimuovi grafico" title="Rimuovi grafico"><i class="fa fa-times" aria-hidden="true"></i></button>
            </div>
          </div>
          <div class="trend-azioni"></div>
          <div id="contenitoreGrafico2" class="grafico">
            <canvas id="grafico2" role="img" aria-labelledby="titoloGrafico2"></canvas>
          </div>
        </div>
        <div class="riquadro grafico4">
          <div class="intestazione-riquadro">
            <h2 id="titoloGrafico4">Numero strumenti per frequenza taratura</h2>
            <div class="azioni-riquadro">
              <button type="button" class="btn-tech comprimi-grafico" aria-controls="contenitoreGrafico4" aria-expanded="true" aria-label="Comprimi grafico" title="Comprimi grafico"><i class="fa fa-minus" aria-hidden="true"></i></button>
              <button type="button" class="btn-tech rimuovi-grafico" aria-label="Rimuovi grafico" title="Rimuovi grafico"><i class="fa fa-times" aria-hidden="true"></i></button>
            </div>
          </div>
          <div class="trend-azioni"></div>
          <div id="contenitoreGrafico4" class="grafico">
            <canvas id="grafico4" role="img" aria-labelledby="titoloGrafico4"></canvas>
          </div>
        </div>
        <div class="riquadro grafico5">
          <div class="intestazione-riquadro">
            <h2 id="titoloGrafico5">Numero strumenti per reparto</h2>
            <div class="azioni-riquadro">
              <button type="button" class="btn-tech comprimi-grafico" aria-controls="contenitoreGrafico5" aria-expanded="true" aria-label="Comprimi grafico" title="Comprimi grafico"><i class="fa fa-minus" aria-hidden="true"></i></button>
              <button type="button" class="btn-tech rimuovi-grafico" aria-label="Rimuovi grafico" title="Rimuovi grafico"><i class="fa fa-times" aria-hidden="true"></i></button>
            </div>
          </div>
          <div class="trend-azioni"></div>
          <div id="contenitoreGrafico5" class="grafico">
            <canvas id="grafico5" role="img" aria-labelledby="titoloGrafico5"></canvas>
          </div>
        </div>
      </div>
      <p id="strumentiVuoti" class="text-muted" role="status" hidden>Nessun grafico da visualizzare.</p>
    </section>

  </div>
  <t:dash-footer />
  <t:control-sidebar />
</div>
</jsp:attribute>
<jsp:attribute name="extra_css">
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

  #corpoframe.accpoint-dash-page {
    position: relative; color: var(--testo);
    font-family: 'Chakra Petch', system-ui, -apple-system, 'Segoe UI', sans-serif;
    background-color: var(--fondo);
  }
  #corpoframe .dash-testata { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 16px; padding: 20px 15px 3px; }
  #corpoframe .dash-testata::before, #corpoframe .dash-testata::after { display: none; }
  #corpoframe .dash-testata h1 { margin: 0; font-size: 32px; font-weight: 700; color: var(--testo); }
  #corpoframe .dash-azioni { display: flex; flex-wrap: wrap; align-items: center; gap: 10px; }
  #corpoframe .btn-tech { display: inline-flex; align-items: center; justify-content: center; gap: 8px; padding: 8px 13px; border: 1px solid var(--linea); color: var(--testo); background: var(--velo); border-radius: 9px; font: inherit; text-decoration: none; }
  #corpoframe .btn-tech:hover, #corpoframe .btn-tech:focus { background: var(--velo2); color: var(--a1); border-color: var(--a1); text-decoration: none; }
  #corpoframe :focus-visible { outline: 2px solid var(--a1); outline-offset: 2px; }
  #corpoframe .titolo-sezione, #corpoframe .dash-modulo > h2 { font-size: 20px !important; color: var(--testo); font-weight: 600; margin: 6px 0 15px !important; }
  #corpoframe .dash-pannello, #corpoframe .riquadro { background: var(--pannello); border: 1px solid var(--linea); border-radius: 16px; box-shadow: 0 18px 50px -28px var(--ombra); min-width: 0; transition: border-color .2s ease; }
  #corpoframe .dash-pannello:hover, #corpoframe .riquadro:hover { border-color: color-mix(in srgb, var(--a1) 45%, var(--linea)); }
  #corpoframe [hidden] { display: none !important; }
  #corpoframe .text-muted { color: var(--tenue); }
  @media(max-width: 767px) {
    #corpoframe .dash-testata h1 { font-size: 26px; }
    #corpoframe .dash-azioni { width: 100%; }
  }

  #grafici.griglia-trend { display: grid; grid-template-columns: repeat(2,minmax(0,1fr)); align-items: start; gap: 16px; margin-bottom: 16px; }
  #grafici .riquadro { padding: 18px; }
  #grafici .intestazione-riquadro { display: flex; justify-content: space-between; align-items: flex-start; gap: 12px; margin-bottom: 15px; }
  #grafici .riquadro h2 { font-size: 17px; font-weight: 600; margin: 0; color: var(--testo); }
  #grafici .azioni-riquadro { display: flex; gap: 6px; flex-shrink: 0; }
  #grafici .azioni-riquadro .btn-tech { padding: 5px 8px; }
  #grafici .grafico { position: relative; height: 320px; }
  @media(max-width:991px) { #grafici.griglia-trend { grid-template-columns: minmax(0,1fr); } }

  /* Stessi controlli dei trend della dashboard principale. */
  #corpoframe .trend-azioni { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; margin: 0 0 16px; }
  #corpoframe .seg { display: inline-flex; flex-wrap: wrap; padding: 3px; gap: 2px; background: var(--velo); border: 1px solid var(--linea); border-radius: 11px; }
  #corpoframe .seg button { color: var(--tenue); background: transparent; border: 0; border-radius: 8px; padding: 4.5px 11.2px; font-size: 13.6px; cursor: pointer; transition: background .2s, color .2s; }
  #corpoframe .seg button:hover { color: var(--testo); }
  #corpoframe .seg button[aria-pressed="true"] { color: var(--su-a); background: linear-gradient(135deg, var(--a1), var(--a2)); font-weight: 600; }
  #corpoframe .trend-azioni .btn-tech { min-height: 38px; padding: 5.6px 13.6px; }
  #corpoframe .riquadro.esteso { grid-column: 1 / -1; }
  #corpoframe .riquadro.esteso .grafico { height: 420px; }
  #corpoframe .riquadro .grafico canvas { max-width: 100%; }
  @media(max-width: 767px) { #corpoframe .riquadro.esteso .grafico { height: 340px; } }

</style>
</jsp:attribute>
<jsp:attribute name="extra_js_footer">
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.1/chart.umd.js"></script>

<script type="text/javascript">
(function () {
  'use strict';

  var areaDashboard = document.getElementById('corpoframe');

  /* Ogni riquadro ha uno stato indipendente: vista, espansione, compressione. */
  var statiGrafici = [];
  var viste = [
    { id: 'line', nome: 'Linea' },
    { id: 'bar', nome: 'Barre' },
    { id: 'hbar', nome: 'Orizz.' },
    { id: 'doughnut', nome: 'Torta' }
  ];
  var riduci = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var nf = new Intl.NumberFormat('it-IT', { maximumFractionDigits: 1 });

  function paletteGrafici() {
    var css = getComputedStyle(areaDashboard);
    function v(nome) { return css.getPropertyValue(nome).trim(); }
    return {
      fondo: v('--fondo'), testo: v('--testo'), tenue: v('--tenue'), linea: v('--linea'),
      tooltip: v('--tooltip'), accento: v('--a1'), colori: [1,2,3,4,5,6].map(function (i) { return v('--c' + i); })
    };
  }
  function hexA(colore, alpha) {
    var h = colore.replace('#', '');
    if (h.length === 3) h = h.split('').map(function (c) { return c+c; }).join('');
    if (!/^[\da-f]{6}$/i.test(h)) return colore;
    var n = parseInt(h, 16);
    return 'rgba(' + ((n >> 16) & 255) + ',' + ((n >> 8) & 255) + ',' + (n & 255) + ',' + alpha + ')';
  }
  function sfumatura(ctx, da, a, orizzontale) {
    var area = ctx.chart.chartArea;
    if (!area) return a;
    var g = orizzontale
      ? ctx.chart.ctx.createLinearGradient(area.left, 0, area.right, 0)
      : ctx.chart.ctx.createLinearGradient(0, area.bottom, 0, area.top);
    g.addColorStop(0, da); g.addColorStop(1, a);
    return g;
  }
  function percentuale(x, totale) {
    return (totale ? x / totale * 100 : 0).toLocaleString('it-IT', { maximumFractionDigits: 1 }) + '%';
  }
  function impostaDefaults(p) {
    Chart.defaults.font.family = "'Chakra Petch', system-ui, sans-serif";
    Chart.defaults.color = p.tenue;
    Chart.defaults.borderColor = p.linea;
    Chart.defaults.animation.duration = riduci ? 0 : 650;
    Chart.defaults.plugins.legend.labels.usePointStyle = true;
    Chart.defaults.plugins.legend.labels.boxWidth = 8;
  }
  function aggiornaAltezza(s) {
    var base = s.esteso ? (window.innerWidth < 768 ? 340 : 420) : s.altezzaBase;
    s.contenitore.style.height = (s.vista === 'hbar' ? Math.max(base, s.valori.length * 30 + 24) : base) + 'px';
  }
  function distruggi(s) {
    if (s.grafico) { s.grafico.destroy(); s.grafico = null; }
  }

  /* Ricrea il grafico leggendo i valori CSS della skin dopo ogni cambio di vista.
     Nessuna mutazione di oggetti options/proxy Chart.js gia' inizializzati. */
  function costruisciGrafico(s, p) {
    distruggi(s);
    if (s.rimosso || s.compresso) return;
    aggiornaAltezza(s);
    var v = s.vista, ciambella = v === 'doughnut', orizzontale = v === 'hbar';
    var accento = p.accento;
    var dataset = { label: s.descrizione, data: s.valori.slice() };
    if (ciambella) {
      // Colori distinti per le categorie, usando la palette originale AdminLTE.
      dataset.backgroundColor = s.valori.map(function (_, i) { return p.colori[i % p.colori.length]; });
      dataset.borderColor = p.fondo; dataset.borderWidth = 2; dataset.hoverOffset = 8;
    } else if (v === 'line') {
      dataset.borderColor = accento; dataset.borderWidth = 2.5;
      dataset.tension = .35; dataset.fill = true;
      dataset.pointRadius = s.valori.length > 40 ? 0 : 3;
      dataset.pointHoverRadius = 6; dataset.pointBackgroundColor = accento;
      dataset.backgroundColor = function (ctx) {
        return sfumatura(ctx, hexA(accento, 0), hexA(accento, .38), false);
      };
    } else {
      dataset.backgroundColor = accento;
      dataset.borderRadius = 6; dataset.borderSkipped = false;
      dataset.maxBarThickness = orizzontale ? 48 : 100;
      dataset.categoryPercentage = .8; dataset.barPercentage = .9;
    }
    function asseValori() {
      return { beginAtZero: true, grace: '10%', ticks: { precision: 0, color: p.tenue }, grid: { color: p.linea }, border: { color: p.linea } };
    }
    function asseCategorie() {
      return { ticks: { autoSkip: !orizzontale, color: p.tenue, callback: function (v) {
        var label = String(this.getLabelForValue(v));
        return label.length > 32 ? label.substring(0,31) + '…' : label;
      }}, grid: { display: false }, border: { color: p.linea } };
    }
    var assi = ciambella ? {} : (orizzontale ? { x: asseValori(), y: asseCategorie() } : { x: asseCategorie(), y: asseValori() });
    var plugins = [];
    if (s.mostraValori && (v === 'hbar' || v === 'bar')) {
      plugins.push({
        id: 'valoriSulleBarre',
        afterDatasetsDraw: function (chart) {
          var ctx = chart.ctx;
          ctx.save(); ctx.fillStyle = p.testo;
          ctx.textAlign = orizzontale ? 'left' : 'center';
          ctx.textBaseline = orizzontale ? 'middle' : 'bottom';
          chart.getDatasetMeta(0).data.forEach(function (barra, i) {
            var value = nf.format(s.valori[i]);
            var x = barra.x + (orizzontale ? 6 : 0);
            var y = barra.y - (orizzontale ? 0 : 4);
            if (orizzontale && x + ctx.measureText(value).width > chart.width - 3) {
              ctx.textAlign = 'right'; x = barra.x - 6;
            } else ctx.textAlign = orizzontale ? 'left' : 'center';
            ctx.fillText(value, x, y);
          });
          ctx.restore();
        }
      });
    }
    s.grafico = new Chart(s.canvas, {
      type: v === 'line' ? 'line' : (ciambella ? 'doughnut' : 'bar'),
      data: { labels: s.etichette.slice(), datasets: [dataset] },
      options: {
        maintainAspectRatio: false,
        indexAxis: orizzontale ? 'y' : 'x',
        cutout: ciambella ? '62%' : undefined,
        interaction: v === 'line' ? { mode: 'index', intersect: false } : undefined,
        scales: assi,
        plugins: {
          legend: { display: ciambella, position: 'bottom', labels: { color: p.testo, usePointStyle: true, boxWidth: 8 } },
          tooltip: {
            backgroundColor: p.tooltip, borderColor: p.linea, borderWidth: 1,
            titleColor: p.testo, bodyColor: p.testo, footerColor: p.tenue,
            padding: 10, cornerRadius: 10, boxPadding: 4, usePointStyle: true,
            callbacks: { label: function (c) {
              var x = Number(c.raw);
              return (ciambella ? c.label : s.descrizione) + ': ' + nf.format(x) +
                ((v !== 'line' || s.mostraPercentuale) ? ' (' + percentuale(x, s.totale) + ')' : '');
            }}
          }
        }
      },
      plugins: plugins
    });
  }
  function ridisegnaTutti() {
    if (typeof Chart === 'undefined') return;
    var p = paletteGrafici();
    impostaDefaults(p);
    statiGrafici.forEach(function (s) { costruisciGrafico(s, p); });
  }
  function aggiornaControlli(s) {
    s.seg.querySelectorAll('button').forEach(function (b) { b.setAttribute('aria-pressed', String(b.dataset.vista === s.vista)); });
    s.espandi.textContent = s.esteso ? 'Riduci' : 'Espandi';
    s.espandi.setAttribute('aria-pressed', String(s.esteso));
  }
  function apriGrafico(s) {
    s.compresso = false;
    s.contenitore.hidden = false;
    if (s.comprimi) {
      s.comprimi.setAttribute('aria-expanded', 'true');
      s.comprimi.setAttribute('aria-label', 'Comprimi grafico');
      s.comprimi.title = 'Comprimi grafico';
      s.comprimi.querySelector('i').className = 'fa fa-minus';
    }
  }
  function registraGrafico(cfg) {
    var canvas = document.getElementById(cfg.id);
    if (!canvas) return; // es. sede visibile solo per F3
    var contenitore = canvas.parentElement;
    var box = contenitore.closest('.riquadro');
    var totale = cfg.valori.reduce(function (a,b) { return a+b; }, 0);
    if (cfg.idTotale) document.getElementById(cfg.idTotale).textContent = nf.format(totale);
    if (!cfg.valori.length || (cfg.idTotale && !totale)) {
      if (cfg.idTotale) {
        contenitore.hidden = true;
        var msg = box.querySelector('.text-muted');
        if (msg) msg.hidden = false;
      } else box.hidden = true;
      return;
    }
    var s = {
      canvas: canvas, contenitore: contenitore, box: box,
      etichette: cfg.etichette, valori: cfg.valori, totale: totale, descrizione: cfg.descrizione,
      indice: cfg.indice, vista: cfg.vista, altezzaBase: cfg.altezzaBase,
      mostraValori: cfg.mostraValori, mostraPercentuale: cfg.mostraPercentuale,
      grafico: null, esteso: false, compresso: false, rimosso: false
    };
    var azioni = box.querySelector('.trend-azioni');
    var seg = document.createElement('div');
    seg.className = 'seg'; seg.setAttribute('role','group'); seg.setAttribute('aria-label','Tipo di grafico');
    s.seg = seg;
    viste.forEach(function (vista) {
      var b = document.createElement('button');
      b.type = 'button'; b.textContent = vista.nome; b.dataset.vista = vista.id;
      b.addEventListener('click', function () {
        s.vista = vista.id;
        apriGrafico(s);
        aggiornaControlli(s);
        costruisciGrafico(s, paletteGrafici());
      });
      seg.appendChild(b);
    });
    azioni.appendChild(seg);
    var espandi = document.createElement('button');
    espandi.type = 'button'; espandi.className = 'btn-tech'; s.espandi = espandi;
    espandi.addEventListener('click', function () {
      s.esteso = !s.esteso;
      box.classList.toggle('esteso', s.esteso);
      var eraCompresso = s.compresso;
      apriGrafico(s);
      aggiornaControlli(s);
      aggiornaAltezza(s);
      if (eraCompresso || !s.grafico) costruisciGrafico(s, paletteGrafici());
      requestAnimationFrame(function () { if (s.grafico) s.grafico.resize(); });
    });
    azioni.appendChild(espandi);
    s.comprimi = box.querySelector('.comprimi-grafico');
    if (s.comprimi) s.comprimi.addEventListener('click', function () {
      if (s.compresso) {
        apriGrafico(s); costruisciGrafico(s, paletteGrafici());
      } else {
        s.compresso = true; distruggi(s); contenitore.hidden = true;
        s.comprimi.setAttribute('aria-expanded','false');
        s.comprimi.setAttribute('aria-label','Espandi grafico');
        s.comprimi.title = 'Espandi grafico';
        s.comprimi.querySelector('i').className = 'fa fa-plus';
      }
    });
    var rimuovi = box.querySelector('.rimuovi-grafico');
    if (rimuovi) rimuovi.addEventListener('click', function () {
      s.rimosso = true; distruggi(s);
      statiGrafici = statiGrafici.filter(function (g) { return g !== s; });
      box.remove(); controllaVuoto();
    });
    aggiornaControlli(s);
    statiGrafici.push(s);
  }
  function controllaVuoto() {
    var vuoto = document.getElementById('strumentiVuoti');
    if (vuoto) vuoto.hidden = !!document.querySelector('#grafici .riquadro:not([hidden])');
  }

  $(document).ready(function () {
    if (typeof Chart === 'undefined') return;
    var statoStrumentiJson = ${empty statoStrumentiJson ? '{}' : statoStrumentiJson};
    var tipoStrumentiJson = ${empty tipoStrumentiJson ? '{}' : tipoStrumentiJson};
    var freqStrumentiJson = ${empty freqStrumentiJson ? '{}' : freqStrumentiJson};
    var repartoStrumentiJson = ${empty repartoStrumentiJson ? '{}' : repartoStrumentiJson};
    function valoreFrequenza(etichetta) {
    	  var m = String(etichetta).match(/\d+(?:[.,]\d+)?/);
    	  return m ? parseFloat(m[0].replace(',', '.')) : Infinity; // senza numero: in fondo
    	}
    	function disegnaGrafico(id, dati, titolo, impostazioni, indice) {
    	  var etichette = Object.keys(dati || {});
    	  if (impostazioni.ordinaCrescente) {
    	    etichette.sort(function (a, b) {
    	      var x = valoreFrequenza(a), y = valoreFrequenza(b);
    	      return x === y ? a.localeCompare(b, 'it') : x - y;
    	    });
    	  }
      var valori = etichette.map(function (e) { return Number(dati[e]) || 0; });
      var ciambella = Boolean(impostazioni.sempreCiambella) || etichette.length < 5;
      registraGrafico({ id: id, etichette: etichette, valori: valori, descrizione: titolo,
        indice: indice, vista: ciambella ? 'doughnut' : (impostazioni.barreOrizzontali ? 'hbar' : 'bar'),
        altezzaBase: 320, mostraPercentuale: Boolean(impostazioni.mostraPercentuale) });
    }
    disegnaGrafico('grafico1', statoStrumentiJson, 'Strumenti per stato', { mostraPercentuale: true }, 0);
    disegnaGrafico('grafico2', tipoStrumentiJson, 'Strumenti per tipologia', {}, 1);
    disegnaGrafico('grafico4', freqStrumentiJson, 'Strumenti per frequenza taratura', { sempreCiambella: true, mostraPercentuale: true, ordinaCrescente: true }, 2);
    disegnaGrafico('grafico5', repartoStrumentiJson, 'Strumenti per reparto', { barreOrizzontali: true }, 3);
    controllaVuoto();
    ridisegnaTutti();
  });

})();
</script>
</jsp:attribute>
</t:layout>
