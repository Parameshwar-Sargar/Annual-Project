<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Anniversary Records</title>
<style>
    body { font-family: Arial, sans-serif; background-color: #f4f4f4; text-align: center; }
    .container { margin: 50px auto; width: 60%; background: white; padding: 20px; border-radius: 8px; box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1); }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
    th { background-color: #007bff; color: white; }
    tr:nth-child(even) { background-color: #f2f2f2; }
    .btn { padding: 8px 12px; margin: 5px; border: none; cursor: pointer; border-radius: 5px; color: white; text-decoration: none; font-size: 14px; }
    .delete-btn { background-color: #dc3545; }
    .delete-btn:hover { background-color: #c82333; }
    .update-btn { background-color: #28a745; }
    .update-btn:hover { background-color: #218838; }
    .undo-btn { background-color: black; color: white; padding: 10px 15px; border-radius: 5px; border: none; cursor: pointer; font-size: 14px; position: fixed; top: 10px; left: 10px; display: none; }
</style>

<script>
    function softDelete(rowId, phoneNumber) {
        let row = document.getElementById(rowId);
        let undoButton = document.getElementById("undo-btn");

        row.style.opacity = "0";
        setTimeout(() => {
            row.style.display = "none";
            undoButton.style.display = "block";
        }, 500);

        fetch('SoftDeleteAnniversaryServlet', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'husbandPhone=' + encodeURIComponent(phoneNumber)
        });

        undoButton.setAttribute("data-phone", phoneNumber);
    }

    function undoDelete() {
        let undoButton = document.getElementById("undo-btn");
        let phoneNumber = undoButton.getAttribute("data-phone");

        fetch('UndoDeleteAnniversaryServlet', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'husbandPhone=' + encodeURIComponent(phoneNumber)
        });

        location.reload();
    }
</script>
</head>
<body>
    <button id="undo-btn" class="undo-btn" onclick="undoDelete()">Undo</button>
    <div class="container">
        <h2>Your Anniversary Records</h2>
        <c:choose>
            <c:when test="${empty anniversaryList}">
                <p>No records found.</p>
            </c:when>
            <c:otherwise>
                <table>
                    <tr>
                        <th>Husband Name</th>
                        <th>Wife Name</th>
                        <th>Marriage Date</th>
                        <th>Husband Phone</th>
                        <th>Wife Phone</th>
                        <th>Actions</th>
                    </tr>

                    <c:forEach items="${anniversaryList}" var="user" varStatus="status">
                        <tr id="row-${status.index}" data-phone="${user.husbandPhone}">
                            <td>${user.husbandName}</td>
                            <td>${user.wifeName}</td>
                            <td>${user.marriageDate}</td>
                            <td>${user.husbandPhone}</td>
                            <td>${user.wifePhone}</td>
                            <td>
                                <button class="btn delete-btn" onclick="softDelete('row-${status.index}', '${user.husbandPhone}')">Delete</button>
                                <a href="UpdateAnniversary.jsp?husbandPhone=${user.husbandPhone}
    &husbandName=${user.husbandName}
    &wifeName=${user.wifeName}
    &marriageDate=${user.marriageDate}
    &wifePhone=${user.wifePhone}"
    class="btn update-btn"
    onclick="return encodeParams(this)">Update</a>
 </td>
                        </tr>
                    </c:forEach>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
