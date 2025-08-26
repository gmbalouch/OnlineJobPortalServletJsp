<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Panel</title>

<%@include file="all_components/all_css.jsp" %>

<style type="text/css">
.back-img{
	background: url("img/admin2.jpg");
	width:100%;
	height: 80vh;
	background-repeat: no-repeat;
	background-size: cover;
}

h1.text-black {
    font-size: 3rem; /* Adjust size as needed */
    font-weight: bold; /* Optional: Make text bold */
}

.text-center h1 {
    color: #ffffff;
    font-family: 'Poppins', sans-serif;
    font-size: 48px;
    font-weight: bold;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.6);
    letter-spacing: 1.5px;
}

</style>

</head>
<body>
	<c:if test="${userobj.role ne 'admin'}">
		<c:redirect url="Login.jsp"></c:redirect>
	</c:if>	
	

<%@include file="all_components/navbar.jsp" %>
	
	<div class="container-fluid back-img">
		<div class="text-center">
			<h1 class="text-black p-4">
				Welcome to Admin Panel	
			</h1>
		</div>
	
	</div>



<%@ include file="all_components/footer.jsp" %>


</body>
</html>