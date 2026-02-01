<%@page import="MyClass.GenerateQRCode"%>
<%@page import="MyClass.DAO"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="MyClass.ShoppingCart"%>
<%@page import="MyClass.Item"%>
<%@include file="function.jsp" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Purchase History</title>
        <link rel="stylesheet" type="text/css" href="purchaseHistory.css"/>
    </head>
    <body>
        <form method="post" action="purchaseshop.jsp">
            <jsp:directive.include file="homepage_header.jspf"/>
        <%!
            public String createTableRow(String orderID, String productName, String image, int qty, double price) {
                    StringBuilder sb = new StringBuilder();
                    String imghtml = String.format("<img src='img/%s' alt ='%s' width='100 height='100' />", image, productName);
                    sb.append("<tr>");
                    sb.append("<td style='text-align:center;'><a href=orderShopkeeper.jsp?order="+orderID+">").append(orderID).append("</a></td>");
                    if(productName.equals("Hide"))
                    {
                    	sb.append("<td style='text-align:center;width:200px'><input type='submit' disabled name='btn' value='Delivered").append(" " +orderID).append("'></td>");	
                    }else{
                    
                    sb.append("<td style='text-align:center;width:200px'><input type='submit' name='btn' value='").append(productName +" " +orderID).append("'></td>");
                    }
                    /*    sb.append("<td style='text-align:center;width:200px'>").append(imghtml).append("</td>");               
                    sb.append("<td style='text-align:center;width:200px'>").append(qty).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(String.format("RM%.2f", price)).append("</td>"); */
                    sb.append("</tr>");
                    return sb.toString();
                }
        %>
        
        <%
        
        String btn = request.getParameter("btn");
        if(btn !=null)
        {
        	if(btn.contains("Confirm"))
        	{
        		btn = btn.replaceAll("Confirm","").trim();
        		DAO data2=new DAO();
            	Connection conn1=data2.getConnection();
        		String insertquery = "update CORDER set status=? where orderid=?";
        		PreparedStatement pstmt = null;
        		try {
        			pstmt = conn1.prepareStatement(insertquery);
        			;
        			pstmt.setString(1, "Get QR");
        			pstmt.setString(2, btn);

        			System.out.println(pstmt.toString());

        			 pstmt.executeUpdate();
        		} catch (Exception e) {
        			System.out.println(e);
        		}
        		
        	}
        	if(btn.contains("Get QR"))
        	{
        		btn = btn.replaceAll("Get QR","").trim();
        		DAO data2=new DAO();
            	Connection conn1=data2.getConnection();
        		String insertquery = "update CORDER set status=? where orderid=?";
        		PreparedStatement pstmt = null;
        		try {
        			pstmt = conn1.prepareStatement(insertquery);
        			;
        			pstmt.setString(1, "Hide");
        			pstmt.setString(2, btn);

        			System.out.println(pstmt.toString());

        			 pstmt.executeUpdate();
        		} catch (Exception e) {
        			System.out.println(e);
        		}
        	/* 	new GenerateQRCode().qr(btn, btn.replaceAll(" ", "")+".png",(String)session.getAttribute("userid"));
        	 */	%>
        		<script type="text/javascript">
        		
        		alert("QR code is downloaded");
        		</script>
        		
        		<%
        		
        	}
        	
        }
        
        
                    try {
                    String userid1 = (String)session.getAttribute("userid");
                    System.out.print(userid1+"userid1userid1");
                    Connection conn = DriverManager.getConnection(dbLoc, dbUser, dbPwd);
                    String sql = "SELECT distinct(ORDERID),status from corder  WHERE CORDER.shopid='"+ userid1 +"'"; 
                   /*  String sql = "SELECT PRODUCT.PRODUCTID,PRODUCT.PRODUCTNAME,(PRODUCT.UNITPRICE * CORDER.QTY) AS TOTALPRICE, PRODUCT.IMGNAME, CORDER.ORDERID, CORDER.QTY "
                            + "FROM PRODUCT "
                            + "INNER JOIN CORDER "
                            + "ON PRODUCT.PRODUCTID=CORDER.PRODUCTID "
                            + "WHERE CORDER.CUSTOMERID=(SELECT CUSTOMERID FROM LOGIN WHERE USERNAME = '"+ userid +"')"; */

                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery(sql);%>
        
            <table cellspacing='0'>
                <thead>
                    <th>Order ID</th>
                    <th>Status</th>                          
                </thead>
                
                <% 
                    while (rs.next()) { 
                       String orderID  = rs.getString("ORDERID");
                       String status  = rs.getString("status");
                     /*   String productName = rs.getString("PRODUCTNAME");
                       String image = rs.getString("IMGNAME");
                       int quantity = rs.getInt("QTY");
                       int totalPrice = rs.getInt("TOTALPRICE");  */
                       
                       if(status.length()==1)
                    	   status = "Confirm";
                       
                       out.println(createTableRow(orderID,status,"",0,0.0));        
                    }     
                %>
            </table>
                <% 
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
