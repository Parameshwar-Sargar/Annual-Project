<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Verify OTP</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f4f8;
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 400px;
            margin: 100px auto;
            padding: 30px 40px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            text-align: center;
        }

        h2 {
            color: #333333;
            margin-bottom: 20px;
        }

        input[type="text"] {
            width: 100%;
            padding: 12px 15px;
            margin: 10px 0 20px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 16px;
        }

        button {
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
        }

        button:hover {
            background-color: #218838;
        }

        .whatsapp-button {
            margin-top: 20px;
            background-color: #25D366;
        }

        .whatsapp-button:hover {
            background-color: #1ebe5d;
        }

        img {
            width: 80px;
            margin-bottom: 20px;
        }

        p {
            color: #444;
            font-size: 15px;
        }
    </style>
</head>
<body>

<div class="container">
    <!-- You can replace this image with your own logo -->
    <img src="https://cdn-icons-png.flaticon.com/512/3064/3064197.png" alt="OTP Icon">

    <h2>Enter OTP Sent to Your Phone</h2>

    <form action="VerifyOTPServlet" method="post">
        <input type="text" name="otp" placeholder="Enter OTP" required>
        <button type="submit">Verify</button>
    </form>

    <!-- Display WhatsApp OTP link after form submission -->
    <c:if test="${not empty phoneNumber and not empty otp}">
        <p>Click below to send OTP via WhatsApp:</p>
        <a href="https://wa.me/+91${phoneNumber}?text=Your OTP is: ${otp}" target="_blank">
            <button type="button" class="whatsapp-button">Send OTP to WhatsApp</button>
        </a>
    </c:if>
</div>

</body>
</html>
