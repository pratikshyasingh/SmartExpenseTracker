<%@ page import="java.util.List" %>
<%@ page import="com.Entity.Expense" %>

<%
List<Object[]> categoryList = (List<Object[]>) request.getAttribute("categoryList");
List<Expense> expenseList = (List<Expense>) request.getAttribute("expenseList");

double totalIncome = (double) request.getAttribute("totalIncome");
double totalExpense = (double) request.getAttribute("totalExpense");
double balance = (double) request.getAttribute("balance");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Expense Dashboard</title>

<style>

/* ================= BODY ================= */

body{
    margin: 0;
    padding: 30px;

    font-family: Arial, sans-serif;

    background-color: #F6F1E9;

    color: #2B2D5A;
}

/* ================= MAIN TITLE ================= */

.main-title{
    text-align: center;

    font-size: 40px;

    margin-bottom: 30px;

    color: #2B2D5A;
}

/* ================= SUMMARY SECTION ================= */

.summary-container{
    display: flex;

    justify-content: center;

    gap: 25px;

    flex-wrap: wrap;

    margin-bottom: 40px;
}

.summary-card{
    width: 250px;

    background-color: white;

    border-radius: 20px;

    padding: 25px;

    text-align: center;

    box-shadow: 0 6px 15px rgba(0,0,0,0.08);

    transition: 0.3s;
}

.summary-card:hover{
    transform: translateY(-5px);
}

.summary-card h2{
    color: #D56C86;

    margin-bottom: 15px;
}

.amount{
    font-size: 28px;

    font-weight: bold;

    color: #2B2D5A;
}

/* ================= SECTION BOX ================= */

.section{
    background-color: white;

    border-radius: 20px;

    padding: 30px;

    margin-bottom: 40px;

    box-shadow: 0 6px 15px rgba(0,0,0,0.08);
}

.section h2{
    margin-top: 0;

    color: #2B2D5A;
}

/* ================= TABLE ================= */

table{
    width: 100%;

    border-collapse: collapse;

    margin-top: 20px;
}

table th{
    background-color: #2B2D5A;

    color: white;

    padding: 15px;

    text-align: center;
}

table td{
    padding: 14px;

    text-align: center;

    border-bottom: 1px solid #ddd;
}

/* zebra effect */

table tr:nth-child(even){
    background-color: #F8D7E8;
}

/* hover */

table tr:hover{
    background-color: #f1c7d8;
}

/* ================= BUTTON ================= */

.button-container{
    text-align: center;
}

button{
    background-color: #2B2D5A;

    color: white;

    border: none;

    padding: 14px 25px;

    border-radius: 12px;

    font-size: 16px;

    font-weight: bold;

    cursor: pointer;

    transition: 0.3s;
}

button:hover{
    background-color: #D56C86;

    transform: translateY(-2px);
}

a{
    text-decoration: none;
}

</style>

</head>
<body>

<!-- ================= TITLE ================= -->

<h1 class="main-title">Expense Dashboard</h1>

<!-- ================= SUMMARY ================= -->

<div class="summary-container">

    <div class="summary-card">

        <h2>Total Income</h2>

        <div class="amount">
            &#8377;<%= totalIncome %>
        </div>

    </div>

    <div class="summary-card">

        <h2>Total Expense</h2>

        <div class="amount">
            &#8377;<%= totalExpense %>
        </div>

    </div>

    <div class="summary-card">

        <h2>Balance</h2>

        <div class="amount">
            &#8377;<%= balance %>
        </div>

    </div>

</div>

<!-- ================= CATEGORY WISE ================= -->

<div class="section">

    <h2>Category-wise Expense</h2>

    <table>

        <tr>
            <th>Category</th>
            <th>Total Amount</th>
        </tr>

        <%
        for(Object[] row : categoryList){
        %>

        <tr>

            <td><%= row[0] %></td>

            <td>&#8377;<%= row[1] %></td>

        </tr>

        <%
        }
        %>

    </table>

</div>

<!-- ================= ALL EXPENSES ================= -->

<div class="section">

    <h2> All Expenses</h2>

    <table>

        <tr>
            <th>ID</th>
            <th>Date</th>
            <th>Category</th>
            <th>Amount</th>
        </tr>

        <%
        for(Expense e : expenseList){
        %>

        <tr>

            <td><%= e.getId() %></td>

            <td><%= e.getDate() %></td>

            <td><%= e.getCategory() %></td>

            <td>&#8377;<%= e.getAmount() %></td>

        </tr>

        <%
        }
        %>

    </table>

</div>

<!-- ================= BUTTON ================= -->

<div class="button-container">

    <a href="dashboard.jsp">
        <button>Back to Dashboard</button>
    </a>

</div>

</body>
</html>