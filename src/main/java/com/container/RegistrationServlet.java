package com.container;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Entity.User;
import com.dao.UsersDao;

@WebServlet("/registration")
public class RegistrationServlet extends HttpServlet {
	@Override
	public void doPost(HttpServletRequest req,HttpServletResponse res) throws IOException {
		
		String name=req.getParameter("name");
		String email=req.getParameter("email");
		String password=req.getParameter("password");
		String cpassword=req.getParameter("cpassword");
		
		PrintWriter out1 = res.getWriter();
		if(!password.equals(cpassword)) {
			out1.println("password with confirmpassword is not matched");
			return;
		}
		User user =User.builder()
				.name(name)
				.email(email)
				.password(password)
				.build();
		UsersDao dao =new UsersDao();
		dao.saveUser(user);
		
		System.out.println(name);
		System.out.println(email);
		System.out.println(password);
		System.out.println(cpassword);
		PrintWriter out =res.getWriter();
		out.println("registration successfull!!!!");
		
	}

}
