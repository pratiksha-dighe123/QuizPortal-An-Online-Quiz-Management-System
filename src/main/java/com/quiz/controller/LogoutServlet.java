package com.quiz.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Get the current session and invalidate it
        HttpSession session = request.getSession(false); // don't create new session
        if (session != null) {
            session.invalidate(); // removes all attributes
        }

        // Redirect to login page
        response.sendRedirect("login.jsp?msg=Logged+Out+Successfully");
    }
}
