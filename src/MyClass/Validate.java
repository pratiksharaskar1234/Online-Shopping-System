package MyClass;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Validate
 */
public class Validate extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Validate() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String f1= request.getParameter("t");
		File f = new File("D:\\QR\\"+f1+".png");
		 
        // Checking if the specified file exists or not
        if (f.exists()){
        	request.setAttribute("v", "valid");
        	response.sendRedirect("orderdeatil.jsp?order="+f1);
        
        }
        else { 
        	request.setAttribute("v","invalid");
        request.getRequestDispatcher("scanqr.jsp").forward(request, response);
        }
   
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String f1= request.getParameter("t");
		File f = new File("D:\\QR\\"+f1+".png");
		 
        // Checking if the specified file exists or not
        if (f.exists()){
        	request.setAttribute("v", "valid");
        	response.sendRedirect("qrviewproduct.jsp?order="+f1);
        
        }
        else { 
        	request.setAttribute("v","invalid");
        request.getRequestDispatcher("scanqr.jsp").forward(request, response);
        }
   
		
	}

}
