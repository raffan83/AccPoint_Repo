package it.portaleSTI.action;

import java.io.IOException;
import java.io.PrintWriter;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.hibernate.Session;

import com.google.gson.Gson;
import com.google.gson.JsonObject;

import it.portaleSTI.DAO.DirectMySqlDAO;
import it.portaleSTI.DAO.SessionFacotryDAO;
import it.portaleSTI.DTO.ClienteDTO;
import it.portaleSTI.DTO.CompanyDTO;
import it.portaleSTI.DTO.InterventoDTO;
import it.portaleSTI.DTO.SedeDTO;
import it.portaleSTI.DTO.SessioneDTO;
import it.portaleSTI.DTO.UtenteDTO;
import it.portaleSTI.Exception.STIException;
import it.portaleSTI.Util.Utility;
import it.portaleSTI.bo.GestioneAnagraficaRemotaBO;
import it.portaleSTI.bo.GestioneInterventoBO;
import it.portaleSTI.bo.GestioneSessioneBO;

/**
 * Servlet implementation class ListaStrumentiNew
 */
@WebServlet(name = "listaSessioni", urlPatterns = { "/listaSessioni.do" })
public class ListaSessioni extends HttpServlet {
	private static final long serialVersionUID = 1L;
	static final Logger logger = Logger.getLogger(ListaSessioni.class);

    /**
     * @see HttpServlet#HttpServlet()
     */
    public ListaSessioni() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doPost(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		if(Utility.validateSession(request,response,getServletContext()))return;
		
		response.setContentType("text/html");
		
		Session session=SessionFacotryDAO.get().openSession();
		session.beginTransaction();
		
		
		CompanyDTO cmp=(CompanyDTO)request.getSession().getAttribute("usrCompany");
		UtenteDTO utente = (UtenteDTO) request.getSession().getAttribute("userObj");
		
		String action=request.getParameter("action");
		
		try {
		
	logger.error(Utility.getMemorySpace()+" Action: "+action +" - Utente: "+utente.getNominativo());
			
			if(action == null || action.equals("")) {
			
			List<SessioneDTO> listaSessioni= new ArrayList<>();
			listaSessioni =(List<SessioneDTO>) request.getSession().getAttribute("listaSessioniYear");
			
			String anno=request.getParameter("year");
			int year=0;
			
			if(anno==null) {
				year = Calendar.getInstance().get(Calendar.YEAR);
			}else 
			{
				year=Integer.parseInt(anno);
			}
			
			
			listaSessioni = GestioneSessioneBO.getSessioni(year);
			
			request.getSession().setAttribute("listaSessioniYear",listaSessioni);
			request.getSession().setAttribute("current_year", year);
			request.getSession().setAttribute("yearList", Utility.getYearList());

		
			
			
		
				 request.getSession().setAttribute("intervento_attivo","0");
			
				 
					RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/site/listaSessioni.jsp");
			     	dispatcher.forward(request,response);
			     	
			     	session.getTransaction().commit();
					session.close();
				
			} else if(action.equals("lista_interventi_mensili")) {
				
				
				 String intervento_attivo = request.getParameter("intervento_attivo");
	       		 String date_after = request.getParameter("date_after");
					String date_before = request.getParameter("date_before");
					String stringCerca = request.getParameter("stringCerca");
					
					List<InterventoDTO> lista_interventi = new ArrayList<>();
					lista_interventi =(List<InterventoDTO>) request.getSession().getAttribute("lista_interventi_date");
					
					if(lista_interventi==null ||stringCerca !=null) {

					Date before = null;
					Date start = null;
					
					
					DateFormat df = new SimpleDateFormat("yyyy-MM-dd");	
					if(date_after == null) {
						start = new Date();
						
						Calendar calendar = Calendar.getInstance();
						calendar.setTime(start);
						calendar.add(Calendar.MONTH, -1);
						
						before = calendar.getTime();
					}else {
						
						
						before = df.parse(date_before);
						start = df.parse(date_after);	
						
					}
					
					String startString = df.format(start);
					String beforeString = df.format(before);
					
					
					lista_interventi = DirectMySqlDAO.getInterventoSessioni(startString, beforeString);
				
			
					

						request.getSession().setAttribute("date_after",df.format(start));
						 request.getSession().setAttribute("date_before",df.format(before));	
					} 
					 request.getSession().setAttribute("lista_interventi_date", lista_interventi);
						 request.getSession().setAttribute("intervento_attivo",1);
						 
						 RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/site/listaSessioni.jsp");
					     	dispatcher.forward(request,response);
					     	
					     	session.getTransaction().commit();
							session.close();
				
			}
		}
		catch(Exception ex)
    	{
			
	     session.getTransaction().rollback();
	     session.close();	
   		 ex.printStackTrace();
   	     request.setAttribute("error",STIException.callException(ex));
   	     request.getSession().setAttribute("exception", ex);
   		 RequestDispatcher dispatcher = getServletContext().getRequestDispatcher("/site/error.jsp");
   	     dispatcher.forward(request,response);	
   	}  
     	
	}

}
