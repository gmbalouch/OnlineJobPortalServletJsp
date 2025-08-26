<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page isELIgnored="false" %>

<nav class="navbar navbar-expand-lg navbar-dark bg-custom">
  <a class="navbar-brand" href="#">JOB PORTAL</a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse" id="navbarSupportedContent">
    <ul class="navbar-nav mr-auto">
      <li class="nav-item">  
        	<a class="nav-link  ms-3 mr-4" href="index.jsp" style="transition: 0.3s; border-radius: 10px;"
    	 		onmouseover="this.style.backgroundColor='white'; this.style.color='black';"
     			onmouseout="this.style.backgroundColor='transparent'; this.style.color='white';">
    			 </i> Home</a> 	
    	</li>
    	
    	<c:if test="${userobj.role eq 'admin'}">
    	
    	
      		<li class="nav-item">   
        		<a class="nav-link  ms-3 mr-4" href="AddJob.jsp" style="transition: 0.3s; border-radius: 10px;"
    	 		onmouseover="this.style.backgroundColor='white'; this.style.color='black';"
     			onmouseout="this.style.backgroundColor='transparent'; this.style.color='white';">
    			<i class="fa-solid fa-upload"></i>Post Job</a> 	
    		</li>
      
      		<li class="nav-item">  
        		<a class="nav-link  ms-3 mr-4" href="ViewJob.jsp" style="transition: 0.3s; border-radius: 10px;"
    	 		onmouseover="this.style.backgroundColor='white'; this.style.color='black';"
     			onmouseout="this.style.backgroundColor='transparent'; this.style.color='white';">
    			<i class="fa-solid fa-eye"></i> View Jobs</a> 	
    		</li>
    	
    	</c:if>
    
    </ul>
    <form class="form-inline my-2 my-lg-0">
    	
    	<c:if test="${sessionScope.userobj ne null}">
    		<a href="#" class="btn btn-success text-dark border btn-outline-primary mx-2"><i class="fa-solid fa-right-to-bracket"></i>ADMIN</a>	
      		<a href="LogoutServlet" class="btn btn-danger text-dark border btn-outline-primary mx-2"><i class="fa-solid fa-user-plus"></i>Logout</a>
    	</c:if>
    	
    	<c:if test="${sessionScope.userobj eq null}">
    		<a href="Login.jsp" class="btn btn-light text-dark border btn-outline-primary mx-2"><i class="fa-solid fa-right-to-bracket"></i>Login</a>	
      		<a href="Registration.jsp" class="btn btn-light text-dark border btn-outline-primary mx-2"><i class="fa-solid fa-user-plus"></i>Sign Up</a>
    	</c:if>
    	
    </form>
  </div>
</nav>