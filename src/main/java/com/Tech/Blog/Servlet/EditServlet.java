package com.Tech.Blog.Servlet;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.Tech.Blog.Dao.UserDao;
import com.Tech.Blog.Entities.Message;
import com.Tech.Blog.Entities.user;
import com.Tech.Blog.helper.ConnectionProvider;
import com.Tech.Blog.helper.Helper;

/**
 * Servlet implementation class EditServlet
 */
@WebServlet("/EditServlet")

@MultipartConfig
public class EditServlet extends HttpServlet {
	
  	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
  		response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        //fetch all data
        
        String userEmail = request.getParameter("user_email");
        String userName = request.getParameter("user_name");
        String userPassword = request.getParameter("user_password");
        String userAbout = request.getParameter("user_about");

        Part part = request.getPart("image");
        String imageName = part.getSubmittedFileName();
        
        //get the user from the session..
        
        HttpSession s = request.getSession();
        user user = (user)s.getAttribute("currentUser");
        
        String oldFile = user.getProfile();
        
        user.setEmail(userEmail);
        user.setName(userName);
        user.setPassword(userPassword);
        user.setAbout(userAbout);
        user.setProfile(imageName);
        
        
        //update database..
        
        UserDao userDao = new UserDao(ConnectionProvider.getConnection());
        
        boolean ans = userDao.updateUser(user);
        
        if(ans)
        {
        	
        	String path = request.getRealPath("/")+"pice"+File.separator+user.getProfile();
        	
        	//start of photo work
        	//delete code
        	
        	
			String pathOldFile = request.getRealPath("/")+"pice"+File.separator + oldFile;
        	
        	if(!oldFile.equals("default.png"))
        	{
        		Helper.deleteFile(pathOldFile);
        	}

        	
        		if(Helper.saveFile(part.getInputStream(), path))
        		{
                	out.println("Profile updated..");
                	
                	Message msg = new Message("Profile details updated...","success","alert-success");
                	s.setAttribute("msg",msg);

        		}else
        		{
        			//........
        		}
        	
        	
        }else
        {
        	Message msg = new Message("Something went wrong...","error","alert-danger");
        	s.setAttribute("msg",msg);
        }

        
  	}

}
