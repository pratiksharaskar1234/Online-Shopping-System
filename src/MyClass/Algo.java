package MyClass;


import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Date;
import java.util.List;
import java.util.Scanner;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;




/**
 * Servlet implementation class in
 */
public class Algo extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public Algo() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doPost(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String action = request.getParameter("action");
		//String lname = request.getParameter("lname");
		String UPLOAD_DIRECTORY = "D:\\project\\code\\project2223\\python\\online_shopping";
		String lname = "";
		  String nextPath = "/homepage.jsp";
		String date  = request.getParameter("date");
		Date date1 = new Date();
		double aEmotion12[] = new double[10]; 
		 if(action == null){
			
			 double startTime = System.currentTimeMillis();
			
				
				 String name = "";
				if(ServletFileUpload.isMultipartContent(request)){
		            try {
		                List<FileItem> multiparts = null;
						try {
							multiparts = new ServletFileUpload(new DiskFileItemFactory()).parseRequest(request);
						} catch (FileUploadException e1) {
							// TODO Auto-generated catch block
							e1.printStackTrace();
						}
		           
		                for(FileItem item : multiparts){
		                    if(!item.isFormField()){
		                          name = new File(item.getName()).getName();
		                        try {
									item.write( new File(UPLOAD_DIRECTORY +"\\"+ File.separator + name));
								} catch (java.lang.Exception e) {
									// TODO Auto-generated catch block
									e.printStackTrace();
								}
		                    }
		                }
		                   //e.setEmotions(UPLOAD_DIRECTORY +"\\image.png");
		        		Runtime.getRuntime().exec("  cmd /c start D:\\project\\code\\project2223\\python\\online_shopping\\run.bat "+UPLOAD_DIRECTORY +"\\"+ File.separator + name );  
		        		Thread.sleep(20000);

		        		
        	           	System.out.println("success");
        	         		            	}catch(Exception e){
		         
		            		e.printStackTrace();
		         
        	         		            	}
		        		}
		                
				}
		 String data = "";
		 try {
			
		      File myObj = new File(UPLOAD_DIRECTORY+ File.separator + "demofile3.txt");
		      Scanner myReader = new Scanner(myObj);
		      while (myReader.hasNextLine()) {
		         data = myReader.nextLine();
		        System.out.println(data);
		      }
		      myReader.close();
		    } catch (FileNotFoundException e) {
		      System.out.println("An error occurred.");
		      e.printStackTrace();
		    }
			request.setAttribute("a", data);
			RequestDispatcher request1 = request.getRequestDispatcher(nextPath );
			request1.forward(request, response);
			
		}
		
		 
		
	
		
	
}
