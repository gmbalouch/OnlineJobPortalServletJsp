<%@ page language="java" contentType="text/html; charset=UTF-8"  pageEncoding="UTF-8"%>    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Post Job</title>

<%@include file="all_components/all_css.jsp" %>

  <style>
  /* Increase form width */
	.card {
    	max-width: 900px; /* Adjust the width */
    	margin: auto; /* Center the form */
    	padding: 20px;
    	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); /* Optional shadow */
	}

/* Increase input field and textarea size */
	.form-control,
	.form-select {
   		font-size: 18px; /* Bigger text */
    	height: 50px; /* Increase height */
    	padding: 12px;
	}

/* Increase textarea height */
	textarea.form-control {
    	height: 150px;
	}

/* Increase button size */
	.btn-success {
    	font-size: 18px;
    	padding: 12px 20px;
	}
	.form-select {
   		font-size: 18px;
    	height: 55px; /* Increased height */
    	padding: 12px;
	}

	.form-label {
    	font-weight: bold; /* Make text bold */
    	font-size: 18px; /* Increase font size */
	}
	
        /* Custom styles for dropdowns to match text fields */
        .form-select {
            height: 50px;
            border-radius: 5px;
            border: 1px solid #ced4da;
            box-shadow: inset 0 1px 2px rgba(0, 0, 0, 0.075);
            transition: border-color 0.3s ease-in-out, box-shadow 0.3s ease-in-out;
        }
        
        .form-select:focus {
            border-color: #28a745;
            box-shadow: 0 0 5px rgba(40, 167, 69, 0.5);
            outline: none;
        }
        
        h4 {
	    	color: #283593;
		}

    </style>
</head>

<body style="background-color:LightGray">
<c:if test="${userobj.role ne 'admin'}">
	<c:redirect url="Login.jsp"></c:redirect>
</c:if>	
<%@include file="all_components/navbar.jsp" %>

	<div class="container mt-2 mb-2">
		<div class="row justify-content-center">
			<div class="col-md-12">
				<div class="card">
					<div class="card-body">
						<c:if test="${not empty succMsg}">
							<div class="alert text-center alert-success" role="alert">${succMsg}</div>
							<c:remove var="succMsg"/>
						</c:if> 
						
					
							<h4 class="text-center"><i class="fa-solid fa-square-plus"></i> <br>Post Job Here</h4>
							<form action="addJob" method="post">
							
								
  								<div class="mb-3">
    								<label for="exampleInputEmail1" class="form-label">Enter Title</label>
    								<input type="text" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" placeholder="Job Title" required="required" name="title">
    								
  								</div>
  							
  							
  							<div class="row">
  								
  								<div class="col-md-4">
    								<label class="form-label ">Location</label><br>
                                    <select class="form-select w-100" name="location" required>
                                        <option value="">Choose...</option>
                                        <option value="Islamabad">Islamabad</option>
                                        <option value="Karachi">Karachi</option>
                                        <option value="Hyderabad">Hyderabad</option>
                                        <option value="Lahore">Lahore</option>
                                    </select>
  								</div>
  								
  								<div class="col-md-4">
    								<label class="form-label">Category</label> <br>
                                    <select class="form-select w-100" name="category" required>
                                        <option value="">Choose...</option>
                                        <option value="Software">Software</option>
                                        <option value="Marketing">Marketing</option>
                                        <option value="Finance">Finance</option>
                                        <option value="Engineering">Engineering</option>
                                    </select>
  								</div>
  								
  								<div class="col-md-4">
    								 <label class="form-label ">Status</label><br>
                                    <select class="form-select w-100" name="status" required>
                                        <option value="Active" selected>Active</option>
                                        <option value="Inactive">Inactive</option>
                                    </select>
  								</div>
  								
  							</div>	
  							
  								<div class="mb-3">
   		 							<label for="exampleInputPassword1" class="form-label">Description</label>
    								<textarea class="form-control" id="exampleInputPassword1" required="required" name="description" rows="4" placeholder="Enter job description here..."></textarea>

  								</div>
  								
  								<div class="text-center">
  									<button type="submit" class="btn btn-success ">Publish</button>
  								</div>
  									
							</form>
					
					</div>
				
				</div>
			</div>
		
		</div>
	</div>	

<%@include file="all_components/footer.jsp"%>	
</body>
</html>