 package com.Tech.Blog.Servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.catalina.User;

import com.Tech.Blog.Dao.UserDao;
import com.Tech.Blog.Entities.user;
import com.Tech.Blog.helper.ConnectionProvider;

/**
 * Servlet implementation class RegisterServlet
 */
@WebServlet("/RegisterServlet")
@MultipartConfig
public class RegisterServlet extends HttpServlet {
	

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.setContentType("text/html");
        PrintWriter out = response.getWriter();

		//fetch all form data.
		
		String check = request.getParameter("check");
		if(check==null)
		{
			out.println("box not checked");
		}else
		{
			String name = request.getParameter("user_name");
			String email = request.getParameter("user_email");
			String password = request.getParameter("user_password");
			String gender = request.getParameter("gender");
			String about = request.getParameter("about");
			
			user us = new user(name, email, password, gender, null, about);

			//create user dao object..
			
			UserDao dao = new UserDao(ConnectionProvider.getConnection());
            if(dao.saveUser(us))
            {
            	out.println("done");
            }else
            {
            	out.println("error");
            }
			
		}
		
	}

}
