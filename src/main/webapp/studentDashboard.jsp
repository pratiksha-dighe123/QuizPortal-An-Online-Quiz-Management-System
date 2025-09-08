<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<%@ page import="jakarta.servlet.http.HttpSession"%>

<%@ page session="true"%>
<%
Integer studentId = (Integer) session.getAttribute("studentId");
String studentName = (String) session.getAttribute("userName");
if (studentId == null) {
	response.sendRedirect("login.jsp");
	return;
}
%>
<!DOCTYPE html>
<html>
<head>
<title>Student Dashboard</title>
<style>
body {
	margin: 0;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background: linear-gradient(to right, rgba(66, 133, 244, 0.85),
		rgba(52, 168, 83, 0.85)), url("images/bgimg.webp") no-repeat center
		center fixed;
	background-size: cover;
}

.container {
	width: 850px;
	margin: 80px auto;
	background: rgba(255, 255, 255, 0.95);
	padding: 40px 30px;
	border-radius: 15px;
	box-shadow: 0 6px 16px rgba(0, 0, 0, 0.2);
	text-align: center;
	animation: fadeIn 1s ease-in-out;
}

h2 {
	color: #333;
	font-size: 28px;
	margin-bottom: 10px;
}

hr {
	margin: 20px auto;
	border: 0;
	height: 2px;
	background: #ddd;
	width: 60%;
}

.cards {
	display: flex;
	justify-content: space-around;
	align-items: stretch;
	gap: 25px;
	margin-top: 30px;
}

.card {
	background: white;
	flex: 1;
	padding: 25px 15px;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	transition: transform 0.3s ease, box-shadow 0.3s ease;
	text-align: center;
	min-width: 200px;
}

.card:hover {
	transform: translateY(-8px);
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}

.card h3 {
	margin-bottom: 15px;
	color: #007bff;
}

.card a {
	display: inline-block;
	padding: 10px 15px;
	background: #007bff;
	color: white;
	text-decoration: none;
	border-radius: 6px;
	transition: background 0.3s;
	font-size: 14px;
}

.card a:hover {
	background: #0056b3;
}

.logout a {
	background: #dc3545;
}

.logout a:hover {
	background: #a71d2a;
}

/* Animation */
@keyframes fadeIn {
	from { opacity:0; transform: translateY(-30px); }
	to { opacity:1; transform: translateY(0); }
}
</style>
</head>
<body>
	<div class="container">
		<h2>
			Welcome,
			<%=studentName%>
			🎓
		</h2>
		<hr>

		<div class="cards">
			<div class="card">
				<h3>📘 Take Quiz</h3>
				<a href="quiz.jsp">Start</a>
			</div>
			<div class="card">
				<h3>📊 View Results</h3>
				<a href="ViewResultsServlet">Check</a>
			</div>
			<div class="card logout">
				<h3>🚪 Logout</h3>
				<a href="LogoutServlet">Logout</a>
			</div>
		</div>
	</div>
</body>
</html>
