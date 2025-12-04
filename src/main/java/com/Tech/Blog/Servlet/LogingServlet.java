package com.Tech.Blog.Servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Tech.Blog.Dao.UserDao;
import com.Tech.Blog.Entities.Message;
import com.Tech.Blog.Entities.user;
import com.Tech.Blog.helper.ConnectionProvider;

/**
 * Servlet implementation class LogingServlet
 */
@WebServlet("/LogingServlet")
public class LogingServlet extends HttpServlet {
	

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.setContentType("text/html");
        PrintWriter out = response.getWriter();
		
		//fetch username and password from request
		
		String userEmail = request.getParameter("email");
		String userPassword = request.getParameter("password");
		
		UserDao dao = new UserDao(ConnectionProvider.getConnection());
		user u = dao.getUserByEmailAndPassword(userEmail, userPassword);
		
		
		if(u==null)
		{
			//login error:
			
			
			//out.println("Invalid Details try again");
			
			Message msg = new Message("Invalid Details ! try with another", "error", "alert-danger");
			response.sendRedirect("login-page.jsp");
			HttpSession s = request.getSession();
			s.setAttribute("msg", msg);
			
			
		}else
		{
			//login success:
			
			HttpSession s = request.getSession();
			s.setAttribute("currentUser", u);
			response.sendRedirect("profile.jsp");
		}
	
		
	}

}
