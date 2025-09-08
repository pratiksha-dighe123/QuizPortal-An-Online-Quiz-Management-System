<%@ page import="java.sql.*,com.quiz.dao.DBConnection" %>
<%@ page session="true" %>
<%
    Integer studentId = (Integer) session.getAttribute("studentId");
    if(studentId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String topic = request.getParameter("topic");
    if(topic == null || topic.trim().isEmpty()){
        response.sendRedirect("quiz.jsp");
        return;
    }

    Connection conn = DBConnection.getConnection();
    PreparedStatement ps = conn.prepareStatement("SELECT * FROM questions WHERE topic=?");
    ps.setString(1, topic);
    ResultSet rs = ps.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
<title>Take Quiz - <%= topic %></title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, rgba(66,133,244,0.85), rgba(52,168,83,0.85)),
                    url("images/bgimg.webp") no-repeat center center fixed;
        background-size: cover;
    }
    .container {
        width: 800px;
        margin: 60px auto;
        background: rgba(255,255,255,0.95);
        padding: 40px 30px;
        border-radius: 15px;
        box-shadow: 0 6px 16px rgba(0,0,0,0.2);
        animation: fadeIn 1s ease-in-out;
    }
    h2 { text-align: center; color: #333; margin-bottom: 25px; font-size: 26px; }
    .question-card {
        background: #fff;
        border: 1px solid #ddd;
        border-radius: 10px;
        padding: 20px;
        margin-bottom: 20px;
        box-shadow: 0 3px 8px rgba(0,0,0,0.08);
    }
    .question-card b { display: block; margin-bottom: 12px; color: #444; font-size: 16px; }
    .option { margin: 8px 0; padding: 8px; border-radius: 6px; cursor: pointer; display: flex; align-items: center; }
    .option:hover { background: #f1f5ff; }
    input[type="radio"] { margin-right: 10px; accent-color: #4285F4; }
    button {
        display: block; width: 100%; padding: 14px; margin-top: 20px;
        background: linear-gradient(to right, #4285F4, #34A853);
        border: none; border-radius: 30px; font-size: 16px; font-weight: bold;
        color: white; cursor: pointer; transition: 0.3s ease-in-out;
    }
    button:hover {
        background: linear-gradient(to right, #3367D6, #0F9D58);
        transform: scale(1.03);
    }
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-30px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
<div class="container">
    <h2>Quiz on <%= topic %></h2>
    <form action="SubmitQuizServlet" method="post">
        <input type="hidden" name="topic" value="<%= topic %>">
        <%
            while(rs.next()){
        %>
        <div class="question-card">
            <b><%= rs.getString("question") %></b>
            <label class="option"><input type="radio" name="q<%= rs.getInt("id") %>" value="1" required> <%= rs.getString("option1") %></label>
            <label class="option"><input type="radio" name="q<%= rs.getInt("id") %>" value="2"> <%= rs.getString("option2") %></label>
            <label class="option"><input type="radio" name="q<%= rs.getInt("id") %>" value="3"> <%= rs.getString("option3") %></label>
            <label class="option"><input type="radio" name="q<%= rs.getInt("id") %>" value="4"> <%= rs.getString("option4") %></label>
        </div>
        <% } %>
        <button type="submit">Submit Quiz</button>
    </form>
</div>
</body>
</html>
<%
    conn.close();
%>
