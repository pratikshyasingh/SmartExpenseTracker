package com.container;

import java.io.IOException;
import java.util.List;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.Entity.Expense;
import com.Entity.User;
import com.dao.ExpenseDao;
import com.dao.IncomeDao;

@WebServlet("/viewExpense")
public class ViewExpenseServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {

        try {
            HttpSession session = req.getSession();
            User user = (User) session.getAttribute("user");

            // ✅ Check login
            if(user == null){
                res.sendRedirect("login.jsp");
                return;
            }

            ExpenseDao expenseDao = new ExpenseDao();
            IncomeDao incomeDao = new IncomeDao();

            // ⭐ NEW: totals
            double totalExpense = expenseDao.getTotalExpenseByUser(user.getId());
            double totalIncome = incomeDao.getTotalIncomeByUser(user.getId());
            double balance = totalIncome - totalExpense;

            // ⭐ NEW: category-wise data
            List<Object[]> categoryList = expenseDao.getExpenseByCategory(user.getId());

            // ⭐ NEW: all expenses
            List<Expense> expenseList = expenseDao.getExpensesByUser(user.getId());

            // ✅ Send data to JSP
            req.setAttribute("totalIncome", totalIncome);
            req.setAttribute("totalExpense", totalExpense);
            req.setAttribute("balance", balance);
            req.setAttribute("categoryList", categoryList);
            req.setAttribute("expenseList", expenseList);

            req.getRequestDispatcher("viewExpense.jsp").forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
