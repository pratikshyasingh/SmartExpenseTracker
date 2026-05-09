package com.container;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Entity.Expense;
import com.Entity.User;
import com.dao.ExpenseDao;

@WebServlet("/addExpense")
public class AddExpenseServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {

        HttpSession session = req.getSession();

        User user = (User) session.getAttribute("user");

        if(user == null){
            res.sendRedirect("login.jsp");
            return;
        }

        double amount = Double.parseDouble(req.getParameter("amount"));

        String date = req.getParameter("date");

        String category = req.getParameter("category");

        Expense expense = new Expense();

        expense.setAmount(amount);
        expense.setDate(date);
        expense.setCategory(category);
        expense.setUser(user);

        ExpenseDao dao = new ExpenseDao();

        dao.saveExpense(expense);

        res.sendRedirect("dashboard.jsp");
    }
}