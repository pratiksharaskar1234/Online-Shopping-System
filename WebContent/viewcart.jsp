<%@page import="MyClass.GenerateQRCode"%>
<%@page import="java.util.Date"%>
<%@page import="MyClass.DAO"%>
<%@page import="java.sql.*"%>
<%@page import="java.text.*"%>
<%@page import="java.util.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="MyClass.ShoppingCart"%>
<%@page import="MyClass.Item"%>
<%@include file="function.jsp" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Cart</title>
        <link rel="stylesheet" type="text/css" href="viewcart.css">
          <link href="//maxcdn.bootstrapcdn.com/font-awesome/4.1.0/css/font-awesome.min.css" rel="stylesheet">
        <script type="text/javascript" src="autoBreadcrumbs.js"></script>
    </head>
    <body>
        <form method="get" action="viewcart.jsp">
            <jsp:directive.include file="viewcart_header.jspf"/>
            
            <%!                
                public String createTableRow(String img_name, String name, int qty, double price) {
                    StringBuilder sb = new StringBuilder();
                    String imghtml = String.format("<img src='img/%s' alt ='%s' width='100 height='100' />", img_name, name);
                    sb.append("<td style='text-align:center;'>").append(imghtml).append("</td>");
                    sb.append("<td style='text-align:center;width:200px'>").append(name).append("</td>");
                    sb.append("<td style='text-align:center;'>").append(qty).append("</td>");
                    sb.append("<td style='text-align:center; width:120px;'>").append(String.format("RM%.2f", price)).append("</td>");
                    sb.append("<td style='text-align:center; width:120px;'>").append(String.format("RM%.2f", price*qty)).append("</td>");
                    return sb.toString();
                }
            %>
            
            <%                
                String pressdel = request.getParameter("del");
                MyClass.ShoppingCart myCart = (MyClass.ShoppingCart) session.getAttribute("myCart");
                if (myCart != null) {
                    out.println("<table cellspacing='0'>");
                    out.println("<thead><tr><th>Image</th><th>Items</th><th>Quantity</th><th>Price (RM)</th><th class='action'>Action</th><th>Total Price (RM)</th></tr></thead>");
                    String updateQty = request.getParameter("btnUpdQty");
                    String delete = request.getParameter("btnDel");
                    String minus = request.getParameter("btnMin");
                    for (int i = 0; i < myCart.size(); i++) {
                        Item items = myCart.getItem(i);
            %>
            <tr>
                <%
                    int qty = items.getQuantity();
                    if(updateQty!= null){
                        Item items2 = (Item) myCart.getItem(Integer.parseInt(updateQty));
                        myCart.addItem(items2.getID(),items2.getName(),items2.getUnitPrice(),1,items2.getImageName());
                        session.setAttribute("total", myCart.calculateTotalPrice());
                        session.setAttribute("toa", qty+1);
//                        response.sendRedirect("viewcart.jsp");                
                    }
                    
                    if(delete!= null){
                        Item items2 = (Item) myCart.getItem(Integer.parseInt(delete));
                        myCart.removeItem(items2.getID());
                        session.setAttribute("total", myCart.calculateTotalPrice());
                        session.setAttribute("tod", delete);
                        response.sendRedirect("viewcart.jsp");                
                    }
                    
                   if (minus!=null){
                        Item items2 = (Item) myCart.getItem(Integer.parseInt(minus));
                        int num2 = items2.getQuantity();
                        int num;
                        myCart.addItem(items2.getID(),items2.getName(),items2.getUnitPrice(),num=num2-1,items2.getImageName()); 
                        
                        if (num>0){
                        session.setAttribute("total", myCart.calculateTotalPrice());
                        session.setAttribute("toa", num);
                        items2.setQuantity(num);}
                        response.sendRedirect("viewcart.jsp");  
                        
                    }
                    
                    
//                    if (pressdel != null) {
//                        Item items3 = (Item) myCart.getItem(Integer.parseInt(pressdel));
//                        myCart.removeItem(items3.getID());
//                        session.setAttribute("total", myCart.calculateTotalPrice());
//                        session.setAttribute("tod", pressdel);
//                        response.sendRedirect("viewcart.jsp");
//                    }
                    
                %>
                
            
                
                <%                    
                    out.println(createTableRow(items.getImageName(), items.getName(), qty, items.getUnitPrice()));
                %>

                <td style="text-align:center;">
                    <button name="btnUpdQty" type="submit" value="0" >Add Qty</button>
                    <button name="btnMin" type="submit" value="0" >Minus Qty</button>
                    <button name="btnDel" type="submit" value="0" >Delete</button>        
                </td>
            </tr>
            <%
                    }
                    out.println("<tr><td colspan='5'>Total</td><td class='total'>RM" + String.format("%.2f", myCart.calculateTotalPrice()) + "</td></tr>");
                    out.println("</table>");

                    if (pressdel != null) {
                        Item items = (Item) myCart.getItem(Integer.parseInt(delete));
                        myCart.removeItem(items.getID());
                        session.setAttribute("total", myCart.calculateTotalPrice());
                        session.setAttribute("tod", delete);
                        response.sendRedirect("viewcart.jsp");
                    }
                    %><button name="btnPurchase">Confirm</button>
                    <button name="btnshopping">Continue Shopping</button>
                    
                    <% }else{%>
                	
                	<label>Your Cart is Empty</label>
                <%}
            %>

            <%
                String purchase = request.getParameter("btnPurchase");
            String btnshopping = request.getParameter("btnshopping");
            if(btnshopping!=null)
            {
            	response.sendRedirect("homepage.jsp");
            }
                String userids = (String)session.getAttribute("userid");
                String pname = (String)session.getAttribute("pname");
                Integer qty = (Integer)session.getAttribute("toa");
                String imgname = (String)session.getAttribute("imgname");
                String shopid = "S2";
                DAO data=new DAO();
        		Connection conn=data.getConnection();
        		int count = 0;
                String validateUser = "select count(*) from  corder";
        		PreparedStatement preparedStatement;
        		
        			preparedStatement = conn.prepareStatement(validateUser);
        			
        			// execute insert SQL statement
        			ResultSet result=preparedStatement.executeQuery();
        			if(result.next())
        			{
        				System.out.println("------------------------------------------");
        				count =  result.getInt(1);
        			}
        			String orderID = "O"+(count+1);	
                if(purchase != null){
                	for (int i = 0; i < myCart.size(); i++) {
                        Item items1 = myCart.getItem(i);
                        int qty1 = items1.getQuantity();
                        Date currentDate = new Date();

                        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

                        String currentDateTime = dateFormat.format(currentDate);
                 conn = DriverManager.getConnection(dbLoc, dbUser, dbPwd);
                String sql = "INSERT INTO CORDER (OrderID,PRODUCTID,QTY,CUSTOMERID,imagename,shopid,date1)"
                        + "VALUES('"+orderID+"',(SELECT PRODUCTID FROM PRODUCT WHERE IMGNAME = '" 
                        +  items1.getImageName() +"'),"+qty1+","
                        + "(SELECT CUSTOMERID FROM LOGIN WHERE USERNAME = '"+ 
                        userids +"'),'"+ items1.getImageName()+"','"+ shopid+ "','"+currentDateTime+"')";
                System.out.println(sql);
               // String sql = "INSERT INTO CORDER (PRODUCTID,QTY,CUSTOMERID)VALUES((SELECT PRODUCTID FROM PRODUCT WHERE IMGNAME = '" + pname +"'),"+qty+",(SELECT CUSTOMERID FROM LOGIN WHERE USERNAME = '"+ userids +"'))";
                Statement stmt=conn.createStatement();
               stmt.executeUpdate(sql);
               //new GenerateQRCode().qr(orderID, orderID.replaceAll(" ", "")+".png",(String)session.getAttribute("userid"));
                	}
              //  session.setAttribute("myCart",  new ShoppingCart());
               response.sendRedirect("CheckOut.jsp");
                
          
                
            }
            %>
            
        </form>
    </body>
</html>