<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<html>
<head>
    <title>Search Results</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f4f8;
            margin: 0;
            padding: 20px;
        }

        h2 {
            text-align: center;
            color: #333;
        }

        .table-container {
            max-width: 800px;
            margin: 20px auto;
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            text-align: center;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        th, td {
            text-align: left;
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        p {
            text-align: center;
            font-size: 18px;
            color: #555;
        }

        .back-btn {
            display: inline-block;
            padding: 10px 18px;
            font-size: 16px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
        }

        .back-btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<h2>Search Results</h2>

<div class="table-container">
<%
    Object obj = request.getAttribute("results");
    if (obj != null && obj instanceof List) {
        List<?> results = (List<?>) obj;
        if (!results.isEmpty()) {
%>
        <table>
            <tr>
                <th>husband_name</th>
                <th>wife_name</th>
                <th>marriage_date</th>
            </tr>
<%
            for (Object rowObj : results) {
                Map<String, String> row = (Map<String, String>) rowObj;
%>
                <tr>
                    <td><%= row.get("husband_name") %></td>
                    <td><%= row.get("wife_name") %></td>
                    <td><%= row.get("marriage_date") %></td>
                </tr>
<%
            }
%>
        </table>
<%
        } else {
%>
    <p>No records found for the selected date.</p>
<%
        }
    } else {
%>
    <p>No data available.</p>
<%
    }
%>

    <!-- Back Button -->
    <a href="SearchByDateAnnivarsary.jsp" class="back-btn">Go Back</a>
</div>

</body>
</html>
