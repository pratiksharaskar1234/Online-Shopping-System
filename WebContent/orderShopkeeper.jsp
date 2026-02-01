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
    
        <form method="post" action="purchaseHistory.jsp">
            <jsp:directive.include file="homepage_header.jspf"/>
        <%!
            public String createTableRow(String orderID, String productName, String image, int qty, double price,String date1) {
                    StringBuilder sb = new StringBuilder();
                    String imghtml = String.format("<img src='img/%s' alt ='%s' width='100 height='100' />", image, productName);
                    sb.append("<tr>");
                    sb.append("<td style='text-align:center;'><a href=orderdeatil.jsp?order="+orderID+">").append(orderID).append("</a></td>");
                     sb.append("<td style='text-align:center;width:200px'>").append(productName).append("</td>");
                    sb.append("<td style='text-align:center;width:200px'>").append(imghtml).append("</td>");               
                    sb.append("<td style='text-align:center;width:200px'>").append(qty).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(String.format("RM%.2f", price)).append("</td>");
                    sb.append("<td style='text-align:center;width:200px'>").append(date1).append("</td>");
                    sb.append("</tr>");
                    return sb.toString();
                }
        %>
        
        <%
                    try {
                     userid = (String)session.getAttribute("userid");
                    String orderid = request.getParameter("order");
                    Connection conn = DriverManager.getConnection(dbLoc, dbUser, dbPwd);
                   // String sql = "SELECT distinct(ORDERID) from corder  WHERE CORDER.CUSTOMERID=(SELECT CUSTOMERID FROM LOGIN WHERE USERNAME = '"+ userid +"')"; 
                     String sql = "SELECT PRODUCT.PRODUCTID,CORDER.DATE1,PRODUCT.PRODUCTNAME,(PRODUCT.UNITPRICE * CORDER.QTY) AS TOTALPRICE, PRODUCT.IMGNAME, CORDER.ORDERID, CORDER.QTY "
                            + "FROM PRODUCT "
                            + "INNER JOIN CORDER "
                            + "ON PRODUCT.PRODUCTID=CORDER.PRODUCTID "
                            + "WHERE  CORDER.ORDERID='" +orderid +"'";

                    PreparedStatement stmt = conn.prepareStatement(sql);
                    ResultSet rs = stmt.executeQuery();
                    System.out.println(stmt.toString());
                    
                    %>
        
            <table cellspacing='0'>
                <thead>
                    <th>Order ID</th>
                    <th>Product Name</th>
                    <th>Image</th>
                    <th>Quantity</th>
                    <th>Total Price</th>    
                    <th>Order Time</th>    
                </thead>
                
                <% 
                    while (rs.next()) { 
                       String orderID  = rs.getString("ORDERID");
                       String productName = rs.getString("PRODUCTNAME");
                       String image = rs.getString("IMGNAME");
                       String date1 = rs.getString("DATE1");
                       int qty = rs.getInt("QTY");
                       int totalPrice = rs.getInt("TOTALPRICE"); 

                       out.println(createTableRow(orderID,productName,image,qty,totalPrice,date1));        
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
