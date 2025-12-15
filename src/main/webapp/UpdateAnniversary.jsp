<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Anniversary</title>
<style>
/* General Page Styling */
body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
    text-align: center;
}

/* Container */
.container {
    margin: 50px auto;
    width: 40%;
    background: white;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
}

/* Form Styling */
form {
    display: flex;
    flex-direction: column;
    gap: 15px;
}

/* Input Fields */
input[type="text"], input[type="date"], input[type="tel"] {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 16px;
}

/* Buttons */
.btn {
    padding: 10px;
    border: none;
    cursor: pointer;
    border-radius: 5px;
    font-size: 16px;
    color: white;
    text-decoration: none;
    transition: background-color 0.3s ease, transform 0.2s ease;
}

/* Update Button */
.update-btn {
    background-color: #28a745;
}

.update-btn:hover {
    background-color: #218838;
    transform: scale(1.05);
}

/* Cancel Button */
.cancel-btn {
    background-color: #dc3545;
}

.cancel-btn:hover {
    background-color: #c82333;
    transform: scale(1.05);
}
</style>
</head>
<body>

    <div class="container">
        <h2>Update Anniversary Details</h2>

        <form action="UpdateAnniversaryServlet" method="post">
            <!-- Hidden Field for Identifying Record -->
            <input type="hidden" name="originalHusbandPhone" value="${param.husbandPhone}">

            <label>Wife Name:</label>
            <input type="text" name="wifeName" value="${param.wifeName}" readonly>

            <label>Husband Name:</label>
            <input type="text" name="husbandName" value="${param.husbandName}" readonly>

            <label>Marriage Date:</label>
            <input type="date" name="marriageDate" value="${param.anniversaryDate}" required>

            <label>Husband Phone:</label>
            <input type="tel" name="husbandPhone" value="${param.husbandPhone}" required>

            <label>Wife Phone:</label>
            <input type="tel" name="wifePhone" value="${param.wifePhone}" required>

            <!-- Update and Cancel Buttons -->
            <button type="submit" class="btn update-btn">Update</button>
            <a href="AllAnniversary.jsp" class="btn cancel-btn">Cancel</a>
        </form>
    </div>

</body>
</html>
