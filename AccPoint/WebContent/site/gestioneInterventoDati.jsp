<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib prefix="t" tagdir="/WEB-INF/tags"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ taglib uri="/WEB-INF/tld/utilities" prefix="utl" %>





<t:layout title="Dashboard" bodyClass="skin-red-light sidebar-mini wysihtml5-supported">


<jsp:attribute name="body_area">
<c:set var="apertura_chiusura"></c:set>
<div class="wrapper">
	
  <t:main-header  />
  <t:main-sidebar />
  
  <style>
  #loader-bar-container {
    position: fixed;
    top: 0; left: 0;
    width: 100%; z-index: 9999;
    height: 4px;
    background: rgba(0,0,0,0.05);
    opacity: 0;
  }
  #loader-bar {
    height: 4px; width: 0%;
    background: #d63031;
    transition: width 0.2s ease;
    border-radius: 0 2px 2px 0;
  }
</style>
  
  
  
 <div id="loader-bar-container">
    <div id="loader-bar"></div>
  </div>
 

  <!-- Content Wrapper. Contains page content -->
  <div id="corpoframe" class="content-wrapper">
   <!-- Content Header (Page header) -->
    <section class="content-header">
          <h1 class="pull-left">
        Dettaglio Intervento
        <small></small>
      </h1>
        <a class="btn btn-default pull-right" href="/"><i class="fa fa-dashboard"></i> Home</a>
    </section>
<div style="clear: both;"></div>

    <!-- Main content -->
    <section class="content">



<div class="row">
        <div class="col-xs-12">
        
        
        
          <div class="box">
            <div class="box-body">
            <c:if test="${intervento.statoIntervento.id == 1 && userObj.checkPermesso('NUOVO_INTERVENTO_METROLOGIA')}">
			<div class="row">
			<div class="col-xs-12">
				<a class="btn btn-primary pull-right" onClick="modalNuovaMisura()">Nuova Misura</a>
				<!-- <div class="g-signin2" data-onsuccess="onSignIn"></div> -->
				<!--  <button id="authorize_button" >Sign In</button>
				
    <button id="signout_button" >Sign Out</button> -->
    
			</div>
			</div>
		</c:if><br>
            
            <div class="row">
<div class="col-xs-12">
<div class="box box-danger box-solid">
<div class="box-header with-border">
	 Dati Intervento
	<div class="box-tools pull-right">

		<button data-widget="collapse" class="btn btn-box-tool"><i class="fa fa-minus"></i></button>

	</div>
</div>
<div class="box-body">

        <ul class="list-group list-group-unbordered">
                <li class="list-group-item">
                  <b>ID</b> <a class="pull-right">${intervento.id}</a>
                </li>
                <li class="list-group-item">
                  <b>ID Commessa</b> <a class="pull-right">${intervento.idCommessa}</a>
                </li>
                <li class="list-group-item">
                  <b>Presso</b> <a class="pull-right">
<c:choose>
  <c:when test="${intervento.pressoDestinatario == 0}">
		<span class="label label-success">IN SEDE</span>
  </c:when>
  <c:when test="${intervento.pressoDestinatario == 1}">
		<span class="label label-info">PRESSO CLIENTE</span>
  </c:when>
    <c:when test="${intervento.pressoDestinatario == 2}">
		<span class="label label-warning">MISTO CLIENTE - SEDE</span>
  </c:when>
      <c:when test="${intervento.pressoDestinatario == 3}">
		<span class="label label-primary">PRESSO LABORATORIO</span>
  </c:when>
  
   <c:when test="${intervento.pressoDestinatario == 4}">
		<span class="label label-info">PRESSO FORNITORE ESTERNO</span>
  </c:when>
  <c:otherwise>

    <span class="label label-info">-</span>
  </c:otherwise>
</c:choose> 
   
		</a>
                </li>
                 <li class="list-group-item">
                  <b>Cliente</b> 
                  <a id="nome_sede" class="pull-right" style="padding-right:7px">${intervento.nome_cliente } </a>
                </li>
                <li class="list-group-item">
                  <b>Sede</b> <a class="btn btn-warning pull-right btn-xs" title="Click per modificare la sede" onClick="inserisciSede('${intervento.id}')"><i class="fa fa-edit"></i></a>
                  <a id="nome_sede" class="pull-right" style="padding-right:7px">${intervento.nome_sede } </a>
                </li>
                <li class="list-group-item">
                  <b>Data Creazione</b> <a class="pull-right">
	
			<c:if test="${not empty intervento.dataCreazione}">
   				<fmt:formatDate pattern="dd/MM/yyyy" value="${intervento.dataCreazione}" />
			</c:if>
		</a>
                </li>
                <li class="list-group-item">
                  <b>Stato</b> <div class="pull-right">
                  
	<c:choose>		
 <c:when test="${userObj.checkPermesso('CAMBIO_STATO_INTERVENTO_METROLOGIA')}"> 	 
	 
	  <c:if test="${intervento.statoIntervento.id == 0}">
						<a href="#" class="customTooltip" title="Click per chiudere l'Intervento"  onClick="openModalComunicazione('${utl:encryptData(intervento.id)}','chiusura')" id="statoa_${intervento.id}"> <span class="label label-info">${intervento.statoIntervento.descrizione}</span></a>
						
					</c:if>
					
					<c:if test="${intervento.statoIntervento.id == 1}">
						<a href="#" class="customTooltip" title="Click per chiudere l'Intervento"  onClick="openModalComunicazione('${utl:encryptData(intervento.id)}','chiusura')" id="statoa_${intervento.id}"> <span class="label label-success">${intervento.statoIntervento.descrizione}</span></a>
						
					</c:if>
					
					<c:if test="${intervento.statoIntervento.id == 2}">
					 <a href="#" class="customTooltip" title="Click per aprire l'Intervento"  onClick="openModalComunicazione('${utl:encryptData(intervento.id)}','apertura')" id="statoa_${intervento.id}"> <span class="label label-warning">${intervento.statoIntervento.descrizione}</span></a> 
					
					</c:if> 
	 

</c:when>
<c:otherwise>
 <c:choose>
	 <c:when test="${intervento.pressoDestinatario == 0}">
	 <c:if test="${intervento.statoIntervento.id == 0}">
						<a> <span class="label label-info">${intervento.statoIntervento.descrizione}</span></a>
						
					</c:if>
					
					<c:if test="${intervento.statoIntervento.id == 1}">
						<a>  <span class="label label-success">${intervento.statoIntervento.descrizione}</span></a>
						
					</c:if>
					
					<c:if test="${intervento.statoIntervento.id == 2}">
					 <a> <span class="label label-warning">${intervento.statoIntervento.descrizione}</span></a> 
					
					</c:if> 
	 </c:when>
	 <c:otherwise>
	  <c:if test="${intervento.statoIntervento.id == 0}">
						<a href="#" class="customTooltip" title="Click per chiudere l'Intervento"  onClick="openModalComunicazione('${utl:encryptData(intervento.id)}','chiusura')" id="statoa_${intervento.id}"> <span class="label label-info">${intervento.statoIntervento.descrizione}</span></a>
						
					</c:if>
					
					<c:if test="${intervento.statoIntervento.id == 1}">
						<a href="#" class="customTooltip" title="Click per chiudere l'Intervento"  onClick="openModalComunicazione('${utl:encryptData(intervento.id)}','chiusura')" id="statoa_${intervento.id}"> <span class="label label-success">${intervento.statoIntervento.descrizione}</span></a>
						
					</c:if>
					
					<c:if test="${intervento.statoIntervento.id == 2}">
					 <a href="#" class="customTooltip" title="Click per aprire l'Intervento"  onClick="openModalComunicazione('${utl:encryptData(intervento.id)}','apertura')" id="statoa_${intervento.id}"> <span class="label label-warning">${intervento.statoIntervento.descrizione}</span></a> 
					
					</c:if> 
	 </c:otherwise>
		</c:choose>
</c:otherwise>
	
	</c:choose>
				</div>
                </li>
                <li class="list-group-item">
                  <b>Responsabile</b> <a class="pull-right">${intervento.user.nominativo}</a>
                </li>
              
          <li class="list-group-item" style="display: flex; align-items: center;">
    
    <b>Codice Pacco Origine</b>

    <div style="margin-left: auto; display: flex; align-items: center; gap: 5px;">

        <c:if test="${intervento.codice_pacco_origine != '0'}">
            <a href="#"
               class="customTooltip customlink"
               title="Click per aprire il dettaglio del pacco"
               onclick="dettaglioPacco('${utl:encryptData(intervento.codice_pacco_origine.split('_')[1])}')">
                ${intervento.codice_pacco_origine}
            </a>
        </c:if>

        <a class="btn btn-warning btn-xs"
           title="Click per modificare codice pacco origine"
           onclick="nuovoIntervento('${intervento.idCommessa}', '${intervento.codice_pacco_origine}')">
            <i class="fa fa-edit"></i>
        </a>

    </div>
</li>
        </ul>
        
   
</div>
</div>
</div>
</div>


  <div class="row">
        <div class="col-xs-12">
<div class="box box-danger box-solid collapsed-box">
<div class="box-header with-border">
	 Lista Attivit&agrave;
	<div class="box-tools pull-right">
		
		<button data-widget="collapse" class="btn btn-box-tool"><i class="fa fa-plus"></i></button>

	</div>
</div>
<div class="box-body">

<a class="btn btn-primary pull-right" onClick="assegna(${intervento.id})"><i class="fa fa-plus"></i> Assegna</a><br><br>

              <table id="tabAttivita" class="table table-bordered table-hover dataTable table-striped" role="grid" width="100%">
 <thead><tr class="active">
 	 <th></th>
  <th style="max-width:65px" class="text-center"></th>
 <th>Descrizione Attivita</th>
 <th>Note</th>
<%--  <th>Descrizione Articolo</th> --%>
 <th>UM</th>
 <th>Quantit&agrave; Totale</th>
 <th>Quantit&agrave; Assegnata</th>

<th>Importo</th>

 </tr></thead>
 
 <tbody>
<%--   <c:forEach items="${listaPacco}" var="pacco">
  ${pacco.item.id }
  </c:forEach> --%>
 <c:forEach items="${commessa.listaAttivita}" var="attivita" varStatus="loop">
 
 <tr role="row" id="row_${loop.index }">
 <td></td>
 	<td class="select-checkbox"></td>
	<td>
  ${attivita.descrizioneAttivita}
	</td>
		<td>
  ${attivita.noteAttivita}
	</td>	
	<td>${attivita.unitaMisura }</td>
<%-- 	<td>
  ${attivita.descrizioneArticolo}
	</td>	 --%>
	<td>
  ${attivita.quantita}
	</td>
	<td><input type="number" style="width:100%" id = "quantita_${loop.index }" name="quantita_${loop.index }" class="form-control test" min="0" max="${attivita.quantita }" onChange="assegnaValore('quantita_${loop.index }','${attivita.quantita}')"></td>
	
	<td>${attivita.importo_unitario }</td>
	
	</tr>
 
	</c:forEach>
 </tbody>
 </table>  
</div>
</div>

            <!-- /.box-body -->
          </div>
          <!-- /.box -->
        </div>       



<div class="row">
        <div class="col-xs-12">
<div class="box box-danger box-solid collapsed-box">
<div class="box-header with-border">
	 Gestione Requisiti
	<div class="box-tools pull-right">
		
		<button data-widget="collapse" class="btn btn-box-tool"><i class="fa fa-plus"></i></button>

	</div>
</div>
<div class="box-body">
  <c:if test="${intervento.getListaRisorse().size()==0 }">
<a class="btn btn-primary pull-right" onClick='aggiungiRequisito()'><i class="fa fa-plus"></i> Aggiungi Requisito</a><br><br>
 
</c:if>
<a class="btn btn-primary pull-right"  title="Click per assegnare l'intervento a una risorsa" onClick="assegnaRisorsa('${intervento.id}')"><i class="fa fa-plus"></i>Assegna Risorsa</a>

 
<div class="row">
        <div class="col-xs-12">
          <label>RISORSE ASSEGNATE ALL'INTERVENTO</label>
          <div class="col-sm-12">  
       	<div class="legend pull-right" >
    <div class="legend-item">
        <div class="legend-color" style="background-color:#FAFAD2;"></div>
        <div class="legend-label">RISORSE PARZIALMENTE IDONEE</div>
    </div>
    <div class="legend-item">
        <div class="legend-color" style="background-color:#D8796F;"></div>
        <div class="legend-label">RISORSE FORZATE </div>
    </div>
        <div class="legend-item">
        <div class="legend-color" style="background-color:#f7a54e;"></div>
        <div class="legend-label">RISORSE FORZATE E PARZIALMENTE IDONEE</div>
    </div>
    </div>
</div><BR><BR>
        
        <table id="tabRisorseAssegnate" class="table table-bordered table-hover dataTable table-striped" role="grid" width="100%">
 <thead><tr class="active">
 	 <th>ID</th>
  <th>Nominativo</th>

  <th>Azioni</th>
 
 </tr></thead>
 
 <tbody>
<c:set var="isPresentForzato" value="0"></c:set>
 <c:forEach items="${intervento.getListaRisorse()}" var="risorsa_intervento" varStatus="loop">
 
 <c:set var="trovato" value="false" />
 <c:forEach items="${risorsa_intervento.risorsa.getListaRequisiti() }" var="req">

 <c:if test="${!trovato && req.req_sanitario!=null && req.stato == 3 && idRequisitiSanitariIntervento.contains(req.req_sanitario.id)}">
 <c:set var="trovato" value="true" />
 
   <tr role="row" style="background-color:#FAFAD2">
 </c:if>
 </c:forEach>
 

 <c:if test="${risorsa_intervento.forzato==1 }">
 <c:set var="isPresentForzato" value="1"></c:set>
 
 <c:if test="${trovato }">

   <tr role="row" style="background-color:#f7a54e">
 </c:if>
 
 <c:if test="${!trovato }">
 
   <tr role="row" style="background-color:#D8796F">
 </c:if>

 </c:if>
 <c:if test="${risorsa_intervento.forzato==0 }">
 
  <c:if test="${trovato }">

   <tr role="row" style="background-color:#FAFAD2">
 </c:if>

  <c:if test="${!trovato }">
 
 <tr role="row">
 </c:if>

 </c:if>
 
 <td>${risorsa_intervento.risorsa.id}</td>
 	<td>
 	<c:if test="${risorsa_intervento.risorsa.isPreposto() }">
 	${risorsa_intervento.risorsa.utente.nominativo} [P]
 	</c:if>
 	<c:if test="${!risorsa_intervento.risorsa.isPreposto() }">
 	${risorsa_intervento.risorsa.utente.nominativo}
 	</c:if>
 	</td>
	<td>
	<a class='btn btn-primary customTooltip' title="Vai al dettaglio Requisiti Risorsa" onClick='mostraRequisiti(${risorsa_intervento.risorsa.id})'><i class="fa fa-search"></i></a>
	</td>
		
	</tr>

	</c:forEach>
 </tbody>
 </table>
        
        </div>
        </div><br><br>
<div class="row">
        <div class="col-xs-12">
        <label>REQUISITI DOCUMENTALI</label>
              <table id="tabRequisitiDocumentali" class="table table-bordered table-hover dataTable table-striped" role="grid" width="100%">
 <thead><tr class="active">
 	 <th>ID</th>
  <th>Codice</th>
 <th>Descrizione</th>
 </tr></thead>
 
 <tbody>
<c:set var="requisito_preposto" value="0"></c:set>
 <c:forEach items="${intervento.listaRequisiti}" var="requisito" varStatus="loop">
 
 <c:if test="${requisito.requisito_documentale!=null }">
  
<c:if test="${requisito.requisito_documentale.categoria.id== 31 }">
<c:set var="requisito_preposto" value="1"></c:set>
</c:if>
 <tr role="row">
 <td>${requisito.requisito_documentale.id}</td>
 	<td>${requisito.requisito_documentale.categoria.codice}</td>
	<td>
  ${requisito.requisito_documentale.categoria.descrizione}
	</td>
		
	</tr>
 </c:if>
	</c:forEach>
 </tbody>
 </table>
 
 </div>
 </div>  <br><br>
 
 <div class="row">
        <div class="col-xs-12">
        
        <label>REQUISITI SANITARI</label>
              <table id="tabRequisitiSanitari" class="table table-bordered table-hover dataTable table-striped" role="grid" width="100%">
 <thead><tr class="active">
 	 <th>ID</th>

 <th>Descrizione</th>
 </tr></thead>
 
 <tbody>

 <c:forEach items="${intervento.listaRequisiti}" var="requisito" varStatus="loop">
  <c:if test="${requisito.requisito_sanitario!=null }">
 <tr role="row" >
 <td>${requisito.requisito_sanitario.id}</td>
 	<td>${requisito.requisito_sanitario.descrizione}</td>
	
		
	</tr>
 </c:if>
	</c:forEach>
 </tbody>
 </table>
 
 </div>
 </div>  
</div>
</div>

            <!-- /.box-body -->
          </div>
          <!-- /.box -->
        </div>       


      		
      	
      <c:if test="${userCliente == '0'}">
      
      <div class="row">
<div class="col-xs-12">
<div class="box box-danger box-solid">
<div class="box-header with-border">
	 Dati Pacchetto
	<div class="box-tools pull-right">

		<button data-widget="collapse" class="btn btn-box-tool"><i class="fa fa-minus"></i></button>

	</div>
</div>
<div class="box-body">

        <ul class="list-group list-group-unbordered">
               
                <li class="list-group-item">
                  <b>Nome pack</b>  

    <a class="pull-right">${intervento.nomePack}</a>
		 
                </li>
               <li class="list-group-item">
                  <b>N° Strumenti Generati</b> <a class="pull-right">${intervento.nStrumentiGenerati}</a>
                </li>

                <li class="list-group-item">
                  <b>N° Strumenti Misurati</b> <a class="pull-right">
						<a href="#" onClick="callAction('strumentiMisurati.do?action=lt&id=${utl:encryptData(intervento.id)}')" class="pull-right customTooltip customlink" title="Click per aprire la lista delle Misure dell'Intervento ${intervento.id}">${intervento.nStrumentiMisurati}</a>

				</a>
                </li>
                <li class="list-group-item">
                  <b>N° Strumenti Nuovi Inseriti</b> <a class="pull-right">${intervento.nStrumentiNuovi}</a>
                </li>
               
        <li class="list-group-item">
        <div class="row" id="boxPacchetti">
        <c:if test="${intervento.statoIntervento.id != 2}">
				 <div class="col-xs-12">
 				 <h4>Gestione Pack</h4>
 				 </div>
	        <div class="col-xs-4">
				<button class="btn btn-default pull-left" onClick="scaricaPacchetto('${intervento.nomePack}')"><i class="glyphicon glyphicon-download"></i> Download Pacchetto</button>&nbsp;
			    <button class="btn btn-info customTooltip " title="Scarica Pacchetto LAT" onClick="scaricaPacchettoLAT('${intervento.nomePack}')"><i class="fa fa-cog"></i> </button>
			    
			</div>
			<div class="col-xs-4">
			    <span class="btn btn-primary fileinput-button pull-right">
		        <i class="glyphicon glyphicon-plus"></i>
		        <span>Seleziona un file...</span>
		        <!-- The file input field used as target for the file upload widget -->
		        		<input accept="application/x-sqlite3,.db"  id="fileupload" type="file" name="files">
		   	 </span>
		    </div>
		    <div class="col-xs-4">
		        <div id="progress" class="progress">
		        	<div class="progress-bar progress-bar-success"></div>
		    	</div>
		    <!-- The container for the uploaded files -->
		    <div id="files" class="files"></div>
	    </div>
   		</c:if>
    </div>
     
        </li>
        
        <c:choose>
      <c:when test="${intervento.nStrumentiMisurati > 0 || intervento.nStrumentiNuovi > 0}"> 
 
        

 				   <li class="list-group-item">
 				   <h4>Download Schede</h4>
<li class="list-group-item">
    <div style="display: flex; flex-direction: column; gap: 8px;">

        <div style="display: flex; gap: 8px;">
            <button class="btn btn-default" style="width: 200px" onClick="checkCertificati('${intervento.id}')">
                <i class="glyphicon glyphicon-download"></i> Download Scheda Consegna
            </button>
            <button class="btn btn-info customTooltip"  style="width: 200px" title="Click per aprire le schede di consegna" onClick="showSchedeConsegna('${utl:encryptData(intervento.id)}')">
                <i class="fa fa-file-text-o"></i> Visualizza Scheda Consegna
            </button>
             <c:if test="${userObj.checkRuolo('AM')}">
            <c:if test="${intervento.statoIntervento.id == 2}">
            <c:choose>
                   <c:when test="${sessione != null && sessione.abilitato==1}">
            <button class="btn btn-default"  style="width: 200px" title="Click per invalidare la sessione" onClick="openModalInvalidaSessione()">
                <i class="fa fa-file-text-o"></i> Invalida Sessione
            </button>
            </c:when>      
            </c:choose>
           
            <c:choose>
                 <c:when test="${sessione != null  && sessione.abilitato == 1  && today > sessione.dataScadenza  && today < dateSchedulatore}">
            <button class="btn btn-default"  style="width: 200px" title="Click per posticipare la sessione" onClick="checkPosticipaSessione('${sessione.id}')">
                <i class="fa fa-file-text-o"></i> Posticipa Sessione
            </button>
            </c:when>
              <c:when test="${sessione != null  && sessione.abilitato == 1  && today > sessione.dataScadenza  && today > dateSchedulatore}">
            <button class="btn btn-default" disabled title="Certificati eliminati nel Documental! Impossibile posticipare sessione!"   style="width: 200px" title="Click per posticipare la sessione" onClick="checkPosticipaSessione('${sessione.id}')">
                <i class="fa fa-file-text-o"></i> Posticipa Sessione
            </button>
            </c:when>
            </c:choose>
          
            </c:if>
            </c:if>
        </div>

        <div style="display: flex; gap: 8px;">
            <button class="btn btn-default"  style=" flex: none;  width: 200px" onClick="scaricaListaCampioni('${intervento.id}')">
                <i class="glyphicon glyphicon-download"></i> Download Lista Campioni
            </button>
            <c:if test="${userObj.checkRuolo('AM') || userObj.checkRuolo('SR')}">
            <c:if test="${intervento.statoIntervento.id == 2}">
                <c:choose>
                   <c:when test="${sessione == null}">
            <button class="btn btn-success" style="flex: none;  width: 200px"
                onClick="checkInvioPacchettoCliente('${intervento.id}', '${email_contatto}', ${isPresent})">
                <i class="glyphicon glyphicon-download"></i> Invia pacchetto al cliente
            </button>
        </c:when>
       <c:when test= "${sessione != null && sessione.abilitato==0}">
 <button class="btn btn-success" style=" flex: none; width: 200px"
                onClick="checkInvioPacchettoCliente('${intervento.id}', '${email_contatto}', ${isPresent})">
                <i class="glyphicon glyphicon-download"></i> Invia pacchetto al cliente
            </button>
       <div style="display:flex; align-items:center;">
    <span>
        <b>Sessione Invalidata da: </b>${userModificaInvalidaSessione.nominativo} 
    </span>
      <span style="margin-left: 30px;">
          <b>Data Modifica:</b> ${sessione.data_modifica}
         </span>
     <span style="margin-left: 30px;">
          <b>Motivo:</b> ${sessione.note_disab}
         </span>
         
        
