package com.Tech.Blog.Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.security.MessageDigest;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Tech.Blog.Entities.Message;

/**
 * Servlet implementation class LogoutServlet
 */
@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
	
	 protected void doGet(HttpServletRequest request, HttpServletResponse response) 
	            throws ServletException, IOException {
	        // GET ko bhi POST ki tarah handle karein
	        doPost(request, response);
	    }
	
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.setContentType("text/html");
        PrintWriter out = response.getWriter();
		
		HttpSession s = request.getSession();
		s.removeAttribute("currentUser");
		
		Message m = new Message("Logout Successfully", "success", "alert-success");
		
		s.setAttribute("msg", m);
		
		response.sendRedirect("login-page.jsp");
		
	}

}
