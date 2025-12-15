<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Birthdate Records</title>
<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f4f4f4;
	text-align: center;
}

.container {
	margin: 50px auto;
	width: 60%;
	background: white;
	padding: 20px;
	border-radius: 8px;
	box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 20px;
}

th, td {
	border: 1px solid #ddd;
	padding: 10px;
	text-align: left;
}

th {
	background-color: #007bff;
	color: white;
}

tr:nth-child(even) {
	background-color: #f2f2f2;
}

.btn {
	padding: 8px 12px;
	margin: 5px;
	border: none;
	cursor: pointer;
	border-radius: 5px;
	color: white;
	text-decoration: none;
}

.update-btn {
	background-color: #ffc107;
}

.update-btn:hover {
	background-color: #e0a800;
}

.delete-btn {
	background-color: #dc3545;
}

.delete-btn:hover {
	background-color: #c82333;
}

.undo-btn {
	position: fixed;
	bottom: 20px;
	right: 20px;
	background-color: #28a745;
	color: white;
	padding: 10px 15px;
	border-radius: 5px;
	display: none;
}

.undo-btn:hover {
	background-color: #218838;
}
</style>
<script>
    let deletedUsers = []; // Stores deleted users

    function softDelete(username) {
        // Send request to backend to mark as soft deleted
        fetch('softDeleteBirthday', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'username=' + encodeURIComponent(username)  // Fix: Encoding in JavaScript
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                // Hide row from table
                let row = document.getElementById('row-' + username);
                if (row) {
                    row.style.transition = "opacity 0.5s";
                    row.style.opacity = "0";
                    setTimeout(() => { row.style.display = "none"; }, 500);
                }

                // Store deleted user
                deletedUsers.push(username);

                // Show Undo Button
                document.getElementById('undoBtn').style.display = 'inline-block';

                // If this is the second delete, remove first permanently
                if (deletedUsers.length > 1) {
                    let permanentlyDelete = deletedUsers.shift(); // Remove first entry
                    fetch('permanentDelete', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                        body: 'username=' + encodeURIComponent(permanentlyDelete)
                    });
                }

                // Auto-hide undo after 30 seconds
                setTimeout(() => {
                    if (deletedUsers.length === 0) {
                        document.getElementById('undoBtn').style.display = 'none';
                    }
                }, 30000);
            }
        });
    }

    function undoDelete() {
        if (deletedUsers.length === 0) return;

        let lastDeletedUser = deletedUsers.pop(); // Get last deleted user
        fetch('undoDelete', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'username=' + encodeURIComponent(lastDeletedUser)
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                let row = document.getElementById('row-' + lastDeletedUser);
                if (row) {
                    row.style.display = "table-row";
                    row.style.opacity = "1";
                }
                if (deletedUsers.length === 0) {
                    document.getElementById('undoBtn').style.display = 'none';
                }
            }
        });
    }

    // On page load, hide rows marked as deleted
    window.onload = function() {
        fetch('getDeletedUsers')
        .then(response => response.json())
        .then(data => {
            data.deletedUsers.forEach(username => {
                let row = document.getElementById('row-' + username);
                if (row) row.style.display = "none";
            });
        });
    }
</script>
</head>
<body>

	<div class="container">
		<h2>Your Birthdate Records</h2>

		<table>
			<tr>
				<th>Name</th>
				<th>Birthdate</th>
				<th>Phone</th>
				<th>Actions</th>
			</tr>

			<c:forEach items="${birthdateList}" var="user">
				<c:if test="${user.getIsActive() == 1}">
					<!-- Show only active records -->
					<tr id="row-${user.name}">
						<td>${user.name }</td>
						<td>${user.date }</td>
						<td>${user.phone }</td>
						<td>
							<a href="update.jsp?name=${user.name}&birthdate=${user.date}&phone=${user.phone}"
								onclick="this.href='update.jsp?name=' + encodeURIComponent('${user.name}') + '&birthdate=' + encodeURIComponent('${user.date}') + '&phone=' + encodeURIComponent('${user.phone}')"
								class="btn update-btn">Update</a>

							<button onclick="softDelete('${user.name}')" class="btn delete-btn">Delete</button>
						</td>
					</tr>
				</c:if>
			</c:forEach>
		</table>
	</div>

	<!-- Undo Button -->
	<button id="undoBtn" onclick="undoDelete()" class="btn undo-btn">Undo</button>

</body>
</html>
