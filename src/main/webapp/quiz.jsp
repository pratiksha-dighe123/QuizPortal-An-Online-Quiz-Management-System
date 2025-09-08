<%@ page session="true" %>
<%
    Integer studentId = (Integer) session.getAttribute("studentId");
    if(studentId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<title>Select Quiz Topic</title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                    url("images/bgimg.webp") no-repeat center center fixed;
        background-size: cover;
    }
    .container {
        max-width: 900px;
        margin: 60px auto;
        padding: 20px;
        text-align: center;
        color: white;
        animation: fadeIn 1s ease-in-out;
    }
    h2 {
        font-size: 32px;
        margin-bottom: 30px;
        text-shadow: 2px 2px 5px rgba(0,0,0,0.6);
    }
    .topics {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 25px;
    }
    .topic-card {
        background: rgba(255,255,255,0.9);
        border-radius: 15px;
        padding: 30px 20px;
        text-align: center;
        color: #333;
        font-weight: bold;
        font-size: 18px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.3);
        cursor: pointer;
        transition: 0.3s ease;
    }
    .topic-card:hover {
        transform: scale(1.05);
        background: linear-gradient(to right, #4285F4, #34A853);
        color: white;
        box-shadow: 0 8px 18px rgba(0,0,0,0.4);
    }
    a { text-decoration: none; }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-30px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
<div class="container">
    <h2>Choose a Quiz Topic</h2>
    <div class="topics">
        <a href="takeQuiz.jsp?topic=Java"><div class="topic-card">Java</div></a>
        <a href="takeQuiz.jsp?topic=HTML"><div class="topic-card">HTML</div></a>
        <a href="takeQuiz.jsp?topic=CSS"><div class="topic-card">CSS</div></a>
        <a href="takeQuiz.jsp?topic=JavaScript"><div class="topic-card">JavaScript</div></a>
    </div>
</div>
</body>
</html>
