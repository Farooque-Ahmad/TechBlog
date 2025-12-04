<%@page import="com.Tech.Blog.Dao.LikeDao"%>
<%@page import="com.Tech.Blog.Dao.UserDao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.Tech.Blog.Entities.Post"%>
<%@page import="com.Tech.Blog.helper.ConnectionProvider"%>
<%@page import="com.Tech.Blog.Dao.PostDao"%>
<%@page import="com.Tech.Blog.Entities.user"%>
<%@page errorPage="error_page.jsp" %>
<%@page import= "java.util.ArrayList"%>
<%@page import="com.Tech.Blog.Entities.Categery"%>
<%@page import="java.text.DateFormat" %>


<%
    user user = (user) session.getAttribute("currentUser");

    if (user == null) {
	     response.sendRedirect("login-page.jsp");
}
%>

<% 
  int postId = Integer.parseInt(request.getParameter("post_id"));
 
  PostDao d = new PostDao(ConnectionProvider.getConnection());
  
  Post p = d.getPostByPostId(postId);

%>


<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%= p.getpTitle() %></title>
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
.post-title{
	
	   font-weight: 100;
	   font-size: 30px;
	
	}
	
	.post-content{
	 
	  font-weight: 100;
	  font-size: 25px;
	 
	}
	
	.post-date{
	
	  font-style: italic;
	  font-weight: bold;
	     
	}
	
	.post-user-info{
	
	  font-size: 20px;  
	
	}
	
	.row-user{
	
	border: 1px solid #e2e2e2;
	padding-top: 15px;
	
	}
	
	body{
	  
	  background:url(img/bgg.jpg);
	  background-size: cover;
	  background-attachment: fixed;
	  
	}
	
	
</style>

</head>
<body>

