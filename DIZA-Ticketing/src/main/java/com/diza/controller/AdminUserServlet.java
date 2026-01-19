/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.diza.controller;

import java.io.IOException;
import java.util.List;

import com.diza.dao.OrganizerDAO;
import com.diza.dao.UserDAO;
import com.diza.model.OrganizerProfile;
import com.diza.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "AdminUserServlet", urlPatterns = {"/AdminUserServlet", "/admin-users"})
public class AdminUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String role = request.getParameter("role"); // "attendee" or "organizer" or "admin"
        UserDAO dao = new UserDAO();
        List<User> users = dao.getUsersByRole(role);
        request.setAttribute("userList", users);

        if ("attendee".equals(role)) {
            request.getRequestDispatcher("manage-attendees.jsp").forward(request, response);
        } else if ("organizer".equals(role)) {
            request.getRequestDispatcher("manage-organizers.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("manage-admins.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        UserDAO userDAO = new UserDAO();
        
        try {
            if ("addAdmin".equals(action)) {
                addUser(request, response, "admin");
            } else if ("addOrganizer".equals(action)) {
                addOrganizer(request, response);
            } else if ("addAttendee".equals(action)) {
                addUser(request, response, "attendee");
            } else if ("updateAdmin".equals(action)) {
                updateUser(request, response, "admin");
            } else if ("updateOrganizer".equals(action)) {
                updateOrganizer(request, response);
            } else if ("updateAttendee".equals(action)) {
                updateUser(request, response, "attendee");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin-dashboard.jsp?error=Operation+Failed");
        }
    }
    
    private void addUser(HttpServletRequest request, HttpServletResponse response, String role) throws IOException {
        User user = new User();
        user.setUsername(request.getParameter("username"));
        user.setPasswordHash(request.getParameter("password"));
        user.setFirstName(request.getParameter("firstName"));
        user.setLastName(request.getParameter("lastName"));
        user.setEmail(request.getParameter("email"));
        user.setPhoneNumber(request.getParameter("phone"));
        user.setGender(request.getParameter("gender"));
        user.setRole(role);
        user.setAddress(request.getParameter("address"));
        
        UserDAO userDAO = new UserDAO();
        if (userDAO.registerUser(user)) {
            redirectToList(response, role, "success");
        } else {
            redirectToList(response, role, "error=User+creation+failed");
        }
    }
    
    private void addOrganizer(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User user = new User();
        user.setUsername(request.getParameter("username"));
        user.setPasswordHash(request.getParameter("password"));
        user.setFirstName(request.getParameter("firstName"));
        user.setLastName(request.getParameter("lastName"));
        user.setEmail(request.getParameter("email"));
        user.setPhoneNumber(request.getParameter("businessPhone"));
        user.setRole("organizer");
        
        UserDAO userDAO = new UserDAO();
        if (userDAO.registerUser(user)) {
            int newUserId = userDAO.getUserIdByUsername(user.getUsername());
            
            OrganizerProfile profile = new OrganizerProfile();
            profile.setUserId(newUserId);
            profile.setCompanyName(request.getParameter("companyName"));
            profile.setBusinessPhone(request.getParameter("businessPhone"));
            profile.setBusinessEmail(request.getParameter("businessEmail"));
            profile.setWebsiteUrl(request.getParameter("websiteUrl"));
            profile.setAboutDescription(request.getParameter("aboutDescription"));
            
            OrganizerDAO orgDAO = new OrganizerDAO();
            if (orgDAO.createOrganizerProfile(profile)) {
                redirectToList(response, "organizer", "success");
            } else {
                redirectToList(response, "organizer", "error=Organizer+profile+creation+failed");
            }
        } else {
            redirectToList(response, "organizer", "error=Organizer+creation+failed");
        }
    }
    
    private void updateUser(HttpServletRequest request, HttpServletResponse response, String role) throws IOException {
        User user = new User();
        user.setId(Integer.parseInt(request.getParameter("id")));
        user.setFirstName(request.getParameter("firstName"));
        user.setLastName(request.getParameter("lastName"));
        user.setPhoneNumber(request.getParameter("phone"));
        user.setAddress(request.getParameter("address"));
        
        UserDAO userDAO = new UserDAO();
        if (userDAO.updateUser(user)) {
            redirectToList(response, role, "success");
        } else {
            redirectToList(response, role, "error=User+update+failed");
        }
    }
    
    private void updateOrganizer(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User user = new User();
        user.setId(Integer.parseInt(request.getParameter("id")));
        user.setFirstName(request.getParameter("firstName"));
        user.setLastName(request.getParameter("lastName"));
        user.setPhoneNumber(request.getParameter("businessPhone"));
        
        UserDAO userDAO = new UserDAO();
        if (userDAO.updateUser(user)) {
            OrganizerProfile profile = new OrganizerProfile();
            profile.setUserId(user.getId());
            profile.setCompanyName(request.getParameter("companyName"));
            profile.setBusinessPhone(request.getParameter("businessPhone"));
            profile.setBusinessEmail(request.getParameter("businessEmail"));
            profile.setWebsiteUrl(request.getParameter("websiteUrl"));
            profile.setAboutDescription(request.getParameter("aboutDescription"));
            
            OrganizerDAO orgDAO = new OrganizerDAO();
            if (orgDAO.updateOrganizerProfile(profile)) {
                redirectToList(response, "organizer", "success");
            } else {
                redirectToList(response, "organizer", "error=Organizer+profile+update+failed");
            }
        } else {
            redirectToList(response, "organizer", "error=Organizer+update+failed");
        }
    }
    
    private void redirectToList(HttpServletResponse response, String role, String message) throws IOException {
        String page;
        if ("admin".equals(role)) {
            page = "manage-admins.jsp";
        } else if ("organizer".equals(role)) {
            page = "manage-organizers.jsp";
        } else {
            page = "manage-attendees.jsp";
        }
        response.sendRedirect(page + "?" + message);
    }
}
