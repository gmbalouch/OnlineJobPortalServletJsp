package com.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import com.DAO.JobsDAOImpl;
import com.DB.DBConnect;
import com.entity.Jobs;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addJob")
public class AddJobsServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		try {
			String title=req.getParameter("title");
			String location=req.getParameter("location");
			String category=req.getParameter("category");
			String status=req.getParameter("status");
			String description=req.getParameter("description");
			PrintWriter out=resp.getWriter();
			
			Jobs job=new Jobs();
			job.setTitle(title);
			job.setLocation(location);
			job.setCategory(category);
			job.setStatus(status);
			job.setDescription(description);
			
			HttpSession session=req.getSession();
			JobsDAOImpl dao=new JobsDAOImpl(DBConnect.getConn());
			
			
			boolean f=dao.addjobs(job);
			if(f) {
				session.setAttribute("succMsg", "Job Posted Successfully");
				out.println("job posted successfully");
				resp.sendRedirect("AddJob.jsp");
			}else {
				session.setAttribute("succMsg", "Something wrong on server");
				resp.sendRedirect("AddJob.jsp");
			}
			
			
			out.println(title+" "+location+" "+category+" "+status+" "+description);
		
		}catch(Exception e) {
			e.printStackTrace();
		
		}
		
	}

}
