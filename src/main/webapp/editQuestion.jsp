<%@ page import="java.sql.*, com.quiz.dao.DBConnection"%>
<%
int id = Integer.parseInt(request.getParameter("id"));
Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement("SELECT * FROM questions WHERE id=?");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
rs.next();
%>
<!DOCTYPE html>
<html>
<head>
<title>Edit Question</title>
<style>
body {
    background:url('images/bgimg.webp'); 
    background-size:cover;
    font-family: Arial;
}
.container {
    width:700px;
    margin:auto;
    background:white;
    padding:20px;
    border-radius:10px;
}
textarea {width:100%; height:80px;}
input[type=text], select, input[type=number] {
    width:100%; padding:8px; margin:5px 0;
}
button {
    padding:10px 20px; 
    background:#007bff; 
    color:white; 
    border:none; 
    border-radius:5px;
}
button:hover {background:#0056b3;}
</style>
</head>
<body>
<div class="container">
<h2>Edit Question</h2>
<form action="EditQuestionServlet" method="post">
    <input type="hidden" name="id" value="<%=rs.getInt("id")%>">

    <label>Topic:</label>
    <select name="topic" required>
        <option value="Java" <%=rs.getString("topic").equalsIgnoreCase("Java") ? "selected" : ""%>>Java</option>
        <option value="HTML" <%=rs.getString("topic").equalsIgnoreCase("HTML") ? "selected" : ""%>>HTML</option>
        <option value="CSS" <%=rs.getString("topic").equalsIgnoreCase("CSS") ? "selected" : ""%>>CSS</option>
        <option value="JavaScript" <%=rs.getString("topic").equalsIgnoreCase("JavaScript") ? "selected" : ""%>>JavaScript</option>
    </select>

    <label>Question:</label>
    <textarea name="question"><%=rs.getString("question")%></textarea>

    <label>Option 1:</label>
    <input type="text" name="option1" value="<%=rs.getString("option1")%>">

    <label>Option 2:</label>
    <input type="text" name="option2" value="<%=rs.getString("option2")%>">

    <label>Option 3:</label>
    <input type="text" name="option3" value="<%=rs.getString("option3")%>">

    <label>Option 4:</label>
    <input type="text" name="option4" value="<%=rs.getString("option4")%>">

    <label>Correct Option (1-4):</label>
    <input type="number" name="correct_option" min="1" max="4" value="<%=rs.getInt("correct_option")%>">

    <br><br>
    <button type="submit">Update Question</button>
</form>
</div>
</body>
</html>
<%
rs.close();
con.close();
%>
