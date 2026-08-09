<%@page import="java.sql.ResultSet"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style>
.root
{
display:grid;
grid-gap: 20px;
grid-template-columns: repeat(4, 1fr);
padding-left:5%;
}
.img-box img
{
height: 300px;
width: 200px;
}
</style>

<jsp:include page="common/common_links.jsp"></jsp:include>
</head>
<body>
<div class="container-fluid">
<jsp:include page="common/header.jsp"></jsp:include>
<div class="row">
<div class="col-sm-12">
<%
ResultSet rs=(ResultSet)request.getAttribute("data");
%>
<div class="root mt-3">
<%
while(rs.next())
{
%>

<div class="box mt-2">
<div class="img-box">
<img alt="" src="resources/gallerypics/<%=rs.getString("picname") %>"/>
</div>
<div class="title mt-2">
<span  style="color:lime; font-size: 20px;">
Title: <%=rs.getString("title") %>
</span>
</div>

</div>
<%
}
%>
</div>
</div>
</div>
</div>
</body>
<jsp:include page="common/footer.jsp"></jsp:include>
</html>