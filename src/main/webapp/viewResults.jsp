<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Previous Results</title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, rgba(66,133,244,0.85), rgba(234,67,53,0.85)),
                    url("images/bgimg.webp") no-repeat center center fixed;
        background-size: cover;
    }

    .container {
        width: 850px;
        margin: 60px auto;
        background: rgba(255,255,255,0.95);
        padding: 35px;
        border-radius: 15px;
        box-shadow: 0 6px 16px rgba(0,0,0,0.25);
        animation: fadeIn 1s ease-in-out;
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #333;
        font-size: 26px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    th {
        background: #4285F4;
        color: white;
        padding: 12px;
        font-size: 15px;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    td {
        padding: 12px;
        border-bottom: 1px solid #ddd;
        color: #444;
        font-size: 14px;
    }

    tr:nth-child(even) {
        background: #f9f9f9;
    }

    tr:hover {
        background: #f1f5ff;
    }

    .back-btn {
        display: inline-block;
        margin-top: 20px;
        padding: 12px 20px;
        background: linear-gradient(to right, #34A853, #0F9D58);
        color: white;
        font-size: 15px;
        text-decoration: none;
        border-radius: 30px;
        transition: 0.3s ease-in-out;
    }

    .back-btn:hover {
        background: linear-gradient(to right, #0F9D58, #056E3F);
        transform: scale(1.05);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-30px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
<div class="container">
    <h2>📊 Your Previous Results</h2>
    <table>
        <tr>
            <th>Topic</th>
            <th>Score</th>
            <th>Date</th>
        </tr>
        <%
            List<String[]> results = (List<String[]>) request.getAttribute("results");
            if(results != null && !results.isEmpty()){
                for(String[] row: results){
        %>
        <tr>
            <td><%= row[0] %></td>
            <td><%= row[1] %></td>
            <td><%= row[2] %></td>
        </tr>
        <% 
                } 
            } else { 
        %>
        <tr>
            <td colspan="3">No previous results found.</td>
        </tr>
        <% } %>
    </table>
    <center>
        <a href="studentDashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>
    </center>
</div>
</body>
</html>