</div>
        </c:when>
                   <c:otherwise>
     <c:if test="${userObj.checkRuolo('AM') || userObj.checkRuolo('SR')}">              
    <div style="display: flex; align-items: center; gap: 8px;">
        <button class="btn btn-success" disabled title="Sessione non disponibile" style="flex: none;  width: 200px">
            <i class="glyphicon glyphicon-download"></i> Invia pacchetto al cliente
        </button>
          <span style=" font-size:13px ">
       <b>Sessione ID:</b> ${sessione.session_id}
       </span>

       <span style="margin-left: 10px; font-size:13px ">
          <b>Data invio:</b> ${sessione.dataCreazione}
         </span>

         <span style="margin-left: 10px; font-size:13px">
              <b>Operatore:</b> ${sessione.user.nominativo}
         </span>
         
                  <span style="margin-left: 10px; font-size:13px">
              <b>Email:</b> ${sessione.email_cliente}
         </span>
    </div>
    </c:if>
</c:otherwise>
                </c:choose>
            </c:if>
            </c:if>
        </div>

    </div>
</li>
 				
       </li>
       				
 
       
           
       
       
       
      </c:when>
      <c:otherwise >
      <li class="list-group-item">
 				   <h4>Schede di Consegna</h4>
 				
 				<button class="btn btn-info customTooltip " title="Click per aprire le schede di consegna" onClick="showSchedeConsegna('${utl:encryptData(intervento.id)}')"><i class="fa fa-file-text-o"></i> Visualizza Scheda Consegna</button>
   				</li>
      </c:otherwise>
      </c:choose>
     </ul>
    </div>
	</div>
</div>
</div>
   
   <div class="row">
<div class="col-xs-12">
<div class="box box-danger box-solid">
<div class="box-header with-border">
Log Attivit&agrave; Operatore
<div class="box-tools pull-right">
      	<button data-widget="collapse" class="btn btn-box-tool"><i class="fa fa-minus"></i></button>
      	
      		</div>
</div>
      	<div class="box-body">
 <c:if test="${intervento.statoIntervento.id == 1}">      	
<a class="btn btn-primary pull-right" onClick="modalConcludiAttivita()"><i class="fa fa-plus"></i> Attivit&agrave; conclusa</a><br><br>
    </c:if>   

              <table id="tabLogAttivita" class="table table-bordered table-hover dataTable table-striped" role="grid" width="100%">
 <thead><tr class="active">
   <th> User</th>
    <th>Data</th>
     <th>Descrizione</th>
     </tr></thead>
 
 <tbody>
    <c:forEach items="${lista_attivita_op}" var="attivita" varStatus="loop">
        <tr>
            <td>${attivita.user.nominativo}</td>
            <td>
                <fmt:formatDate value="${attivita.date}" pattern="dd/MM/yyyy HH:mm"/>
            </td>
            <td>${attivita.descrizione}</td>
        </tr>
    </c:forEach>
</tbody>
      	</table>
      	</div>
      	</div>
      		</div>
      	</div>            
        
            
              <div class="row">
        <div class="col-xs-12">
 <div class="box box-danger box-solid">
<div class="box-header with-border">
	 Log Update Pacchetto
	<div class="box-tools pull-right">

		<button data-widget="collapse" class="btn btn-box-tool"><i class="fa fa-minus"></i></button>

	</div>
</div>
<div class="box-body">

              <table id="tabPM" class="table table-bordered table-hover dataTable table-striped" role="grid" width="100%">
 <thead><tr class="active">
  <th>ID</th>
 <th>Data Caricamento</th>
 <th>Nome Pack</th>

 <th>Stato</th>
 <th>N° Strumenti Nuovi</th>
 <th>N° Strumenti Misurati</th>
 <td>Responsabile</td>
 </tr></thead>
 
 <tbody>
 
 <c:forEach items="${intervento.listaInterventoDatiDTO}" var="pack">
 
 	<tr role="row" id="${pack.id}">
<td>${pack.id}</td>
		<td>
			<c:if test="${not empty pack.dataCreazione}">
   				<fmt:formatDate pattern="dd/MM/yyyy"  value="${pack.dataCreazione}" />
			</c:if>
		</td>
		<td>
		
			<c:if test="${pack.stato.id == 3}">
			<c:choose>
			<c:when test = "${pack.lat=='S'}">
				 <a href="#" onClick="scaricaPacchettoUploaded('${pack.nomePack}','${intervento.nomePack }')">${pack.nomePack}</a> 
			</c:when>
			<c:otherwise>
				<a href="#" onClick="gestisciFile('${pack.nomePack}')">${pack.nomePack}</a>
			</c:otherwise>
			</c:choose> 
  			</c:if>
  			<c:if test="${pack.stato.id != 3}">
				${pack.nomePack}
  			</c:if>
		</td>
		
		<td>
		<c:choose>
  <c:when test="${pack.stato.id == 1}">
		<span class="label label-success">${pack.stato.descrizione}</span>
  </c:when>
 <c:when test="${pack.stato.id == 2}">
		<span class="label label-info">${pack.stato.descrizione}</span>
  </c:when>
  <c:when test="${pack.stato.id == 3}">
		<span class="label label-danger">${pack.stato.descrizione}</span>
  </c:when>
  <c:otherwise>
    <span class="label label-info">-</span>
  </c:otherwise>
</c:choose> 
			 
		</td>
		<td>${pack.numStrNuovi}</td>
		<td><a href="#" class="customTooltip customlink" title="Click per aprire la lista delle Misure del pacchetto" onClick="callAction('strumentiMisurati.do?action=li&id=${utl:encryptData(pack.id)}')">${pack.numStrMis}</a></td>
		<td>${pack.utente.nominativo}</td>
	</tr>
 
	</c:forEach>
 </tbody>
 </table>  
 </div>
</div>  
</div>
</div>
</c:if>

  <div class="row">
        <div class="col-xs-12">
        <c:if test="${userCliente != '0'}">
		 <div class="box box-danger box-solid">
		<div class="box-header with-border">
			 Grafici
			<div class="box-tools pull-right">
		
				<button data-widget="collapse" class="btn btn-box-tool"><i class="fa fa-minus"></i></button>
		</c:if>
		
		<c:if test="${userCliente == '0'}">
		 <div class="box box-danger box-solid collapsed-box">
		<div class="box-header with-border">
			 Grafici
			<div class="box-tools pull-right">
				<button data-widget="collapse" class="btn btn-box-tool"><i class="fa fa-plus"></i></button>
		</c:if>
			</div>
		</div>
		<div class="box-body">
			<div id="grafici">
			<div class="row">
				<div class="col-xs-12 grafico1">
					<canvas id="grafico1"></canvas>
				</div>
				<div class="col-xs-12 grafico2" >
					<canvas id="grafico2"></canvas>
				</div>
				<div class="col-xs-12 grafico3">
					<canvas id="grafico3"></canvas>
				</div>
				<div class="col-xs-12 grafico4">
					<canvas id="grafico4"></canvas>
				</div>
				<div class="col-xs-12 grafico5">
					<canvas id="grafico5"></canvas>
				</div>
				<div class="col-xs-12 grafico6">
					<canvas id="grafico6"></canvas>
				</div>
			</div>
		
		</div>
		
		 </div>
		</div>
		</div>  
		</div>
		<!-- </div> -->
           </div> 







  <div id="myModal" class="modal fade" role="dialog" aria-labelledby="myLargeModalLabel">
    <div class="modal-dialog" role="document">
    <div class="modal-content">
     <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Messaggio</h4>
      </div>
       <div class="modal-body">
			<div id="modalErrorDiv">
			
			</div>
   
  		<div id="empty" class="testo12"></div>
  		 </div>
      <div class="modal-footer" id="myModalFooter">
 
        <button type="button" class="btn btn-outline" data-dismiss="modal">Chiudi</button>
      </div>
    </div>
  </div>
</div>



<div class="modal fade" id="modalClienteEsistente" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title">Cliente già esistente</h4>
            </div>
            <div class="modal-body">
                <p>Questo cliente esiste già in Calver. Vuoi continuare con l'invio del pacchetto?</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default" id="btnConfermaInvio">
                    <i class="glyphicon glyphicon-ok"></i> Sì
                </button>
                <button type="button" class="btn btn-default" data-dismiss="modal">
                    <i class="glyphicon glyphicon-remove"></i> No
                </button>
            </div>
        </div>
    </div>
</div>


  <div class="modal fade" id="myModalConfermaInvalidaSessione" tabindex="-1" role="dialog"
         data-backdrop="static" data-keyboard="false">
      <div class="modal-dialog modal-sm" role="document">
        <div class="modal-content">
          <div class="modal-header" id="esitoModalHeader">
            <h4 class="modal-title">Conferma Invalida Sessione</h4>
          </div>
           <div class="modal-body">
       <div class="form-group">
		  <label for="notaDisab">Motivazione invalidazione sessione:</label>
		  <textarea class="form-control" rows="5" name="notaDisab" id="notaDisab"></textarea>
		</div>
	
          
                <p>Stai per invalidare questa sessione? Procedere con l'operazione?</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default" id="btnConfermaInvio"  onClick="invalidaSessione(${sessione.id}, $('#notaDisab').val())">
                    <i class="glyphicon glyphicon-ok"></i> Sì
                </button>
                <button type="button" class="btn btn-default" data-dismiss="modal"   onClick="chiudiModalInvalidaSessione()" >
                    <i class="glyphicon glyphicon-remove"></i> No
                </button>
            </div>
        </div>
      </div>
    </div>




    <div class="modal fade" id="myModalInvalidaSessione" tabindex="-1" role="dialog"
         data-backdrop="static" data-keyboard="false">
      <div class="modal-dialog modal-sm" role="document">
        <div class="modal-content">
          <div class="modal-header" id="esitoModalHeader">
            <h4 class="modal-title">Operazione Riuscita</h4>
          </div>
     
          <div class="modal-footer">
            <button type="button" class="btn btn-default" id="btnChiudiEsito">
              <i class="glyphicon glyphicon-ok"></i> OK
            </button>
          </div>
        </div>
      </div>
    </div>




<div class="modal fade" id="myModalPosticipaSessione" tabindex="-1" role="dialog"
     data-backdrop="static" data-keyboard="false">
  <div class="modal-dialog modal-sm" role="document">
    <div class="modal-content">
      <div class="modal-header" id="esitoModalHeader">
        <h4 class="modal-title">Conferma Posticipa Sessione</h4>
      </div>
      <div class="modal-body">

        <p>
            <!-- valore iniziale ininfluente: verrà sovrascritto da JS -->
        </p>
        <br>
        <p>
            <!-- valore iniziale ininfluente: verrà sovrascritto da JS -->
        </p>
        <br>

        <div class="checkbox">
          <label>
            <input type="checkbox" id="chkInviaEmail" checked>
            Inviare Email
          </label>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-default" id="btnConfermaInvioPosticipo">
          <i class="glyphicon glyphicon-ok"></i> Conferma
        </button>
        <button type="button" class="btn btn-default" data-dismiss="modal" onClick="chiudiModalPosticipaSessione()">
          <i class="glyphicon glyphicon-remove"></i> Annulla
        </button>
      </div>
    </div>
  </div>
</div>




  
    <div class="modal fade" id="myModalConcludiAttivita" tabindex="-1" role="dialog"
         data-backdrop="static" data-keyboard="false">
      <div class="modal-dialog modal-sm" role="document">
        <div class="modal-content">
          <div class="modal-header" id="esitoModalHeader">
            <h4 class="modal-title">Conferma Attivit&agrave; Conclusa</h4>
          </div>
           <div class="modal-body">

                <p>Concludere attivit&agrave;?</p>
            </div>
	
            <div class="modal-footer">
                <button type="button" class="btn btn-default" id="btnConfermaInvio"  onClick="concludiAttivita()">
                    <i class="glyphicon glyphicon-ok"></i> Sì
                </button>
                <button type="button" class="btn btn-default" data-dismiss="modal"   onClick="chiudiModalConcludiAttivita()" >
                    <i class="glyphicon glyphicon-remove"></i> No
                </button>
            </div>
        </div>
      </div>
    </div>

  <div id="modalComunicazione" class="modal fade" role="dialog" aria-labelledby="myLargeModalLabel">
    <div class="modal-dialog" role="document">
    <div class="modal-content">
     <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Attenzione</h4>
      </div>
       <div class="modal-body">
			<label id="label_chiusura">Vuoi inviare la comunicazione di avvenuta chiusura intervento?</label>
   <label id="label_apertura">Vuoi inviare la comunicazione di avvenuta apertura intervento?</label>
  		<div id="empty" class="testo12"></div>
  		 </div>
      <div class="modal-footer" id="myModalFooter">
 	<input id="id_int" type="hidden">
 	<input id="apertura_chiusura" type="hidden">
 	
 
 		<button type="button" class="btn btn-primary" onClick="cambiaStatoIntervento($('#id_int').val(), 1)">SI</button>
        <button type="button" class="btn btn-primary"  onClick="cambiaStatoIntervento($('#id_int').val(), 0)">NO</button>
      </div>
    </div>
  </div>
</div>



<form id="formNuovaMisura" name="formNuovaMisura">
  <div id="modalNuovaMisura" class="modal fade" role="dialog" aria-labelledby="myLargeModalLabel">
  
    <div class="modal-dialog" role="document">
    <div class="modal-content">
     <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Seleziona Tipo Misura</h4>
      </div>
       <div class="modal-body">
       <div class="row">
       <div class="col-xs-4">
       	<input type="checkbox" id="check_lat"><label style="margin-left:5px">Misura LAT</label>
       </div>
       <div class="col-xs-8">
       <select class="form-control select2" id="lat_master" disabled data-placeholder="Seleziona Lat Master..." name="lat_master" style="width:100%">
       <option value=""></option>
       <c:forEach items="${lista_lat_master }" var="lat_master">
       <option value="${lat_master.id}" data-sigla="${lat_master.sigla}"  data-rif="${lat_master.rif_tipo_strumento}" >${lat_master.descrizione}</option>
       </c:forEach>
       </select>
       </div>
       </div><br>
                     <div class="row">
       <div class="col-xs-4">
        <label>Data Misura:</label>
       </div>
       <div class="col-xs-8">
              		<div class='input-group date datepicker' id='datepicker_data_misura'>
               <input type='text' class="form-control input-small" id="data_misura" name="data_misura">
                <span class="input-group-addon">
                    <span class="fa fa-calendar" >
                    </span>
                </span>
        </div> 
       
       </div>
       </div><br>
       <div class="row">
       <div class="col-xs-4">
        <label>Numero Certificato:</label>
       </div>
       <div class="col-xs-8">
       <input type="text" class="form-control" id="nCertificato" name="nCertificato" required>
       </div>
       </div><br>
              <div class="row">
       <div class="col-xs-4">
        <label>Data Emissione:</label>
       </div>
       <div class="col-xs-8">
              		<div class='input-group date datepicker' id='datepicker_data_emissione'>
               <input type='text' class="form-control input-small" id="data_emissione" name="data_emissione">
                <span class="input-group-addon">
                    <span class="fa fa-calendar" >
                    </span>
                </span>
        </div> 
       
       </div>
       </div><br>
       
       		<div class="row">
      <!--  <div class="col-xs-12"> -->
   
       <div class="col-xs-4">
        <label>Indice di prestazione:</label>
       </div>
           <div class="col-xs-8">
				<select class="form-control select2" id="indice_prestazione" name="indice_prestazione" style ="width:100%">
		<option value="" selected>NON DETERMINATO</option>
		<option value="V">PERFORMANTE</option>
		<option value="G">STABILE</option>
		<option value="R">ALLERTA</option>
		<option value="X">NON IDONEO</option>
		
		</select>
		
		
		</div>
		</div><br>
       
       <div class="row">
       <div class="col-xs-4">
       <input type="hidden"  id="lat_master_rif" name="lat_master_rif"  value="${lat_master.rif_tipo_strumento}">
       <a class="btn btn-primary" onClick="selezionaStrumentoModal()">Seleziona Strumento...</a>
       
       </div>
       <div class="col-xs-8">
		 <label id="label_strumento"></label>
		 
		 </div>
       </div><br>
      <div class="row">
       <div class="col-xs-4">
       <label>Frequenza Strumento:</label>
       </div>
       <div class="col-xs-2">
		 <input type='number' class="form-control input-small" id="freq_sel" name="freq_sel"> 
	   </div>
       </div><br>
       <div class="row">
       <!-- <div class="col-xs-12"> -->
       <div class="col-xs-4">
			<span class="btn btn-primary fileinput-button">
		        <i class="glyphicon glyphicon-plus"></i>
		        <span>Carica Excel Misura...</span>
				<input accept=".xls,.xlsx,.xlsm,.xlsxm"  id="fileupload_excel" name="fileupload_excel" type="file" >
		       
		   	 </span>
		   	</div> 
		 <div class="col-xs-8">
		 <label id="label_excel"></label>
		 </div>
		<!-- </div>  -->
		</div><br>
	       <div class="row">
       <!-- <div class="col-xs-12"> -->
       <div class="col-xs-5">
			<span class="btn btn-primary fileinput-button">
		        <i class="glyphicon glyphicon-plus"></i>
		        <span>Carica Condizioni Ambientali...</span>
				<input accept=".xls,.xlsx,.xlsm,.xlsxm"  id="fileupload_cond_amb" name="fileupload_cond_amb" type="file" >
		       
		   	 </span>
		   	</div> 
		 <div class="col-xs-7">
		 <label id="label_cond_amb"></label>
		 </div>
		<!-- </div>  -->
		</div><br>	
		<div class="row">
      <!--  <div class="col-xs-12"> -->
       <div class="col-xs-4">
		   	 <span class="btn btn-primary fileinput-button">
		        <i class="glyphicon glyphicon-plus"></i>
		        <span>Carica Certificato...</span>
				<input accept=".pdf,.PDF"  id="fileupload_certificato" name="fileupload_certificato" type="file"  >
		       
		   	 </span>
   </div> 
		 <div class="col-xs-8">
		 <label id="label_certificato"></label>
		 </div>
		</div> 
		<br>
		


  		<div id="empty" class="testo12"></div>
  		 </div>
      <div class="modal-footer" >
 		<input type="hidden" id="id_intervento" name="id_intervento" value="${intervento.id }">
 		<input type="hidden"  id="id_strumento" name="id_strumento" >
 		<input type="hidden"  id="note_obsolescenza_form" name="note_obsolescenza_form" >
 		<input type="hidden"  id="non_sovrascrivere_mis" name="non_sovrascrivere_mis" value="0">
 		<input type="hidden"  id="check_nome_lat" name="check_nome_lat" value="0">
 		
 	<input type="hidden"  id="isDuplicato" name="isDuplicato" >
        <button  class="btn btn-primary" type="submit">Salva</button>
      </div>
    </div>
  </div>
</div>
</form>

   <div id="modalStrumenti" class="modal fade " role="dialog" aria-labelledby="myLargeModalLabel">
    <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
     <div class="modal-header">
     
     	 
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Seleziona Strumento</h4>
      </div>
       <div class="modal-body">
       <div id="strumenti_content">
       </div>
       
        

  </div>
  		
  		<div class="modal-footer">
    <input type="hidden" id="lat_master_rif" name="lat_master_rif" value="${lat_master.rif_tipo_strumento}">
    
    <a class="btn btn-primary"
       onClick="$('#check_lat').is(':checked') ? selezionaStrumento() : selezionaStrumento2()">
       Seleziona
    </a>
</div>
      
       
      </div>
    </div>
  </div>
 </div>

   <div id="myModalCambiaSede" class="modal fade " role="dialog" aria-labelledby="myLargeModalLabel">
    <div class="modal-dialog modal-md" role="document">
    <div class="modal-content">
     <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Inserisci il nome della sede</h4>
      </div>
       <div class="modal-body">
       <div class="row">
       
        <div class="form-inline" align="center"> 
      <input style="width:80%"   type="text" class="form-control"   id="nome_sede_new" name="nome_sede_new" value="${intervento.nome_sede}"/>
      <button id="nome_sede_button" class="btn btn-default" style="padding-left:17px" >Salva</button>
	 
 </div> 

  </div>
  		<div id="empty" class="testo12"></div>
  		 </div>
      <div class="modal-footer">

       
      </div>
    </div>
  </div>
