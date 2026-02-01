<%-- any content can be specified here e.g.: --%>
<%@ page pageEncoding="UTF-8" import="java.sql.*,java.security.MessageDigest, java.security.NoSuchAlgorithmException" %>

<%!    
    private String sha1(String input) throws NoSuchAlgorithmException {
            MessageDigest mDigest = MessageDigest.getInstance("SHA1");
            byte[] result = mDigest.digest(input.getBytes());
            StringBuffer sb = new StringBuffer();
            for (int i = 0; i < result.length; i++) {
                sb.append(Integer.toString((result[i] & 0xff) + 0x100, 16).substring(1));
            }
            return sb.toString();
        }

%>

<%
 
String dbLoc  = "jdbc:mysql://localhost:3307/grocery";
    String dbUser = "root";
    String dbPwd  = "tiger";
    
    Class.forName("com.mysql.jdbc.Driver");

  
    
%>
