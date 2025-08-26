package com.servlet;

import java.io.IOException;

import com.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Login")
public class LoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			String email=req.getParameter("email");
			String password=req.getParameter("password");
			System.out.println(email+"\n"+password);
			
			User user=new User();
			HttpSession session=req.getSession();
		
			if("admin@gmail.com".equals(email) && "admin".equals(password)) {
				user.setRole("admin");
				session.setAttribute("userobj", user);
				resp.sendRedirect("Admin.jsp");
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}

	}
	
	
	
}