</div>



 <div id="myModalCambiaPaccoOrigine" class="modal fade " role="dialog" aria-labelledby="myLargeModalLabel">
    <div class="modal-dialog modal-md" role="document">
    <div class="modal-content">
     <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Selezionare Codice Pacco Origine</h4>
      </div>
       <div class="modal-body">
       <div class="row">
       
        <div class="form-inline" align="center"> 
      <div class="form-group">
    <select id="origine" class="form-control select2" style="width:100%"></select>
</div>        
       <button class="btn btn-default"
        onclick="modificapaccoOrigine($('#origine').val(), '${intervento.id}')">
    Salva
</button>
	 
 </div> 

  </div>
  		<div id="empty" class="testo12"></div>
  		 </div>
      <div class="modal-footer">

       
      </div>
    </div>
  </div>
</div>



  <div id="modalListaDuplicati" class="modal fade" role="dialog" aria-labelledby="myLargeModalLabel" data-keyboard="false" data-backdrop="static" >
    <div class="modal-dialog" role="document">
    <div class="modal-content">
     <div class="modal-header">
	<button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Lista Duplicati</h4>
      </div>
       <div class="modal-body">
       <div class="row">
       <div class="col-xs-6">
       <input type="checkbox" id="non_sovrascrivere" name="non_sovrascrivere"><label style="margin-left:5px"> Non sovrascrivere la misura</label>
       
       </div>
       <div class="col-xs-6">
       <label>Note</label>
      <textarea rows="3" style="width:100%" id="note_lat" name="note_lat"></textarea>
       
       </div>
       </div>
       <div id="listaDuplicati">
        		<h4 class="modal-title" id="myModalLabel">Selezionare le misure da sovrascrivere</h4>
			
			<table id="tabLD" class="table table-bordered table-hover dataTable table-striped" role="grid" width="100%">

	
			 </table>  
			</div>
   
  		<div id="empty" class="testo12"></div>
  		 </div>
      <div class="modal-footer">


        <button type="button" class="btn btn-danger"onclick="saveDuplicati()"  >Salva</button>
      </div>
    </div>
  </div>
</div>


  <div id="myModalYesOrNo" class="modal fade" role="dialog" aria-labelledby="myLargeModalsaveStato">
   
    <div class="modal-dialog modal-md" role="document">
    <div class="modal-content">
     <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Attenzione</h4>
      </div>
       <div class="modal-body">       
      	Attenzione! Stai caricando un certificato che inizia per LAT ma non hai spuntato la relativa casella. Vuoi proseguire comunque?
      	</div>
      <div class="modal-footer">
      <input type="hidden" id="elimina_partecipante_id">
      <a class="btn btn-primary" onclick="submitNuovaMisura(null,null, 1)" >SI</a>
		<a class="btn btn-primary" onclick="$('#myModalYesOrNo').modal('hide')" >NO</a>
      </div>
    </div>
  </div>

</div>



<form id="formFirmaCliente" name="formFirmaCliente">
  <div id="modalFirmaCliente" class="modal fade" role="dialog" aria-labelledby="myLargeModalLabel" data-keyboard="false" data-backdrop="static" >
    <div class="modal-dialog" role="document">
    <div class="modal-content">
     <div class="modal-header">
	<button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">È stata rilevata una firma cliente, inserire il nome del cliente e la firma.</h4>
      </div> 
       <div class="modal-body"> 
       <div class="row">
      
       <div class="col-xs-3">
       <label>Nome Cliente</label>
       </div>
       <div class="col-xs-9">
       <input id="nome_cliente_firma" name="nome_cliente_firma" class="form-control" required>
       </div>
  		 </div><br>
  		 <div class="row">
       <!-- <div class="col-xs-12"> -->
       <div class="col-xs-4">
			<span class="btn btn-primary fileinput-button">
		        <i class="glyphicon glyphicon-plus"></i>
		        <span>Carica Firma...</span>
				<input accept=".png,.jpeg,.jpg,.JPG,.PNG,.JPEG"  id="fileupload_firma" name="fileupload_firma" type="file">
		       
		   	 </span>
		   	</div> 
		 <div class="col-xs-8">
		 <label id="label_firma"></label>
		 </div>
		<!-- </div>  -->
		</div><br>
  		 
     
    </div>
     <div class="modal-footer">
		<input type="hidden" name="nome_pack" id="nome_pack" value="${intervento.nomePack}">

        <button type="submit" class="btn btn-danger"  >Salva</button>
      </div>
  </div>
</div>
</div>
</form>


 <div id="modalDrive" class="modal fade" role="dialog" aria-labelledby="myLargeModalLabel" data-keyboard="false" data-backdrop="static" >
    <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
     <div class="modal-header">
	<button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Dettaglio Excel</h4>
        
      </div>
       <div class="modal-body">
       <div class="row">
       <div class="col-xs-12">
       <a class="btn btn-info pull-left disabled" onClick="reloadDrive()" id="reload_button">Ricarica</a>
         <a class="btn btn-success pull-right" onClick="scaricaPacchettoUploaded(filename);" title="Click per scaricare il file"><i class="fa fa-file-excel-o"></i></a>
         <a class="btn btn-danger pull-right disabled" id="save_button" onClick="updateMetadata()" style="margin-right:5px">Salva</a>
        	
       </div>
       </div>
       	<br><br>
        <div class="row">
       <div class="col-xs-12">
       <div id="content">
        
       </div>
       <div class="g-signin2" data-onsuccess="onSignIn" id="login_button"></div>
       </div>
       </div>
        		
  		 </div>
      <div class="modal-footer">


       
      </div>
    </div>
  </div>
</div>


<form id="nuovoRequisitoForm" name="nuovoRequisitoForm">
<div id="modalNuovoRequisito" class="modal fade" role="dialog" aria-labelledby="myLargeModal">
    <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
     <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Aggiungi Requisiti</h4>
      </div>
       <div class="modal-body">

        
      
      <div class="row">
<div class="col-sm-12">
<label>REQUISITI DOCUMENTALI</label>
</div>
</div>
 <div class="row">
<div class="col-sm-12">
 <table id="tabRequisitiDocumentaliModal" class="table table-bordered table-hover dataTable table-striped" role="grid" width="100%">
 <thead><tr class="active">

<th></th>
<th>ID</th>
<th>Codice</th>
<th>Descrizione</th>

 </tr></thead>
 
 <tbody>

</tbody>
 </table>  
</div>
</div>
       
       
             <div class="row">
<div class="col-sm-12">
<label>REQUISITI SANITARI</label>
</div>
</div>
 <div class="row">
<div class="col-sm-12">
 <table id="tabRequisitiSanitariModal" class="table table-bordered table-hover dataTable table-striped" role="grid" width="100%">
 <thead><tr class="active">

<th></th>
<th>ID</th>
<th>Descrizione</th>

 </tr></thead>
 
 <tbody>

</tbody>
 </table>  
</div>
</div>
       
       </div>
  		 
      <div class="modal-footer">
		<input id="id_req_documentali" name="id_req_documentali" type="hidden">
		<input id="id_req_sanitari" name="id_req_sanitari" type="hidden">
		<input type="hidden" id="id_intervento_req" name="id_intervento_req" value="${intervento.id }">
		<button class="btn btn-primary" type="submit">Salva</button> 
       
      </div>
    </div>
  </div>

</div>

</form>

 <div id="modalAttenzione" class="modal fade" role="dialog" aria-labelledby="myLargeModalLabel" data-keyboard="false" data-backdrop="static" >
    <div class="modal-dialog modal-sm" role="document">
    <div class="modal-content">
     <div class="modal-header">
	<button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Attenzione!</h4>
             </div>
       <div class="modal-body">
       <div class="row">
       <div class="col-xs-12">
      	
       </div>
       </div>
     	 La quantità assegnata inserita supera la quantità totale!
        
        		
  		 </div>
      <div class="modal-footer">

		<button class="btn btn-default pull-right" onClick="$('#modalAttenzione').modal('hide')">OK</button>
       
      </div>
    </div>
  </div>
</div>



 <div id="myModalMod" class="modal fade" role="dialog" aria-labelledby="myLargeModalLabel">
    <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
     <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Strumento</h4>
      </div>
       <div class="modal-body">

        <div class="nav-tabs-custom">
            <ul class="nav nav-tabs">
              <li class="active"><a href="#dettaglio" data-toggle="tab" aria-expanded="true" onclick="" id="dettaglioTab">Dettaglio Strumento</a></li>
              <li class=""><a href="#misure" data-toggle="tab" aria-expanded="false" onclick="" id="misureTab">Misure</a></li>
       <!--        <li class=""><a href="#prenotazione" data-toggle="tab" aria-expanded="false" onclick="" id="prenotazioneTab">Stato Prenotazione</a></li> -->
        
 		<c:if test="${userObj.checkPermesso('MODIFICA_STRUMENTO_METROLOGIA')}">
               <li class=""><a href="#modifica" data-toggle="tab" aria-expanded="false" onclick="" id="modificaTab">Modifica Strumento</a></li>
		</c:if>		
		 <li class=""><a href="#documentiesterni" data-toggle="tab" aria-expanded="false" onclick="" id="documentiesterniTab">Documenti esterni</a></li>
             </ul>
            <div class="tab-content">
              <div class="tab-pane active" id="dettaglio">

    			</div> 

              <!-- /.tab-pane -->
             
			  <div class="tab-pane" id="misure">
                

         
			 </div> 


              <!-- /.tab-pane -->


               		<c:if test="${userObj.checkPermesso('MODIFICA_STRUMENTO_METROLOGIA')}">
              
              			<div class="tab-pane" id="modifica">
              

              			</div> 
              		</c:if>		
              		
              		<div class="tab-pane" id="documentiesterni">
              

              			</div> 
              
            </div>
            <!-- /.tab-content -->
          </div>
    
        
        
        
        
  		<div id="empty" class="testo12"></div>
  		 </div>
      <div class="modal-footer">
       <!--  <button type="button" class="btn btn-primary" onclick="approvazioneFromModal('app')"  >Approva</button>
        <button type="button" class="btn btn-danger"onclick="approvazioneFromModal('noApp')"   >Non Approva</button> -->
      </div>
    </div>
  </div>
</div>

<form id="formAssegnaRisorsa" name="formAssegnaRisorsa">
 <div id="modalRisorse" class="modal fade" role="dialog" aria-labelledby="myLargeModalsaveStato">
   
    <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
     <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Lista Risorse</h4>
      </div>
       <div class="modal-body">      
       <div class="row">
       <div class="col-xs-12">
       <label>Seleziona risorsa </label>
       
        <div class="row">
        <div class="col-xs-12">
       <button class="btn btn-primary pull-left" type="button" id="risorse_requisiti_btn" disabled onclick="assegnaRisorsa('${intervento.id}',0)"> Risorse con requisiti</button>
       <button class="btn btn-primary pull-left" type="button" style="margin-left:5px"id="risorse_tutte_btn"  onclick="assegnaRisorsa('${intervento.id}', 1)"> Tutte le risorse</button>
        </div>
        </div><br>
       <div class="row">
        <div class="col-xs-12">
        <table id="tabRisorse" class="table table-bordered table-hover dataTable table-striped" role="grid" width="100%">
        <thead>
        <tr>
      	<th></th>
        <th>ID</th>
        <th style="max-width:100px">Nominativo</th>
 		<th style="min-width:100px">Data</th>
        <th>Azioni</th>
        </tr>
        </thead>
        <tbody>
        
        </tbody>
        
        </table>

        </div>
	
      	</div>
      
       </div>
       
       </div> 
       

   
      	</div>
      <div class="modal-footer">
  
  <input type="hidden" value="${intervento.id }" id="id_intervento_ris" name="id_intervento_ris">
  <input type="hidden" id="id_risorsa" name="id_risorsa"> 
   <input type="hidden"  id="id_int_risorsa" name="id_int_risorsa"> 
  

<button class="btn btn-primary" type="submit" >Salva</button>
		<a class="btn btn-primary" onclick="$('#modalRisorse').modal('hide')" >Chiudi</a>
      </div>
    </div>
  </div>
  </div>
  
  </form>
  
  
  
  <div id="modalRequisiti" class="modal fade" role="dialog" aria-labelledby="myLargeModalsaveStato">
   
    <div class="modal-dialog modal-md" role="document">
    <div class="modal-content">
     <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Requisiti Risorsa</h4>
      </div>
       <div class="modal-body">      
       <div class="row">
       <div class="col-xs-12">
       <label>REQUISITI DOCUMENTALI</label>
       <div id="content_requisiti_doc"></div>
       
       </div>
       
       </div> 
       
        <div class="row">
       <div class="col-xs-12">
       <label>REQUISITI SANITARI</label>
       <div id="content_requisiti_san"></div>
       
       </div>
       
       </div> 
   
      	</div>
      <div class="modal-footer">
  

		<a class="btn btn-primary" onclick="$('#modalRequisiti').modal('hide')" >Chiudi</a>
      </div>
    </div>
  </div>
	</div>

<form id="formFirmaClienteCheck" name="formFirmaClienteCheck">
  <div id="myModalFirmeCliente" class="modal fade" role="dialog" aria-labelledby="myLargeModalsaveStato"  data-backdrop="static" >
   
    <div class="modal-dialog modal-md" role="document">
    <div class="modal-content">
     <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">È stata rilevata una firma cliente, scegli il nominativo e la firma da caricare</h4>
      </div>
       <div class="modal-body">       
      	
      	<div id="content_firme"></div>
      	
      	</div>
      <div class="modal-footer">

		<input type="hidden" name="nome_pack" value="${intervento.nomePack }">
		<button class="btn btn-primary" type="submit" >Salva</button>
      </div>
    </div>
  </div>

</div>
</form>

   <div id="myModalDownloadSchedaConsegna" class="modal fade" role="dialog" aria-labelledby="myLargeModalLabel">
   
   <div id="myModalConfirm" class="modal fade" role="dialog">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h4 class="modal-title">Conferma</h4>
      </div>
      <div class="modal-body">
        <p id="myModalConfirmContent"></p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-default" data-dismiss="modal">No</button>
        <button type="button" id="btnConfirmYes" class="btn btn-primary">Sì</button>
      </div>
    </div>
  </div>
</div>
   
    <div class="modal-dialog modal-sm" role="document">
        <div class="modal-content">
    
    <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Scheda Consegna</h4>
      </div>
    <div class="modal-content">
       <div class="modal-body" id="myModalDownloadSchedaConsegnaContent">
 <form name="scaricaSchedaConsegnaForm" method="post" id="scaricaSchedaConsegnaForm" action="#">
        <div class="form-group">
		  <label for="notaConsegna">Consegna di:</label>
		  <textarea class="form-control" rows="5" name="notaConsegna" id="notaConsegna">${defaultNotaConsegna}</textarea>
		</div>
		
		<div class="form-group">
		  <label for="notaConsegna">Cortese Attenzione di:</label>
		  <input class="form-control" id="corteseAttenzione" name="corteseAttenzione" />
		</div>
		
      <fieldset class="form-group">
		  <label for="gridRadios">Stato Intervento:</label>
         <div class="form-check">
          <label class="form-check-label">
            <input class="form-check-input" type="radio" name="gridRadios" id="gridRadios1" value="0" checked="checked">
            CONSEGNA DEFINITIVA
           </label>
        </div>
        <div class="form-check">
          <label class="form-check-label">
            <input class="form-check-input" type="radio" name="gridRadios" id="gridRadios2" value="1">
            STATO AVANZAMENTO
          </label>

      </div>
    </fieldset>	     
</form>   
  		 </div>
      
    </div>
     <div class="modal-footer">

     <button class="btn btn-default pull-left" onClick="scaricaSchedaConsegna('${utl:encryptData(intervento.id)}')"><i class="glyphicon glyphicon-download"></i> Download Scheda Consegna</button>
   
    	
    </div>
  </div>
    </div>

</div>
  
  
   <div id="myModalInvioPacchetoCliente" class="modal fade" role="dialog" aria-labelledby="myLargeModalLabel">
   
   <div id="myModalConfirm" class="modal fade" role="dialog">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h4 class="modal-title">Conferma</h4>
      </div>
      <div class="modal-body">
        <p id="myModalConfirmContent"></p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-default" data-dismiss="modal">No</button>
        <button type="button" id="btnConfirmYes" class="btn btn-primary">Sì</button>
      </div>
    </div>
  </div>
</div>
   
    <div class="modal-dialog modal-sm" role="document">
        <div class="modal-content">
    
    <div class="modal-header">
        <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        <h4 class="modal-title" id="myModalLabel">Scheda Consegna Cliente</h4>
      </div>
    <div class="modal-content">
       <div class="modal-body" id="myModalDownloadSchedaConsegnaContent">
 <form name="scaricaSchedaConsegnaClienteForm" method="post" id="scaricaSchedaConsegnaClienteForm" action="#">
        <div class="form-group">
		  <label for="notaConsegna">Consegna di:</label>
		  <textarea class="form-control" rows="5" name="notaConsegnaCliente" id="notaConsegnaCliente">${defaultNotaConsegna}</textarea>
		</div>
		
		<div class="form-group">
		  <label for="notaConsegnaCliente">Cortese Attenzione di:</label>
		  <input class="form-control" id="corteseAttenzione" name="corteseAttenzione" />
		</div>
		
		
	<div class="form-group">
    <label>Email Cliente:</label><br>
    <label><small>Per inserire più email, usare il separatore  " ; "</small></label>

    <textarea class="form-control"
              id="emailCliente"
              name="emailCliente"
              rows="3">${email_contatto}</textarea>
</div>

		
		
      <fieldset class="form-group">
		  <label for="gridRadios">Stato Intervento:</label>
         <div class="form-check">
          <label class="form-check-label">
            <input class="form-check-input" type="radio" name="gridRadios" id="gridRadios1" value="0" checked="checked">
            CONSEGNA DEFINITIVA
           </label>
        </div>
        <div class="form-check">
          <label class="form-check-label">
            <input class="form-check-input" type="radio" name="gridRadios" id="gridRadios2" value="1">
            STATO AVANZAMENTO
          </label>

      </div>
    </fieldset>	   
    <div class="form-check">
       	<input type="checkbox" id="check_allegato"><label style="margin-left:5px">Aggiungi Allegati Misure</label>
       </div>
    
    
      
</form>   
  		 </div>
      
    </div>
     <div class="modal-footer">

     <button class="btn btn-default pull-left" 
    onclick="if(validaEmailClienti()) avviaEInvia('${intervento.id}')">
    <i class="glyphicon glyphicon-download"></i> Invio Pacchetto Cliente
</button>
   
    	
    </div>
  </div>
    </div>

</div>
  
  <div id="modalCaricamento" class="modal fade" role="dialog" data-backdrop="static" data-keyboard="false">
  <div class="modal-dialog modal-lg" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h4 class="modal-title">Invio in corso...</h4>
      </div>
      <div class="modal-body" style="text-align:center; padding: 50px 40px;">
        <p id="testoCaricamento" style="margin-bottom: 30px; color: #555; font-size: 16px;">Preparazione pacchetto cliente...</p>
        <div style="background:#e0e0e0; border-radius:10px; height:28px; width:80%; margin: 0 auto;">
          <div id="barraInterna" style="height:28px; width:0%; background:#27ae60; border-radius:10px; transition: width 0.2s ease;"></div>
        </div>
        <p id="percentualeCaricamento" style="margin-top:16px; font-weight:500; font-size:18px; color:#27ae60;">0%</p>
       
      <button id="btnOkCaricamento" 
        onclick="chiudiModaleCaricamento()" 
        class="btn" 
        style="display:none; margin: 20px auto 0; padding: 8px 40px; font-size:16px;">
  OK
</button>
<button id="btnInviaReport"
        class="btn btn-primary"
        style="display:none;"
        title="Click per inviare il report dell'errore"
        onClick="sendReport()">
    Invia Report
</button>
      </div>
    </div>
  </div>
</div>
  
  
  
  <div class="modal fade" id="modalErroreDate" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-sm" role="document">
        <div class="modal-content">

            <div class="modal-header bg-danger">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title">Attenzione</h4>
            </div>

            <div class="modal-body">
                <p id="messaggioErroreDate"></p>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn btn-primary btn-sm" data-dismiss="modal">
                    OK
                </button>
            </div>

        </div>
    </div>
</div>
  
  
  
  

     <div id="errorMsg"><!-- Place at bottom of page --></div> 
  

</section>
   
  </div>
  <!-- /.content-wrapper -->



	
  <t:dash-footer />
  

  <t:control-sidebar />
   

</div> 
<!-- ./wrapper -->

</jsp:attribute>


<jsp:attribute name="extra_css">
<style>

 .legend {
  display: flex;
}

.legend-item {
  display: flex;
  align-items: center;
  margin-right: 10px;
}

.legend-color {
  width: 20px;
  height: 20px;
}

.legend-label {
  margin-left: 5px;
}

</style>

	<link rel="stylesheet" href="https://cdn.datatables.net/select/1.2.2/css/select.dataTables.min.css">

</jsp:attribute>

<jsp:attribute name="extra_js_footer">


