package com.quiz.controller;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.quiz.dao.DBConnection;

@WebServlet("/ViewResultsServlet")
public class ViewResultsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        Integer studentId = (Integer) session.getAttribute("studentId");
        if(studentId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<String[]> results = new ArrayList<>();

        try(Connection con = DBConnection.getConnection()){
            PreparedStatement ps = con.prepareStatement(
                "SELECT topic, score, submitted_on FROM results WHERE student_id=? ORDER BY submitted_on DESC");
            ps.setInt(1, studentId);
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
                results.add(new String[]{
                    rs.getString("topic"),
                    rs.getString("score"),
                    rs.getString("submitted_on")
                });
            }
        } catch(Exception e){ e.printStackTrace(); }

        request.setAttribute("results", results);
        request.getRequestDispatcher("viewResults.jsp").forward(request,response);
    }
}
