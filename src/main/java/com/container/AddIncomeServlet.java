package com.container;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Entity.Income;
import com.Entity.User;
import com.dao.IncomeDao;

@WebServlet("/addIncome")
public class AddIncomeServlet extends HttpServlet{

	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
		HttpSession session= req.getSession();
		User user = (User) session.getAttribute("user");
		
		
		Double amount = Double.parseDouble(req.getParameter("amount"));
		String date = req.getParameter("date");
		String category= req.getParameter("category");
		
		Income income = new Income();
		income.setAmount(amount);
		income.setDate(date);
		income.setCategory(category);
		income.setUser(user);
		
		IncomeDao dao = new IncomeDao();
		dao.saveIncome(income);
		
		res.sendRedirect("dashboard.jsp");
	}
}