<script src="plugins/jqueryuploadfile/js/jquery.fileupload.js"></script>
<script src="plugins/jqueryuploadfile/js/jquery.fileupload-process.js"></script>
<script src="plugins/jqueryuploadfile/js/jquery.fileupload-validate.js"></script>
<script src="plugins/jqueryuploadfile/js/jquery.fileupload-ui.js"></script>
<script src="plugins/fileSaver/FileSaver.min.js"></script>
<script type="text/javascript" src="plugins/datepicker/locales/bootstrap-datepicker.it.js"></script> 
<script type="text/javascript" src="plugins/datejs/date.js"></script>
<script src="https://cdn.datatables.net/select/1.2.2/js/dataTables.select.min.js"></script>
 <script type="text/javascript" src="//cdnjs.cloudflare.com/ajax/libs/Chart.js/2.7.0/Chart.js"></script>
  <script type="text/javascript" src="js/customCharts.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/bootbox.js/5.5.2/bootbox.min.js"></script>
  <script type="text/javascript">
      function handleClientLoad() {
        
       gapi.load('client:auth2', initClient);
    	//  gapi.load('auth2', initClient);
    	
      }

    	  var SCOPES = 'https://www.googleapis.com/auth/drive https://www.googleapis.com/auth/spreadsheets';
    	  var DISCOVERY_DOCS = ["https://sheets.googleapis.com/$discovery/rest?version=v4", "https://www.googleapis.com/discovery/v1/apis/drive/v3/rest"];
    //  var authorizeButton = document.getElementById('authorize_button');
   //   var signoutButton = document.getElementById('signout_button');
      
      function initClient() {
        // Initialize the client with API key and People API, and initialize OAuth with an
        // OAuth 2.0 client ID and scopes (space delimited string) to request access.

        gapi.client.init({
            apiKey: 'AIzaSyCuBQxPwqQMTjowOqSX4z-7wZtgZDXNaVI', 
            discoveryDocs: DISCOVERY_DOCS,
            clientId: '216350127588-dtil9fga1da0dm9op8r9e34o6pv5hqkt.apps.googleusercontent.com',
       		scope: SCOPES
  
        }).then(function () {
          // Listen for sign-in state changes.
         
          gapi.auth2.getAuthInstance().isSignedIn.listen(updateSigninStatus);
          
          updateSigninStatus(gapi.auth2.getAuthInstance().isSignedIn.get());
         // authorizeButton.onclick = handleAuthClick;
         // signoutButton.onclick = handleSignOutClick;
        }, function(reason) {
          console.log('Error: ' + reason.result.error.message);
        });
      }

      function updateSigninStatus(isSignedIn) {
        // When signin status changes, this function is called.
        // If the signin status is changed to signedIn, we make an API call.
        if (isSignedIn) {
        	
        	$('#save_button').removeClass("disabled");
        	$('#reload_button').removeClass("disabled");
         
         //authorizeButton.style.display = 'none';
       //   signoutButton.style.display = 'block';
         
        }else{
        	$('#save_button').addClass("disabled");
        	$('#reload_button').addClass("disabled");
     //   	authorizeButton.style.display = 'block';
       //     signoutButton.style.display = 'none';
        }
      }
      
      function handleAuthClick(event) {
          gapi.auth2.getAuthInstance().signIn();
          $('#modalDrive').modal('hide');
        }

      function handleSignOutClick(event) {
        gapi.auth2.getAuthInstance().signOut();
      }


       
      function uploadDrive(file, nome_file){
    	  
    	  var metadata = {
    	      'name': nome_file, // Filename at Google Drive
    	      //'mimeType': 'application/vnd.ms-excel',
    	      'mimeType': 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
    	     	 
    	  }; 
    	  
    	/*   if(!gapi.auth2.getAuthInstance().isSignedIn.get()){
    		  gapi.auth2.getAuthInstance().signIn();
    		  
    	  } */
    	  if(!gapi.auth2.getAuthInstance().isSignedIn.get()){
    		 // <div class="g-signin2" data-width="300" data-height="200" data-longtitle="true">
    		  //$('#content').html('Attenzione! Per visualizzare e modificare il file Excel è necessario accedere a Google!');
    		
    		  $('#content').html("Attenzione! Per visualizzare e modificare il file Excel è necessario accedere a Google! <a class='btn btn-info' onClick='handleAuthClick()'><i class='fa fa-google'></i> Accedi</a>");
    		  $('#modalDrive').modal();
    	  }else{
    		  $('#content').html("");
    	  }
    		 
    	  
    	  var x =   gapi.auth2.getAuthInstance().currentUser.get();
			
    	 
	    	  var accessToken = gapi.auth.getToken().access_token; // Here gapi is used for retrieving the access token.
	    	  var form = new FormData();
	    	  form.append('metadata', new Blob([JSON.stringify(metadata)], {type: 'application/json'}));
	    	  form.append('file', file);
	
	    	  var xhr = new XMLHttpRequest();
	    	  xhr.open('post', 'https://www.googleapis.com/upload/drive/v3/files?uploadType=multipart&fields=*');
	    	     	  
	    	  xhr.setRequestHeader('Authorization', 'Bearer ' + accessToken);
	    	  xhr.responseType = 'json';
	    	  xhr.onload = () => {
	    		  
	  	      	  listFiles(nome_file);
	    	    
	    	  };
	    	
	    	  xhr.send(form);
     	 
      }
      
      var id;
      var filename;
      
      function listFiles(nome_file) {
          gapi.client.drive.files.list({
            'pageSize': 10,           
            'fields': "*"
          }).then(function(response) {
           
            var list = response.result.files;
           
            var file = [];
            
           for(var i = 0;i<list.length;i++){
        	   if(list[i].name.split(".")[0] == nome_file.split(".")[0] ){        		  
        		  file.push(list[i]);
        	   }
           }
   
           file.sort(function(a, b) {
          	    var dateA = new Date(a.modifiedTime); 
          	    var dateB = new Date(b.modifiedTime);
          	    return dateB - dateA;
          	});
             
             var iframe = [
	      	        '<iframe ',
	      	        'src="https://docs.google.com/viewer?&authuser=0&srcid=',
	      	       file[0].id,
	      	    	'&amp;pid=explorer&a=v&chrome=false&embedded=true" height="520" width="100%"></iframe>'
	      	      ].join('');  

   	      $('#content').html($(iframe));
   	      
   	      filename = nome_file;
   	      id = file[0].id;
   	      $('#modalDrive').modal();

          }, function(reason) {
              console.log('Error: ' + reason.result.error.message);
          });
        }
      


function reloadDrive()   {
	

	listFiles(filename);

}   
      
    </script>

    <script async defer src="https://apis.google.com/js/api.js"
      onload="this.onload=function(){};handleClientLoad()"
      onreadystatechange="if (this.readyState === 'complete') this.onload()">
    </script>
 

 <script type="text/javascript">
 
 
 
 
 function getFileToUpload(filename) {
	  
	    var location = './images/temp/'+filename;
	    var blob = null;
	    var xhr = new XMLHttpRequest();
	    xhr.open("GET", location, true);
	    xhr.onreadystatechange = function () {
	        if (xhr.readyState == XMLHttpRequest.DONE) {
	            var blob = xhr.response;
	            var file = new File([blob], filename, { type: '', lastModified: Date.now() });
	            uploadDrive(file, filename);
	        }
	    }
	    xhr.responseType = "blob";
	    xhr.send();
	    
	}
 
 
 function gestisciFile(nome_file){
	 filename = nome_file;
	 if(nome_file.endsWith("xls")||nome_file.endsWith("xlsx")||nome_file.endsWith("xlsm")||nome_file.endsWith("xlsxm")){		 
		 pacchettoExcel(nome_file);
	 }else{
		 scaricaPacchettoUploaded(nome_file);
	 }
	  
 }
 

 
 function deleteFileDrive(){
	  var request = gapi.client.drive.files.delete({
		    'fileId': id
		  });
		  request.execute(function(resp) { }); 

 }
 
 function downloadGDriveFile (file) {
	 
	 if(file.webContentLink!=null){
		 var link = file.webContentLink;
	
		 sostituisciExcelPacchetto(link, filename);
		 
	 }else{
		 scaricaPacchettoUploaded(filename);
	 }
	
}

	$('#modalDrive').on("hidden.bs.modal", function(){	
	        //  updateMetadata();
		deleteFileDrive();
	})
	
	
	
 
	function updateMetadata(){
		
		 gapi.client.drive.permissions.create({
		      fileId: id,
		    	  resource:{
		          role:"reader",
		          type:"anyone"
		      }}).then(function(err,result){
		        if(err){ console.log(err);
		        var request = gapi.client.drive.files.get({'fileId': id, "fields":"*"});
		    		request.execute(downloadGDriveFile);
		        }
		      });
	}
	
 
 function modalNuovaMisura(){
	 $('#modalNuovaMisura').modal();
 }
 
 $('#fileupload_certificato').change(function(){
	$('#label_certificato').html($(this).val().split("\\")[2]);
	 
 });
 
 
 $('#fileupload_excel').change(function(){
		$('#label_excel').html($(this).val().split("\\")[2]);
		 
	 });
 
 $('#fileupload_cond_amb').change(function(){
		$('#label_cond_amb').html($(this).val().split("\\")[2]);
		 
	 });
 
 $('#fileupload_firma').change(function(){
		$('#label_firma').html($(this).val().split("\\")[2]);
		 
	 });
 fileupload_firma

 $('#formNuovaMisura').on('submit', function (e) {
	    e.preventDefault();
	    
	    if ($('#nCertificato').val() == null || $('#nCertificato').val().trim() === '') {
	    	$('#nCertificato').closest('.col-xs-8').append(
	    	        '<span id="erroreCertificato" class="text-danger">Inserire il Numero Certificato</span>'
	    	    );
	    	    $('#nCertificato').focus();
	        return;
	    }
	
		
	    if ($('#id_strumento').val() != null && $('#id_strumento').val() !== '') {

	        if ($('#check_lat').is(':checked')) {
	            // Misura LAT eseguo i controlli
	            checkCertificatoVsExcelAndSubmit();
	        } else {
	            // Non LAT  submit diretto
	            submitNuovaMisura();
	        }

	    } else {
	        $('#myModalErrorContent').html("Attenzione! Nessuno strumento selezionato!");
	        $('#myModalError').removeClass();
	        $('#myModalError').addClass("modal modal-danger");
	        $('#myModalError').modal('show');
	    }
	});
 
 
 	function extractPostLAT(str, lengthToTake = null){
	    if(!str) return str; // stringa vuota  ritorna così
	    var cleanStr = str.replace(/\s/g,'').toUpperCase(); // rimuovo spazi e metto maiuscole

	    var latIndex = cleanStr.indexOf("LAT");
	    if(latIndex === -1) return str.toUpperCase(); // non trova LAT  ritorna originale normalizzata

	    if(lengthToTake === null){
	        // modalità certificato: calcolo lunghezza tra LAT+3 e primo "/"
	        var slashIndex = cleanStr.indexOf("/", latIndex);
	        if(slashIndex === -1) slashIndex = cleanStr.length;
	        var sub = cleanStr.substring(latIndex + 3, slashIndex);
	        return sub.toUpperCase(); 
	    } else {
	        // modalità file: prendo substring di lunghezza lengthToTake dopo LAT
	        return cleanStr.substring(latIndex + 3, latIndex + 3 + lengthToTake).toUpperCase();
	    }
	}
 
 	function checkCertificatoVsExcelAndSubmit() {

 	    var nCertificato = $.trim($('#nCertificato').val());
 	    var labelExcel   = $.trim($('#label_excel').text());
 	    var siglaLat     = getLatMasterSigla();

 	    if (!nCertificato || !labelExcel) {
 	        submitNuovaMisura();
 	        return;
 	    }

 	    // ---- CONFRONTO CERTIFICATO vs FILE ----
 	    var certSub = extractPostLAT(nCertificato);
 	    var lenSub  = certSub.length;
 	    var fileSub = extractPostLAT(labelExcel, lenSub);

 	    var matchCertVsFile = (certSub === fileSub);

 	    // ---- CONFRONTO CERTIFICATO vs SIGLA ----
 	    var matchCertVsSigla = true;
 	    if (siglaLat) {
 	        matchCertVsSigla = certSub.indexOf(siglaLat.toUpperCase()) === 0;
 	    }

 	    // ---- SE TUTTO OK ----
 	    if (matchCertVsFile && matchCertVsSigla) {
 	        submitNuovaMisura();
 	        return;
 	    }

 	    // ---- COSTRUZIONE MESSAGGIO UNICO ----
 	    var messages = [];

 	    if (!matchCertVsFile) {
 	        messages.push(
 	            "Il numero di certificato (<b>" + nCertificato + "</b>) " +
 	            "non corrisponde al nome del file Excel (<b>" + labelExcel + "</b>)"
 	        );
 	    }

 	    if (!matchCertVsSigla) {
 	        messages.push(
 	            "Il numero di certificato (<b>" + certSub + "</b>) " +
 	            "non è coerente con la sigla LAT Master selezionata (<b>" + siglaLat + "</b>)"
 	        );
 	    }

 	    var finalMessage = messages.join("<br><br>") + "<br><br>Vuoi proseguire comunque?";

 	    // ---- BOOTBOX ----
 	    bootbox.confirm({
 	        title: "Attenzione!",
 	        message: finalMessage,
 	        buttons: {
 	            confirm: { label: 'Sì', className: 'btn-primary' },
 	            cancel:  { label: 'No', className: 'btn-default' }
 	        },
 	        callback: function (result) {
 	            if (result) submitNuovaMisura();
 	        }
 	    });
 	}
 
 function showConfirm(message, onYes){

	    // chiudo la modale principale
	    $('#modalNuovaMisura').modal('hide');

	    $('#myModalConfirmContent').html(message);

	    // attendo che sia completamente chiusa
	    $('#modalNuovaMisura').one('hidden.bs.modal', function () {

	        $('#myModalConfirm').modal({
	            backdrop: 'static',
	            keyboard: false
	        });

	    });

	    $('#btnConfirmYes').off('click').on('click', function(){
	        $('#myModalConfirm').modal('hide');

	        // riapro la principale solo se serve
	        if (typeof onYes === 'function') {
	            onYes();
	        }
	    });
	}
 
 function selezionaStrumentoModal(){
	    var lat_master_rif = $('#lat_master_rif').val();
	    console.log("lat master_rif  " + lat_master_rif);

	    dataString = "action=lista_strumenti_campione&id_cliente=${intervento.id_cliente}&id_sede=${intervento.idSede}";
	    
	    exploreModal("listaStrumentiSedeNew.do", dataString, "#strumenti_content");
	    
	    $('#modalStrumenti').one('shown.bs.modal', function () {
	        if ($.fn.DataTable.isDataTable('#tabStrumentiCampioni')) {
	            $('#tabStrumentiCampioni').DataTable().columns.adjust().draw();
	        }
	    });
	    
	    $('#modalStrumenti').modal();
	}
 
 
 function selezionaStrumento2(){
	 $('#id_strumento').val($('#selected').val());
	 $('#modalStrumenti').modal('hide');
	 console.log( $('#selectedFreq').val());
	 $('#label_strumento').html("ID Strumento: "+$('#selected').val()+ " - Matricola:"+$('#selectedMatricola').val());
	 $('#freq_sel').val($('#selectedFreq').val());
 }
 
 
 function selezionaStrumento() {

	    var lat_master_rif = $('#lat_master_rif').val();
	    console.log("lat master_rif  " + lat_master_rif);

	    $('#id_strumento').val($('#selected').val());

	    var dataObj = {};
	    dataObj.lat_master_rif = lat_master_rif;
	    dataObj.id_strumento = $('#selected').val(); 

	    $.ajax({
	        type: "POST",
	        url: "listaStrumentiSedeNew.do?action=controllo_tipo_strumento",
	        data: dataObj,
	        dataType: "json",

	        success: function (data, textStatus) {
	            if (data.success) {

	                $('#modalStrumenti').modal('hide');

	                console.log($('#selectedFreq').val());

	                $('#label_strumento').html(
	                    "ID Strumento: " + $('#selected').val() +
	                    " - Matricola:" + $('#selectedMatricola').val()
	                );

	                $('#freq_sel').val($('#selectedFreq').val());

	            } else {
	            	var Lat = $('#LAT').val()
	                pleaseWaitDiv.modal('hide');

	                $('#myModalErrorContent').html(
	                        "Attenzione! Il tipo strumento selezionato (" + data.denominazioneStrumento +
	                        ") non è compatibile con la misura LAT selezionata. \n Controllare Tipo Strumento!"
	                    );
	                $('#myModalError').removeClass();
	                $('#myModalError').addClass("modal modal-danger");
	                $('#report_button').hide();
	                $('#visualizza_report').hide();
	                $('#myModalError').modal('show');
	            }
	        },

	        error: function (data, textStatus) {

	            pleaseWaitDiv.modal('hide');

	            $('#myModalYesOrNo').modal('hide');

	            $('#myModalErrorContent').html(data.messaggio);

	            $('#myModalError').removeClass();
	            $('#myModalError').addClass("modal modal-danger");

	            $('#report_button').show();
	            $('#visualizza_report').show();

	            $('#myModalError').modal('show');
	        }
	    });
	}
 
 function inserisciSede(id_intervento){
	 
	 $("#myModalCambiaSede").modal();
 }
 
 $("#nome_sede_button").on('click', function(){
	 
	 var nome_sede = $("#nome_sede_new").val();
	 var id_intervento = '${intervento.id}';
	inserisciNuovaSede(nome_sede, id_intervento);	
	 
 })
 
 
 

 
	var statoStrumentiJson = ${statoStrumentiJson};
	var tipoStrumentiJson = ${tipoStrumentiJson};
	var denominazioneStrumentiJson = ${denominazioneStrumentiJson};
	var freqStrumentiJson = ${freqStrumentiJson};
	var repartoStrumentiJson = ${repartoStrumentiJson};
	var utilizzatoreStrumentiJson = ${utilizzatoreStrumentiJson};
 
	var userCliente = ${userCliente};
	
	var myChart1 = null;
	var myChart2 = null;
	var myChart3 = null;
	var myChart4 = null;
	var myChart5 = null;
	var myChart6 = null;
	
	
	var columsDatatables = [];
	 
	$("#tabPM").on( 'init.dt', function ( e, settings ) {
	    var api = new $.fn.dataTable.Api( settings );
	    var state = api.state.loaded();
	 
	    if(state != null && state.columns!=null){
	    		console.log(state.columns);
	    
	    columsDatatables = state.columns;
	    }
	    
	    $('#tabPM thead th').each( function () {
	     	if(columsDatatables.length==0 || columsDatatables[$(this).index()]==null ){columsDatatables.push({search:{search:""}});}
	        var title = $('#tabPM thead th').eq( $(this).index() ).text();
	        $(this).append( '<div><input class="inputsearchtable" style="width:100%" type="text"  value="'+columsDatatables[$(this).index()].search.search+'"/></div>');
	    } );

	} );
	
	function saveDuplicati(){
		
		 if($('#non_sovrascrivere').is( ':checked' ) && $('#note_lat').val()==''){
			 
			  $('#myModalErrorContent').html("Attenzione! Inserisci le note!");
		  		$('#myModalError').removeClass();
				$('#myModalError').addClass("modal modal-danger");
				$('#myModalError').modal('show');	
		 }else{
				if($('#isDuplicato').val()==1){
					saveDuplicatiFromModalNuovaMisura();
				}else{
					if($('#non_sovrascrivere').is( ':checked' )){
						saveDuplicatiFromModal(1);
					}else{
						saveDuplicatiFromModal();
					}
					
				}
		 }
	}
	
	$('#formFirmaCliente').on('submit',function(e){
	    e.preventDefault();
	    saveFirmaCliente();
	});    
	
	
	$('#formFirmaClienteCheck').on('submit',function(e){
	    e.preventDefault();	   
	    
	    var selected = false;
	    $(".check_firma_cliente").each(function(item){
	    	if($(this).prop('checked')){
	    		selected = true;
	    	}
	    });

	    
	    if(selected){
	    	callAjaxForm('#formFirmaClienteCheck','caricaPacchetto.do?action=firma_cliente');
	    }else{
	  	  $('#myModalErrorContent').html("Seleziona una firma!");
	  		$('#myModalError').removeClass();
			$('#myModalError').addClass("modal modal-danger");
			$('#myModalError').modal('show');	
	    }
	    
	});    
	
	function getLatMasterSigla() {
	    return $('#lat_master').find(':selected').data('sigla') || null;
	}
	
	
	   $('#check_lat').on('ifClicked',function(e){
		
			 if($('#check_lat').is( ':checked' )){
				
				$('#check_lat').iCheck('uncheck');
				$('#lat_master').attr("disabled", true);
				$('#lat_master').attr("required", false);
				$('#lat_master').val(0).change();
				 $('#nCertificato').val('');
				 $('#nCertificato').prop('required', false);
			 }else{
				
				$('#check_lat').iCheck('check');				
				$('#lat_master').attr("disabled", false);
				$('#lat_master').attr("required", true);
				 $('#nCertificato').prop('required', true);
			 }

		 });   
	
	var firmaCliente = false;
	
	
	
	var columsDatatables2 = [];
	  
	$("#tabAttivita").on( 'init.dt', function ( e, settings ) {
	    var api = new $.fn.dataTable.Api( settings );
	    var state = api.state.loaded();
	 
	    if(state != null && state.columns!=null){
	    		console.log(state.columns);
	    
	    columsDatatables2 = state.columns;
	}
	    $('#tabAttivita thead th').each( function () {
	     	if(columsDatatables2.length==0 || columsDatatables2[$(this).index()]==null ){columsDatatables2.push({search:{search:""}});}
	    	  var title = $('#tabAttivita thead th').eq( $(this).index() ).text();
	    //	  $(this).append( '<div><input class="inputsearchtable" style="width:100%" type="text"   value="'+columsDatatables2[$(this).index()].search.search+'"/></div>');
	    	  
	    	  if($(this).index()!=0 && $(this).index()!=1 && $(this).index()!=7){
			    	$(this).append( '<div><input class="inputsearchtable" style="width:100%"  value="'+columsDatatables2[$(this).index()].search.search+'" type="text" /></div>');	
		    	}
		    	else if($(this).index() ==1){
		    	  	$(this).append( '<input class="pull-left" id="checkAll" type="checkbox" />');
		      }
		    	 $('#checkAll').iCheck({
		             checkboxClass: 'icheckbox_square-blue',
		             radioClass: 'iradio_square-blue',
		             increaseArea: '20%' // optional
		           }); 
	    	  
	    	  
	    	  
	    	} );

	} );
	
	
	$("#tabLogAttivita").on( 'init.dt', function ( e, settings ) {
	    var api = new $.fn.dataTable.Api( settings );
	    var state = api.state.loaded();
	 
	    if(state != null && state.columns!=null){
	    		console.log(state.columns);
	    
	    columsDatatables = state.columns;
	    }
	    

	} );
	
	
	
	
	
