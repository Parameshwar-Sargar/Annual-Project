<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Birthdate</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .container {
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            width: 320px;
            text-align: center;
        }

        h2 {
            color: #333;
            margin-bottom: 15px;
        }

        input {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
        }

        button {
            width: 100%;
            padding: 10px;
            background: #6a11cb;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #2575fc;
        }

        a {
            display: inline-block;
            margin-top: 10px;
            text-decoration: none;
            color: #6a11cb;
            font-weight: bold;
        }

        a:hover {
            color: #2575fc;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Update Birthdate Record</h2>
        <form action="updateBirthdayServlet" method="POST">
            <input type="text" name="name" value="<%= request.getParameter("name") %>" readonly>
            <input type="date" name="birthdate" value="<%= request.getParameter("birthdate") %>">
            <input type="text" name="phone" value="<%= request.getParameter("phone") %>">
            <button type="submit">Update</button>
        </form>
        <a href="mainBirthday.jsp">Cancel</a>
    </div>
</body>
</html>
