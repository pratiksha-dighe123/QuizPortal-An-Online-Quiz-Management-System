<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*,com.quiz.dao.DBConnection" %>
<%
    Connection conn = DBConnection.getConnection();
    PreparedStatement ps = conn.prepareStatement("SELECT * FROM questions");
    ResultSet rs = ps.executeQuery();
%>
<html>
<head>
<title>View Questions</title>
<style>
body {
    background:url('images/bgimg.webp');
    background-size:cover;
    font-family:Arial, sans-serif;
}
.container {
    width: 90%;
    margin: 30px auto;
    background: white;
    padding: 20px;
    border-radius: 15px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.2);
}
h2 {
    text-align: center;
    color: #333;
}
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}
th {
    background: #007bff;
    color: white;
    padding: 12px;
    text-align: center;
}
td {
    padding: 10px;
    border: 1px solid #ccc;
    text-align: center;
}
.actions a {
    text-decoration: none;
    padding: 6px 12px;
    margin: 2px;
    border-radius: 5px;
    color: white;
    font-size: 14px;
}
.edit-btn { background: #28a745; }
.edit-btn:hover { background: #1e7e34; }
.delete-btn { background: #dc3545; }
.delete-btn:hover { background: #a71d2a; }
.back {
    display: inline-block;
    margin-top: 20px;
    padding: 10px 15px;
    background: #007bff;
    color: white;
    text-decoration: none;
    border-radius: 5px;
}
.back:hover {
    background: #0056b3;
}
</style>
</head>
<body>
<div class="container">
    <h2>📋 All Quiz Questions</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Topic</th>
            <th>Question</th>
            <th>Options</th>
            <th>Correct</th>
            <th>Actions</th>
        </tr>
        <%
            while(rs.next()){
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("topic") %></td>
            <td><%= rs.getString("question") %></td>
            <td style="text-align:left;">
                1) <%= rs.getString("option1") %><br>
                2) <%= rs.getString("option2") %><br>
                3) <%= rs.getString("option3") %><br>
                4) <%= rs.getString("option4") %>
            </td>
            <td><%= rs.getInt("correct_option") %></td>
            <td class="actions">
                <a href="editQuestion.jsp?id=<%= rs.getInt("id") %>" class="edit-btn">✏️ Edit</a>
                <a href="DeleteQuestionServlet?id=<%= rs.getInt("id") %>" class="delete-btn">🗑️ Delete</a>
            </td>
        </tr>
        <% } %>
    </table>
    <a href="adminDashboard.jsp" class="back">⬅️ Back to Dashboard</a>
</div>
</body>
</html>
<%
    conn.close();
%>