/*  	$('#tabAttivita tbody').on( 'click', 'tr', function () {
	     
        if ( $(this).hasClass('selected') ) {
            $(this).removeClass('selected');
          
        }
        else {
        	tableCertificati.$('tr.selected').removeClass('selected');
            $(this).addClass('selected');
        }
        
        
    } ); */ 

    var array_quantita = [];
    function assegnaValore(id_input, quantita_totale){
    	
     	if(parseFloat($('#'+id_input).val())>quantita_totale){
    		//$('#'+id_input).val(quantita_totale);
    		
    		$('#modalAttenzione').modal();
    	} 
    	else if(parseFloat($('#'+id_input).val())<0){
    		$('#'+id_input).val(0);
    	}
    	array_quantita[id_input]=$('#'+id_input).val();

    }
	
    function replaceAll(str, cerca, sostituisci) {
    	  return str.split(cerca).join(sostituisci);
    	}
	
	function assegna(id_intervento){
		
		 var table = $("#tabAttivita").DataTable();
		 
		 var str = "";
		 var messaggio = "";	
		 var data = table.rows().data();
		 
		 var data = table.rows( { selected: true } ).data();
		 
		 for(var i = 0; i<data.length;i++){
			 var id = "quantita_"+data[i]['DT_RowId'].split("_")[1];
			 if( array_quantita[id]==null || array_quantita[id]== ''){					 
				 messaggio = "Inserire la quantità assegnata sulle attività selezionate!";		
				
			 }else{
				 //var descrizione = data[i][2].replaceAll("_","-").replaceAll(";","");
				 var descrizione = replaceAll(replaceAll(data[i][2],"_","-"),";","");
				 var note = replaceAll(replaceAll(data[i][3],"_","-"),";","");
				 //var note = data[i][3].replaceAll("_","-").replaceAll(";","");
				 var quantita_tot = data[i][5];		
				 var importo=data[i][7];
				 var quantita_ass = array_quantita[id]
				 var unita_misura = "";
				 if(data[i][4]!=null){
					 unita_misura =  data[i][4];
				 }
				 
				 str = str + descrizione + "_" + note + "_" +quantita_tot + "_" +quantita_ass + "_" +importo + "_"+unita_misura+";";			
			 } 	
		}
		

		 
		if(str == '' && messaggio ==''){
			$('#myModalErrorContent').html("Nessuna attività selezionata!");
		  	$('#myModalError').removeClass();
			$('#myModalError').addClass("modal modal-danger");	  
			$('#myModalError').modal('show');		
		}
		else if(messaggio !=''){
			$('#myModalErrorContent').html(messaggio);
		  	$('#myModalError').removeClass();
			$('#myModalError').addClass("modal modal-danger");	  
			$('#myModalError').modal('show');		
		}
		else{
			
			assegnaAttivita(str, id_intervento);
		}
	}
	
	
	
