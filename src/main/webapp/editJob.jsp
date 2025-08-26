<%@ page language="java" contentType="text/html; charset=UTF-8"  pageEncoding="UTF-8"%>    
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>

<%@page import="com.DAO.*, com.DB.*, java.util.*, com.entity.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Job</title>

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
						<% 
						int id=Integer.parseInt(request.getParameter("id"));
						JobsDAOImpl dao=new JobsDAOImpl(DBConnect.getConn());
						Jobs job=dao.getJobById(id);
						
						%>
						
					
							<h4 class="text-center"><i class="fa-solid fa-square-plus"></i> <br>Edit Job</h4>
							<form action="UpdateJobServlet" method="post">
							
							<input type="hidden" name="id" value="<%=job.getId() %>">	
  								<div class="mb-3">
    								<label for="exampleInputEmail1" class="form-label">Enter Title</label>
    								<input type="text" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" value="<%=job.getTitle() %>" required="required" name="title">
    								
  								</div>
  							
  							
  							<div class="row">
  								
  								<div class="col-md-4">
    								<label class="form-label ">Location</label><br>
                                    <select class="form-select w-100" name="location" required>
                                        <option value="">Choose...</option>
                                        <option value="Islamabad" <%= job.getLocation().equals("Islamabad") ? "selected" : "" %>>Islamabad</option>
    									<option value="Karachi" <%= job.getLocation().equals("Karachi") ? "selected" : "" %>>Karachi</option>
    									<option value="Hyderabad" <%= job.getLocation().equals("Hyderabad") ? "selected" : "" %>>Hyderabad</option>
    									<option value="Lahore" <%= job.getLocation().equals("Lahore") ? "selected" : "" %>>Lahore</option>
                                    </select>
  								</div>
  								
  								<div class="col-md-4">
    								<label class="form-label">Category</label> <br>
                                    <select class="form-select w-100" name="category" required>
                                        <option value="">Choose...</option>
                                        <option value="Software"<%= job.getCategory().equals("Software") ? "selected" : "" %>>Software</option>
                                        <option value="Marketing"<%= job.getCategory().equals("Marketing") ? "selected" : "" %>>Marketing</option>
                                        <option value="Finance"<%= job.getCategory().equals("Finance") ? "selected" : "" %>>Finance</option>
                                        <option value="Engineering"<%= job.getCategory().equals("Engineering") ? "selected" : "" %>>Engineering</option>
                                    </select>
  								</div>
  								
  								<div class="col-md-4">
    								 <label class="form-label ">Status</label><br>
                                    <select class="form-select w-100" name="status" required>
                                         <option value="Active" <%= job.getStatus().equals("Active") ? "selected" : "" %>>Active</option>
    									 <option value="Inactive" <%= job.getStatus().equals("Inactive") ? "selected" : "" %>>Inactive</option>
                                    </select>
  								</div>
  								
  							</div>	
  							
  								<div class="mb-3">
   		 							<label for="exampleInputPassword1" class="form-label">Description</label>
    								<textarea class="form-control" id="exampleInputPassword1" required="required" name="description" rows="4" ><%=job.getDescription()%></textarea>

  								</div>
  								
  								<div class="text-center">
  									<button type="submit" class="btn btn-success ">Update Job</button>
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