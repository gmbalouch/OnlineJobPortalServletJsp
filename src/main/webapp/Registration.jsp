<%@ page language="java" contentType="text/html; charset=UTF-8"  pageEncoding="UTF-8"%>    


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>EBOOK REGISTERATION</title>

<%@include file="all_components/all_css.jsp" %>
</head>

<body style="background-color:LightGray">
<%@include file="all_components/navbar.jsp" %>

	<div class="container mt-3 mb-3">
		<div class="row">
			<div class="col-md-4 offset-md-4">
				<div class="card">
					<div class="card-body">
					
							<h3 class="text-center">Sign up</h3>
							<form action="register" method="post">
							
								
  								<div class="mb-3">
    								<label for="exampleInputEmail1" class="form-label">Enter Full Name</label>
    								<input type="text" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" placeholder="Full Name" required="required" name="fullname">
    								
  								</div>
  								
  								<div class="mb-3">
    								<label for="exampleInputEmail1" class="form-label">Enter Qualification</label>
    								<input type="text" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" placeholder="Qualification"  required="required" name="qualification">
    								
  								</div>
  								
  								<div class="mb-3">
    								<label for="exampleInputEmail1" class="form-label">Enter Email</label>
    								<input type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" placeholder="Email address" required="required" name="email">
    								
  								</div>
  								
  								<div class="mb-3">
    								<label for="exampleInputPassword1" class="form-label">Enter Password</label>
    								<input type="password" class="form-control" id="exampleInputPassword1"  placeholder="Password" required="required" name="password">
  								</div>
  								<div class="mb-3 form-check">
   		 							<input type="checkbox" class="form-check-input" id="exampleCheck1" name="check">
    								<label class="form-check-label" for="exampleCheck1">Agree terms & conditions</label>
  								</div>
  								
  								<div class="text-center">
  									<button type="submit" class="btn btn-primary ">Sign Up</button>
  								</div>
  									
							</form>
					
					</div>
				
				</div>
			</div>
		
		</div>
	</div>	

<%@ include file="all_components/footer.jsp" %>
</body>
</html>