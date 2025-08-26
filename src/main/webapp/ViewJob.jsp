<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>   
    <%@page import="com.DAO.*, com.DB.*, java.util.*, com.entity.*" %>
    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin: View Jobs</title>

<%@include file="all_components/all_css.jsp" %>
</head>
<body style="background-color: #f0f1f2">
<c:if test="${userobj.role ne 'admin'}">
		<c:redirect url="Login.jsp"></c:redirect>
</c:if>	
<%@include file="all_components/navbar.jsp" %>

	<div class="container">
		<div class="row" >
			<div class="col-md-12">
				<h5 class="text-center text-primary"> All Jobs </h5>
				
				<c:if test="${not empty succMsg}">
					<div class="alert text-center alert-success" role="alert">${succMsg}</div>
					<c:remove var="succMsg"/>
				</c:if> 
				<%
					JobsDAOImpl dao=new JobsDAOImpl(DBConnect.getConn());
					List<Jobs> list=dao.getAllJobs();
					
					for(Jobs j: list){
				%>
					<div class="card mt-2">
					
					<div class="card-body">
						<div class="text-center text-primary">
							<i class="far fa-clipboard fa-2x"></i>
						</div>
						
						<h6><%=j.getTitle()%></h6>
						<p><%=j.getDescription()%></p>
						<br>
						<div class="form-row">
							<div class= "form-group col-md-3">
								<input type="text" class="form-control form-control-sm" value="location : <%=j.getLocation()%> " readonly >
							</div>
							<div class= "form-group col-md-3">
								<input type="text" class="form-control form-control-sm" value="Category : <%=j.getCategory()%>" readonly >
							</div>
							<div class= "form-group col-md-3">
								<input type="text" class="form-control form-control-sm" value="Status : <%=j.getStatus()%>" readonly >
							</div>
						</div>
						
						<h6>Publish Date: <%=j.getPublishDate()%></h6>
						
						<div class="text-center">
							<a href="editJob.jsp?id=<%=j.getId()%>" class="btn btn-sm bg-success text-white"> Edit</a>
							 <form action="DeleteJobServlet" method="post" style="display:inline;">
       							 <input type="hidden" name="id" value="<%=j.getId()%>">
        						<button type="submit" class="btn btn-sm bg-danger text-white"> Delete</button>
    						 </form>
						</div>
					</div>
				</div>
				<% }%>
				
					
			</div>
			
		</div>
		
	</div>

</body>
</html>