<div id="fb-root"></div>
<script async defer crossorigin="anonymous" src="https://connect.facebook.net/en_US/sdk.js#xfbml=1&version=v24.0&appId=APP_ID"></script>
<!-- navbar -->


	<nav class="navbar navbar-expand-lg navbar-dark primary-background">
		<a class="navbar-brand" href="index.jsp"> <span
			class="fa fa-asterisk"></span> Tach Blog
		</a>
		<button class="navbar-toggler" type="button" data-toggle="collapse"
			data-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>

		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav mr-auto">
				<li class="nav-item active"><a class="nav-link" href="profile.jsp"> <span
						class="fa fa-bell-o"></span> Home <span class="sr-only">(current)</span>
				</a></li>
				<li class="nav-item dropdown"><a
					class="nav-link dropdown-toggle" href="#" role="button"
					data-toggle="dropdown" aria-expanded="false"><samp
							class="fa fa-check-square-o"></samp> Categories </a>
					<div class="dropdown-menu">
						<a class="dropdown-item" href="#">Programming Langauge<a Laun
							class="dropdown-item" href="#">Project Implementation</a>
							<div class="dropdown-divider"></div> <a class="dropdown-item"
							href="#">Data Structure</a>
					</div></li>
				<li class="nav-item"><a class="nav-link" href="#"><samp
							class="fa fa-address-book-o"></samp> Contact</a>
							</li>
							<li class="nav-item"><a class="nav-link" href="#" data-toggle="modal" data-target="#add-post-modal"><samp
							class="fa fa-asterisk"></samp> Do Post</a>
							</li>
							

				</li>
			</ul>

			<ul class="navbar-nav mr-right">
				<li class="nav-item"><a class="nav-link" href="#!"
					data-toggle="modal" data-target="#profile-modal"><samp
							class="fa fa-user-circle"></samp> <%=user.getName()%> </a></li>

				<li class="nav-item"><a class="nav-link" href="LogoutServlet"><samp
							class="fa fa-user-circle fa-spin"></samp> Logout </a></li>


			</ul>

		</div>
	</nav>


	<!-- end navbar -->

     <!-- main content of body -->
     
     <div class="container">
     <div class="row my-4">
     <div class="col-md-8 offset-md-2">
     
       <div class="card">
       
       <div class="card-header primary-background text-white">
       
       <h4 class="post-title"><%= p.getpTitle() %></h4>
       
       </div>
       
       <div class="card-body">
       
       <img class="card-img-top my-2" src="blog_pics/<%= p.getpPic() %>" alt="Card image cap">
       
        <div class="row my-3 row-user">
        
        <div class="col-md-8">
        <% UserDao ud = new UserDao(ConnectionProvider.getConnection());%>
        <p class="post-user-info"> <a href="#"><%= ud.getUserByUserId(p.getUserId()).getName() %></a> has posts : </p>
        </div>
        
        <div class="col-md-4">
        <p class="post-date"><%= DateFormat.getDateTimeInstance().format(p.getpDate()) %></p>
        </div>
        
        
        </div>
       
       <p class="post-content"><%= p.getpContent() %></p>
       <br>
       <br>
       
       <div class="post-code">
       <pre><%= p.getpCode() %></pre>
       </div>
       </div>
       
       <div class="card-footer primary-background">
       <%
       LikeDao ld = new LikeDao(ConnectionProvider.getConnection());
       %>
       
        <a href="#!" onclick="doLike(<%= p.getPid() %>,<%= user.getId() %>)" class="btn btn-outline-light btn-sm"><i class="fa fa-thumbs-o-up"></i><span class="like-counter"><%= ld.countLikeOnPost(p.getPid()) %></span></a>
	    <a href="#!" class="btn btn-outline-light btn-sm"><i class="fa fa-commenting-o"></i><span>20</span></a>
	    
       
       </div>
       <div class="card-footer">
       
       <div class="fb-comments" data-href="http://127.0.0.1:8080/TechBlog/show_blog_page.jsp?post_id=<%= p.getPid() %>" data-width="" data-numposts="5"></div>
       
       </div>
       
       
       
       </div>
     
     </div>
     
     </div>
     
     </div>
     
     <!-- end of main content of body -->
     
  
  <!-- Profile modal -->
  
  <!-- Modal -->
   
	<div class="modal fade" id="profile-modal" tabindex="-1" role="dialog"
		aria-labelledby="exampleModalLabel" aria-hidden="true">
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header primary-background text-white text-center">
					<h5 class="modal-title" id="exampleModalLabel">TechBlog</h5>
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body">
					<div class="container text-center">
						<img alt="" src="pice/<%=user.getProfile()%>" class="img-fluid"
							style="border-radius: 50%; max-width: 150px;">
						<h5 class="modal-title mt-3" id="exampleModalLabel"><%=user.getName()%></h5>
						<br>
						<!-- details -->


						<div id="frofile-details">
							<table class="table">

								<tbody>
									<tr>
										<th scope="row">ID :</th>
										<td><%=user.getId()%></td>

									</tr>
									<tr>
										<th scope="row">Email :</th>
										<td><%=user.getEmail()%></td>

									</tr>
									<tr>
										<th scope="row">Gender :</th>
										<td><%=user.getGender()%></td>

									</tr>
									<tr>
										<th scope="row">Status :</th>
										<td><%=user.getAbout()%></td>

									</tr>
									<tr>
										<th scope="row">Registered on :</th>
										<td><%=user.getDateTime() %></td>

									</tr>

								</tbody>
							</table>
						</div>	


						<!-- profile-edit -->

						<div id="profile-edit" style="display: none;">
							<h3 class="mt-2">Please Edit Carefully</h3>

							<form action="EditServlet" method="post" enctype="multipart/form-data">
								<table class="table">
									<tr>
										<td>ID :</td>
										<td><%=user.getId()%></td>

									</tr>
									<tr>
										<td>Email :</td>
										<td><input type="email" class="form-control"
											name="user_email" value="<%=user.getEmail()%>"></td>

									</tr>
									<tr>
										<td>Name :</td>
										<td><input type="text" class="form-control"
											name="user_name" value="<%=user.getName()%>"></td>

									</tr>
									<tr>
										<td>Password :</td>
										<td><input type="password" class="form-control"
											name="user_password" value="<%=user.getPassword()%>"></td>

									</tr>
									<tr>
										<td>Gender :</td>
										<td><%=user.getGender().toUpperCase()%></td>

									</tr>
									<tr>
										<td>About:</td>
										<td><textarea rows="3" class="form-control" name="user_about"><%= user.getAbout() %>
										</textarea></td>

									</tr>
									<tr>
										<td> New Profile Pic :</td>
										<td>
										<input type="file" name="image" class="form-control">
										</td>

									</tr>

								</table>
								
								<div class="container">
								  <button type="submit" class="btn btn-outline-primary">Save</button>
								</div>
								
							</form>

						</div>



					</div>
				</div>
				<div class="modal-footer">
					<button type="button" class="btn btn-secondary"
						data-dismiss="modal">Close</button>
					<button id="edit-profile-button" type="button"
						class="btn btn-primary">EDIT</button>
				</div>
			</div>
		</div>
	</div>

	<!-- end of Profile modal -->

