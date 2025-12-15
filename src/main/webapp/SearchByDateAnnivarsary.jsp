<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Search by Date</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f4f8;
            margin: 0;
            padding: 0;
        }
        
        .back-button {
    padding: 10px 20px;
    font-size: 16px;
    color: white;
    background-color: #6c757d;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    margin-top: 10px;
    margin-left: 10px;
}

.back-button:hover {
    background-color: #5a6268;
}
        

        .home-btn {
            position: absolute;
            top: 20px;
            left: 20px;
            padding: 10px 18px;
            font-size: 14px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
        }

        .home-btn:hover {
            background-color: #0056b3;
        }

        .form-container {
            background-color: white;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            text-align: center;
            width: 350px;
            margin: 100px auto;
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
        }

        label {
            font-size: 16px;
            color: #333;
        }

        input[type="date"] {
            padding: 8px 12px;
            font-size: 16px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
            width: 100%;
        }

        input[type="submit"] {
            padding: 10px 20px;
            font-size: 16px;
            color: white;
            background-color: #007bff;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 15px;
        }

        input[type="submit"]:hover {
            background-color: #0056b3;
        }
    </style>

    <script>
        window.onload = function () {
            const today = new Date().toISOString().split('T')[0];
            document.getElementById("dateInput").value = today;
        };
    </script>
</head>
<body>
    <a href="index.jsp" class="home-btn">Home</a>

    <div class="form-container">
        <h2>Enter a Date to Search</h2>
        <form action="SearchByDateAnnivarsaryServlet" method="post">
            <label for="date">Date:</label><br>
            <input type="date" id="dateInput" name="date" required><br>
            <input type="submit" value="Search">
            <button type="button" class="back-button" onclick="window.location.href='mainBirthday.jsp'">Back to Home</button>
            
        </form>
    </div>
</body>
</html>