$('#non_sovrascrivere').on('ifClicked',function(e){
	
	 if($('#non_sovrascrivere').is( ':checked' )){
		$('#non_sovrascrivere_mis').val("0");
		 $('#listaDuplicati').show();
	
	 }else{
		 $('#non_sovrascrivere_mis').val("1");
		 $('#listaDuplicati').hide();
	 }

});  
	
	
	
	function openModalComunicazione(id_intervento, apertura_chiusura){
		
		
		$('#id_int').val(id_intervento);
		
		if(apertura_chiusura == 'apertura'){
			$('#label_chiusura').hide();
			$('#label_apertura').show();
		}else{
			$('#label_apertura').hide();
			$('#label_chiusura').show();
		}
		$('#apertura_chiusura').val(apertura_chiusura);
		$('#modalComunicazione').modal()
	}
	
	
	function cambiaStatoIntervento(id_intervento, comunicazione){
		
		if($('#apertura_chiusura').val() == 'apertura'){
			apriIntervento('${utl:encryptData(intervento.id)}',0,0, comunicazione)
		}else{
			chiudiIntervento('${utl:encryptData(intervento.id)}',0,0, comunicazione)
		}
		
		
	}
	
	 function formatDate(data){
			
		   var mydate = new Date(data);
		   
		   if(!isNaN(mydate.getTime())){
		   
			   str = mydate.toString("dd/MM/yyyy");
		   }			   
		   return str;	 		
	}
	
	 
	 
	 
	 function modalFirmeCliente(id_cliente, id_sede){
		 
		 firmaCliente = false;
		 
		 dataObj = {};
		 dataObj.id_cliente = id_cliente;
		 dataObj.id_sede = id_sede;
		 
		 callAjax(dataObj, "gestioneFirmaCliente.do?action=lista_firme_cliente", function(datab,textStatusb){
		 
			    	  	
	    	  var result =datab;
	    	  
	    	  if(result.success){
	    		  	    		 
	    		  var lista_firme = result.lista_firme;
					
	    		  var str_html = '<ul class="list-group list-group-bordered">';
	    		  
	    		  if(lista_firme.length>0){
	    			  for(var i = 0; i<lista_firme.length;i++){
		    			  
	  					str_html = str_html+'<li class="list-group-item"><div class="row"><div class="col-xs-10"><input onchange="checkfirma('+lista_firme[i].id+')" class="check_firma_cliente" type="checkbox" id="check_'+lista_firme[i].id+'" name="check_'+lista_firme[i].id+'">  <b>'+lista_firme[i].nominativo_firma+'</b> </div>'+
	  					'<div class="col-xs-2 pull-right"> <a class="btn btn-danger btn-xs  pull-right"style="margin-right:5px" href="gestioneFirmaCliente.do?action=download_firma&id_firma='+lista_firme[i].id+'"><i class="fa fa-arrow-down small"></i></a> </div>'+
	  					'<div class="col-xs-2 pull-right"> </div> '+
	  	                 ' </div>  </li>'
	  	    			    			  
	  	    		  }
	    			  
	    			  $('#content_firme').html(str_html+"</ul>");
		    		  
	    	   		  $('#myModalFirmeCliente').modal();
	    		  }else{
	    			  //str_html = str_html+'<li class="list-group-item">Nessuna firma presente</li>';
	    			  
	    			  $('#modalFirmaCliente').modal();
	    		  }
	    		 
	    	
	   			
	    	  }
	    	  });
	 }
	 
	 
	 
	 function checkfirma(id){
		 $(".check_firma_cliente").val(0);
		 $(".check_firma_cliente").attr('checked', false);
		 $("#check_"+id).prop('checked', true);
		 $("#check_"+id).val(1);
	 }
	 
	 
	 
	 function checkCertificati(id_intervento){
		 
		 dataObj ={}
		 dataObj.idIntervento = id_intervento;
		 
		 callAjax(dataObj, "scaricaSchedaConsegna.do", function(datab, textstatus){
			
			 
			 if(datab.successo){
				 scaricaSchedaConsegnaModal();
			 }else{
				 $('#myModalErrorContent').html("Attenzione! Uno o più certificati non sono stati approvati!");
					$('#myModalError').removeClass();
					$('#myModalError').addClass("modal modal-danger");

					$('#myModalError').modal('show');
			 }
			 
		 });
		 
	 }
	 
	 
	 function checkPosticipaSessione(id) {
		
			console.log("fuori fuori");
			
		    $.ajax({
		        url: "gestioneMisura.do?action=checkPosticipaSessione",
		        type: "POST",
		        data: { id: id},
		        dataType: "json",
		        success: function(datab) {
		            console.log("risposta:", datab);
		            if (datab.successo) {
		            	$('#myModalPosticipaSessione .modal-body p:eq(0)').html(
		            		    'La data di scadenza di questa sessione sarà posticipata al giorno:' +
		            		    '<br><strong style="font-size: 18px;">' + datab.scadenzaNew + '</strong>'
		            		);

		            		$('#myModalPosticipaSessione .modal-body p:eq(1)').html(
		            		    'Inviare una email di notifica ai seguenti indirizzi:' +
		            		    '<br><strong>' + datab.emailCliente + '</strong>'
		            		);

		            		$('#btnConfermaInvioPosticipo').attr(
		            		    'onclick',
		            		    "confermaPosticipaSessione('" + id + "','" + datab.scadenzaNew + "')"
		            		);

		                posticipaSessioneModal();
		                
		            } else {
		                $('#myModalErrorContent').html("Errore durante l'invalidazione della sessione!");
		                $('#myModalError').removeClass();
		                $('#myModalError').addClass("modal modal-danger");
		                $('#myModalError').modal('show');
		            }
		        },
		        error: function(xhr, status, error) {
		            console.log("Errore AJAX:", xhr.responseText, status, error);
		        }
		    });
		
		}
	 
	 function checkInvioPacchettoCliente(id_intervento, email, isPresent) {
		    let dataObj = {};
		    dataObj.idIntervento = id_intervento;
		    dataObj.emailCliente = email;

		    function esegui() {
		        callAjax(dataObj, "gestioneMisura.do?action=checkInvioPacchettoCliente", function(datab, textstatus) {
		            if (datab.successo) {
		                inviaPacchettoClienteModal();
		            } else {
		            	$('#myModalErrorContent').html(datab.messaggio || "Attenzione! Uno o più certificati non sono stati approvati!");
		                $('#myModalError').removeClass();
		                $('#myModalError').addClass("modal modal-danger");
		                $('#myModalError').modal('show');
		            }
		        });
		    }

		    if (isPresent) {
		        $('#modalClienteEsistente').modal('show');
		        $('#btnConfermaInvio').off('click').on('click', function() {
		            $('#modalClienteEsistente').modal('hide');
		            esegui();
		        });
		        return;
		    }

		    esegui();
		}
	 
	  
	 function invalidaSessione(idSessione, noteDisab) {
		    $.ajax({
		        url: "gestioneMisura.do?action=invalidaSessione",
		        type: "POST",
		        data: { idSessione: idSessione,
		        	noteDisab: noteDisab},
		        dataType: "json",
		        success: function(datab) {
		            console.log("risposta:", datab);
		            if (datab.successo) {
		            	chiudiModalInvalidaSessione();
		                $('#myModalInvalidaSessione').modal('show');
		                
		            } else {
		                $('#myModalErrorContent').html("Errore durante l'invalidazione della sessione!");
		                $('#myModalError').removeClass();
		                $('#myModalError').addClass("modal modal-danger");
		                $('#myModalError').modal('show');
		            }
		        },
		        error: function(xhr, status, error) {
		            console.log("Errore AJAX:", xhr.responseText, status, error);
		        }
		    });
		}
	 $('#btnChiudiEsito').on('click', function() {
		    $('#myModalInvalidaSessione').modal('hide');
		    location.reload();
		});
	 
	 function confermaPosticipaSessione(idSessione, scadenzaNew) {
		 var chkInviaEmail;
			if ($('#chkInviaEmail').is(':checked')) {
				chkInviaEmail = 1;
			} else {
				chkInviaEmail =0;
			}
		    $.ajax({
		        url: "gestioneMisura.do?action=posticipaSessione",
		        type: "POST",
		        data: { idSessione: idSessione,
		        	scadenzaNew: scadenzaNew,
		        	chkInviaEmail: chkInviaEmail},
		        dataType: "json",
		        success: function(datab) {
		            
		            if (datab.successo) {
		            	console.log("risposta:", datab.successo);
		            	chiudiModalPosticipaSessione();
		                $('#myModalInvalidaSessione').modal('show');
		                
		            } else {
		                $('#myModalErrorContent').html("Errore durante l'operazione!");
		                $('#myModalError').removeClass();
		                $('#myModalError').addClass("modal modal-danger");
		                $('#myModalError').modal('show');
		            }
		        },
		        error: function(xhr, status, error) {
		            console.log("Errore AJAX:", xhr.responseText, status, error);
		        }
		    });
		}
	  
		function openModalInvalidaSessione(){
			$('#myModalConfermaInvalidaSessione').modal('show');
	}
	
		  
		function chiudiModalInvalidaSessione(){
			$('#myModalConfermaInvalidaSessione').modal('hide');
	}
		
	 
		function chiudiModalPosticipaSessione(){
			$('#myModalPosticipaSessione').modal('hide');
	}
		
	 
	 
	 
    $(document).ready(function() {
    	
    	var t_doc = initRequisitiTable('#tabRequisitiDocumentaliModal')
    	var t_san = initRequisitiTable('#tabRequisitiSanitariModal')
    	 $('#nCertificato').prop('required', true);

    $('#data_misura, #data_emissione').on('change', function () {
    controllaDate();
});

    	function controllaDate() {

    	    var dataMisura = moment($('#data_misura').val(), "DD/MM/YYYY");
    	    var dataEmissione = moment($('#data_emissione').val(), "DD/MM/YYYY");

    	    if (!dataMisura.isValid() || !dataEmissione.isValid()) {
    	        return;
    	    }

    	    if (dataMisura.isAfter(dataEmissione)) {
    	    	 mostraErroreDate("La data di misura non può essere successiva alla data di emissione.");
    	    	    $('#data_emissione').val('');
    	    	    return;
    	    }

    	    if (dataEmissione.diff(dataMisura, 'days') > 5) {
    	    	 mostraErroreDate("Tra la data di misura e la data di emissione non possono trascorrere più di 5 giorni.");
    	    	    $('#data_emissione').val('');
    	    	    return;
    	    }
    	}
    	
    	
    	function mostraErroreDate(messaggio) {
    	    $('#messaggioErroreDate').text(messaggio);
    	    $('#modalErroreDate').modal('show');
    	}

function parseData(data) {
    var parti = data.split('/');
    return new Date(parti[2], parti[1] - 1, parti[0]);
}
    	
    	$('#lat_master').on('change', function () {
        var rif = $('#lat_master option:selected').data('rif');
        var siglaCertificato = "00283LAT" + $('#lat_master option:selected').data('sigla');
       

        $('#lat_master_rif').val(rif);
        $('#nCertificato').val(siglaCertificato);
        
        console.log("sigla:", nCertificato);
        console.log("rif aggiornato:", rif);
    });
    	
    	$('.select2').select2();
    	
    	$('#check_lat').trigger('ifClicked');
    	
   	 $('.datepicker').datepicker({
		 format: "dd/mm/yyyy"
	 });
   	 
   	var stato = 'CHIUSA';
    
    if("${commessa.SYS_STATO}" == '1APERTA'){
    	stato = 'APERTA';
    }else if("${commessa.SYS_STATO}" == '0CREATA'){
    	stato = 'CREATA';
    }
    	
    	if(userCliente == "0"){
	    	$('#fileupload').fileupload({
	            url: "caricaPacchetto.do",
	            dataType: 'json',
	            maxNumberOfFiles : 10,
	            singleFileUploads: false,
	            getNumberOfFiles: function () {
	                return this.filesContainer.children()
	                    .not('.processing').length;
	            },
	            start: function(e){
	            	pleaseWaitDiv = $('#pleaseWaitDialog');
	    			pleaseWaitDiv.modal();
	            },
	            add: function(e, data) {
	                var uploadErrors = [];
	                var acceptFileTypes = /(\.|\/)(db)$/i;
	                if(data.originalFiles[0]['name'].length && !acceptFileTypes.test(data.originalFiles[0]['name'])) {
	                    uploadErrors.push('Tipo File non accettato. ');
	                }
	                if(data.originalFiles[0]['size'] > 10000000) {
	                    uploadErrors.push('File troppo grande, dimensione massima 10mb');
	                }
	                if(uploadErrors.length > 0) {
	                	//$('#files').html(uploadErrors.join("\n"));
	                	$('#myModalErrorContent').html(uploadErrors.join("\n"));
						$('#myModalError').removeClass();
						$('#myModalError').addClass("modal modal-danger");
					//	$('#report_button').show();
	      			//	$('#visualizza_report').show();
						$('#myModalError').modal('show');

	                } else {
	                    data.submit();
	                }
	        	},
	            done: function (e, data) {
					
	            	pleaseWaitDiv.modal('hide');
	            	
	            	if(data.result.success)
					{
	            		/* if(data.result.hasFirmaCliente){
	            			$('#modalFirmaCliente').modal();
	            		}else{
	            			createLDTable(data.result.duplicate, data.result.messaggio);	
	            		} */
	            		if(data.result.hasFirmaCliente){
	            			firmaCliente=true;
	            		}
	            		createLDTable(data.result.duplicate, data.result.messaggio);
	            		 /* $('#myModalError').on('hidden.bs.modal', function (e) {
	         	       		if(data.result.hasFirmaCliente){
	         	       			$('#modalFirmaCliente').modal();
	         	     		 }
	         	        	}); */
	
						//$('#files').html("SALVATAGGIO EFFETTUATO");
					
					}else{
						
						$('#myModalErrorContent').html(data.result.messaggio);
						$('#myModalError').removeClass();
						$('#myModalError').addClass("modal modal-danger");
						$('#report_button').show();
	      				$('#visualizza_report').show();
						$('#myModalError').modal('show');
						
						
						$('#progress .progress-bar').css(
			                    'width',
			                    '0%'
			                );
		               // $('#files').html("ERRORE SALVATAGGIO");
					}
	
	
	            },
	            fail: function (e, data) {
	            	pleaseWaitDiv.modal('hide');
	            	$('#files').html("");
	            	var errorMsg = "";
	                $.each(data.messages, function (index, error) {
	
	                	errorMsg = errorMsg + '<p>ERRORE UPLOAD FILE: ' + error + '</p>';
	           
	
	                });

	                $('#myModalErrorContent').html(errorMsg);
	                
					$('#myModalError').removeClass();
					$('#myModalError').addClass("modal modal-danger");
					$('#report_button').show();
      				$('#visualizza_report').show();
					$('#myModalError').modal('show');

					$('#progress .progress-bar').css(
		                    'width',
		                    '0%'
		                );
	            },
	            progressall: function (e, data) {
	                var progress = parseInt(data.loaded / data.total * 100, 10);
	                $('#progress .progress-bar').css(
	                    'width',
	                    progress + '%'
	                );
	
	            }
	        }).prop('disabled', !$.support.fileInput)
	            .parent().addClass($.support.fileInput ? undefined : 'disabled');
	    	
	    	
	    	table = $('#tabPM').DataTable({
	    		language: {
	  	        	emptyTable : 	"Nessun dato presente nella tabella",
	  	        	info	:"Vista da _START_ a _END_ di _TOTAL_ elementi",
	  	        	infoEmpty:	"Vista da 0 a 0 di 0 elementi",
	  	        	infoFiltered:	"(filtrati da _MAX_ elementi totali)",
	  	        	infoPostFix:	"",
	  	        infoThousands:	".",
	  	        lengthMenu:	"Visualizza _MENU_ elementi",
	  	        loadingRecords:	"Caricamento...",
	  	        	processing:	"Elaborazione...",
	  	        	search:	"Cerca:",
	  	        	zeroRecords	:"La ricerca non ha portato alcun risultato.",
	  	        	paginate:	{
		  	        	first:	"Inizio",
		  	        	previous:	"Precedente",
		  	        	next:	"Successivo",
		  	        last:	"Fine",
	  	        	},
	  	        aria:	{
		  	        	srtAscending:	": attiva per ordinare la colonna in ordine crescente",
		  	        sortDescending:	": attiva per ordinare la colonna in ordine decrescente",
	  	        }
  	        },
  	      pageLength: 100,
	    	      paging: true, 
	    	      ordering: true,
	    	      info: true, 
	    	      searchable: false, 
	    	      targets: 0,
	    	      responsive: true,
	    	      scrollX: false,
	    	      stateSave: true,
	    	      order:[[1,'desc']],
	    	      columnDefs: [
							   { responsivePriority: 1, targets: 0 },
	    	                   { responsivePriority: 3, targets: 2 },
	    	                   { width: "50px", targets: 0 },
	    	                   { width: "100px", targets: 1 },
	    	                   { width: "90px", targets: 3 },
	    	               ],
	             
	    	               buttons: [ {
	    	                   extend: 'copy',
	    	                   text: 'Copia',
	    	                   /* exportOptions: {
		                       modifier: {
		                           page: 'current'
		                       }
		                   } */
	    	               },{
	    	                   extend: 'excel',
	    	                   text: 'Esporta Excel',
	    	                   /* exportOptions: {
	    	                       modifier: {
	    	                           page: 'current'
	    	                       }
	    	                   } */
	    	               },
	    	               {
	    	                   extend: 'colvis',
	    	                   text: 'Nascondi Colonne'
	    	                   
	    	               }
	    	                         
	    	                          ]
	    	    	
	    	      
	    	    });
	    	table.buttons().container()
	        .appendTo( '#tabPM_wrapper .col-sm-6:eq(1)' );
	     	   
	    	var dataCommessa = formatDate('${commessa.DT_COMMESSA}');
	    	
	        var tableAttiìvita = $('#tabAttivita').DataTable({
	        	language: {
	    	        	emptyTable : 	"Nessun dato presente nella tabella",
	    	        	info	:"Vista da _START_ a _END_ di _TOTAL_ elementi",
	    	        	infoEmpty:	"Vista da 0 a 0 di 0 elementi",
	    	        	infoFiltered:	"(filtrati da _MAX_ elementi totali)",
	    	        	infoPostFix:	"",
	    	        infoThousands:	".",
	    	        lengthMenu:	"Visualizza _MENU_ elementi",
	    	        loadingRecords:	"Caricamento...",
	    	        	processing:	"Elaborazione...",
	    	        	search:	"Cerca:",
	    	        	zeroRecords	:"La ricerca non ha portato alcun risultato.",
	    	        	paginate:	{
	      	        	first:	"Inizio",
	      	        	previous:	"Precedente",
	      	        	next:	"Successivo",
	      	        last:	"Fine",
	    	        	},
	    	        aria:	{
	      	        	srtAscending:	": attiva per ordinare la colonna in ordine crescente",
	      	        sortDescending:	": attiva per ordinare la colonna in ordine decrescente",
	    	        }
	          },
	    	      paging: true, 
	    	      pageLength: 5,
	    	      ordering: true,
	    	      info: true, 
	    	      searchable: false, 
	    	      targets: 0,
	    	      responsive: true,
	    	      scrollX: false,
	    	      stateSave: true,
	    	      order: [[ 0, "desc" ]],
	    	      select: {		
	    	    	  
			        	style:    'multi+shift',
			        	selector: 'td:nth-child(2)'
			    	},     
	    	      columnDefs: [
	    	    	  { className: "select-checkbox", targets: 1,  orderable: false },
	    					   { responsivePriority: 1, targets: 0 },
	    	                   { responsivePriority: 3, targets: 2 },
	    	                   { responsivePriority: 4, targets: 3 },
	    	                   {orderable: false, targets: 6}
	    	               ],
	           
	    	               buttons: [ {
	    	                   extend: 'copy',
	    	                   text: 'Copia',
	    	                   
	    	               },{
	    	                   extend: 'excel',
	    	                   text: 'Esporta Excel',
	    	                  
	    	               },{
	    	                   extend: 'pdf',
	    	                   text: 'Esporta Pdf',
	    	                    message: 'ID COMMESSA: ${commessa.ID_COMMESSA} \n\nDATA COMMESSA: '+dataCommessa+'\n\nCLIENTE: ${utl:escapeJS(commessa.ID_ANAGEN_NOME)} \n\n INDIRIZZO CLIENTE: ${utl:escapeJS(commessa.INDIRIZZO_PRINCIPALE)} \n\n SEDE: ${utl:escapeJS(commessa.ANAGEN_INDR_DESCR)} ${utl:escapeJS(commessa.ANAGEN_INDR_INDIRIZZO)}'+
	    		                  '\n\nCLIENTE UTILIZZATORE: ${utl:escapeJS(commessa.NOME_UTILIZZATORE)}\n\nINDIRIZZO UTILIZZATORE: ${utl:escapeJS(commessa.INDIRIZZO_UTILIZZATORE)}\n\nSTATO: '+stato+' \n\nNOTE: ${utl:escapeJS(commessa.NOTE_GEN)} \n\nRESPONSABILE COMMESSA: ${utl:escapeJS(commessa.RESPONSABILE)}',
	    		                  title: 'Lista Attività' 
	    	               },
	    	               {
	    	                   extend: 'colvis',
	    	                   text: 'Nascondi Colonne'
	    	                   
	    	               }
	    	                         
	    	                          ],
	    	                          "rowCallback": function( row, data, index ) {
	    	                        	   
	    	                        	      $('td:eq(1)', row).addClass("centered");
	    	                        	      $('td:eq(4)', row).addClass("centered");
	    	                        	  }
	    	    	
	    	      
	    	    });
	        tableAttiìvita.buttons().container().appendTo( '#tabAttivita_wrapper .col-sm-6:eq(1)' );
	    	   
	        $('#tabAttivita').on( 'page.dt', function () {
	    			$('.customTooltip').tooltipster({
	    		        theme: 'tooltipster-light'
	    		    });
	    		  } );
	     	    
	     	 
	        var tableLogAttivita = $('#tabLogAttivita').DataTable({
	            language: {
	                emptyTable: "Nessun dato presente nella tabella",
	                info: "Vista da _START_ a _END_ di _TOTAL_ elementi",
	                infoEmpty: "Vista da 0 a 0 di 0 elementi",
	                infoFiltered: "(filtrati da _MAX_ elementi totali)",
	                infoPostFix: "",
	                infoThousands: ".",
	                lengthMenu: "Visualizza _MENU_ elementi",
	                loadingRecords: "Caricamento...",
	                processing: "Elaborazione...",
	                search: "Cerca:",
	                zeroRecords: "La ricerca non ha portato alcun risultato.",
	                paginate: {
	                    first: "Inizio",
	                    previous: "Precedente",
	                    next: "Successivo",
	                    last: "Fine"
	                },
	                aria: {
	                    srtAscending: ": attiva per ordinare la colonna in ordine crescente",
	                    sortDescending: ": attiva per ordinare la colonna in ordine decrescente"
	                }
	            },

	            paging: true,
	            pageLength: 5,
	            ordering: true,
	            info: true,
	            searching: false,     // nasconde "Cerca"
	            lengthChange: false,  // nasconde "Visualizza X elementi"
	            searchable: false,
	            responsive: true,
	            scrollX: false,
	            stateSave: true,

	            // Ordina per Id decrescente
	            order: [[1, "desc"]],

	            columnDefs: [
	                { responsivePriority: 1, targets: 0 }, // User
	                { responsivePriority: 2, targets: 1 }, //data
	                { responsivePriority: 3, targets: 2 }, // descrzione

	            ],


	            rowCallback: function(row, data, index) {
	                $('td:eq(0)', row).addClass("centered"); // Id
	                $('td:eq(1)', row).addClass("centered"); // Id Intervento
	                $('td:eq(3)', row).addClass("centered"); // Data
	            }
	        });

	        tableLogAttivita.buttons().container()
	            .appendTo('#tabLogAttivita_wrapper .col-sm-6:eq(1)');

	        $('#tabLogAttivita').on('page.dt', function() {
	            $('.customTooltip').tooltipster({
	                theme: 'tooltipster-light'
	            });
	        });
	        
	        
	        var t_req_doc = $('#tabRequisitiDocumentali').DataTable({
	        	language: {
	    	        	emptyTable : 	"Nessun dato presente nella tabella",
	    	        	info	:"Vista da _START_ a _END_ di _TOTAL_ elementi",
	    	        	infoEmpty:	"Vista da 0 a 0 di 0 elementi",
	    	        	infoFiltered:	"(filtrati da _MAX_ elementi totali)",
	    	        	infoPostFix:	"",
	    	        infoThousands:	".",
	    	        lengthMenu:	"Visualizza _MENU_ elementi",
	    	        loadingRecords:	"Caricamento...",
	    	        	processing:	"Elaborazione...",
	    	        	search:	"Cerca:",
	    	        	zeroRecords	:"La ricerca non ha portato alcun risultato.",
	    	        	paginate:	{
	      	        	first:	"Inizio",
	      	        	previous:	"Precedente",
	      	        	next:	"Successivo",
	      	        last:	"Fine",
	    	        	},
	    	        aria:	{
	      	        	srtAscending:	": attiva per ordinare la colonna in ordine crescente",
	      	        sortDescending:	": attiva per ordinare la colonna in ordine decrescente",
	    	        }
	          },
	    	      paging: false, 
	    	      pageLength: 5,
	    	      ordering: true,
	    	      info: false, 
	    	      searchable: false, 
	    	      targets: 0,
	    	      responsive: true,
	    	      scrollX: false,
	    	      stateSave: false,
	    	      order: [[ 0, "desc" ]],
	    	      searching: false,
	    	      columnDefs: [
	    	    	  /* {  className: "select-checkbox", targets: 1,  orderable: false },
	    					   { responsivePriority: 1, targets: 0 },
	    	                   { responsivePriority: 3, targets: 2 },
	    	                   { responsivePriority: 4, targets: 3 },
	    	                   {orderable: false, targets: 6} */
	    	               ],
	           
	    	              
	    	                      
	    	    	
	    	      
	    	    });
	 
	    	   
	        $('#tabRequisitiDocumentali').on( 'page.dt', function () {
	    			$('.customTooltip').tooltipster({
	    		        theme: 'tooltipster-light'
	    		    });
	    		  } );
	        
	        
	        var t_req_san = $('#tabRequisitiSanitari').DataTable({
	        	language: {
	    	        	emptyTable : 	"Nessun dato presente nella tabella",
	    	        	info	:"Vista da _START_ a _END_ di _TOTAL_ elementi",
	    	        	infoEmpty:	"Vista da 0 a 0 di 0 elementi",
	    	        	infoFiltered:	"(filtrati da _MAX_ elementi totali)",
	    	        	infoPostFix:	"",
	    	        infoThousands:	".",
	    	        lengthMenu:	"Visualizza _MENU_ elementi",
	    	        loadingRecords:	"Caricamento...",
	    	        	processing:	"Elaborazione...",
	    	        	search:	"Cerca:",
	    	        	zeroRecords	:"La ricerca non ha portato alcun risultato.",
	    	        	paginate:	{
	      	        	first:	"Inizio",
	      	        	previous:	"Precedente",
	      	        	next:	"Successivo",
	      	        last:	"Fine",
	    	        	},
	    	        aria:	{
	      	        	srtAscending:	": attiva per ordinare la colonna in ordine crescente",
	      	        sortDescending:	": attiva per ordinare la colonna in ordine decrescente",
	    	        }
	          },
	    	      paging: false, 
	    	      pageLength: 5,
	    	      ordering: true,
	    	      info: false, 
	    	      searchable: false, 
	    	      targets: 0,
	    	      responsive: true,
	    	      scrollX: false,
	    	      stateSave: false,
	    	      order: [[ 0, "desc" ]],
	    	      searching: false,
	    	      columnDefs: [
	    	    	  /* {  className: "select-checkbox", targets: 1,  orderable: false },
	    					   { responsivePriority: 1, targets: 0 },
	    	                   { responsivePriority: 3, targets: 2 },
	    	                   { responsivePriority: 4, targets: 3 },
	    	                   {orderable: false, targets: 6} */
	    	               ],
	           
	    	              
	    	                      
	    	    	
	    	      
	    	    });
	 
	    	   
	        $('#tabRequisitiSanitari').on( 'page.dt', function () {
	    			$('.customTooltip').tooltipster({
	    		        theme: 'tooltipster-light'
	    		    });
	    		  } );


	    $('.inputsearchtable').on('click', function(e){
	        e.stopPropagation();    
	     });
	    // DataTable
	    tableAttiìvita = $('#tabAttivita').DataTable();
	    // Apply the search
	    tableAttiìvita.columns().eq( 0 ).each( function ( colIdx ) {
	      $( 'input', tableAttiìvita.column( colIdx ).header() ).on( 'keyup', function () {
	    	  tableAttiìvita
	              .column( colIdx )
	              .search( this.value )
	              .draw();
	      } );
	    } ); 
	    
	    tableAttiìvita.columns( [7] ).visible( false );
	    tableAttiìvita.columns.adjust().draw();
	        
	    
	    var tableRisorse = $('#tabRisorse').DataTable({
			  language: {
			    emptyTable: "Nessun dato presente nella tabella",
			    info: "Vista da _START_ a _END_ di _TOTAL_ elementi",
			    infoEmpty: "Vista da 0 a 0 di 0 elementi",
			    infoFiltered: "(filtrati da _MAX_ elementi totali)",
			    lengthMenu: "Visualizza _MENU_ elementi",
			    loadingRecords: "Caricamento...",
			    processing: "Elaborazione...",
			    search: "Cerca:",
			    zeroRecords: "La ricerca non ha portato alcun risultato.",
			    paginate: {
			      first: "Inizio",
			      previous: "Precedente",
			      next: "Successivo",
			      last: "Fine"
			    },
			    aria: {
			      sortAscending: ": attiva per ordinare la colonna in ordine crescente",
			      sortDescending: ": attiva per ordinare la colonna in ordine decrescente"
			    }
			  },
			  pageLength: 25,
			  order: [[1, "desc"]],
			  paging: false,
			  ordering: true,
			  info: true,
			  searchable: true,
			  searching: false,
			  responsive: true,
			  scrollX: false,
			  stateSave: false,

			  select: {
			    style: 'multi-shift',
			    selector: 'td:first-child' // attenzione: meglio usare 'first-child' che 'nth-child(1)'
			  },

			  columns: [
			    { data: null }, // <- questo va così se non c'è "check" nel JSON
			    { data: "id" },
			    { data: "nominativo" },
			    { data: "data" },
			    { data: "azioni" }
			  ],

			  columnDefs: [
			    {
			      targets: 0,
			      className: 'select-checkbox',
			      orderable: false,
			      defaultContent: ''
			    },
			    { responsivePriority: 1, targets: 1 }
			  ],

			  buttons: [{
			    extend: 'colvis',
			    text: 'Nascondi Colonne'
			  }]
			});

	    
	    
	    var tableRisorseAss = $('#tabRisorseAssegnate').DataTable({
			  language: {
			    emptyTable: "Nessun dato presente nella tabella",
			    info: "Vista da _START_ a _END_ di _TOTAL_ elementi",
			    infoEmpty: "Vista da 0 a 0 di 0 elementi",
			    infoFiltered: "(filtrati da _MAX_ elementi totali)",
			    lengthMenu: "Visualizza _MENU_ elementi",
			    loadingRecords: "Caricamento...",
			    processing: "Elaborazione...",
			    search: "Cerca:",
			    zeroRecords: "La ricerca non ha portato alcun risultato.",
			    paginate: {
			      first: "Inizio",
			      previous: "Precedente",
			      next: "Successivo",
			      last: "Fine"
			    },
			    aria: {
			      sortAscending: ": attiva per ordinare la colonna in ordine crescente",
			      sortDescending: ": attiva per ordinare la colonna in ordine decrescente"
			    }
			  },
			  pageLength: 25,
			  order: [[1, "desc"]],
			  paging: false,
			  ordering: true,
			  info: true,
			  searchable: true,
			  searching: false,
			  responsive: true,
			  scrollX: false,
			  stateSave: false,

			  columnDefs: [
			    {
			     	
			    },
			    { responsivePriority: 1, targets: 1 }
			  ],

			  buttons: [{
			    extend: 'colvis',
			    text: 'Nascondi Colonne'
			  }]
			});

	  	    
	    
	    
	    $('#nuovoRequisitoForm').on('submit', function(e){
	      	 e.preventDefault();
	      	 
	      	    var id_req_documentali = "";
	      	    t_doc.rows({ selected: true }).every(function () {
	      	        var $row = $(this.node());
	      	        var id = $row.find('td').eq(1).text().trim(); // Colonna ID
	      	        id_req_documentali += id + ";";
	      	    });

	      	   var id_req_sanitari = "";
	      	   t_san.rows({ selected: true }).every(function () {
	      	        var $row = $(this.node());
	      	        var valori = "";
	      	      var id = $row.find('td').eq(1).text().trim(); 
	      	        id_req_sanitari += id + ";";
	      	    });
	      	    
	      	    
	      	$('#id_req_sanitari').val(id_req_sanitari)
	      	$('#id_req_documentali').val(id_req_documentali)
	      	
	      	callAjaxForm('#nuovoRequisitoForm','gestioneRisorse.do?action=aggiungi_requisiti');
	      });
	    
	    
	        $('#myModal').on('hidden.bs.modal', function (e) {
	       	  	$('#noteApp').val("");
	       	 	$('#empty').html("");
	       	})
	    	
	    	
	       	 $('#myModal').on('hidden.bs.modal', function (e) {
	
	       	});
	       	 $('#modalListaDuplicati').on('hidden.bs.modal', function (e) {
	       	  	
	       	});
 	       	 $('#myModalError').on('hidden.bs.modal', function (e) {
	       		if($('#myModalError').hasClass('modal-success')){
	       			if(firmaCliente){
	       				
	       				//modalFirmeCliente('${intervento.id_cliente}','${intervento.idSede }');
	       				
	       				
	       				$('#modalFirmaCliente').modal();
	       				firmaCliente = false;
	       				
	       			}else{
	       				callAction('gestioneInterventoDati.do?idIntervento=${utl:encryptData(intervento.id)}');	
	       			}
	     			
	     		 }
	        	}); 
	       	
 	       	 
 	        $('#modalFirmaCliente').on('hidden.bs.modal', function (e) {
 	        	callAction('gestioneInterventoDati.do?idIntervento=${utl:encryptData(intervento.id)}');	
	        	}); 
 	       	 
 	       	 
	   
	    $('.inputsearchtable').on('click', function(e){
	        e.stopPropagation();    
	     });
	    // DataTable
	  	table = $('#tabPM').DataTable();
	    // Apply the search
	    table.columns().eq( 0 ).each( function ( colIdx ) {
	        $( 'input', table.column( colIdx ).header() ).on( 'keyup', function () {
	            table
	                .column( colIdx )
	                .search( this.value )
	                .draw();
	        } );
	    } ); 
	    	table.columns.adjust().draw();
	    	$('#tabPM').on( 'page.dt', function () {
				$('.customTooltip').tooltipster({
			        theme: 'tooltipster-light'
			    });
			  } );
	 	    
    	}
    	 
    	
    	
    	
    	
       	$('#checkAll').on('ifChecked', function (ev) {

    		$("#checkAll").prop('checked', true);
    		tableAttiìvita.rows().deselect();
    		var allData = tableAttiìvita.rows({filter: 'applied'});
    		tableAttiìvita.rows().deselect();
    		i = 0;
    		tableAttiìvita.rows({filter: 'applied'}).every( function ( rowIdx, tableLoop, rowLoop ) {
    		    //if(i	<maxSelect){
    				 this.select();
    		   /*  }else{
    		    		tableLoop.exit;
    		    }
    		    i++; */
    		    
    		} );

      	});
    	$('#checkAll').on('ifUnchecked', function (ev) {

    		
    			$("#checkAll").prop('checked', false);
    			tableAttiìvita.rows().deselect();
    			var allData = tableAttiìvita.rows({filter: 'applied'});
    			tableAttiìvita.rows().deselect();

    	  	});
    	
    	
    	
    	//Grafici


    	/* GRAFICO 1*/

    	numberBack1 = Math.ceil(Object.keys(statoStrumentiJson).length/6);
    	if(numberBack1>0){
    		grafico1 = {};
    		grafico1.labels = [];
    		 
    		dataset1 = {};
    		dataset1.data = [];
    		dataset1.label = "# Strumenti in Servizio";
    		
    		
    		
    		
    		
    			dataset1.backgroundColor = [];
    			dataset1.borderColor = [];
    		for (i = 0; i < numberBack1; i++) {
    			newArr = [
    		         'rgba(255, 99, 132, 0.2)',
    		         'rgba(54, 162, 235, 0.2)',
    		         'rgba(255, 206, 86, 0.2)',
    		         'rgba(75, 192, 192, 0.2)',
    		         'rgba(153, 102, 255, 0.2)',
    		         'rgba(255, 159, 64, 0.2)'
    		     ];
    			
    			newArrB = [
    		         'rgba(255,99,132,1)',
    		         'rgba(54, 162, 235, 1)',
    		         'rgba(255, 206, 86, 1)',
    		         'rgba(75, 192, 192, 1)',
    		         'rgba(153, 102, 255, 1)',
    		         'rgba(255, 159, 64, 1)'
    		     ];
    			
    			dataset1.backgroundColor = dataset1.backgroundColor.concat(newArr);
    			dataset1.borderColor = dataset1.borderColor.concat(newArrB);
    		}
    		dataset1.borderWidth = 1;
    		var itemHeight1 = 200;
    		var total1 = 0;
    		$.each(statoStrumentiJson, function(i,val){
    			grafico1.labels.push(i);
    			dataset1.data.push(val);
    			itemHeight1 += 12;
    			total1 += val;
    		});
    		$(".grafico1").height(itemHeight1);
    		 grafico1.datasets = [dataset1];
    		 
    		 var ctx1 = document.getElementById("grafico1").getContext("2d");;
    		
    		 if(myChart1!= null){

    			 myChart1.destroy();
    		 }
    		 var config1 = {
        		     data: grafico1,
        		     options: {
        		    	 responsive: true, 
        		    	 maintainAspectRatio: false,
        		         
        		     }
        		 };
 			if(Object.keys(statoStrumentiJson).length<5){
 				config1.type = "pieLabels";
				$('#grafico1').addClass("col-lg-6");

 			}else{
 				config1.type = "bar";	
 				config1.options.tooltips = {
 			    		 callbacks: {
 			    		      // tooltipItem is an object containing some information about the item that this label is for (item that will show in tooltip). 
 			    		      // data : the chart data item containing all of the datasets
 			    		      label: function(tooltipItem, data) {
 			    		    	  var value = data.datasets[0].data[tooltipItem.index];
 			                      var label = data.labels[tooltipItem.index];
 			                      var percentage =  value / total1 * 100;
 			                     
 			                      return label + ': ' + value + ' - ' + percentage.toFixed(2) + '%';

 			    		      }
 			    		    }
 	  		 		 };
 				$('#grafico1').removeClass("col-lg-6");
 			}
    		  myChart1 = new Chart(ctx1, config1);
    	 
    	}else{
    		if(myChart1!= null){
    		 	myChart1.destroy();
    		 }
    	}
    	 /* GRAFICO 2*/
    	 
    	 numberBack2 = Math.ceil(Object.keys(tipoStrumentiJson).length/6);
    	 if(numberBack2>0){
    		 
    	 
    		grafico2 = {};
    		grafico2.labels = [];
    		 
    		dataset2 = {};
    		dataset2.data = [];
    		dataset2.label = "# Strumenti per Tipologia";
    		
    		
     		dataset2.backgroundColor = [ ];
    		dataset2.borderColor = [ ];
    		for (i = 0; i < numberBack2; i++) {
    			newArr = [
    		         'rgba(255, 99, 132, 0.2)',
    		         'rgba(54, 162, 235, 0.2)',
    		         'rgba(255, 206, 86, 0.2)',
    		         'rgba(75, 192, 192, 0.2)',
    		         'rgba(153, 102, 255, 0.2)',
    		         'rgba(255, 159, 64, 0.2)'
    		     ];
    			
    			newArrB = [
    		         'rgba(255,99,132,1)',
    		         'rgba(54, 162, 235, 1)',
    		         'rgba(255, 206, 86, 1)',
    		         'rgba(75, 192, 192, 1)',
    		         'rgba(153, 102, 255, 1)',
    		         'rgba(255, 159, 64, 1)'
    		     ];
    			
    			dataset2.backgroundColor = dataset2.backgroundColor.concat(newArr);
    			dataset2.borderColor = dataset2.borderColor.concat(newArrB);
    		}
    		

    		dataset2.borderWidth = 1;
    		var itemHeight2 = 200;
		var total2 = 0 ;
    		$.each(tipoStrumentiJson, function(i,val){
    			grafico2.labels.push(i);
    			dataset2.data.push(val);
    			itemHeight2 += 12;
    			total2 += val;
    		});
    		$(".grafico2").height(itemHeight2);
    		 grafico2.datasets = [dataset2];
    		 
    		 var ctx2 = document.getElementById("grafico2").getContext("2d");;
    		 
    		 if(myChart2!= null){
    			 myChart2.destroy();
    		 }
			var config2 = {
		     data: grafico2,
		     options: {
		    	 responsive: true, 
		    	 maintainAspectRatio: false,
		         
		     }
		 };
 			if(Object.keys(tipoStrumentiJson).length<5){
 				config2.type = "pieLabels";
 				$('#grafico2').addClass("col-lg-6");
 				config2.options.tooltips = {
 			    		 callbacks: {
 			    		      // tooltipItem is an object containing some information about the item that this label is for (item that will show in tooltip). 
 			    		      // data : the chart data item containing all of the datasets
 			    		      label: function(tooltipItem, data) {
 			    		    	  var value = data.datasets[0].data[tooltipItem.index];
 			                      var label = data.labels[tooltipItem.index];
 			                      var percentage =  value / total2 * 100;
 			                     
 			                      return label + ': ' + value + ' - ' + percentage.toFixed(2) + '%';

 			    		      }
 			    		    }
 	  		 		 };
 			}else{
 				config2.type = "bar";	
 				$('#grafico2').removeClass("col-lg-6");
 			
 			}
    		  myChart2 = new Chart(ctx2, config2);
    	 
    	 }else{
    		 if(myChart2!= null){
    			 myChart2.destroy();
    		 }
    	 }
    	 
     	/* GRAFICO 3*/
    	 
    	 numberBack3 = Math.ceil(Object.keys(denominazioneStrumentiJson).length/6);
    	 if(numberBack3>0){
    		 
    	 
    		grafico3 = {};
    		grafico3.labels = [];
    		 
    		dataset3 = {};
    		dataset3.data = [];
    		dataset3.label = "# Strumenti per Denominazione";
    		
    		
     		dataset3.backgroundColor = [ ];
    		dataset3.borderColor = [ ];
    		for (i = 0; i < numberBack3; i++) {
    			newArr = [
    		         'rgba(255, 99, 132, 0.2)',
    		         'rgba(54, 162, 235, 0.2)',
    		         'rgba(255, 206, 86, 0.2)',
    		         'rgba(75, 192, 192, 0.2)',
    		         'rgba(153, 102, 255, 0.2)',
    		         'rgba(255, 159, 64, 0.2)'
    		     ];
    			
    			newArrB = [
    		         'rgba(255,99,132,1)',
    		         'rgba(54, 162, 235, 1)',
    		         'rgba(255, 206, 86, 1)',
    		         'rgba(75, 192, 192, 1)',
    		         'rgba(153, 102, 255, 1)',
    		         'rgba(255, 159, 64, 1)'
    		     ];
    			
    			dataset3.backgroundColor = dataset3.backgroundColor.concat(newArr);
    			dataset3.borderColor = dataset3.borderColor.concat(newArrB);
    		}
    		

    		dataset3.borderWidth = 1;
    		
    		var itemHeight3 = 200;
    		var total3 = 0;
    		$.each(denominazioneStrumentiJson, function(i,val){
    			grafico3.labels.push(i);
    			dataset3.data.push(val);
    			itemHeight3 += 12;	
    			total3 +=val;
    		});
    		$(".grafico3").height(itemHeight3);
    		
    		
    		
    		 grafico3.datasets = [dataset3];
    		 
    		 var ctx3 = document.getElementById("grafico3").getContext("2d");;
    		 
    		 if(myChart3!= null){
    			 myChart3.destroy();
    		 }
			
    		 config3 = {

        		     data: grafico3,
        		     options: {
        		    	 responsive: true, 
        		    	 maintainAspectRatio: false,
        		          
        		     }
        		 };
    		 if(Object.keys(denominazioneStrumentiJson).length<5){
    			 config3.type = "pieLabels";
 				$('#grafico3').addClass("col-lg-6");
 			}else{
 				config3.type = "horizontalBar";	
 				$('#grafico3').removeClass("col-lg-6");
 				config3.options.tooltips = {
 			    		 callbacks: {
 			    		      // tooltipItem is an object containing some information about the item that this label is for (item that will show in tooltip). 
 			    		      // data : the chart data item containing all of the datasets
 			    		      label: function(tooltipItem, data) {
 			    		    	  var value = data.datasets[0].data[tooltipItem.index];
 			                      var label = data.labels[tooltipItem.index];
 			                      var percentage =  value / total3 * 100;
 			                     
 			                      return label + ': ' + value + ' - ' + percentage.toFixed(2) + '%';

 			    		      }
 			    		    }
 	  		 		 };
 			}
    		  myChart3 = new Chart(ctx3, config3);
    	 
    	 }else{
    		 if(myChart3!= null){
    			 myChart3.destroy();
    		 }
    	 }
    	 
     /* GRAFICO 4*/
    	 
    	 numberBack4 = Math.ceil(Object.keys(freqStrumentiJson).length/6);
    	 if(numberBack4>0){
    		 
    	 
    		grafico4 = {};
    		grafico4.labels = [];
    		 
    		dataset4 = {};
    		dataset4.data = [];
    		dataset4.label = "# Strumenti per Frequenza";
    		
    		
     		dataset4.backgroundColor = [ ];
    		dataset4.borderColor = [ ];
    		for (i = 0; i < numberBack4; i++) {
    			newArr = [
    		         'rgba(255, 99, 132, 0.2)',
    		         'rgba(54, 162, 235, 0.2)',
    		         'rgba(255, 206, 86, 0.2)',
    		         'rgba(75, 192, 192, 0.2)',
    		         'rgba(153, 102, 255, 0.2)',
    		         'rgba(255, 159, 64, 0.2)'
    		     ];
    			
    			newArrB = [
    		         'rgba(255,99,132,1)',
    		         'rgba(54, 162, 235, 1)',
    		         'rgba(255, 206, 86, 1)',
    		         'rgba(75, 192, 192, 1)',
    		         'rgba(153, 102, 255, 1)',
    		         'rgba(255, 159, 64, 1)'
    		     ];
    			
    			dataset4.backgroundColor = dataset4.backgroundColor.concat(newArr);
    			dataset4.borderColor = dataset4.borderColor.concat(newArrB);
    		}
    		

    		dataset4.borderWidth = 1;
    		var itemHeight4 = 200;
		var total4 = 0;
    		$.each(freqStrumentiJson, function(i,val){
    			grafico4.labels.push(i);
    			dataset4.data.push(val);
    			total4 += val;
    			itemHeight4 += 12;
    		});
    		$(".grafico4").height(itemHeight4);

    		
    		 grafico4.datasets = [dataset4];
    		 
    		 var ctx4 = document.getElementById("grafico4").getContext("2d");;

    		 if(myChart4!= null){
    			 myChart4.destroy();
    		 }
var config4 = {

	     data: grafico4,
	     options: {
	    	 responsive: true, 
	    	 maintainAspectRatio: false,
	          
	     }
	 };
 			if(Object.keys(freqStrumentiJson).length<5){
 				config4.type = "pieLabels";
 				config4.options.tooltips = {
 			    		 callbacks: {
 			    		      // tooltipItem is an object containing some information about the item that this label is for (item that will show in tooltip). 
 			    		      // data : the chart data item containing all of the datasets
 			    		      label: function(tooltipItem, data) {
 			    		    	  var value = data.datasets[0].data[tooltipItem.index];
 			                      var label = data.labels[tooltipItem.index];
 			                      var percentage =  value / total4 * 100;
 			                     
 			                      return label + ': ' + value + ' - ' + percentage.toFixed(2) + '%';

 			    		      }
 			    		    }
 	  		 		 };
 				$('#grafico14').addClass("col-lg-6");
 			}else{
 				config4.type = "horizontalBar";	
 				$('#grafico4').removeClass("col-lg-6");
 			
 			}
    		  myChart4 = new Chart(ctx4, config4);
    	 
    	 }else{
    		 if(myChart4!= null){
    			 myChart4.destroy();
    		 }
    	 }
    	 
     /* GRAFICO 5*/
    	 
    	 numberBack5 = Math.ceil(Object.keys(repartoStrumentiJson).length/6);
    	 if(numberBack5>0){
    		 
    	 
    		grafico5 = {};
    		grafico5.labels = [];
    		 
    		dataset5 = {};
    		dataset5.data = [];
    		dataset5.label = "# Strumenti per Reparto";
    		

     		dataset5.backgroundColor = [ ];
    		dataset5.borderColor = [ ];
    		for (i = 0; i < numberBack5; i++) {
    			newArr = [
    		         'rgba(255, 99, 132, 0.2)',
    		         'rgba(54, 162, 235, 0.2)',
    		         'rgba(255, 206, 86, 0.2)',
    		         'rgba(75, 192, 192, 0.2)',
    		         'rgba(153, 102, 255, 0.2)',
    		         'rgba(255, 159, 64, 0.2)'
    		     ];
    			
    			newArrB = [
    		         'rgba(255,99,132,1)',
    		         'rgba(54, 162, 235, 1)',
    		         'rgba(255, 206, 86, 1)',
    		         'rgba(75, 192, 192, 1)',
    		         'rgba(153, 102, 255, 1)',
    		         'rgba(255, 159, 64, 1)'
    		     ];
    			
    			dataset5.backgroundColor = dataset5.backgroundColor.concat(newArr);
    			dataset5.borderColor = dataset5.borderColor.concat(newArrB);
    		}
    		

    		dataset5.borderWidth = 1;
    		var itemHeight5 = 200;
    		var total5 = 0;
    		$.each(repartoStrumentiJson, function(i,val){
    			grafico5.labels.push(i);
    			dataset5.data.push(val);
    			total5 += val;
    			itemHeight5 += 12;
    		});
    		$(".grafico5").height(itemHeight5);

    		
    		 grafico5.datasets = [dataset5];
    		 
    		 var ctx5 = document.getElementById("grafico5").getContext("2d");;
    		

    		 if(myChart5!= null){
    			 myChart5.destroy();
    		 }
    		 var	 config5={
	    		     data: grafico5,
	    		     options: {
	    		    	 	responsive: true, 
	    		    	 	maintainAspectRatio: false
	    		    	 	}
			};
 			if(Object.keys(repartoStrumentiJson).length<5){
 				config5.type = "pieLabels";
 				config5.options.tooltips = {
 			    		 callbacks: {
 			    		      // tooltipItem is an object containing some information about the item that this label is for (item that will show in tooltip). 
 			    		      // data : the chart data item containing all of the datasets
 			    		      label: function(tooltipItem, data) {
 			    		    	  var value = data.datasets[0].data[tooltipItem.index];
 			                      var label = data.labels[tooltipItem.index];
 			                      var percentage =  value / total5 * 100;
 			                     
 			                      return label + ': ' + value + ' - ' + percentage.toFixed(2) + '%';

 			    		      }
 			    		    }
 	  		 		 };
 				$('#grafico5').addClass("col-lg-6");
 			}else{
 				config5.type = "horizontalBar";	
 				$('#grafico5').removeClass("col-lg-6");
 			
 			}
    		  myChart5 = new Chart(ctx5, config5);
    	 
    	 }else{
    		 if(myChart5!= null){
    			 myChart5.destroy();
    		 }
    	 }
    	 
     /* GRAFICO 6*/
    	 
    	 numberBack6 = Math.ceil(Object.keys(utilizzatoreStrumentiJson).length/6);
    	 if(numberBack6>0){
    		 
    	 
    		grafico6 = {};
    		grafico6.labels = [];
    		 
    		dataset6 = {};
    		dataset6.data = [];
    		dataset6.label = "# Strumenti Utilizzatore";
    		
    		
     		dataset6.backgroundColor = [ ];
    		dataset6.borderColor = [ ];
    		for (i = 0; i < numberBack6; i++) {
    			newArr = [
    		         'rgba(255, 99, 132, 0.2)',
    		         'rgba(54, 162, 235, 0.2)',
    		         'rgba(255, 206, 86, 0.2)',
    		         'rgba(75, 192, 192, 0.2)',
    		         'rgba(153, 102, 255, 0.2)',
    		         'rgba(255, 159, 64, 0.2)'
    		     ];
    			
    			newArrB = [
    		         'rgba(255,99,132,1)',
    		         'rgba(54, 162, 235, 1)',
    		         'rgba(255, 206, 86, 1)',
    		         'rgba(75, 192, 192, 1)',
    		         'rgba(153, 102, 255, 1)',
    		         'rgba(255, 159, 64, 1)'
    		     ];
    			
    			dataset6.backgroundColor = dataset6.backgroundColor.concat(newArr);
    			dataset6.borderColor = dataset6.borderColor.concat(newArrB);
    		}
    		

    		dataset6.borderWidth = 1;
    		var itemHeight6 = 200;
    		var total6 = 0;
    		$.each(utilizzatoreStrumentiJson, function(i,val){
    			grafico6.labels.push(i);
    			dataset6.data.push(val);
    			total6 += val;
    			itemHeight6 += 12;
    		});

    		 grafico6.datasets = [dataset6];
    		 
    		 var ctx6 = document.getElementById("grafico6").getContext("2d");;
    		 
    		 if(myChart6!= null){
    			 myChart6.destroy();
    		 }


    		 
    		 var	 config6={
		    		     data: grafico6,
		    		     options: {
		    		    	 	responsive: true, 
		    		    	 	maintainAspectRatio: false
		    		    	 	}
				};
    		 
 			if(Object.keys(utilizzatoreStrumentiJson).length<5){

 				$('#grafico6').addClass("col-lg-6");
 				config6.type = "pieLabels";
 				config6.options.tooltips = {
		    		 callbacks: {
		    		      // tooltipItem is an object containing some information about the item that this label is for (item that will show in tooltip). 
		    		      // data : the chart data item containing all of the datasets
		    		      label: function(tooltipItem, data) {
		    		    	  var value = data.datasets[0].data[tooltipItem.index];
		                      var label = data.labels[tooltipItem.index];
		                      var percentage =  value / total6 * 100;
		                     
		                      return label + ': ' + value + ' - ' + percentage.toFixed(2) + '%';

		    		      }
		    		    }
  		 		 };
 			}else{
 				config6.type = "horizontalBar";	
 				$('#grafico6').removeClass("col-lg-6");
 			
 			}
    		 $(".grafico6").height(itemHeight6);
    		  myChart6 = new Chart(ctx6, config6);
    	 
    	 }else{
    		 if(myChart6!= null){
    			 myChart6.destroy();
    		 }
    	 }
    	 
    	 
    	 if(	numberBack1==0 && numberBack2==0 && numberBack3==0 && numberBack4==0 && numberBack5==0 && numberBack6==0){
    		 $(".boxgrafici").hide();
    		 
    	 }else{
    		 $(".boxgrafici").show();
    	 }
    
    });
    
    
    
    
    
    
    
    function initRequisitiTable(selector) {
	    const table = $(selector).DataTable({
	        language: {
	            emptyTable: "Nessun dato presente nella tabella",
	            info: "Vista da _START_ a _END_ di _TOTAL_ elementi",
	            infoEmpty: "Vista da 0 a 0 di 0 elementi",
	            infoFiltered: "(filtrati da _MAX_ elementi totali)",
	            infoThousands: ".",
	            lengthMenu: "Visualizza _MENU_ elementi",
	            loadingRecords: "Caricamento...",
	            processing: "Elaborazione...",
	            search: "Cerca:",
	            zeroRecords: "La ricerca non ha portato alcun risultato.",
	            paginate: {
	                first: "Inizio",
	                previous: "Precedente",
	                next: "Successivo",
	                last: "Fine"
	            },
	            aria: {
	                srtAscending: ": attiva per ordinare la colonna in ordine crescente",
	                sortDescending: ": attiva per ordinare la colonna in ordine decrescente"
	            }
	        },
	        pageLength: 25,
	        order: [[1, "desc"]],
	        paging: false,
	        ordering: true,
	        info: true,
	        searchable: false,
	        targets: 0,
	        responsive: true,
	        scrollX: false,
	        stateSave: true,
	        select: {
	            style: 'multi+shift',
	            selector: 'td:nth-child(1)'
	        },
	        columnDefs: [
	            { responsivePriority: 1, targets: 1 },
	            { className: "select-checkbox", targets: 0, orderable: false }
	        ],
	        buttons: [{
	            extend: 'colvis',
	            text: 'Nascondi Colonne'
	        }]
	    });

	    
	    
	    
	    return table;
	}
    
    function aggiungiRequisito() {

        pleaseWaitDiv = $('#pleaseWaitDialog');
        pleaseWaitDiv.modal();

        $.ajax({

            url: "gestioneRisorse.do",

            type: "POST",  

            dataType: "json",

            data: {
                action: "get_dati_requisiti_intervento",
                id_intervento: '${intervento.id}'
            },

            success: function(data) {

                console.log("RISPOSTA get_dati_requisiti_intervento:", data);

                if(data.success) {

                    var listaDocumentale = data.lista_documentale || [];
                    var listaSanitari = data.lista_sanitari || [];
                    var listaRequisitiJson = data.lista_requisiti || [];
                    var map_relazioni = data.map_relazioni || {};

                    var t_doc =
                        $("#tabRequisitiDocumentaliModal").DataTable();

                    var t_san =
                        $("#tabRequisitiSanitariModal").DataTable();


                    /*
                     * Pulizia tabelle
                     */
                    t_doc.clear();
                    t_san.clear();


                    /*
                     * REQUISITI DOCUMENTALI
                     */
                    for(var i = 0; i < listaDocumentale.length; i++) {

                        var requisito = listaDocumentale[i];

                        var row = t_doc.row.add([
                            "",
                            requisito.id,
                            requisito.categoria.codice,
                            requisito.categoria.descrizione
                        ]);

                        row.node().id =
                            "row_doc_" + requisito.id;
                    }


                    /*
                     * REQUISITI SANITARI
                     */
                    for(var i = 0; i < listaSanitari.length; i++) {

                        var requisito = listaSanitari[i];

                        var row = t_san.row.add([
                            "",
                            requisito.id,
                            requisito.descrizione
                        ]);

                        row.node().id =
                            "row_san_" + requisito.id;
                    }


                    t_doc.draw();
                    t_san.draw();


                    /*
                     * Preselezione requisiti già presenti
                     */
                    for(
                        var i = 0;
                        i < listaRequisitiJson.length;
                        i++
                    ) {

                        var r = listaRequisitiJson[i];


                        if(r.requisito_documentale != null) {

                            t_doc.row(
                                "#row_doc_" +
                                r.requisito_documentale.id,
                                {
                                    page: 'all'
                                }
                            ).select();
                        }


                        if(r.requisito_sanitario != null) {

                            t_san.row(
                                "#row_san_" +
                                r.requisito_sanitario.id,
                                {
                                    page: 'all'
                                }
                            ).select();
                        }
                    }


                    /*
                     * Sincronizzazione documentale/sanitario
                     */
                    let isSyncing = false;


                    /*
                     * Tolgo gli handler precedenti
                     */
                    t_doc.off('select.syncRequisiti');

                    t_san.off('select.syncRequisiti');


                    /*
                     * DOCUMENTALE -> SANITARIO
                     */
                    t_doc.on(
                        'select.syncRequisiti',
                        function(
                            e,
                            dt,
                            type,
                            indexes
                        ) {

                            if(isSyncing)
                                return;


                            if(type === 'row') {

                                var rowData =
                                    t_doc
                                        .row(indexes[0])
                                        .data();


                                var idDocumentale =
                                    rowData[1];


                                if(
                                    map_relazioni.hasOwnProperty(
                                        idDocumentale
                                    )
                                ) {

                                    var idSanitario =
                                        map_relazioni[
                                            idDocumentale
                                        ];


                                    isSyncing = true;


                                    t_san.row(
                                        "#row_san_" +
                                        idSanitario,
                                        {
                                            page: 'all'
                                        }
                                    ).select();


                                    isSyncing = false;
                                }
                            }
                        }
                    );


                    /*
                     * SANITARIO -> DOCUMENTALE
                     */
                    t_san.on(
                        'select.syncRequisiti',
                        function(
                            e,
                            dt,
                            type,
                            indexes
                        ) {

                            if(isSyncing)
                                return;


                            if(type === 'row') {

                                var rowData =
                                    t_san
                                        .row(indexes[0])
                                        .data();


                                var idSanitario =
                                    Number(
                                        rowData[1]
                                    );


                                var chiave =
                                    Object.entries(
                                        map_relazioni
                                    ).find(
                                        function(entry) {

                                            return Number(
                                                entry[1]
                                            ) === idSanitario;
                                        }
                                    );


                                if(chiave !== undefined) {

                                    var idDocumentale =
                                        chiave[0];


                                    isSyncing = true;


                                    t_doc.row(
                                        "#row_doc_" +
                                        idDocumentale,
                                        {
                                            page: 'all'
                                        }
                                    ).select();


                                    isSyncing = false;
                                }
                            }
                        }
                    );


                    /*
                     * Apro modal
                     */
                    $('#modalNuovoRequisito')
                        .modal('show');


                } else {

                    $('#myModalErrorContent').html(
                        data.messaggio
                            ? data.messaggio
                            : "Errore durante il caricamento dei requisiti."
                    );


                    $('#myModalError')
                        .removeClass()
                        .addClass(
                            "modal modal-danger"
                        )
                        .modal('show');
                }

            },


            error: function(xhr, status, error) {

                console.error(
                    "ERRORE get_dati_requisiti_intervento"
                );

                console.error(
                    "HTTP:",
                    xhr.status
                );

                console.error(
                    "STATUS:",
                    status
                );

                console.error(
                    "ERROR:",
                    error
                );

                console.error(
                    "RESPONSE:",
                    xhr.responseText
                );


                $('#myModalErrorContent').html(
                    "Errore durante il caricamento dei requisiti."
                    + "<br>HTTP: "
                    + xhr.status
                    + "<br>"
                    + error
                );


                $('#myModalError')
                    .removeClass()
                    .addClass(
                        "modal modal-danger"
                    )
                    .modal('show');
            },


            complete: function() {

                /*
                 * Chiudo sempre il please wait,
                 * sia in caso di successo
                 * sia in caso di errore.
                 */
                pleaseWaitDiv.modal('hide');
            }

        });
    }
	   var lista_risorse_json = [];
	   var lista_requisiti_doc_risorse = {};
	   var risorse_intervento = [];

    
    function assegnaRisorsa(id_intervento, risorse_all) {

        pleaseWaitDiv = $('#pleaseWaitDialog');
        pleaseWaitDiv.modal();

        var dataObj = {};
        dataObj.id_intervento = id_intervento;

        callAjax(
            dataObj,
            "gestioneRisorse.do?action=get_risorse_disponibili",
            function(data) {

                if(data.success) {

                    /*
                     * Questi dati non vengono più caricati all'apertura pagina.
                     * Li inizializziamo solo quando si apre il modal Assegna Risorsa.
                     */
                    lista_risorse_json = data.lista_risorse_all || [];
                    lista_requisiti_doc_risorse = data.lista_req_doc_json || {};
                    risorse_intervento =data.risorse_intervento_json || [];

                    var forzato = ${isPresentForzato};
                    var listaDaMostrare = [];

                    /*
                     * - risorse_all == 1: pulsante "Tutte le risorse"
                     * - forzato == 1 alla prima apertura: manteniamo il comportamento legacy,
                     *   mostrando tutte le risorse
                     * - altrimenti: solo risorse disponibili/con requisiti
                     */
                    if((risorse_all != null && risorse_all == 1) || (risorse_all == null && forzato == 1)) {

                        listaDaMostrare = lista_risorse_json;

                        $('#risorse_requisiti_btn').attr("disabled", false);
                        $('#risorse_tutte_btn').attr("disabled", true);

                    } else {

                        listaDaMostrare = data.lista_risorse_disponibili || [];

                        $('#risorse_requisiti_btn').attr("disabled", true);
                        $('#risorse_tutte_btn').attr("disabled", false);
                    }

                    popolaTabellaRisorse(listaDaMostrare);

                    $("#modalRisorse").modal();

                } else {

                    $('#myModalErrorContent').html(
                        data.messaggio
                            ? data.messaggio
                            : "Errore durante il caricamento delle risorse."
                    );

                    $('#myModalError')
                        .removeClass()
                        .addClass("modal modal-danger")
                        .modal();
                }

                pleaseWaitDiv.modal('hide');
            },
            "GET"
        );
    }


    function popolaTabellaRisorse(lista_risorse) {

        var t = $('#tabRisorse').DataTable();

        t.clear().draw();

        var table_data = [];

        for(var i = 0; i < lista_risorse.length; i++) {

            var risorsa = lista_risorse[i];
            var dati = {};

            dati.check = null;
            dati.id = risorsa.id;

            /*
             * PREPOSTO
             */
            var requisitiDocumentaliRisorsa =
                lista_requisiti_doc_risorse[risorsa.id];

            if(
                requisitiDocumentaliRisorsa != null
                &&
                requisitiDocumentaliRisorsa.find(function(item) {
                    return item.id === 31;
                })
            ) {
                dati.nominativo = risorsa.utente.nominativo + " [P]";
            } else {
                dati.nominativo = risorsa.utente.nominativo;
            }


            /*
             * Eventuale associazione già esistente con l'intervento.
             */
            var associazione = risorse_intervento.find(function(r) {
                return r.risorsa.id === risorsa.id;
            });


            if(associazione) {

                dati.data =
                    '<input type="text" ' +
                    'style="width:100%" ' +
                    'class="form-control daterange" ' +
                    'id="daterange_' + risorsa.id + '" ' +
                    'autocomplete="off" ' +
                    'value="' +
                    associazione.data_inizio +
                    ' - ' +
                    associazione.data_fine +
                    '"/>';

            } else {

                dati.data =
                    '<input type="text" ' +
                    'style="width:100%" ' +
                    'class="form-control daterange" ' +
                    'id="daterange_' + risorsa.id + '" ' +
                    'autocomplete="off"/>';
            }


            dati.azioni =
                "<a class='btn btn-primary' " +
                "onClick='mostraRequisiti(" +
                risorsa.id +
                ")'>Requisiti</a>";


            dati.DT_RowId = "riga_risorse_" + risorsa.id;

            table_data.push(dati);
        }


        t.rows.add(table_data).draw();
        t.columns.adjust().draw();


        $('.daterange').daterangepicker({
            locale: {
                format: 'DD/MM/YYYY',
                applyLabel: 'Applica',
                cancelLabel: 'Annulla',
                daysOfWeek: ['Do', 'Lu', 'Ma', 'Me', 'Gi', 'Ve', 'Sa'],
                monthNames: [
                    'Gennaio',
                    'Febbraio',
                    'Marzo',
                    'Aprile',
                    'Maggio',
                    'Giugno',
                    'Luglio',
                    'Agosto',
                    'Settembre',
                    'Ottobre',
                    'Novembre',
                    'Dicembre'
                ],
                firstDay: 1
            },
            autoUpdateInput: false
        });


        $('.daterange')
            .off('apply.daterangepicker.gestioneRisorse')
            .on(
                'apply.daterangepicker.gestioneRisorse',
                function(ev, picker) {

                    $(this).val(
                        picker.startDate.format('DD/MM/YYYY')
                        + ' - '
                        + picker.endDate.format('DD/MM/YYYY')
                    );
                }
            );


        $('.daterange')
            .off('cancel.daterangepicker.gestioneRisorse')
            .on(
                'cancel.daterangepicker.gestioneRisorse',
                function() {
                    $(this).val('');
                }
            );


        /*
         * Seleziono le risorse già assegnate che sono presenti
         * nella lista attualmente visualizzata.
         */
        for(var i = 0; i < risorse_intervento.length; i++) {

            var row = t.row(
                "#riga_risorse_" + risorse_intervento[i].risorsa.id
            );

            if(row.node()) {
                row.select();
            }
        }


        /*
         * Evitiamo di accumulare listener ad ogni riapertura del modal.
         */
        t.off('select.gestioneRisorse');
        t.off('deselect.gestioneRisorse');


        t.on(
            'select.gestioneRisorse',
            function(e, dt, type, indexes) {

                if(type !== 'row')
                    return;

                var rowNode = t.row(indexes[0]).node();

                $(rowNode)
                    .find('td')
                    .eq(3)
                    .find('input')
                    .attr("required", true);
            }
        );


        t.on(
            'deselect.gestioneRisorse',
            function(e, dt, type, indexes) {

                if(type !== 'row')
                    return;

                var rowNode = t.row(indexes[0]).node();

                $(rowNode)
                    .find('td')
                    .eq(3)
                    .find('input')
                    .attr("required", false);
            }
        );
    }


    $('#formAssegnaRisorsa').on('submit', function(e){
    	
   	 e.preventDefault();
   	// $('#id_risorsa').val($("#risorse_disponibili").val())
   	 
   	 
   	 	  var t1 = $('#tabRisorse').DataTable();
   	 var valori = "";
   	 var requisito_preposto = "${requisito_preposto}";
   	var preposto_selezionato = false;
  /*   t1.rows({ selected: false }).every(function () {
    	   var $row = $(this.node());
    	$row.find('td').eq(3).find('input').attr("required", false);
    }); */
   	
	    t1.rows({ selected: true }).every(function () {
	        var $row = $(this.node());
	        var id = $row.find('td').eq(1).text().trim(); 
	        var nominativo = $row.find('td').eq(2).text().trim()
	 
	        var date = $row.find('td').eq(3).find('input').val(); // Colonna ID
	        $row.find('td').eq(3).find('input').attr("required", true);
	        
	        valori += id+","+date + ";";
	        
	        if(nominativo.includes("[P]")){
	        	preposto_selezionato = true;
	        }
	        
	    });
	    
	    
	    $('#id_risorsa').val(valori.slice(0, -1));
	    
	    if(requisito_preposto == 1){
        	if(preposto_selezionato){

        		 callAjaxForm('#formAssegnaRisorsa','gestioneRisorse.do?action=associa_intervnto_risorsa');

        	}else{
        		$('#myModalErrorContent').html("Attenzione devi selezionare almeno un PREPOSTO [P] per questo intervento!")
        		$('#myModalError').removeClass()
        		$('#myModalError').addClass("modal modal-danger")
        		$('#myModalError').modal()
        	}
        }else{

        	 callAjaxForm('#formAssegnaRisorsa','gestioneRisorse.do?action=associa_intervnto_risorsa');

        }


    })
    	
  

    
