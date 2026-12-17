<%@ page language="java" %>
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

<t:layout title="Calver" bodyClass="skin-${calver_color }-light sidebar-mini wysihtml5-supported">

<jsp:attribute name="body_area">
<div class="wrapper">
  <t:main-header />
  <t:main-sidebar />

  <div id="corpoframe" class="content-wrapper">

    <section class="content-header dash-testata">
      <h1>Dashboard</h1>
      <div class="dash-azioni">
        <input type="search" id="dashCerca" class="form-control" autocomplete="off"
               placeholder="Cerca una funzione&hellip;" aria-label="Cerca una funzione">
        <a class="btn btn-default" href="/"><i class="fa fa-home"></i> Home</a>
      </div>
    </section>

    <section class="content" id="dash">
      <c:forEach items="${sidebarBlocchi}" var="b">
        <div class="dash-modulo">
          <c:if test="${not empty b.titolo}">
            <h2>${b.titolo}</h2>
          </c:if>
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
      <p id="dashVuota" class="alert alert-info" role="status" hidden>Nessuna funzione trovata.</p>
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

  .dash-testata { display: flex; flex-wrap: wrap; justify-content: space-between; align-items: center; gap: 10px; }
  .dash-testata::before, .dash-testata::after { display: none; }
  .dash-azioni { display: flex; gap: 8px; }
  .dash-azioni input { width: 280px; max-width: 100%; }

  #dash [hidden] { display: none !important; }
  .dash-modulo { margin-bottom: 26px; }
  .dash-modulo h2 { font-size: 18px; font-weight: 600; margin: 0 0 12px; }
  .dash-griglia { display: grid; gap: 16px; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); }
  .dash-pannello {
    background: #fff;
    border: 1px solid #dde1e7;
    border-top: 3px solid var(--accento);
    border-radius: 10px;
    padding: 8px;
  }
  .dash-pannello h3 { font-size: 13px; font-weight: 600; color: #6b7280; margin: 6px 8px 8px; }
  .dash-pannello:only-child h3 { display: none; }
  .dash-voci { list-style: none; margin: 0; padding: 0; }
  .dash-voci li a {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 8px;
    border-radius: 8px;
    color: #333;
    font-weight: 500;
  }
  .dash-voci li a i {
    display: flex;
    align-items: center;
    justify-content: center;
    flex: 0 0 38px;
    height: 38px;
    border-radius: 8px;
    font-size: 17px;
    color: var(--accento);
    background: #f3f4f6;
  }
  .dash-voci li a::after { content: "\203A"; margin-left: auto; font-size: 20px; color: #b6bcc6; }
  .dash-voci li a:hover, .dash-voci li a:focus { color: #111; background: #f5f6f8; text-decoration: none; }
  .dash-voci li a:focus-visible { outline: 2px solid var(--accento); }
</style>
</jsp:attribute>

<jsp:attribute name="extra_js_footer">
<script type="text/javascript">
(function () {
  'use strict';
  var radice = document.getElementById('dash');
  var cerca = document.getElementById('dashCerca');
  var vuota = document.getElementById('dashVuota');

  function tutti(selettore, base) {
    return Array.prototype.slice.call((base || radice).querySelectorAll(selettore));
  }

  // L'ordine delle regole conta: "Categorie Corsi" va in Anagrafiche.
  var regole = [
    { nome: 'Questionari', test: /questionari/i },
    { nome: 'Impostazioni', test: /configurazione/i },
    { nome: 'Anagrafiche', test: /docenti|referenti|partecipanti|categorie/i },
    { nome: 'Corsi e pianificazione', test: /cors[oi]|pianificazion|scadenzario/i }
  ];
  var ordine = ['Corsi e pianificazione', 'Anagrafiche', 'Questionari', 'Impostazioni', 'Altro'];

  // Divide i gruppi con più di 6 voci. Le voci vengono spostate, non copiate.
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
      var nuovo = document.createElement('div');
      var titolo = document.createElement('h3');
      var lista = document.createElement('ul');
      nuovo.className = 'dash-pannello';
      lista.className = 'dash-voci';
      titolo.textContent = nome;
      categorie[nome].forEach(function (li) { lista.appendChild(li); });
      nuovo.appendChild(titolo);
      nuovo.appendChild(lista);
      pannello.parentNode.insertBefore(nuovo, pannello);
    });
    pannello.parentNode.removeChild(pannello);
  });

  cerca.addEventListener('input', function () {
    var testo = cerca.value.trim().toLowerCase();
    tutti('.dash-voci > li').forEach(function (li) {
      li.hidden = li.textContent.toLowerCase().indexOf(testo) === -1;
    });
    tutti('.dash-pannello, .dash-modulo').forEach(function (box) {
      box.hidden = !box.querySelector('li:not([hidden])');
    });
    vuota.hidden = !!radice.querySelector('li:not([hidden])');
  });

  // Invio apre il primo risultato.
  cerca.addEventListener('keydown', function (e) {
    if (e.key !== 'Enter' || !cerca.value.trim()) return;
    var primo = radice.querySelector('li:not([hidden]) > a');
    if (primo) primo.click();
  });
})();
</script>
</jsp:attribute>
</t:layout>
