package com.quiz.controller;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.quiz.dao.DBConnection;

@WebServlet("/SubmitQuizServlet")
public class SubmitQuizServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer studentId = (Integer) session.getAttribute("studentId");
        if(studentId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String topic = request.getParameter("topic");
        int score = 0, total = 0;

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("SELECT id, correct_option FROM questions WHERE topic=?");
            ps.setString(1, topic);
            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                total++;
                int qId = rs.getInt("id");
                int correct = rs.getInt("correct_option");
                String ans = request.getParameter("q"+qId);
                if(ans != null && Integer.parseInt(ans) == correct) score++;
            }

            PreparedStatement ps2 = conn.prepareStatement(
                "INSERT INTO results(student_id, topic, score) VALUES(?,?,?)");
            ps2.setInt(1, studentId);
            ps2.setString(2, topic);
            ps2.setInt(3, score);
            ps2.executeUpdate();

            request.setAttribute("score", score);
            request.setAttribute("total", total);
            request.getRequestDispatcher("result.jsp").forward(request,response);

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}
