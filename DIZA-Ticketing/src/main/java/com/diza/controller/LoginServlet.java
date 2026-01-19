/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.diza.controller;

import java.io.IOException;

import com.diza.dao.UserDAO;
import com.diza.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet", "/login"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forward to login.jsp for display
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Get Form Data
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // 2. Call DAO
        UserDAO dao = new UserDAO();
        User user = dao.authenticateUser(username, password);

        // 3. Logic
        if (user != null) {
            // SUCCESS: Create Session
            HttpSession session = request.getSession();
            session.setAttribute("user", user); // Save entire user object to session
            session.setAttribute("role", user.getRole());

            // Redirect based on Role
            switch (user.getRole()) {
                case "admin":
                    response.sendRedirect("admin-dashboard.jsp");
                    break;
                case "organizer":
                    response.sendRedirect("organizer-dashboard.jsp");
                    break;
                case "attendee":
                    response.sendRedirect("attendee-dashboard.jsp");
                    break;
                default:
                    response.sendRedirect("index.jsp");
            }
        } else {
            // FAILURE: Send back to login with error message
            response.sendRedirect("login.jsp?error=Invalid+Username+or+Password");
        }
    }
}
