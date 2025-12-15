<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Register Anniversary 💖</title>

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
    background-color: #ffebef;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    flex-direction: column;
    text-align: center;
    overflow: hidden;
}

/* Form Container */
.container {
    background: white;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 8px 16px rgba(255, 0, 0, 0.2);
    width: 90%;
    max-width: 600px;
    text-align: center;
    border: 5px solid #ff4d6d;
}

/* Heading */
.container h1 {
    font-size: 28px;
    margin-bottom: 20px;
    color: #ff1a40;
}

/* Input Fields */
.input-row {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    width: 100%;
}

.input-row input {
    flex: 1;
    padding: 12px;
    border: 2px solid #ff4d6d;
    border-radius: 8px;
    font-size: 16px;
    outline: none;
    background: #ffe6eb;
    color: #ff1a40;
    box-shadow: 2px 2px 8px rgba(255, 0, 0, 0.2);
}

/* Marriage Date - Centered with Space */
.input-center {
    width: 100%;
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 15px 0;
}

.input-center input {
    width: 80%;
    padding: 12px;
    border: 2px solid #ff4d6d;
    border-radius: 8px;
    font-size: 16px;
    outline: none;
    background: #ffe6eb;
    color: #ff1a40;
    box-shadow: 2px 2px 8px rgba(255, 0, 0, 0.2);
}

/* Submit Button */
.container input[type="submit"] {
    background: #ff1a40;
    color: white;
    font-size: 18px;
    font-weight: bold;
    cursor: pointer;
    border: none;
    border-radius: 50px;
    padding: 12px 20px;
    transition: 0.3s ease-in-out;
    width: 100%;
    margin-top: 15px;
}

.container input[type="submit"]:hover {
    background: #cc1433;
    transform: scale(1.05);
}

/* Hearts Rain Effect */
.heart {
    position: absolute;
    font-size: 25px;
    color: red;
    animation: fall 3s linear infinite;
    opacity: 0;
}

@keyframes fall {
    0% { transform: translateY(-10px); opacity: 1; }
    100% { transform: translateY(100vh); opacity: 0; }
}
</style>

<!-- JavaScript Validation & Heart Rain -->
<script>
function validateForm(event) {
    event.preventDefault(); // Prevent form submission
    let wifeName = document.getElementById("wifeName").value.trim();
    let husbandName = document.getElementById("husbandName").value.trim();
    let marriageDate = document.getElementById("marriageDate").value;
    let husbandNumber = document.getElementById("husbandNumber").value.trim();
    let wifeNumber = document.getElementById("wifeNumber").value.trim();

    let phoneRegex = /^\+?[1-9][0-9]{7,14}$/; // Phone number validation

    if (wifeName === "" || husbandName === "") {
        alert("Wife's and Husband's names cannot be empty!");
        return false;
    }

    if (marriageDate === "") {
        alert("Please select a marriage date!");
        return false;
    }

    if (husbandNumber === "" || wifeNumber === "") {
        alert("Both phone numbers are required!");
        return false;
    } else if (!phoneRegex.test(husbandNumber) || !phoneRegex.test(wifeNumber)) {
        alert("Enter valid phone numbers (8-15 digits)!");
        return false;
    }

    startHeartRain();
    setTimeout(() => {
        document.getElementById("anniversaryForm").submit();
    }, 3000); // Submit form after 3 seconds

    return false;
}

/* Heart Rain Effect */
function startHeartRain() {
    for (let i = 0; i < 30; i++) {
        let heart = document.createElement("div");
        heart.classList.add("heart");
        heart.innerHTML = "❤️";
        heart.style.left = Math.random() * 100 + "vw";
        heart.style.animationDuration = Math.random() * 2 + 2 + "s";
        document.body.appendChild(heart);

        setTimeout(() => {
            heart.remove();
        }, 3000);
    }
}
</script>

</head>
<body>

<div class="container">
    <h1>💖 Register Your Anniversary 💕</h1>
    
    <!-- Error Message Display -->
    <p class="error-message">${Errormag}</p>

    <!-- Registration Form -->
    <form id="anniversaryForm" action="registeranniversary" method="post" onsubmit="return validateForm(event)">
        <!-- Name Row -->
        <div class="input-row">
            <input type="text" id="husbandName" name="husbandName" placeholder="Husband's Name">
            <input type="text" id="wifeName" name="wifeName" placeholder="Wife's Name">
            
        </div>

        <!-- Marriage Date (Centered with Space) -->
        <div class="input-center">
            <label></label>
            <input type="date" id="marriageDate" name="marriageDate">
        </div>

        <!-- Phone Numbers Row -->
        <div class="input-row">
            <input type="text" id="husbandNumber" name="husbandNumber" placeholder="Husband's Phone">
            <input type="text" id="wifeNumber" name="wifeNumber" placeholder="Wife's Phone">
        </div>

        <input type="submit" value="Register Here">
    </form>
</div>

</body>
</html>
