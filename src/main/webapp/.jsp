<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

</head>
<body>
		<div align="right">
		<header>
			<!--  <a href="logoutbnd.jsp"><button><b>LOGOUT</b></button></a>-->
		</header>
		</div> <br><hr>
		<div class="confirmation-message">
		
		<%
		String name=(String)session.getAttribute("name");
		%>
		<h2>Your Order Has Been Confirmed </h2><br>
		Dear,<b><%=name%></b><br>
		
		We are pleased to inform you that your order book<b> <%=session.getAttribute("bookn") %></b> been successfully confirmed.<br>
		Thank you for shopping with us! <br><br>
		
		<a href="showlist.jsp"><button><b>MORE BOOKS</b></button></a>
		</div>
</body>
</html>


