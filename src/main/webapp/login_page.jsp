<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Login Page</title>

<!-- CSS Styling -->
<style>
/* Reset Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}


body {
   
    background-image: url("./images/peter-aroner-b9sON5Abgmk-unsplash.jpg");
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    background-attachment: fixed;
    /* color: #fff; */ /* Default text color */
}

/* Centering the Login Box */
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    background: linear-gradient(135deg, #007bff, #00c6ff);
}

/* Login Box Design */
.login-box {
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
    text-align: center;
    width: 350px;
}

/* Input Fields */
.login-box input {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
    border: 1px solid #ccc;
    border-radius: 5px;
}

/* Submit Button */
.login-box input[type="submit"] {
    background: #007bff;
    color: white;
    font-size: 16px;
    cursor: pointer;
    border: none;
    transition: 0.3s;
}

.login-box input[type="submit"]:hover {
    background: #0056b3;
}

/* Error Message */
.error-message {
    color: red;
    font-weight: bold;
    margin-bottom: 10px;
}

/* Link Styling */
.login-box a {
    color: #007bff;
    text-decoration: none;
}

.login-box a:hover {
    text-decoration: underline;
}
</style>

<!-- JavaScript Validation -->
<script>
function validateForm() {
    let username = document.getElementById("username").value.trim();
    let password = document.getElementById("password").value.trim();

    if (username === "" || password === "") {
        alert("Username and Password cannot be empty!");
        return false;
    }
    return true;
}
</script>

</head>
<body>

<div class="container">
    <div class="login-box">
        <h2>Login</h2>
        
        <!-- Error Message Display -->
        <p class="error-message">${Errormag}</p>

        <!-- Login Form -->
        <form action="login" method="post" onsubmit="return validateForm()">
            <input type="text" id="username" name="username" placeholder="Enter User Name">
            <input type="password" id="password" name="password" placeholder="Enter Password">
            
           	<form action="CalculationServlet" method="get">
    <input type="submit" value="Login">
</form>
            
       
        </form>

        <p>Don't have an account? <a href="singup_page.jsp">Sign up here</a></p>
    </div>
</div>

</body>
</html>
