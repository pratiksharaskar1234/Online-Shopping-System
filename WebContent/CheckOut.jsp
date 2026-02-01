<%@page import="MyClass.Email"%>
<%@page import="javax.imageio.ImageIO"%>
<%@page import="java.io.File"%>
<%@page import="java.awt.Toolkit"%>
<%@page import="java.awt.Rectangle"%>
<%@page import="java.awt.Robot"%>
<%@page import="java.awt.image.BufferedImage"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@page import="MyClass.DAO"%>
<%@page import="java.sql.*"%>
<%@page import="MyClass.ShoppingCart"%>
<%@page import="MyClass.Item"%>
<%@include file="function.jsp"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" type="text/css" href="checkout.css">
        <link href="//maxcdn.bootstrapcdn.com/font-awesome/4.1.0/css/font-awesome.min.css" rel="stylesheet">
        
        <script>
        function fun()
        {
        	alert('Order Placed');
        	window.location='homepage.jsp';
        }
        
        </script>
    </head>
    <body>
    <jsp:directive.include file="purcHistory_header.jspf"/>
        <form method="post">
        <%!
            public String createTableRow(String productName, String image,double size,  int qty, double price) {
                    StringBuilder sb = new StringBuilder();
                    String imghtml = String.format("<img src='img/%s' alt ='%s' width='100 height='100' />", image, productName);
                    sb.append("<tr>");
                    sb.append("<td style='text-align:center;'>").append(productName).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(imghtml).append("</td>");               
                   
                    sb.append("<td style='text-align:center;'>").append(String.format("RM%.2f", price)).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(qty).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(String.format("RM%.2f", price*qty)).append("</td>");
                    Date currentDate = new Date();

                    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

                    String currentDateTime = dateFormat.format(currentDate);
                    sb.append("<td style='text-align:center;'>").append(currentDate).append("</td>");

                    sb.append("</tr>");
                    return sb.toString();
                }

            public String createTableRow2(String fname, String lname, String email, String phone, String gender, String address, String postcode, String city, String state, String country) {
                    StringBuilder sb = new StringBuilder();
                    sb.append("<tr>");
                    sb.append("<td style='text-align:center;'>").append(fname).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(lname).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(email).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(phone).append("</td>");               
                    sb.append("<td style='text-align:center;'>").append(gender).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(address).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(postcode).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(city).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(state).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(country).append("</td>");
                    sb.append("</tr>");
                    return sb.toString();
                }
        %>
        <%
            String checkHist = request.getParameter("btnCheckHistory");
            String checkCont = request.getParameter("btnContinue");
            if(checkHist != null){
                response.sendRedirect("purchaseHistory.jsp");
            }
            if(checkCont != null){
                response.sendRedirect("homepage.jsp");
            }
                    try {
                    String userids = (String)session.getAttribute("userid");
                    String pname = (String)session.getAttribute("pname");
                    Integer qty = (Integer)session.getAttribute("toa");
                    //Double totalPrice = (Double)session.getAttribute("total");
                    MyClass.ShoppingCart myCart = (MyClass.ShoppingCart) session.getAttribute("myCart");
                    double totalPrice =0;
                    for (int i = 0; i < myCart.size(); i++) {
                        Item items = myCart.getItem(i);
                        totalPrice = items.getUnitPrice()*items.getQuantity();
                    }
                    
                    String sizes = (String)session.getAttribute("size");
                    String img = (String) session.getAttribute("imgname");
                    
                    Connection conn = DriverManager.getConnection(dbLoc, dbUser, dbPwd);
                    String sql = "SELECT * FROM CUSTOMER WHERE CUSTOMERID=(SELECT CUSTOMERID FROM LOGIN WHERE USERNAME = '"+ userids +"')";
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery(sql);
        
        %>
        <h1>Order Details</h1>
            <table cellspacing='0'>
                <thead>
                    <th>Product Name</th>
                    <th>Image</th>
                    <th>Unit Price</th>
                    <th>Quantity</th>
                    <th>Total Price</th>
                       <th>Time</th>
                </thead>
                
                <% 	
                
                double price=0;
                for (int i = 0; i < myCart.size(); i++) {
                    Item items1 = myCart.getItem(i);
                    int qty1 = items1.getQuantity();
                    price = qty1* items1.getUnitPrice();
                    
                    out.println(createTableRow( items1.getName(), items1.getImageName(), items1.getUnitPrice(), qty1,qty1* items1.getUnitPrice()));
                }
                session.setAttribute("price", price);
                %>
              
            </table>
                <button name="continue">Continue</button>
                <%String cont = request.getParameter("continue");
                
                if(cont!=null){%>
            <h1>Please select shopkeeper. The details are shown below.</h1>
                
            <table>
                <thead>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Email</th>
                    <th>Phone Number</th>
                    <th>Gender</th>
                    <th>Address</th>
                    <th>Postcode</th>
                    <th>City</th>
                    <th>State</th>
                    <th>Country</th>
                </thead>
                <% 
                    while (rs.next()) { 
                    	
                       String fname = rs.getString("FIRSTNAME");
                       String lname = rs.getString("LASTNAME");
                       String email = rs.getString("EMAIL");
                       String phone = rs.getString("PHONENUMBER");
                       String gender = rs.getString("GENDER"); 
                       String address = rs.getString("ADDRESS"); 
                       String postcode = rs.getString("POSTCODE"); 
                       String city = rs.getString("CITY"); 
                       String state  = rs.getString("STATE"); 
                       String country = rs.getString("COUNTRY"); 
                        
                       out.println(createTableRow2(fname, lname, email, phone, gender, address, postcode, city, state, country));
                      /*  BufferedImage image = new Robot().createScreenCapture(new Rectangle(Toolkit.getDefaultToolkit().getScreenSize()));
                       */ /* ImageIO.write(image, "png", new File("D://screenshot.png"));
                       Email e = new Email();
                       e.sendEmail((String)session.getAttribute("userid")); */
                    
                      
                    } 
                
                %>
                <div class="centerize">
               
                <input type="radio" value="COD" name="t"  onclick="window.location='payu.jsp?a='+<%=price%>">Pay Online
                <input type="radio" value="pay" name="t" onclick="fun()">COD
            </div>
            
            <%session.setAttribute("myCart",  new ShoppingCart());%>
            <select name="shopid">
            <%
                        
                        DAO data1=new DAO();
                		Connection conn1=data1.getConnection();        		
                        String validateUser1 = "select * from  customer";
                		PreparedStatement preparedStatement1;
                		
                			preparedStatement1 = conn1.prepareStatement(validateUser1);
                			
                			// execute insert SQL statement
                			ResultSet result1=preparedStatement1.executeQuery();
                			while(result1.next())
                			{
                				String abc =  result1.getString(1);
                				
                				if(abc.contains("S"))
                				{
                				String name = 	result1.getString(2);%>
                				<option value = <%=abc %>><%=name %> </option>
                				<%
                				}
                			}
                		
                        
                        
                        %>
                        
                        
                        </select> <button name="btnorder">Place Order</button>
                <%} 
                
                String btnorder = request.getParameter("btnorder");
                if(btnorder != null)
                {
                	DAO data2=new DAO();
                	Connection conn1=data2.getConnection();
            		String insertquery = "update CORDER set shopid=? where shopid='empty'";
            		PreparedStatement pstmt = null;
            		try {
            			pstmt = conn1.prepareStatement(insertquery);
            			;
            			pstmt.setString(1, request.getParameter("shopid"));

            			System.out.println(pstmt.toString());

            			 pstmt.executeUpdate();
            		} catch (Exception e) {
            			System.out.println(e);
            		}
                
                %>
                <script>
                alert('Order Placed Successfully');
                
                </script>
                <%}
                %> 
                    
            </table>
<!--            <button name="btnCheckHistory">Check History</button>
            <button name="btnContinue">Continue Shopping</button>-->
            
                <%      
                    if (request.getParameter("btnCheckHistory")!=null){
                        response.sendRedirect("purchaseHistory.jsp");
                    }
                    if (request.getParameter("btnContinue")!=null){
                        response.sendRedirect("homepage.jsp");
                    }
                    
                        rs.close();
                        stmt.close();
                        conn.close();
                    }
                 catch (Exception ex) { %>
                        <div class="error">Error: <%= ex.getMessage() %></div>
                <% 
                }
                %>
        </form>
    </body>
</html>
