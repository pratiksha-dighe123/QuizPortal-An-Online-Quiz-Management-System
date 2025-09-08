<html>
<head><title>Delete Question</title></head>
<body style="background:url('images/bgimg.webp');background-size:cover;">
<div style="width:600px;margin:auto;background:white;padding:20px;border-radius:10px;">
<h2>Delete Question</h2>
<form action="${pageContext.request.contextPath}/DeleteQuestionServlet" method="post">
    Enter Question ID: <input type="number" name="id" required><br><br>
    <button type="submit" style="background:red;color:white;">Delete</button>
</form>

</div>
</body>
</html>
