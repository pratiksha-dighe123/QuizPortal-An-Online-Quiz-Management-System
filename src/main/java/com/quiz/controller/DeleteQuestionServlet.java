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

@WebServlet("/DeleteQuestionServlet")
public class DeleteQuestionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        deleteQuestion(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Allow GET also (optional, useful for testing in browser)
        deleteQuestion(request, response);
    }

    private void deleteQuestion(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try (Connection con = DBConnection.getConnection()) {
            int id = Integer.parseInt(request.getParameter("id"));
            PreparedStatement ps = con.prepareStatement("DELETE FROM questions WHERE id=?");
            ps.setInt(1, id);
            ps.executeUpdate();

            response.sendRedirect("viewQuestions.jsp?msg=Question+Deleted+Successfully");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("viewQuestions.jsp?msg=Error+Deleting+Question");
        }
    }
}
