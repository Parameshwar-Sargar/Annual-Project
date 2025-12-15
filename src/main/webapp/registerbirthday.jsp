<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Register Birthdate</title>

<!-- CSS Styling -->
<style>
/* Reset Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Arial', sans-serif;
}

/* Full Page Background */
body {
    background-image: url("/Event_Management/src/main/webapp/images/nathan-queloz-J93ik6K221M-unsplash.jpg");
    background-repeat: no-repeat;
    background-position: center;
    background-attachment: fixed;
    background-size: cover;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    color: #fff;
}

/* Form Container */
.container {
    background: rgba(20, 20, 20, 0.9); /* Dark background */
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.3);
    width: 450px;
    text-align: center;
}

/* Heading */
.container h1 {
    font-size: 28px;
    margin-bottom: 20px;
    color: #ffcc00;
}

/* Input Fields */
.container input {
    width: 100%;
    padding: 15px;
    margin: 12px 0;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    outline: none;
}

/* Input Background */
.container input[type="text"],
.container input[type="date"] {
    background: #333;
    color: #fff;
    border: 1px solid #666;
}

/* Submit Button */
.container input[type="submit"] {
    background: #ffcc00;
    color: black;
    font-size: 18px;
    font-weight: bold;
    cursor: pointer;
    border: none;
    transition: 0.3s ease-in-out;
}

.container input[type="submit"]:hover {
    background: #ffaa00;
    transform: scale(1.05);
}

/* Labels */
.container label {
    font-weight: bold;
    display: block;
    margin-top: 10px;
    color: #ffcc00;
}

/* Error Message */
.error-message {
    color: red;
    font-weight: bold;
    margin-bottom: 10px;
}
</style>

<!-- JavaScript Validation -->
<script>
function validateForm() {
    let username = document.getElementById("username").value.trim();
    let birthdate = document.getElementById("birthdate").value;
    let number = document.getElementById("number").value.trim();
    
    let phoneRegex = /^\+?[1-9][0-9]{7,14}$/; // Phone number validation

    if (username === "") {
        alert("Username cannot be empty!");
        return false;
    }

    if (birthdate === "") {
        alert("Please select a birthdate!");
        return false;
    }

    if (number === "") {
        alert("Phone number is required!");
        return false;
    } else if (!phoneRegex.test(number)) {
        alert("Enter a valid phone number (8-15 digits)!");
        return false;
    }

    return true;
}
</script>

</head>
<body>

<div class="container">
    <h1>🎉 Register Your Birthdate 🎂</h1>
    
    <!-- Error Message Display -->
    <p class="error-message">${Errormag}</p>

    <!-- Registration Form -->
    <form action="ragisterbirthday" method="post" onsubmit="return validateForm()">
        <label>Enter Your Name</label>
        <input type="text" id="username" name="username" placeholder="Enter Name Here">

        <label>Enter Your Birthdate</label>
        <input type="date" id="birthdate" name="Birthdate">

        <label>Enter Your Phone Number</label>
        <input type="text" id="number" name="number" placeholder="Enter Phone Number">

        <input type="submit" value="Register Here">
    </form>
</div>

</body>
</html>
