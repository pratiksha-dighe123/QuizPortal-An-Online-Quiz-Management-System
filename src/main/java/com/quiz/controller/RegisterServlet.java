package com.quiz.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;
import com.quiz.dao.DBConnection;

@WebServlet("/RegisterServlet")   // <-- this replaces web.xml mapping
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String pass = req.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement("INSERT INTO users(name,email,password,role) VALUES(?,?,?,?)");
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, pass);
            ps.setString(4, "student");
            int row = ps.executeUpdate();

            if(row > 0) {
                res.sendRedirect("login.jsp");
            } else {
                res.sendRedirect("error.jsp");
            }
        } catch(Exception e) {
            e.printStackTrace();
            res.sendRedirect("error.jsp");
        }
    }
}
