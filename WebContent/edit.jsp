<%@page import="MyClass.DAO"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@include file="function.jsp" %>
<jsp:directive.include file="homepage_header.jspf"/>
<link rel="stylesheet" type="text/css" href="homepage.css">
<%

String imgname = (String)session.getAttribute("imgname");
String pname  = (String)session.getAttribute("pname");
String pid = (String)session.getAttribute("pid");
double price = (Double)session.getAttribute("price");
String a = request.getParameter("a");
DAO data=new DAO();
Connection conn=data.getConnection();
if("Update".equals(a)){
	String validateUser = "update product set productname=?,imgname=?,unitprice=?,description=?,category=? where productid=?";
	PreparedStatement preparedStatement;
	
		preparedStatement = conn.prepareStatement(validateUser);
		preparedStatement.setString(1, request.getParameter("pname"));
		preparedStatement.setString(2, request.getParameter("imgname"));
		preparedStatement.setString(3, request.getParameter("price"));
		preparedStatement.setString(4, request.getParameter("desc"));
		preparedStatement.setString(5, request.getParameter("ddlColor"));
		preparedStatement.setString(6, pid);
		
		// execute insert SQL statement
		preparedStatement.executeUpdate();		
	%> 	
		<script>
		
		alert("Item Updated Successfully");
		window.location = "homepage.jsp";
		</script>	
		<%}else if("Delete Product".equals(a)){ 
		
			 String sql = "delete from product where productname=?";
             
			  PreparedStatement pstmt=null;
				try{
					pstmt = conn.prepareStatement(sql);
					pstmt.setString(1, request.getParameter("pname"));
					pstmt.executeUpdate();
					//response.sendRedirect("homepage.jsp");
				%>
				<script>
				
				alert("Item Updated Successfully");
				window.location = "homepage.jsp";
				</script><%		
				}catch(SQLException e){
					System.out.println(e);
				}
				finally{
					try {
						pstmt.close();
					
					conn.close();
					} catch (SQLException e) {
						// TODO Auto-generated catch block
						e.printStackTrace();
					}
					
				}
		
		%>	
		
		
<% 
}else if("Add New Item".equals(a)){
	
		int count = 0;
     String validateUser = "select count(*) from  product";
		PreparedStatement preparedStatement;
		
			preparedStatement = conn.prepareStatement(validateUser);
			
			// execute insert SQL statement
			ResultSet result=preparedStatement.executeQuery();
			if(result.next())
			{
				System.out.println("------------------------------------------");
				count =  result.getInt(1);
			}
	  String sql = "INSERT INTO product (PRODUCTID,productname,imgname,unitprice,description,category,totalstock) values(?,?,?,?,?,?,?)";
             
	  PreparedStatement pstmt=null;
		try{
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, (count+1));
			pstmt.setString(2, request.getParameter("pname"));
			pstmt.setString(3, request.getParameter("imgname"));
			pstmt.setDouble(4,Double.parseDouble( request.getParameter("price")));
			pstmt.setString(5, request.getParameter("desc"));
			pstmt.setString(6, request.getParameter("ddlColor"));
			pstmt.setDouble(7, 1);
			pstmt.executeUpdate();
			//response.sendRedirect("homepage.jsp");
		%>
		<script>
		
		alert("Item Updated Successfully");
		window.location = "homepage.jsp";
		</script><%		
		}catch(SQLException e){
			System.out.println(e);
		}
		finally{
			try {
				preparedStatement.close();
			
			conn.close();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
		}
}
%>
<style>
input[type=text], select {
  width: 100%;
  padding: 12px 20px;
  margin: 8px 0;
  display: inline-block;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

input[type=submit] {
  width: 20%;
  background-color: #4CAF50;
  color: white;
  padding: 14px 20px;
  margin: 8px 0;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
input[type=reset] {
  width: 20%;
  background-color: #4CAF50;
  color: white;
  padding: 14px 20px;
  margin: 8px 0;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

input[type=submit]:hover {
  background-color: #45a049;
}

div {
  border-radius: 5px;
  background-color: #f2f2f2;
  padding: 20px;
}
</style>
<body>

<div>
  <form action="<%=request.getContextPath() %>/edit.jsp">
    <label for="fname">Image Name</label>
    <input type="text" id="fname" name="imgname" placeholder="Image name.." value="<%=imgname%>">

    <label for="lname">Product Name</label>
    <input type="text" id="lname" name="pname" placeholder="Product name.." value="<%=pname%>">
    <label for="lname">Price</label>
    <input type="text" id="lname" name="price" placeholder="Price" value="<%=price%>">
    <label for="lname">Description</label>
    <input type="text" id="lname" name="desc" placeholder="Description" >
    <label for="lname">Category</label>
    <select name="ddlColor" >
                    <option value="Electronics">Electronics</option>
                    <option value="Beauty">Beauty</option>
                    <option value="Clothes">Clothes</option>
                    <option value="HomeAppliance">Home Appliance</option>
                </select>
  

 
 <input type="hidden" value="ddlColor" name="ddlColor">
 <input type="hidden" value="<%=pid %>" name="pid">
    <input type="submit" value="Update" name="a">
    <input type="submit" value="Delete Product" name="a">
  </form>
</div>

</body>
</html>


</body>
</html>