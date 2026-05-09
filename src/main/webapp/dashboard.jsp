<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.Entity.User" %>
<%@ page import="com.dao.IncomeDao" %>
<%@ page import="com.dao.ExpenseDao" %>

<%
User user = (User) session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}

IncomeDao incomeDao = new IncomeDao();
ExpenseDao expenseDao = new ExpenseDao();

double totalIncome = incomeDao.getTotalIncomeByUser(user.getId());
double totalExpense = expenseDao.getTotalExpenseByUser(user.getId());

double balance = totalIncome - totalExpense;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<style>

/* ================= BODY ================= */

body{
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
    background-color: #F6F1E9;
    color: #2B2D5A;
}

/* ================= NAVBAR ================= */

.navbar{
    height: 80px;
    background-color: #2B2D5A;

    display: flex;
    justify-content: space-between;
    align-items: center;

    padding: 0 40px;
}

.logo{
    color: white;
    font-size: 28px;
    font-weight: bold;
}

.welcome{
    color: white;
    font-size: 18px;
}

/* ================= MAIN CONTAINER ================= */

.container{
    display: flex;
    gap: 40px;

    padding: 40px;
    align-items: flex-start;
}

/* ================= LEFT SECTION ================= */

.left{
    width: 300px;

    background-color: white;

    border-radius: 20px;

    padding: 30px;

    box-shadow: 0 6px 15px rgba(0,0,0,0.08);
}

.left h2{
    margin-top: 0;
    color: #2B2D5A;
}

.summary-box{
    background-color: #F8D7E8;

    padding: 15px;

    border-radius: 15px;

    margin-top: 15px;
}

.summary-box p{
    font-size: 18px;
    margin: 15px 0;
    font-weight: bold;
}

/* ================= RIGHT SECTION ================= */

.right{
    flex: 1;

    background-color: white;

    border-radius: 20px;

    padding: 30px;

    box-shadow: 0 6px 15px rgba(0,0,0,0.08);
}

.right h2{
    margin-top: 0;
    color: #2B2D5A;
}

/* ================= SELECT ================= */

select{
    width: 100%;

    padding: 12px;

    border-radius: 10px;

    border: 1px solid #ccc;

    margin-top: 10px;
    margin-bottom: 20px;

    font-size: 15px;
}

/* ================= FORMS ================= */

form{
    margin-top: 10px;
}

input{
    width: 100%;

    padding: 12px;

    border-radius: 10px;

    border: 1px solid #ccc;

    margin-top: 5px;
    margin-bottom: 15px;

    box-sizing: border-box;
}

input:focus,
select:focus{
    outline: none;

    border-color: #D56C86;

    box-shadow: 0 0 5px rgba(213,108,134,0.5);
}

/* ================= BUTTON ================= */

button{
    background-color: #2B2D5A;

    color: white;

    border: none;

    padding: 12px 20px;

    border-radius: 12px;

    cursor: pointer;

    font-size: 15px;
    font-weight: bold;

    transition: 0.3s;
}

button:hover{
    background-color: #D56C86;

    transform: translateY(-2px);
}

/* ================= BOTTOM BUTTONS ================= */

.bottom-buttons{
    margin-top: 20px;
    padding-left: 40px;
}

.bottom-buttons a{
    text-decoration: none;
    margin-right: 15px;
}

/* ================= HEADINGS ================= */

h3{
    color: #D56C86;
}

</style>

<script>

function showForm(value){

    document.getElementById("incomeForm").style.display = "none";
    document.getElementById("expenseForm").style.display = "none";

    if(value === "income"){
        document.getElementById("incomeForm").style.display = "block";
    }

    else if(value === "expense"){
        document.getElementById("expenseForm").style.display = "block";
    }
}

</script>

</head>
<body>

<!-- ================= NAVBAR ================= -->

<div class="navbar">

    <div class="logo">
        FinLedger
    </div>

    <div class="welcome">
        Welcome, <%= user.getName() %> 🎉
    </div>

</div>

<!-- ================= MAIN CONTENT ================= -->

<div class="container">

    <!-- ================= SUMMARY ================= -->

    <div class="left">

        <h2>Financial Summary</h2>

        <div class="summary-box">

            <p>💰 Total Income: ₹<%= totalIncome %></p>

            <p>💸 Total Expense: ₹<%= totalExpense %></p>

            <p>📊 Balance: ₹<%= balance %></p>

        </div>

    </div>

    <!-- ================= ADD TRANSACTION ================= -->

    <div class="right">

        <h2>Add Transaction</h2>

        <select onchange="showForm(this.value)">

            <option value="">Select Transaction Type</option>

            <option value="income">Add Income</option>

            <option value="expense">Add Expense</option>

        </select>

        <!-- ================= INCOME FORM ================= -->

        <div id="incomeForm" style="display:none;">

            <h3>Add Income</h3>

            <form action="addIncome" method="post">

                Amount
                <input type="number" name="amount" required>

                Date
                <input type="date" name="date" required>

                Category

                <select name="category">

                    <option>Salary</option>
                    <option>Bonus</option>
                    <option>Freelance</option>

                </select>

                <button type="submit">Add Income</button>

            </form>

        </div>

        <!-- ================= EXPENSE FORM ================= -->

        <div id="expenseForm" style="display:none;">

            <h3>Add Expense</h3>

            <form action="addExpense" method="post">

                Amount
                <input type="number" name="amount" required>

                Date
                <input type="date" name="date" required>

                Category

                <select name="category">

                    <option>Food</option>
                    <option>Travel</option>
                    <option>Shopping</option>
                    <option>Bills</option>

                </select>

                <button type="submit">Add Expense</button>

            </form>

        </div>

    </div>

</div>

<!-- ================= BOTTOM BUTTONS ================= -->

<div class="bottom-buttons">

    <a href="viewExpense">
        <button>View Expenses</button>
    </a>

    <a href="logout">
        <button>Logout</button>
    </a>

</div>

</body>
</html>