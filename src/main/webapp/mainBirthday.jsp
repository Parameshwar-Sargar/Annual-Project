<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Birthday Manager | Main</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
            text-align: center;
        }
        .navbar {
            background-color: #007bff;
            padding: 15px;
            text-align: center;
        }
        .navbar a {
            color: white;
            text-decoration: none;
            margin: 0 15px;
            font-size: 18px;
        }
        .navbar a:hover {
            text-decoration: underline;
        }
        .container {
            margin-top: 50px;
            width: 60%;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
            display: inline-block;
        }
        h1 {
            color: #333;
        }
        .btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 15px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 16px;
        }
        .btn:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>

    <div class="navbar">
        <a href="index.jsp">Home</a>
        <a href="registerbirthday.jsp">Register Birthday</a>
        <a href="SelectAllServlet">See All Birthdates</a>
        <a href="searchByDate.jsp">Search by Date</a> <!-- New navbar link (optional) -->
    </div>

    <div class="container">
        <h1>Welcome to the Birthday Manager</h1>
        <p>Manage and view all registered birthdays.</p>

        <a href="registerbirthday.jsp" class="btn">Register New Birthday</a><br><br>
        <a href="SelectAllServlet" class="btn">See All Birthdates</a><br><br>

        <!-- ✅ New Button to go to searchByDate.jsp -->
        <a href="SearchByDate.jsp" class="btn">Search Birthdays by Date</a>
    </div>

</body>
</html>
