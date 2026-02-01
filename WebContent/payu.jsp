<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<!DOCTYPE html>
<!--
To change this license header, choose License Headers in Project Properties.
To change this template file, choose Tools | Templates
and open the template in the editor.
-->
<html>
<head >
<%double d= (Double)session.getAttribute("price"); %>
</head>
<body>
<h1>Pay UPI Money Payment Request Form </h1>
<form action="homepage.jsp"  name="payuform" method=POST >
<input type="hidden" name="key"value="UFu3ed" />
<input type="hidden" name="hash_string" value="" />
<input type="hidden" name="hash" />
<input type="hidden" name="txnid"/>
<table>
<tr>
<td><b>Mandatory Parameters</b></td>
</tr>
<tr>
<td>Amount: </td>
<td><input name="amount" value="<%=d %>" /></td>
<td>First Name: </td>
<td><input name="firstname" id="firstname"  /></td>
</tr>
<tr>
<td>Email: </td>
<td><input name="email" id="email"   /></td>
<td>Phone: </td>
<td><input name="phone"  /></td>
</tr>


<tr>
<td colspan="3"><input type="hidden" name="service_provider" value="payu_paisa" /></td>
</tr>
<tr>
<td><b>Optional Parameters</b></td>
</tr>

<tr>
<td>Address1: </td>
<td><input name="address1" /></td>
<td>Address2: </td>
<td><input name="address2"  /></td>
</tr>
<tr>
<td>City: </td>
<td><input name="city"  /></td>
<td>State: </td>
<td><input name="state"  /></td>
</tr>
<tr>
<td>Country: </td>
<td><input name="country"  /></td>
<td>Zipcode: </td>
<td><input name="zipcode"  /></td>
</tr>

<tr>
<td colspan="6">
<br>
<input style="width: 50%" type="submit" value="Pay" onclick="pay();">

</td></tr>

</form>

<script>

function pay(){
	
	alert("Thank you for payment");
	
	
}

</script>


</body>
</html>
</body>
</html>