<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Page</title>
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

	<main class="primary-background p-5 ">
		<div class="container">
			<div class="col-md-6 offset-md-3">
				<div class="card">
					<div class="card-header text-center primary-background text-white">
						<samp class="fa fa-3x fa-user-circle"></samp>
						<br> Register here
					</div>
					<div class="card-body">
						<form id="reg-form">
							<div class="form-group">
								<label for="user-name">User Name</label> <input name="user_name"
									type="text" class="form-control" id="user-name"
									aria-describedby="emailHelp" placeholder="Enter user name">
							</div>



							<div class="form-group">
								<label for="exampleInputEmail1">Email address</label> <input
									name="user_email" type="email" class="form-control"
									id="exampleInputEmail1" placeholder="Enter emali"
									aria-describedby="emailHelp"> <small id="emailHelp"
									class="form-text text-muted">We'll never share your
									email with anyone else.</small>
							</div>



							<div class="form-group">
								<label for="exampleInputPassword1">Password</label> <input
									name="user_password" type="password" class="form-control"
									id="exampleInputPassword1" placeholder="Enter password">
							</div>

							<div class="form-group">
								<label for="exampleInputPassword1">Select Gender</label> <br>
								<input type="radio" id="gender" name="gender" value="male">Male
								<input type="radio" id="gender" name="gender" value="female">Female
							</div>

							<div class="form-group">
								<textarea name="about" class="form-control" id="" rows="5"
									placeholder="Enter something about yourself"></textarea>

							</div>


							<div class="form-group form-check">
								<input name="check" type="checkbox" class="form-check-input"
									id="exampleCheck1"> <label class="form-check-label"
									for="exampleCheck1">agree terms and condition </label>
							</div>
							<br>

							<div class="container text-center" id="loader"
								style="display: none;">
								<samp class="fa fa-refresh fa-spin fa-2x"></samp>
								<h4>Please wait..</h4>
							</div>
							<button id="sumbmit-btn" type="submit" class="btn btn-primary">Submit</button>
						</form>
					</div>

				</div>

			</div>
		</div>

	</main>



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

	<script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>



	<script src="js/myjs.js" type="text/javascript"></script>

	<script>
		$(document).ready(function() {

			console.log("loaded...")


			$('#reg-form').on('submit', function(event) {
				
				console.log("working");

				event.preventDefault();

				let form = new FormData(this);
				
				$("#sumbmit-btn").hide();
				$("#loader").show();

				$.ajax({
					url : "RegisterServlet",
					type : 'POST',
					data : form,
					success : function(data, textStatus, jqXHR) {
						console.log(data)
						
						$("#sumbmit-btn").show();
						$("#loader").hide();
						
						if(data.trim()==='done')
							{
							swal("Registered successfully..We are going to redirect to login page")
							.then((value) => {
							  window.location="login-page.jsp"
							});
						
						    }else
						   {
						   swal(data);
						   }
						
					},
					error : function(textStatus, jqXHR, errorThrown) {
						
						$("#sumbmit-btn").show();
						$("#loader").hide();
				
						swal("something went wrong.try again");
						
					},

					processData : false,
					contentType : false

				});

			});

		});
	</script>

</body>
</html>