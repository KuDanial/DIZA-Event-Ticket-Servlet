/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.diza.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDateTime;

import com.diza.dao.EventDAO;
import com.diza.model.Event;
import com.diza.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

// @MultipartConfig is REQUIRED for file uploads (images)
@WebServlet(name = "OrganizerEventServlet", urlPatterns = {"/OrganizerEventServlet", "/organizer-events"})
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
public class OrganizerEventServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Security Check: Is user logged in?
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"organizer".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 2. Handle "Create" or "Update" Action
        String action = request.getParameter("action");
        
        try {
            if ("addEvent".equals(action)) {
                addEvent(request, response, user);
            } else if ("updateEvent".equals(action)) {
                updateEvent(request, response, user);
            } else if ("updateStatus".equals(action)) {
                updateEventStatus(request, response, user);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("organizer-events.jsp?error=Operation+Failed");
        }
    }
    
    private void addEvent(HttpServletRequest request, HttpServletResponse response, User user) throws IOException {
        Event event = new Event();
        event.setOrganizerId(user.getId());
        event.setTitle(request.getParameter("title"));
        event.setDescription(request.getParameter("description"));
        event.setEventDate(LocalDateTime.parse(request.getParameter("startDate")));
        event.setVenueName(request.getParameter("venueName"));
        event.setVenueAddress(request.getParameter("address"));
        event.setCapacity(Integer.parseInt(request.getParameter("capacity")));
        event.setPrice(new BigDecimal(request.getParameter("price")));
        event.setImagePath(request.getParameter("imagePath"));
        event.setStatus("draft");
        
        EventDAO dao = new EventDAO();
        if (dao.createEvent(event)) {
            response.sendRedirect("organizer-events.jsp?success=Event+created");
        } else {
            response.sendRedirect("organizer-events-addNew.jsp?error=Event+creation+failed");
        }
    }
    
    private void updateEvent(HttpServletRequest request, HttpServletResponse response, User user) throws IOException {
        Event event = new Event();
        event.setId(Integer.parseInt(request.getParameter("id")));
        event.setOrganizerId(user.getId());
        event.setTitle(request.getParameter("title"));
        event.setDescription(request.getParameter("description"));
        event.setEventDate(LocalDateTime.parse(request.getParameter("startDate")));
        event.setVenueName(request.getParameter("venueName"));
        event.setVenueAddress(request.getParameter("address"));
        event.setCapacity(Integer.parseInt(request.getParameter("capacity")));
        event.setPrice(new BigDecimal(request.getParameter("price")));
        event.setImagePath(request.getParameter("imagePath"));
        String statusParam = request.getParameter("status");
        if (statusParam != null && !statusParam.isEmpty()) {
            event.setStatus(statusParam);
        }
        
        EventDAO dao = new EventDAO();
        if (dao.updateEvent(event)) {
            response.sendRedirect("organizer-events.jsp?success=Event+updated");
        } else {
            response.sendRedirect("organizer-events.jsp?error=Event+update+failed");
        }
    }
    
    private void updateEventStatus(HttpServletRequest request, HttpServletResponse response, User user) throws IOException {
        try {
            int eventId = Integer.parseInt(request.getParameter("id"));
            String newStatus = request.getParameter("status");
            
            EventDAO dao = new EventDAO();
            Event event = dao.getEventById(eventId);
            
            // Security check: make sure user owns this event
            if (event != null && event.getOrganizerId() == user.getId()) {
                event.setStatus(newStatus);
                if (dao.updateEvent(event)) {
                    response.sendRedirect("organizer-events.jsp?success=Event+status+updated");
                } else {
                    response.sendRedirect("organizer-events.jsp?error=Status+update+failed");
                }
            } else {
                response.sendRedirect("organizer-events.jsp?error=Unauthorized");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("organizer-events.jsp?error=Status+update+failed");
        }
    }
}
