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
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet", "/profile"})
public class ProfileServlet extends HttpServlet {

    // DISPLAY PROFILE
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // If Organizer, fetch extra details
        if ("organizer".equals(user.getRole())) {
            OrganizerDAO orgDAO = new OrganizerDAO();
            OrganizerProfile orgProfile = orgDAO.getProfileByUserId(user.getId());
            request.setAttribute("orgProfile", orgProfile);
        }

        // Decide which JSP to show based on role
        String destination = "index.jsp";
        if ("admin".equals(user.getRole())) destination = "admin-profile-view.jsp";
        else if ("organizer".equals(user.getRole())) destination = "organizer-profile-view.jsp";
        else if ("attendee".equals(user.getRole())) destination = "attendee-profile-view.jsp";

        request.getRequestDispatcher(destination).forward(request, response);
    }

    // UPDATE PROFILE
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("updateAttendeeProfile".equals(action)) {
                updateAttendeeProfile(request, response, user, session);
            } else if ("updateAdminProfile".equals(action)) {
                updateAdminProfile(request, response, user, session);
            } else if ("updateOrganizerProfile".equals(action)) {
                updateOrganizerProfile(request, response, user, session);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("attendee-profile-view.jsp?error=Update+failed");
        }
    }
    
    private void updateAttendeeProfile(HttpServletRequest request, HttpServletResponse response, User user, HttpSession session) throws IOException {
        user.setFirstName(request.getParameter("firstName"));
        user.setLastName(request.getParameter("lastName"));
        user.setPhoneNumber(request.getParameter("phoneNumber"));
        user.setAddress(request.getParameter("address"));
        user.setGender(request.getParameter("gender"));
        
        UserDAO userDAO = new UserDAO();
        if (userDAO.updateUser(user)) {
            session.setAttribute("user", user);
            response.sendRedirect("attendee-profile-view.jsp?success=Profile+updated");
        } else {
            response.sendRedirect("attendee-profile-edit.jsp?error=Update+failed");
        }
    }
    
    private void updateAdminProfile(HttpServletRequest request, HttpServletResponse response, User user, HttpSession session) throws IOException {
        user.setFirstName(request.getParameter("firstName"));
        user.setLastName(request.getParameter("lastName"));
        user.setPhoneNumber(request.getParameter("phoneNumber"));
        user.setAddress(request.getParameter("address"));
        user.setGender(request.getParameter("gender"));
        
        UserDAO userDAO = new UserDAO();
        if (userDAO.updateUser(user)) {
            session.setAttribute("user", user);
            response.sendRedirect("admin-profile-view.jsp?success=Profile+updated");
        } else {
            response.sendRedirect("admin-profile-edit.jsp?error=Update+failed");
        }
    }
    
    private void updateOrganizerProfile(HttpServletRequest request, HttpServletResponse response, User user, HttpSession session) throws IOException {
        user.setFirstName(request.getParameter("firstName"));
        user.setLastName(request.getParameter("lastName"));
        user.setPhoneNumber(request.getParameter("phoneNumber"));
        user.setAddress(request.getParameter("address"));
        user.setGender(request.getParameter("gender"));
        
        UserDAO userDAO = new UserDAO();
        boolean userUpdated = userDAO.updateUser(user);
        
        if (userUpdated) {
            OrganizerProfile profile = new OrganizerProfile();
            profile.setUserId(user.getId());
            profile.setCompanyName(request.getParameter("companyName"));
            profile.setBusinessPhone(request.getParameter("businessPhone"));
            profile.setBusinessEmail(request.getParameter("businessEmail"));
            profile.setWebsiteUrl(request.getParameter("websiteUrl"));
            profile.setAboutDescription(request.getParameter("aboutDescription"));
            
            OrganizerDAO orgDAO = new OrganizerDAO();
            if (orgDAO.updateOrganizerProfile(profile)) {
                session.setAttribute("user", user);
                response.sendRedirect("organizer-profile-view.jsp?success=Profile+updated");
            } else {
                response.sendRedirect("organizer-profile-edit.jsp?error=Profile+update+failed");
            }
        } else {
            response.sendRedirect("organizer-profile-edit.jsp?error=User+update+failed");
         }
    }
}