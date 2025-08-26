package com.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.DAO.JobsDAOImpl;
import com.DB.DBConnect;


@WebServlet("/UpdateJobServlet")
public class UpdateJobServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
 public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	 	try {
	 		int id=Integer.parseInt(request.getParameter("id"));
	 		String title=request.getParameter("title");
	 		String description=request.getParameter("description");
	 		String location=request.getParameter("location");
	 		String category=request.getParameter("category");
	 		String status=request.getParameter("Status");
	 		
	 		JobsDAOImpl dao=new JobsDAOImpl(DBConnect.getConn());
	 		boolean f=dao.updatejob(id, title, description, location, category, status);
	 		
	 		HttpSession session=request.getSession();
	 		
	 		if(f) {
	 			session.setAttribute("succMsg", "Job Updated Successfully");
	 			response.sendRedirect("ViewJob.jsp");
	 		}else {
	 			session.setAttribute("succMsg", "Something went wrong on server");
	 			response.sendRedirect("ViewJob.jsp");
	 		}
	 		
	 		
	 	}catch(Exception e) {
	 		e.printStackTrace();
	 	}
	}

}
