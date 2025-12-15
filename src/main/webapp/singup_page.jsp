<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Signup Page</title>

<!-- CSS Styling -->
<style>
/* Reset Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

/* Full-Screen Background Image */
body {
    background-image: url("images/background.jpg"); /* Updated Path */
    background-repeat: no-repeat;
    background-position: center center;
    background-attachment: fixed;
    background-size: cover;
}

/* Centering the Signup Box */
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

/* Signup Box Design */
.signup-box {
    background: rgba(255, 255, 255, 0.8); /* White transparent background */
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
    text-align: center;
    width: 350px;
}

/* Input Fields */
.signup-box input {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
    border: 1px solid #ccc;
    border-radius: 5px;
}

/* Submit Button */
.signup-box input[type="submit"] {
    background: #007bff;
    color: white;
    font-size: 16px;
    cursor: pointer;
    border: none;
    transition: 0.3s;
}

.signup-box input[type="submit"]:hover {
    background: #0056b3;
}

/* Error Message */
.error-message {
    color: red;
    font-weight: bold;
    margin-bottom: 10px;
}

/* Link Styling */
.signup-box a {
    color: #007bff;
    text-decoration: none;
}

.signup-box a:hover {
    text-decoration: underline;
}
</style>

<!-- JavaScript Validation -->
<script>
function validateForm() {
    let username = document.getElementById("username").value.trim();
    let phonenumber = document.getElementById("phonenumber").value.trim();
    let password = document.getElementById("password").value.trim();
    
    let phoneRegex = /^\+?[1-9][0-9]{7,14}$/; // WhatsApp number validation

    if (username === "") {
        alert("Username cannot be empty!");
        return false;
    }

    if (phonenumber === "") {
        alert("WhatsApp Number is required!");
        return false;
    } else if (!phoneRegex.test(phonenumber)) {
        alert("Enter a valid WhatsApp Number (8-15 digits)!");
        return false;
    }

    if (password === "") {
        alert("Password cannot be empty!");
        return false;
    } else if (password.length < 6) {
        alert("Password must be at least 6 characters long!");
        return false;
    }

    return true;
}
</script>

</head>
<body>

<div class="container">
    <div class="signup-box">
        <h2>Signup</h2>
        
        <!-- Error Message Display -->
        <p class="error-message">${Errormag}</p>

        <!-- Signup Form -->
        <form action="signup" method="post" onsubmit="return validateForm()">
            <input type="text" id="username" name="username" placeholder="Enter User Name">
            <input type="text" id="phonenumber" name="phonenumber" placeholder="Enter WhatsApp Number">
            <input type="password" id="password" name="password" placeholder="Enter Password">
            <input type="submit" value="Signup Here">
        </form>

        <p>Already have an account? <a href="login_page.jsp">Login here</a></p>
    </div>
</div>

</body>
</html>
