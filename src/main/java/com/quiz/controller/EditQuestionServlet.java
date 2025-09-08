package com.quiz.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.quiz.dao.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/EditQuestionServlet")
public class EditQuestionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE questions SET topic=?, question=?, option1=?, option2=?, option3=?, option4=?, correct_option=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, request.getParameter("topic"));
            ps.setString(2, request.getParameter("question"));
            ps.setString(3, request.getParameter("option1"));
            ps.setString(4, request.getParameter("option2"));
            ps.setString(5, request.getParameter("option3"));
            ps.setString(6, request.getParameter("option4"));
            ps.setInt(7, Integer.parseInt(request.getParameter("correct_option")));
            ps.setInt(8, Integer.parseInt(request.getParameter("id")));

            ps.executeUpdate();
            response.sendRedirect("viewQuestions.jsp?msg=Question+Updated+Successfully");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewQuestions.jsp?msg=Error+Updating+Question");
        }
    }
}
