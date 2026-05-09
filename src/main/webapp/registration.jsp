<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - FinLedger</title>

<style>

/* ================= BODY ================= */

body{
    margin: 0;
    padding: 0;

    font-family: Arial, sans-serif;

    background-color: #F6F1E9;

    display: flex;
    justify-content: center;
    align-items: center;

    height: 100vh;
}

/* ================= CONTAINER ================= */

.container{
    width: 400px;

    background-color: white;

    padding: 40px;

    border-radius: 25px;

    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
}

/* ================= HEADING ================= */

.container h1{
    text-align: center;

    color: #2B2D5A;

    margin-bottom: 30px;

    font-size: 35px;
}

/* ================= LABEL ================= */

label{
    display: block;

    margin-top: 15px;
    margin-bottom: 8px;

    color: #2B2D5A;

    font-weight: bold;
}

/* ================= INPUT ================= */

input{
    width: 100%;

    padding: 12px;

    border: 1px solid #ccc;

    border-radius: 12px;

    font-size: 15px;

    box-sizing: border-box;

    transition: 0.3s;
}

/* focus effect */

input:focus{
    outline: none;

    border-color: #D56C86;

    box-shadow: 0 0 5px rgba(213,108,134,0.5);
}

/* ================= BUTTON ================= */

button{
    width: 100%;

    padding: 14px;

    margin-top: 25px;

    background-color: #2B2D5A;

    color: white;

    border: none;

    border-radius: 12px;

    font-size: 16px;

    font-weight: bold;

    cursor: pointer;

    transition: 0.3s;
}

/* hover */

button:hover{
    background-color: #D56C86;

    transform: translateY(-2px);
}

/* ================= LOGIN TEXT ================= */

p{
    text-align: center;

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

    <h1>Create Account</h1>

    <form action="registration" method="post">

        <label>Full Name</label>
        <input type="text" name="name" placeholder="Enter your full name" required>

        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email" required>

        <label>Password</label>
        <input type="password" name="password" placeholder="Enter your password" required>

        <label>Confirm Password</label>
        <input type="password" name="cpassword" placeholder="Confirm your password" required>

        <button type="submit">Register</button>

        <p>
            Already have an account?
            <a href="login.jsp">Login</a>
        </p>

    </form>

</div>

</body>
</html>