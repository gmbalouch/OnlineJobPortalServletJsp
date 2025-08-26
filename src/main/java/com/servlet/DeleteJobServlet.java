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


@WebServlet("/DeleteJobServlet")
public class DeleteJobServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			int id=Integer.parseInt(request.getParameter("id"));
			JobsDAOImpl dao=new JobsDAOImpl(DBConnect.getConn());
			
			boolean f=dao.deleteJob(id);
			HttpSession session=request.getSession();
			
			if(f) {
				session.setAttribute("succMsg", "Job Deleted Successfully!");
				response.sendRedirect("ViewJob.jsp");
			}else {
				session.setAttribute("succMsg", "Something went wrong on the server!!");
				response.sendRedirect("ViewJob.jsp");
			}
			
		}catch(Exception e) {
			e.printStackTrace();
			
		}
		
	}

}
