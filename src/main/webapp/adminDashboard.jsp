<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("role") == null || 
        !"admin".equalsIgnoreCase((String)sessionObj.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f7fb;
            display: flex;
            height: 100vh;
        }

        /* Sidebar */
        .sidebar {
            width: 220px;
            background: linear-gradient(180deg, #4285F4, #34A853);
            color: white;
            padding: 20px;
            box-shadow: 2px 0 8px rgba(0,0,0,0.15);
        }

        .sidebar h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 22px;
        }

        .sidebar a {
            display: block;
            padding: 12px;
            margin: 10px 0;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: background 0.3s, transform 0.2s;
        }

        .sidebar a:hover {
            background: rgba(255,255,255,0.2);
            transform: translateX(5px);
        }

        /* Main Content */
        .content {
            flex: 1;
            padding: 40px;
            text-align: center;
        }

        .content h2 {
            color: #333;
            font-size: 28px;
            margin-bottom: 20px;
        }

        .cards {
            display: flex;
            justify-content: center;
            gap: 25px;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .card {
            background: white;
            padding: 30px 20px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            width: 250px;
            transition: transform 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card h3 {
            margin-bottom: 15px;
            color: #007bff;
        }

        .card p {
            font-size: 14px;
            color: #555;
            margin-bottom: 20px;
        }

        .card a {
            display: inline-block;
            padding: 10px 15px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: background 0.3s;
        }

        .card a:hover {
            background: #0056b3;
        }

    </style>
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <h2>⚙️ Admin Panel</h2>
        <a href="addQuestion.jsp">➕ Add Question</a>
        <a href="viewQuestions.jsp">📋 Manage Questions</a>
        <a href="LogoutServlet">🚪 Logout</a>
    </div>

    <!-- Main Content -->
    <div class="content">
        <h2>Welcome, Admin 👨‍💼</h2>
        <p>Manage your quiz system efficiently with the tools below.</p>

        <div class="cards">
            <div class="card">
                <h3>➕ Add Question</h3>
                <p>Create new quiz questions for students.</p>
                <a href="addQuestion.jsp">Go</a>
            </div>
            <div class="card">
                <h3>📋 Manage Questions</h3>
                <p>View, edit, or delete existing quiz questions.</p>
                <a href="viewQuestions.jsp">Go</a>
            </div>
            <div class="card">
                <h3>🚪 Logout</h3>
                <p>End your current session securely.</p>
                <a href="LogoutServlet">Logout</a>
            </div>
        </div>
    </div>
</body>
</html>
