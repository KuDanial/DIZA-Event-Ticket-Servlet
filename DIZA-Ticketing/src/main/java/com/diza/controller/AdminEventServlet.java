/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.diza.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

import com.diza.dao.EventDAO;
import com.diza.model.Event;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "AdminEventServlet", urlPatterns = {"/AdminEventServlet", "/admin-events"})
public class AdminEventServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        EventDAO dao = new EventDAO();
        List<Event> allEvents = dao.getAllEvents();
        request.setAttribute("eventList", allEvents);
        
        request.getRequestDispatcher("manage-events.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            if ("addEvent".equals(action)) {
                addEvent(request, response);
            } else if ("updateEvent".equals(action)) {
                updateEvent(request, response);
            } else if ("updateStatus".equals(action)) {
                updateEventStatus(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manage-events.jsp?error=Operation+Failed");
        }
    }
    
    private void addEvent(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Event event = new Event();
        event.setOrganizerId(Integer.parseInt(request.getParameter("organizerId")));
        event.setTitle(request.getParameter("title"));
        event.setDescription(request.getParameter("description"));
        event.setEventDate(LocalDateTime.parse(request.getParameter("eventDate")));
        event.setVenueName(request.getParameter("venueName"));
        event.setVenueAddress(request.getParameter("venueAddress"));
        event.setCapacity(Integer.parseInt(request.getParameter("capacity")));
        event.setPrice(new BigDecimal(request.getParameter("price")));
        event.setImagePath(request.getParameter("imagePath"));
        event.setStatus("draft");
        
        EventDAO eventDAO = new EventDAO();
        if (eventDAO.createEvent(event)) {
            response.sendRedirect("manage-events.jsp?success=Event+created");
        } else {
            response.sendRedirect("manage-events-addNew.jsp?error=Event+creation+failed");
        }
    }
    
    private void updateEvent(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Event event = new Event();
        event.setId(Integer.parseInt(request.getParameter("id")));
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
        
        EventDAO eventDAO = new EventDAO();
        if (eventDAO.updateEvent(event)) {
            response.sendRedirect("manage-events.jsp?success=Event+updated");
        } else {
            response.sendRedirect("manage-events.jsp?error=Event+update+failed");
        }
    }
    
    private void updateEventStatus(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            int eventId = Integer.parseInt(request.getParameter("id"));
            String newStatus = request.getParameter("status");
            
            EventDAO dao = new EventDAO();
            Event event = dao.getEventById(eventId);
            
            if (event != null) {
                event.setStatus(newStatus);
                if (dao.updateEvent(event)) {
                    response.sendRedirect("manage-events.jsp?success=Event+status+updated");
                } else {
                    response.sendRedirect("manage-events.jsp?error=Status+update+failed");
                }
            } else {
                response.sendRedirect("manage-events.jsp?error=Event+not+found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manage-events.jsp?error=Status+update+failed");
        }
    }
}
