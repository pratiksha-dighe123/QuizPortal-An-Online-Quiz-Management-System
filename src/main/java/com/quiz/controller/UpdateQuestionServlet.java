package com.quiz.controller;

import java.io.IOException;
import java.sql.*;
import com.quiz.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateQuestionServlet")
public class UpdateQuestionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String topic = request.getParameter("topic");
        String question = request.getParameter("question");
        String option1 = request.getParameter("option1");
        String option2 = request.getParameter("option2");
        String option3 = request.getParameter("option3");
        String option4 = request.getParameter("option4");
        int correct = Integer.parseInt(request.getParameter("correct"));

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE questions SET topic=?, question=?, option1=?, option2=?, option3=?, option4=?, correct_option=? WHERE question_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, topic);
            ps.setString(2, question);
            ps.setString(3, option1);
            ps.setString(4, option2);
            ps.setString(5, option3);
            ps.setString(6, option4);
            ps.setInt(7, correct);
            ps.setInt(8, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        response.sendRedirect("adminDashboard.jsp");
    }
}
