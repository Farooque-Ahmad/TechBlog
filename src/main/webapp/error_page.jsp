<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
<%@ page isErrorPage="true" %>
	
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sorry ! Somthing went wrong</title>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css"
	integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N"
	crossorigin="anonymous">

<link href="css/style.css" rel="stylesheet" type="text/css">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

<style>
.banner-background {
	clip-path: polygon(30% 0%, 70% 0%, 100% 0, 100% 94%, 69% 98%, 34% 93%, 0 97%, 0 0);
}
</style>

</head>


<body>
	<div class="container text-center">
	
	<img alt="" src="img/computer.png" class="img-fluid">
	<h3>Sorry ! Something went wrong..</h3>
<%--     <%= Exception %>
 --%>	<a href="index.jsp" class="btn primary-background btn-lg text-white mt-3">Home</a>
	
	</div>
</body>
</html>