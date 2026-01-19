/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.diza.controller;

import java.io.IOException;

import com.diza.dao.OrganizerDAO;
import com.diza.dao.UserDAO;
import com.diza.model.OrganizerProfile;
import com.diza.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/RegisterServlet", "/register"})
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forward to register.jsp for display
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Get Common Data
        String role = request.getParameter("role"); // "attendee" or "organizer"
        
        User user = new User();
        user.setUsername(request.getParameter("username"));
        user.setPasswordHash(request.getParameter("password")); // Will be hashed in DAO
        user.setFirstName(request.getParameter("firstName"));
        user.setLastName(request.getParameter("lastName"));
        user.setEmail(request.getParameter("email"));
        user.setPhoneNumber(request.getParameter("phone"));
        user.setGender(request.getParameter("gender"));
        user.setRole(role);
        user.setAddress(request.getParameter("address")); // Get address from form

        // 2. Save User
        UserDAO userDAO = new UserDAO();
        boolean isUserCreated = userDAO.registerUser(user);

        if (isUserCreated) {
            // 3. If Organizer, Save Extra Details
            if ("organizer".equals(role)) {
                int newUserId = userDAO.getUserIdByUsername(user.getUsername());
                
                OrganizerProfile profile = new OrganizerProfile();
                profile.setUserId(newUserId);
                profile.setCompanyName(request.getParameter("companyName"));
                profile.setBusinessPhone(request.getParameter("phoneNumber")); // Default to same phone
                profile.setBusinessEmail(request.getParameter("email"));       // Default to same email
                
                OrganizerDAO orgDAO = new OrganizerDAO();
                orgDAO.createOrganizerProfile(profile);
            }
            
            // Redirect to Login with success message
            response.sendRedirect("login.jsp?status=success");
        } else {
            response.sendRedirect("register.jsp?error=Registration+Failed.+Username+or+Email+may+already+exist.");
        }
    }
}