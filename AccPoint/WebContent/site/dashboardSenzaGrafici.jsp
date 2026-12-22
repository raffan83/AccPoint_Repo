<%@ page language="java" pageEncoding="UTF-8" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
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


<t:layout title="Calver - Dashboard" bodyClass="skin-${calver_color }-light sidebar-mini wysihtml5-supported">
<jsp:attribute name="body_area">
<div class="wrapper">
  <t:main-header />
  <t:main-sidebar />
  <div id="corpoframe" class="content-wrapper accpoint-dash-page">
    <section class="content-header dash-testata">
      <h1>Dashboard</h1>
      <div class="dash-azioni">
        <input type="search" id="dashCerca" class="form-control" autocomplete="off" placeholder="Cerca una funzione&hellip;" aria-label="Cerca una funzione">
        <a class="btn-tech" href="${pageContext.request.contextPath}/"><i class="fa fa-home" aria-hidden="true"></i> Home</a>
      </div>
    </section>

    <section class="content" id="dash">
      <c:forEach items="${sidebarBlocchi}" var="b">
        <div class="dash-modulo">
          <c:if test="${not empty b.titolo}"><h2>${b.titolo}</h2></c:if>
          <div class="dash-griglia">
            <c:forEach items="${b.gruppi}" var="g">
              <div class="dash-pannello">
                <h3>${g.titoloGruppo}</h3>
                <ul class="dash-voci">
                  <c:forEach items="${g.voci}" var="v">${v}</c:forEach>
                </ul>
              </div>
            </c:forEach>
          </div>
        </div>
      </c:forEach>
      <p id="dashVuota" role="status" hidden>Nessuna funzione trovata.</p>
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

  #corpoframe .dash-azioni input { width: 280px; max-width: 100%; border: 1px solid var(--linea); border-radius: 9px; background: var(--velo); color: var(--testo); }
  #corpoframe .dash-azioni input::placeholder { color: var(--tenue); }
  #corpoframe .dash-modulo { margin-bottom: 26px; }
  #corpoframe .dash-griglia { display: grid; gap: 16px; grid-template-columns: repeat(auto-fill, minmax(min(280px, 100%), 1fr)); }
  #corpoframe .dash-pannello { border-top: 3px solid var(--a1); padding: 10px; }
  #corpoframe .dash-pannello h3 { font-size: 14px; font-weight: 600; color: var(--tenue); margin: 6px 8px 8px; }
  #corpoframe .dash-pannello:only-child h3 { display: none; }
  #corpoframe .dash-voci { list-style: none; margin: 0; padding: 0; }
  #corpoframe .dash-voci li a { display: flex; align-items: center; gap: 12px; padding: 8px; border-radius: 9px; color: var(--testo); font-weight: 500; text-decoration: none; }
  #corpoframe .dash-voci li a i { display: flex; align-items: center; justify-content: center; flex: 0 0 38px; height: 38px; border-radius: 9px; font-size: 17px; color: var(--a1); background: var(--velo); }
  #corpoframe .dash-voci li a::after { content: "\203A"; margin-left: auto; font-size: 20px; color: var(--tenue); }
  #corpoframe .dash-voci li a:hover, #corpoframe .dash-voci li a:focus { color: var(--a1); background: var(--velo2); text-decoration: none; }
  #corpoframe #dashVuota { padding: 16px; border: 1px solid var(--linea); border-radius: 10px; color: var(--tenue); background: var(--pannello); }

</style>
</jsp:attribute>
<jsp:attribute name="extra_js_footer">

<script type="text/javascript">
(function () {
  'use strict';

  var radice = document.getElementById('dash');
  var cerca = document.getElementById('dashCerca');
  var vuota = document.getElementById('dashVuota');
  function tutti(selettore, base) { return Array.prototype.slice.call((base || radice).querySelectorAll(selettore)); }
  var regole = [
    { nome: 'Questionari', test: /questionari/i },
    { nome: 'Impostazioni', test: /configurazione/i },
    { nome: 'Anagrafiche', test: /docenti|referenti|partecipanti|categorie/i },
    { nome: 'Corsi e pianificazione', test: /cors[oi]|pianificazion|scadenzario/i }
  ];
  var ordine = ['Corsi e pianificazione', 'Anagrafiche', 'Questionari', 'Impostazioni', 'Altro'];
  tutti('.dash-pannello').forEach(function (pannello) {
    var voci = tutti('.dash-voci > li', pannello);
    if (voci.length <= 6) return;
    var categorie = {};
    voci.forEach(function (li) {
      var regola = regole.filter(function (r) { return r.test.test(li.textContent); }).shift();
      var nome = regola ? regola.nome : 'Altro';
      (categorie[nome] = categorie[nome] || []).push(li);
    });
    ordine.forEach(function (nome) {
      if (!categorie[nome]) return;
      var nuovo = document.createElement('div'), titolo = document.createElement('h3'), lista = document.createElement('ul');
      nuovo.className = 'dash-pannello'; lista.className = 'dash-voci'; titolo.textContent = nome;
      categorie[nome].forEach(function (li) { lista.appendChild(li); });
      nuovo.appendChild(titolo); nuovo.appendChild(lista);
      pannello.parentNode.insertBefore(nuovo, pannello);
    });
    pannello.parentNode.removeChild(pannello);
  });
  cerca.addEventListener('input', function () {
    var testo = cerca.value.trim().toLowerCase();
    tutti('.dash-voci > li').forEach(function (li) { li.hidden = li.textContent.toLowerCase().indexOf(testo) === -1; });
    tutti('.dash-pannello, .dash-modulo').forEach(function (box) { box.hidden = !box.querySelector('li:not([hidden])'); });
    vuota.hidden = !!radice.querySelector('li:not([hidden])');
  });
  cerca.addEventListener('keydown', function (e) {
    if (e.key !== 'Enter' || !cerca.value.trim()) return;
    var primo = radice.querySelector('li:not([hidden]) > a');
    if (primo) primo.click();
  });

})();
</script>
</jsp:attribute>
</t:layout>
