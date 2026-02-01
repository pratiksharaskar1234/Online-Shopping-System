<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="MyClass.ShoppingCart,MyClass.Item" %>
<%@include file="function.jsp" %>
<!DOCTYPE html>

<%!    public String createFilterUI(String type, String value) {
        StringBuilder sb = new StringBuilder();
        sb.append("<br/>");
        //sb.append("<button name='").append(type).append("'>").append("&#10006;</button>");
        sb.append("<span>&#8226;").append(value).append("</span>");
        return sb.toString();
    }

    public String createFilterUI(String type, double value) {
        Double d = new Double(value);
        return createFilterUI(type, d.toString());
    }
%>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Homepage</title>
        <link rel="stylesheet" type="text/css" href="homepage.css">
        <link href="//maxcdn.bootstrapcdn.com/font-awesome/4.1.0/css/font-awesome.min.css" rel="stylesheet">
        <script type="text/javascript" src="autoBreadcrumbs.js"></script>
    </head>
    <body>

        <%            String logo = request.getParameter("btnLogo");
            if (logo != null) {
                response.sendRedirect("homepage.jsp");
            }

            String submit = request.getParameter("btnAdd2Cart");
            String pressdel = request.getParameter("del");
            if (submit != null) {
        %><jsp:directive.include file="authentication.jspf"/><%
                int qty = Integer.parseInt(request.getParameter("txtQty"));
                session.setAttribute("toa", qty);
                
                String pname = request.getParameter("pname");
                String pid = request.getParameter("pid");
                double price = Double.parseDouble(request.getParameter("price"));
                String i_name = request.getParameter("imgname");
                session.setAttribute("imgname", i_name);
                out.println(i_name);
                session.setAttribute("pname", pname);
                session.setAttribute("pid", pid);
                session.setAttribute("price", price);

                MyClass.ShoppingCart myCart = (MyClass.ShoppingCart) session.getAttribute("myCart");
                if (myCart == null) {
                    myCart = new ShoppingCart();
                }

                myCart.addItem(pid, pname, price, qty, i_name);
                session.setAttribute("myCart", myCart);
                session.setMaxInactiveInterval(60 * 10);
            }

            String filterSql = " WHERE ";
            int priceFilter = 0, sizeFilter = 0, colorFilter = 0, genderFilter = 0;
            int dlSize = 0;
            String nameFilter = "";
          
            if (request.getParameter("ddlColor") != null) {
                colorFilter = Integer.parseInt(request.getParameter("ddlColor"));
            }
        %>                

        <jsp:directive.include file="homepage_header.jspf"/>

        <div class="menu">
            
                <br/>
                <%                        
               boolean isFilterOn= false;
                    if (colorFilter > 0) {
                        String value = "";
                        isFilterOn = true;
                        switch (colorFilter) {
                            case 1:
                                value = "Edible Oils & Ghee";
                                break;
                            case 2:
                                value = "Dairy products";
                                break;
                            case 3:
                                value = "Bakery Products";
                                break;
                            case 4:
                                value = "Masalas & Spices";
                                break;
                            case 5:
                                value = "grocery product";
                                break;
                            case 6:
                                value = "dry frutis";
                                break;
                            case 7:
                                value = "dals / pulses";
                                break;
                            case 8:
                                value = "beverages";
                                break;
                                
                        }

                   

                        filterSql += "category LIKE '" + value + "' ";
                        //isFilterOn = true;
                        out.println(createFilterUI("Color", value));
                    }

                  
                   
                %>                
            </div>
          
            <div class="boxFilter">
                Category:
                <select name="ddlColor" onchange='this.form.submit()'>
                    <option value="0" >Select Color</option>
                    <option value="1" ${param.ddlColor == '1' ? 'selected' : ''}>Edible Oils & Ghee</option>
                    <option value="2" ${param.ddlColor == '2' ? 'selected' : ''}>Dairy products</option>
                    <option value="3" ${param.ddlColor == '3' ? 'selected' : ''}>Bakery Products </option>
                    <option value="4" ${param.ddlColor == '4' ? 'selected' : ''}>Masalas & Spices</option>
                    <option value="5" ${param.ddlColor == '5' ? 'selected' : ''}>grocery product</option>
                    <option value="6" ${param.ddlColor == '6' ? 'selected' : ''}>dry frutis</option>
                    <option value="7" ${param.ddlColor == '7' ? 'selected' : ''}>dals / pulses</option>
                    <option value="8" ${param.ddlColor == '8' ? 'selected' : ''}>beverages</option>
                </select>
            </div>
    </form>
    <%           
        try {
            Connection conn = DriverManager.getConnection(dbLoc, dbUser, dbPwd);
            String sql = "SELECT * FROM PRODUCT";
            sql += isFilterOn ? filterSql : "";

            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(sql);

            while (rs.next()) {
                String pid = rs.getString("ProductID");
                String pname = rs.getString("ProductName");
                String pdesc = rs.getString("Description");
                double price = rs.getDouble("Unitprice");
                String img_name = rs.getString("ImgName");
    %>

    <form method="post" action="homepage.jsp">        
        <div class="main">
            <div class="products">
                <div class="productItem">
                    <div class="image"><img src="img/<%=img_name%>" alt="<%= pname%>" width="200" height="200"/></div>
                    <!--                            <div class="productColor"></div>-->
                    <div class="productName"><%= pname%></div>
                    <div class="productPrice"><%= String.format("RM%.2f", price)%></div>
                    <div class="quantity">Quantity: <input type="text" name="txtQty" size="5" required="required" /></div>



                    </div>
                    <div class="add2cartbtn"><button class="btn" name="btnAdd2Cart" type="submit">Add to Cart</button></div>
                    <input type="hidden" name="pid" value="<%= pid%>"/>
                    <input type="hidden" name="pname" value="<%= pname%>"/>
                    <input type="hidden" name="price" value="<%= price%>"/>                
                    <input type="hidden" name="imgname" value="<%= img_name%>"/>    
                    </form>    
                </div>
            </div>
        </div>
    </div>

    <% }
    %>

    <%
        rs.close();
        stmt.close();
        conn.close();
    } catch (Exception ex) {%>
    <div class="error">Error: <%= ex.getMessage()%></div>

    <% }
    %>        

</body>
</html>
