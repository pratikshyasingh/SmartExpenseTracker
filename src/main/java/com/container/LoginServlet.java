package com.container;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Entity.User;
import com.dao.LoginUser;
import com.dao.UsersDao;

@WebServlet("/login")
public class LoginServlet extends HttpServlet   {
protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
	String email= req.getParameter("email");
	String password= req.getParameter("password");
	
	LoginUser dao = new LoginUser();
	User user=dao.loginUser(email, password);
	HttpSession session=req.getSession();
	if(user!=null) {
		session.setAttribute("user", user);
		res.sendRedirect("dashboard.jsp");
	}else {
		PrintWriter out = res.getWriter();
		out.println("invalid email and password");
	}
	
	
}
}
