<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Select Topic</title>
<style>
    body {font-family: Arial, sans-serif; background:#f0f4ff;}
    .container {width:400px;margin:100px auto;padding:20px;background:#fff;
                border-radius:10px;box-shadow:0 4px 10px rgba(0,0,0,0.2);text-align:center;}
    select,button {padding:10px;width:100%;margin:10px 0;border-radius:5px;border:1px solid #ccc;}
    button {background:#4285F4;color:white;border:none;cursor:pointer;}
    button:hover {background:#3367D6;}
</style>
</head>
<body>
<div class="container">
    <h2>Choose a Quiz Topic</h2>
    <form action="quiz.jsp" method="get">
        <select name="topic" required>
            <option value="">-- Select Topic --</option>
            <option value="Java">Java</option>
            <option value="HTML">HTML</option>
            <option value="CSS">CSS</option>
        </select>
        <button type="submit">Start Quiz</button>
    </form>
</div>
</body>
</html>
