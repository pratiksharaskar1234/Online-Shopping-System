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
            <jsp:directive.include file="purcHistory_header.jspf"/>
        <%!
            public String createTableRow(String orderID, String productName, String image, String qty, double price) {
                    StringBuilder sb = new StringBuilder();
                    sb.append("<tr>");
                    sb.append("<td style='text-align:center;'><a href=orderdeatil.jsp?order="+orderID+">").append(orderID).append("</a></td>");
                    sb.append("<td style='text-align:center;width:200px'>").append(productName).append("</td>");
                    sb.append("<td style='text-align:center;width:200px'>").append(image).append("</td>");               
                    sb.append("<td style='text-align:center;width:200px'>").append(qty).append("</td>");
                    //sb.append("<td style='text-align:center;'>").append(String.format("RM%.2f", price)).append("</td>"); 
                    sb.append("</tr>");
                    return sb.toString();
                }
        %>
        
        <%
                    try {
                    String userid = (String)session.getAttribute("userid");
                    System.out.println(userid+"userid");
                    Connection conn = DriverManager.getConnection(dbLoc, dbUser, dbPwd);
                    String sql = "SELECT distinct(ORDERID),shopid from corder  WHERE CORDER.CUSTOMERID=(SELECT CUSTOMERID FROM LOGIN WHERE USERNAME = '"+ userid +"')"; 
                   /*  String sql = "SELECT PRODUCT.PRODUCTID,PRODUCT.PRODUCTNAME,(PRODUCT.UNITPRICE * CORDER.QTY) AS TOTALPRICE, PRODUCT.IMGNAME, CORDER.ORDERID, CORDER.QTY "
                            + "FROM PRODUCT "
                            + "INNER JOIN CORDER "
                            + "ON PRODUCT.PRODUCTID=CORDER.PRODUCTID "
                            + "WHERE CORDER.CUSTOMERID=(SELECT CUSTOMERID FROM LOGIN WHERE USERNAME = '"+ userid +"')"; */

                    PreparedStatement stmt = conn.prepareStatement(sql);
                            
            				ResultSet rs = stmt.executeQuery();
                    System.out.println(stmt.toString()+"userid");%>
        
            <table cellspacing='0'>
                <thead>
                    <th>Order ID</th>
                    <th>Supplier Name</th>
                    <th>Phone Number</th>
                    <th>Address</th>
                    
                </thead>
                
                <% 
                    while (rs.next()) { 
                       String orderID  = rs.getString("ORDERID");
                       String shopid  = "C1";
                       
                       Connection conn1 = DriverManager.getConnection(dbLoc, dbUser, dbPwd);
                       String sql1 = "SELECT firstname,phonenumber,address from customer  WHERE CUSTOMERID = '"+ shopid +"'"; 
                      /*  String sql = "SELECT PRODUCT.PRODUCTID,PRODUCT.PRODUCTNAME,(PRODUCT.UNITPRICE * CORDER.QTY) AS TOTALPRICE, PRODUCT.IMGNAME, CORDER.ORDERID, CORDER.QTY "
                               + "FROM PRODUCT "
                               + "INNER JOIN CORDER "
                               + "ON PRODUCT.PRODUCTID=CORDER.PRODUCTID "
                               + "WHERE CORDER.CUSTOMERID=(SELECT CUSTOMERID FROM LOGIN WHERE USERNAME = '"+ userid +"')"; */

                       Statement stmt1 = conn1.createStatement();
                       ResultSet rs1 = stmt1.executeQuery(sql1);
                       
                     /*   String productName = rs.getString("PRODUCTNAME");
                       String image = rs.getString("IMGNAME");
                       int quantity = rs.getInt("QTY");
                       int totalPrice = rs.getInt("TOTALPRICE");  */
                       while (rs1.next()) { 
                       out.println(createTableRow(orderID,rs1.getString(1),rs1.getString(2),rs1.getString(3),0.0));
                       }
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