function mostraRequisiti(id_risorsa){
	
	var str_doc ="<ul class='list-group list-group-unbordered'>";
	var str_san ="<ul class='list-group list-group-unbordered'>";
	
	var risorsa_json = lista_risorse_json.find(item => item.id === id_risorsa);
	
	if(risorsa_json!=null){
		var listaRequisiti = risorsa_json.listaRequisiti;
		
		var risorsa_doc_json = lista_requisiti_doc_risorse[id_risorsa];
		
		if(risorsa_doc_json!=null){
			for(var i = 0; i<risorsa_doc_json.length;i++){

				str_doc+='<li class="list-group-item">'+risorsa_doc_json[i].corso_cat.descrizione+' - Scadenza: '+ risorsa_doc_json[i].data_scadenza+' <b class="pull-right"><a target="_blank" class="btn btn-danger btn-xs" href="gestioneFormazione.do?action=download_attestato&ajax=1&id_corso='+risorsa_doc_json[i].id+'&id_partecipante='+risorsa_json.partecipante.id+'" title="Click per scaricare l\'attestato"><i class="fa fa-file-pdf-o"></i></a> </b></li>';
				
				
		}
		}
		
	for(var i = 0; i<listaRequisiti.length;i++){
		if(listaRequisiti[i].req_sanitario!=null){
			if(listaRequisiti[i].stato == 1){
				stato = "IDONEO";
			}else if(listaRequisiti[i].stato == 2){
				stato = "NON IDONEO";
			}else if(listaRequisiti[i].stato == 3){
				stato = "PARZIALMENTE IDONEO ("+ listaRequisiti[i].note+")";
			}
			str_san+="<li class='list-group-item'>"+listaRequisiti[i].req_sanitario.descrizione+ " - " +stato+ " - Scadenza: "+ listaRequisiti[i].req_san_data_fine+"</li>"	
		}
		
	}
	}


	str_doc +="</ul>";
	str_san +="</ul>";
	$("#content_requisiti_doc").html(str_doc);
	$("#content_requisiti_san").html(str_san);
	
	$('#modalRequisiti').modal()
}


