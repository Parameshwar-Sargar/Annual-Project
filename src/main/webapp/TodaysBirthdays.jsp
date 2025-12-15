<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Today's Birthdays</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            text-align: center;
            padding: 20px;
        }

        h2 {
            color: #333;
        }

        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
            background: #fff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background: #007bff;
            color: white;
        }

        tr:nth-child(even) {
            background: #f9f9f9;
        }

        tr:hover {
            background: #f1f1f1;
        }

        .whatsapp-btn {
            display: inline-flex;
            align-items: center;
            background: #25D366;
            color: white;
            padding: 8px 12px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }

        .whatsapp-btn:hover {
            background: #1ebe57;
        }

        .whatsapp-btn i {
            margin-right: 8px;
        }

        .back-btn {
            display: block;
            margin-top: 20px;
            padding: 10px 15px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: 0.3s;
        }

        .back-btn:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

    <h2>Today's Birthdays 🎉</h2>

    <table>
        <tr>
            <th>Name</th>
            <th>Birthday</th>
            <th>Phone</th>
            <th>Message</th>
        </tr>

        <c:choose>
            <c:when test="${not empty todayBirthdays}">
                <c:forEach var="user" items="${todayBirthdays}">
                    <tr>
                        <td>${user.name}</td>
                        <td>${user.date}</td>
                        <td>${user.phone}</td>
                        <td>
                            <a href="https://wa.me/+91${user.phone}?text=Happy%20Birthday%20${user.name}!%20🎉🥳%20Wishing%20you%20a%20great%20year%20ahead!" 
                               class="whatsapp-btn" target="_blank">
                                <i class="fab fa-whatsapp"></i> Send
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <tr><td colspan="4">No birthdays today.</td></tr>
            </c:otherwise>
        </c:choose>
    </table>

    <a href="index.jsp" class="back-btn">⬅ Back to Home</a>

</body>
</html>
