<%@page import="com.Tech.Blog.helper.ConnectionProvider"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.sql.*"%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>JSP Page</title>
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

	<!-- navbar -->

	<%@ include file="normal_Navbar.jsp"%>

	<!-- banner -->

	<div class="container-fluid p-0 m-0">

		<div class="jumbotron primary-background text-white banner-background">
			<div class="container">
				<h3 class="display-3">Welcome to TeckBlog</h3>
				<p>Welcome to technical blog, world of technology A programming
					language is an artificial language for expressing computer
					programs.[</p>
				<p>he design of programming languages has been strongly
					influenced by computer architecture, with most imperative languages
					designed around the ubiquitous von Neumann architecture.[</p>
				<button class="btn btn-outline-light">
					<samp class="fa fa-user-plus"></samp>
					Start ! its Free
				</button>
				<a href="login-page.jsp" class="btn btn-outline-light">
					<samp class="fa fa-user-circle fa-spin"></samp>
					Login
				</a>

			</div>

		</div>


	</div>

	<!--cards-->

	<div class="container">
		<div class="row mb-2">
			<div class="col-md-4">

				<div class="card"">
					<div class="card-body">
						<h5 class="card-title">java Programming</h5>
						<p class="card-text">Some quick example text to build on the
							card title and make up the bulk of the card's content.</p>
						<a href="#" class="btn primary-background text-white">Read
							More</a>
					</div>
				</div>

			</div>
			<div class="col-md-4">

				<div class="card"">
					<div class="card-body">
						<h5 class="card-title">java Programming</h5>
						<p class="card-text">Some quick example text to build on the
							card title and make up the bulk of the card's content.</p>
						<a href="#" class="btn primary-background text-white">Read
							More</a>
					</div>
				</div>

			</div>
			<div class="col-md-4">

				<div class="card"">
					<div class="card-body">
						<h5 class="card-title">java Programming</h5>
						<p class="card-text">Some quick example text to build on the
							card title and make up the bulk of the card's content.</p>
						<a href="#" class="btn primary-background text-white">Read
							More</a>
					</div>
				</div>

			</div>


		</div>
		<div class="row mb-2">
			<div class="col-md-4">

				<div class="card"">
					<div class="card-body">
						<h5 class="card-title">java Programming</h5>
						<p class="card-text">Some quick example text to build on the
							card title and make up the bulk of the card's content.</p>
						<a href="#" class="btn primary-background text-white">Read
							More</a>
					</div>
				</div>

			</div>
			<div class="col-md-4">

				<div class="card"">
					<div class="card-body">
						<h5 class="card-title">java Programming</h5>
						<p class="card-text">Some quick example text to build on the
							card title and make up the bulk of the card's content.</p>
						<a href="#" class="btn primary-background text-white">Read
							More</a>
					</div>
				</div>

			</div>
			<div class="col-md-4">

				<div class="card"">
					<div class="card-body">
						<h5 class="card-title">java Programming</h5>
						<p class="card-text">Some quick example text to build on the
							card title and make up the bulk of the card's content.</p>
						<a href="#" class="btn primary-background text-white">Read
							More</a>
					</div>
				</div>

			</div>


		</div>

	</div>




	<!--java script-->

	<script src="https://code.jquery.com/jquery-3.7.1.min.js"
		integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo="
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"
		integrity="sha384-9/reFTGAW83EW2RDu2S0VKaIzap3H66lZH81PoYlFhbGU+6BZp6G7niu735Sk7lN"
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js"
		integrity="sha384-+sLIOodYLS7CIrQpBjl+C7nPvqq+FbNUBDunl/OZv93DB7Ln/533i8e/mZXLi/P+"
		crossorigin="anonymous"></script>


	<script src="js/myjs.js" type="text/javascript"></script>


</body>
</html>