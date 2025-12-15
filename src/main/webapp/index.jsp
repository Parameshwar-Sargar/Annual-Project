<jsp:include page="CalculationServlet" />

<c:import url="AnniversaryCalculationServlet" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Event Manager</title>
    <style>
       /* Reset Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        /* Page Background */
        body {
            background-image: url("./images/nathan-queloz-J93ik6K221M-unsplash.jpg");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
            color: #fff;
        }

        /* Navbar */
        .navbar {
            background: rgba(0, 123, 255, 0.8);
            padding: 15px;
            text-align: center;
            position: relative;
        }

        .navbar a {
            color: white;
            text-decoration: none;
            font-size: 18px;
            margin: 0 15px;
            font-weight: bold;
        }

        .navbar a:hover {
            text-decoration: underline;
        }

        /* Logout Button */
        .logout-button {
            position: absolute;
            top: 10px;
            right: 20px;
            background: #dc3545;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            transition: background 0.3s;
        }

        .logout-button:hover {
            background: #c82333;
        }

        /* Main Container */
        .container {
            text-align: center;
            margin-top: 50px;
        }

        h1 {
            font-size: 32px;
            color: #fff;
            margin-bottom: 10px;
        }

        p {
            font-size: 18px;
            color: #ddd;
        }

        /* Links */
        .links {
            margin-top: 30px;
        }

        .links a {
            display: inline-block;
            padding: 12px 25px;
            background: #28a745;
            color: white;
            font-size: 18px;
            text-decoration: none;
            border-radius: 5px;
            transition: 0.3s;
            margin: 10px;
        }

        .links a:hover {
            background: #218838;
        }

        /* Birthday and Anniversary Count Box */
        .box-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
        }

        .birthday-box {
            background: rgba(255, 255, 255, 0.9);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
            width: 350px;
            text-align: center;
            color: #222;
        }

        .birthday-box p {
            font-size: 20px;
            color: #222;
            margin-bottom: 10px;
        }

        .birthday-count {
            font-size: 35px;
            color: #007bff;
            font-weight: bold;
        }

        .birthday-box .button {
            display: inline-block;
            margin-top: 15px;
            padding: 12px 25px;
            font-size: 18px;
            color: white;
            background: #dc3545;
            border: none;
            cursor: pointer;
            border-radius: 5px;
            text-decoration: none;
            transition: 0.3s;
        }

        .birthday-box .button:hover {
            background: #c82333;
        }
    </style>
</head>
<body>
<!-- Navbar -->
<div class="navbar">
    <a href="index.jsp">Home</a>
    <a href="mainBirthday.jsp">Birthdays</a>
    <a href="anniversary_main.jsp">Anniversaries</a>

    <!-- Logout Button -->
    <form action="LogoutServlet" method="post" style="display: inline;">
        <button type="submit" class="logout-button">Logout</button>
    </form>
</div>

    <!-- Main Content -->
    <div class="container">
       <h1>Welcome to the Celebration Hub</h1>
<p>Effortlessly manage Birthdays and Anniversaries in one place.</p>


        <!-- Birthday and Anniversary Boxes -->
        <div class="box-container">
            <!-- Birthday Count Box -->
            <div class="birthday-box">
                <p>Today's Birthdays</p>
                <div id="birthdayCount" class="birthday-count">${birthdayCount}</div>
                <a href="TodaysBirthdayServlet" class="button">See All</a>
            </div>

            <!-- Anniversary Count Box -->
            <div class="birthday-box">
                <p>Today's Anniversaries</p>
                <div id="anniversaryCount" class="birthday-count">${anniversaryCount}</div>
                <a href="TodaysAnniversaryServlet" class="button">See All</a>
            </div>
        </div>

        <!-- Event Links -->
        <div class="links">
            <a href="mainBirthday.jsp">For The Birthday</a>
            <a href="anniversary_main.jsp">For The Anniversary</a>
        </div>
    </div>

    <script>
    function fetchTodaysBirthdayCount() {
        fetch('getTodaysBirthdays')
            .then(response => response.json())
            .then(data => {
                document.getElementById("birthdayCount").textContent = data.birthdayCount;
            })
            .catch(error => console.error("Error fetching birthday count:", error));
    }

    function fetchTodaysAnniversaryCount() {
        fetch('getTodaysAnniversaries')
            .then(response => response.json())
            .then(data => {
                document.getElementById("anniversaryCount").textContent = data.anniversaryCount;
            })
            .catch(error => console.error("Error fetching anniversary count:", error));
    }

    // Ensure both functions are called
    fetchTodaysBirthdayCount();
    fetchTodaysAnniversaryCount();

    </script>

</body>
</html>
