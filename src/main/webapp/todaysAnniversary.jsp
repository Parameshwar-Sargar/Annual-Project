<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>

<head>
    <title>Today's Anniversaries</title>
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
            width: 90%;
            margin: 20px auto;
            border-collapse: collapse;
            background: #fff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 12px;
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

    <h2>🎉 Today's Anniversaries 🎉</h2>

    <table>
        <tr>
            <th>Husband Name</th>
            <th>Wife Name</th>
            <th>Anniversary Date</th>
            <th>Husband Phone</th>
            <th>Wife Phone</th>
            <th>Send Message</th>
        </tr>

        <%-- Check if there are any anniversary records --%>
        <c:choose>
            <c:when test="${not empty todayAnniversaries}">
                <%-- Loop through each anniversary entry --%>
                <c:forEach var="user" items="${todayAnniversaries}">
                    <tr>
                        <td>${user.husbandName}</td>
                        <td>${user.wifeName}</td>
                        <td>${user.marriageDate}</td>
                        <td>${user.husbandNumber}</td>
                        <td>${user.wifeNumber}</td>
                        <td>
                            <%-- Send WhatsApp message to Husband --%>
                            <a href="https://wa.me/+91${user.husbandNumber}?text=Happy%20Anniversary%20${user.husbandName}%20and%20${user.wifeName}!%20🎊%20Wishing%20you%20both%20a%20lifetime%20of%20love%20and%20joy!" 
                               class="whatsapp-btn" target="_blank">
                                <i class="fab fa-whatsapp"></i> Husband
                            </a>

                            <%-- Send WhatsApp message to Wife --%>
                            <a href="https://wa.me/+91${user.wifeNumber}?text=Happy%20Anniversary%20${user.husbandName}%20and%20${user.wifeName}!%20🎊%20May%20your%20bond%20grow%20stronger%20with%20each%20year!" 
                               class="whatsapp-btn" target="_blank">
                                <i class="fab fa-whatsapp"></i> Wife
                            </a>
                        </td>
                    </tr>
                </c:forEach>
            </c:when>

            <%-- If no anniversaries today --%>
            <c:otherwise>
                <tr><td colspan="6">No anniversaries today.</td></tr>
            </c:otherwise>
        </c:choose>
    </table>

    <%-- Back button --%>
    <a href="index.jsp" class="back-btn">⬅ Back to Home</a>

</body>
</html>