<div class="modal fade" id="add-post-modal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLabel">Provide the post details..</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>

	
      <div class="modal-body">
        
        <form id="add-post-form" action="AddPostServlet" method="post">
        
        <div class="form-group">
        <select class="form-control" name="cid">
          <option selected disabled>---Select Category---</option>
          <%
           PostDao postd = new PostDao(ConnectionProvider.getConnection());
           ArrayList<Categery> list=postd.getAllCategories();
           for(Categery c: list)
           {   
          %>
          <option value="<%= c.getCid() %>"><%= c.getName() %></option>
          <%
           }
          %>
        </select>
        
        </div>
        
        <div class="form-group">
          <input name="pTitle" type="text" placeholder="Enter post title" class="form-control"/>
        </div>
        
        <div class="form-group">
        <textarea name="pContent" class="form-control" style="height: 200px;" placeholder="Enter your content"></textarea>
        </div>
        <div class="form-group">
        <textarea name="pCode" class="form-control" style="height: 200px;" placeholder="Enter your program (if any)"></textarea>
        </div>
        
        <div class="form-group">
        <label>Select your pic..</label>
        <br>
        <input type="file" name="pic">
        </div>
        
        <div class="container text-center">
          <button type="submit" class="btn btn-outline-primary">Post</button>
        
        </div>
        
        </form>
        
      </div>
      
    </div>
  </div>
</div>
	
	 
	<!--End Add Post modal-->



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

    <script src="https://cdnjs.cloudflare.com/ajax/libs/sweetalert/2.1.2/sweetalert.min.js"></script>
	<script src="js/myjs.js" type="text/javascript"></script>

	<script>
		$(document).ready(function() {

			let editStatus = false

			$('#edit-profile-button').click(function() {

				if (editStatus == false) {

					$("#frofile-details").hide();

					$("#profile-edit").show();

					editStatus = true;
					$(this).text("Back");

				} else {

					$("#frofile-details").show();

					$("#profile-edit").hide();

					editStatus = false;
					$(this).text("Edit");

				}

			})

		});
	</script>
	
	<!-- now add post js-->
	<script>
	
	$(document).ready(function(e){
		
		$("#add-post-form").on("submit", function (event){
			
			//this code get called when form is submitted...
			event.preventDefault();
			console.log("you hava click on submit..")
			
			let form = new FormData(this);
			
			//now requesting to server
			$.ajax({
				
				url: "AddPostServlet",
				type: 'POST',
				data: form,
				success: function (data, textStatus, jqXHR)
				{
					//success..
					console.log(data);
					if(data.trim() == 'done')
					{
					   swal("Good job!","Saved Successfully","success");
					}
					else
					{
					   swal("Error!","Something went worng try again","error");
					}
				},
			    error: function (jqXHR, textStatus, errorThrown)
			    {
			    	//error..
			        swal("Error!","Something went worng try again","error");

			    },
			    processData: false,
			    contentType: false
			})
		})
		
	})
	
	
	</script>
	
  
</body>
</html>