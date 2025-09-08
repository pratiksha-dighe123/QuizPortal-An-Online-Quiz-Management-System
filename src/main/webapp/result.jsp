<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
<title>Quiz Result</title>
<style>
body{background:url('images/bgimg.webp');background-size:cover;font-family:Arial;}
.container{width:500px;margin:auto;background:white;padding:20px;border-radius:10px;text-align:center;}
</style>
</head>
<body>
<div class="container">
<h2>Your Quiz Result</h2>
<p>Score: <%= request.getAttribute("score") %> / <%= request.getAttribute("total") %></p>
<a href="studentDashboard.jsp">Go Back to Dashboard</a>
</div>
</body>
</html>
