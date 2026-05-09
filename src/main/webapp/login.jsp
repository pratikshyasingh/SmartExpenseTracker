<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - FinLedger</title>

<style>

/* ================= BODY ================= */

body{
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
    background-color: #F6F1E9;   /* cream background */

    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

/* ================= LOGIN CONTAINER ================= */

.container{
    width: 350px;
    background-color: white;

    padding: 40px;

    border-radius: 20px;

    box-shadow: 0 8px 20px rgba(0,0,0,0.1);

    text-align: center;
}

/* ================= HEADING ================= */

.container h1{
    color: #2B2D5A;   /* dark navy */
    margin-bottom: 30px;
}

/* ================= LABELS ================= */

label{
    display: block;
    text-align: left;

    margin-top: 15px;
    margin-bottom: 5px;

    color: #444;
    font-weight: bold;
}

/* ================= INPUTS ================= */

input{
    width: 100%;
    padding: 12px;

    border: 1px solid #ccc;
    border-radius: 10px;

    outline: none;

    font-size: 14px;

    box-sizing: border-box;
}

/* when clicking input */

input:focus{
    border-color: #D88CB2;
    box-shadow: 0 0 5px rgba(216,140,178,0.5);
}

/* ================= BUTTON ================= */

button{
    width: 100%;
    padding: 12px;

    margin-top: 25px;

    border: none;
    border-radius: 12px;

    background-color: #2B2D5A; /* dark navy */

    color: white;

    font-size: 16px;
    font-weight: bold;

    cursor: pointer;

    transition: 0.3s;
}

/* hover effect */

button:hover{
    background-color: #D56C86; /* pink */
    transform: translateY(-2px);
}

/* ================= REGISTER TEXT ================= */

p{
    margin-top: 20px;
    color: #555;
}

a{
    color: #D56C86;
    text-decoration: none;
    font-weight: bold;
}

a:hover{
    text-decoration: underline;
}

</style>

</head>
<body>

<div class="container">

    <h1>Login</h1>

    <form action="login" method="post">

        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email" required>

        <label>Password</label>
        <input type="password" name="password" placeholder="Enter your password" required>

        <button type="submit">Login</button>

        <p>
            Don't have an account?
            <a href="registration.jsp">Register</a>
        </p>

    </form>

</div>

</body>
</html>