var _loaderInterval = null;
var _loaderProgress = 0;

function avviaModaleCaricamento() {
	  _loaderProgress = 0;
	  var barra = document.getElementById('barraInterna');
	  var perc  = document.getElementById('percentualeCaricamento');
	  var testo = document.getElementById('testoCaricamento');

	  barra.style.transition = 'width 0.5s ease';
	  barra.style.background = '#27ae60';
	  barra.style.width = '0%';
	  perc.innerText = '0%';
	  perc.style.color = '#27ae60';
	  testo.innerText = 'Preparazione...';
	  testo.style.color = '#555';

	  $('#modalCaricamento').modal('show');
	}

function completaModaleCaricamento(successo) {
	  clearInterval(_loaderInterval);

	  var barra = document.getElementById('barraInterna');
	  var perc  = document.getElementById('percentualeCaricamento');
	  var testo = document.getElementById('testoCaricamento');

	  barra.style.transition = 'width 0.4s ease';
	  barra.style.width = '100%';
	  perc.innerText = '100%';

	  if (successo) {

		    testo.innerText = 'Pacchetto inviato con successo!';
		    testo.style.color = '#27ae60';
		    perc.style.color = '#27ae60';

		    document.getElementById('btnOkCaricamento').className = 'btn btn-success';

		    // nasconde report
		    document.getElementById('btnInviaReport').style.display = 'none';

		} else {

		    testo.style.color = '#e74c3c';
		    barra.style.background = '#e74c3c';
		    perc.style.color = '#e74c3c';

		    document.getElementById('btnOkCaricamento').className = 'btn btn-danger';

		    // mostra report
		    document.getElementById('btnInviaReport').style.display = 'inline-block';
		}

		document.getElementById('btnOkCaricamento').style.display = 'block';
	  

	  
	}

	function chiudiModaleCaricamento() {
	  $('#modalCaricamento').modal('hide');
	  location.reload();
	}

function avviaEInvia(idIntervento) {
	var check_allegato;
	if ($('#check_allegato').is(':checked')) {
		check_allegato =1;
	} else {
		check_allegato =0;
	}
	var idIntervento = idIntervento;

	console.log("check allegato "+check_allegato);
	  var params = 'action=inviaPacchettoCliente'
		          + '&idIntervento=' + idIntervento
	             + '&email=' + encodeURIComponent($('#emailCliente').val())
	             + '&notaConsegnaCliente=' + encodeURIComponent($('#notaConsegnaCliente').val())
	             + '&corteseAttenzione=' + encodeURIComponent($('#corteseAttenzione').val())
	             + '&gridRadios=' + $('input[name="gridRadios"]:checked').val()
	             + '&check_allegato=' + check_allegato;

	  $('#myModalInvioPacchetoCliente').modal('hide');
	  setTimeout(function() {
	    avviaModaleCaricamento();
	  }, 400);

	  var xhr = new XMLHttpRequest();
	  xhr.withCredentials = true;
	  xhr.open('POST', 'gestioneMisura.do');
	  xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');

	  xhr.onprogress = function() {
	    // legge ogni riga mandata dal server
	    var lines = xhr.responseText.split('\n');
	    lines.forEach(function(line) {
	      if (line.startsWith('data: ')) {
	        try {
	          var data = JSON.parse(line.substring(6));
	          
	          // aggiorna barra
	          var barra = document.getElementById('barraInterna');
	          var perc  = document.getElementById('percentualeCaricamento');
	          var testo = document.getElementById('testoCaricamento');

	          barra.style.width = data.progress + '%';
	          perc.innerText = data.fase !== undefined ? 'Fase ' + data.fase : data.progress + '%';
	          testo.innerText = data.testo;

	          // se ha finito
	          if (data.progress === 100) {
	        	  if (data.success === false) {
	        		    clearInterval(_loaderInterval);
	        		    barra.style.background = '#e74c3c';
	        		    perc.style.color = '#e74c3c';
	        		    testo.style.color = '#e74c3c';
	        		    testo.innerText = data.testo;   
	        		    document.getElementById('btnOkCaricamento').style.display = 'block';
	        		    // mostra report
	        		    document.getElementById('btnInviaReport').style.display = 'inline-block';
	        		}else {
                      completaModaleCaricamento(true);
                  }
	          } 

	        } catch(e) {}
	      }
	    });
	  };

	  xhr.onerror = function() {
	    completaModaleCaricamento(false);
	  };

	  xhr.send(params);
	}



function validaEmail(email) {
    var pattern = /^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$/;
    return pattern.test(email.trim());
}

function validaEmailClienti() {
    var emailField = document.getElementById("emailCliente");
    var valore = emailField.value.trim();
    
    // Se il campo è vuoto, passa (opzionale: rendilo obbligatorio se vuoi)
    if (valore === "") return true;
    
    var emails = valore.split(";");
    var nonValide = [];
    
    for (var i = 0; i < emails.length; i++) {
        var email = emails[i].trim();
        if (email !== "" && !validaEmail(email)) {
            nonValide.push(email);
        }
    }
    
    if (nonValide.length > 0) {
        alert("Le seguenti email non sono valide:\n" + nonValide.join("\n"));
        emailField.focus();
        return false;
    }
    
    return true;
}

function concludiAttivita(){
	
	  var id_intervento = ${intervento.id};
	console.log("id intervento " + id_intervento);


	 $.ajax({
	        type: "POST",
	        url: "gestioneIntervento.do?action=concludi_attivita",
	     data: {  id_intervento: id_intervento},
	        dataType: "json",

	        success: function (data, textStatus) {
	            if (data.success) {
	            	chiudiModalConcludiAttivita();
	            	$('#report_button').hide();
    				$('#visualizza_report').hide();
    				$("#modalModificaDocente").modal("hide");
    			  $('#myModalErrorContent').html("Attivita Conclusa!");
    			  	$('#myModalError').removeClass();
    				$('#myModalError').addClass("modal modal-success");
    				$('#myModalError').modal('show');
    				
    			$('#myModalError').on('hidden.bs.modal', function(){	         			
    				
    				 location.reload()
    			});

	            } else {
	            	
	                pleaseWaitDiv.modal('hide');

	                $('#myModalErrorContent').html(
	                        "Attenzione! Errore Generico."
	                    );
	                $('#myModalError').removeClass();
	                $('#myModalError').addClass("modal modal-danger");
	                $('#report_button').hide();
	                $('#visualizza_report').hide();
	                $('#myModalError').modal('show');
	            }
	        },

	     error: function (jqXHR, textStatus, errorThrown) {
	      pleaseWaitDiv.modal('hide');
	      $('#myModalYesOrNo').modal('hide');

	      var msg = "Si è verificato un errore imprevisto.";
	      try {
	          var resp = JSON.parse(jqXHR.responseText);
	          if (resp && resp.messaggio) msg = resp.messaggio;
	      } catch (e) { /* risposta non JSON, tengo il default */ }

	      $('#myModalErrorContent').html(msg);
	      $('#myModalError').removeClass();
	      $('#myModalError').addClass("modal modal-danger");
	      $('#report_button').show();
	      $('#visualizza_report').show();
	      $('#myModalError').modal('show');
	  }
	    });
}



function modalConcludiAttivita(){
	console.log("id intervento " + ${intervento.id});
	$('#myModalConcludiAttivita').modal('show');
}


function chiudiModalConcludiAttivita(){
	$('#myModalConcludiAttivita').modal('hide');
}


function nuovoIntervento(commessa,codicePaccoOrigine){
	 
	   $.ajax({
        type: "POST",
        url: "gestioneIntervento.do?action=ricerca_intervento_pacco",
     data: {commessa: commessa},
        dataType: "json",

        success: function (data, textStatus) {
            if (data.success) {
             popolaSelectOrigine(data.lista_origine || []);
             
             if (codicePaccoOrigine !== null && codicePaccoOrigine !== undefined && codicePaccoOrigine !== '') {
            	    $('#origine').val(codicePaccoOrigine).trigger('change');
            	}
             
             $('#myModalCambiaPaccoOrigine').modal('show');
           
            } else {
            	
                pleaseWaitDiv.modal('hide');

                $('#myModalErrorContent').html(
                        "Attenzione! Errore Generico."
                    );
                $('#myModalError').removeClass();
                $('#myModalError').addClass("modal modal-danger");
                $('#report_button').hide();
                $('#visualizza_report').hide();
                $('#myModalError').modal('show');
            }
        },

     error: function (jqXHR, textStatus, errorThrown) {
      pleaseWaitDiv.modal('hide');
      $('#myModalYesOrNo').modal('hide');

      var msg = "Si è verificato un errore imprevisto.";
      try {
          var resp = JSON.parse(jqXHR.responseText);
          if (resp && resp.messaggio) msg = resp.messaggio;
      } catch (e) { /* risposta non JSON, tengo il default */ }

      $('#myModalErrorContent').html(msg);
      $('#myModalError').removeClass();
      $('#myModalError').addClass("modal modal-danger");
      $('#report_button').show();
      $('#visualizza_report').show();
      $('#myModalError').modal('show');
  }
    });
}

function popolaSelectOrigine(lista){
	   listaPacchi = lista;   
	    var $sel = $('#origine');
	    $sel.empty();

	    // Prima opzione
	    $sel.append($('<option>', {
	        value: '0',
	        text: 'Nessun Pacco'
	    }));

	    // Poi le altre
	    $.each(lista, function(i, val){
	        $sel.append($('<option>', {
	            value: val,
	            text: val
	        }));
	    });

	    $sel.trigger('change');
	}


function modificapaccoOrigine(origine,idIntervento) {
	
	  var origine = $('#origine').val();
	  console.log("origine "  + origine);
	    $.ajax({
	        url: "gestioneIntervento.do?action=modificaPaccoOrigine",
	        type: "POST",
	        data: { origine: origine,
	        	idIntervento: idIntervento},
	        dataType: "json",
	        success: function(datab) {
	            
	            if (datab.success) {
	            	console.log("risposta:", datab.success);
	            	$('#myModalCambiaPaccoOrigine').modal('hide');
	                $('#myModalInvalidaSessione').modal('show');
	                
	            } else {
	                $('#myModalErrorContent').html("Errore durante l'operazione!");
	                $('#myModalError').removeClass();
	                $('#myModalError').addClass("modal modal-danger");
	                $('#myModalError').modal('show');
	            }
	        },
	        error: function(xhr, status, error) {
	            console.log("Errore AJAX:", xhr.responseText, status, error);
	        }
	    });
	}

  </script>
</jsp:attribute> 
</t:layout>







