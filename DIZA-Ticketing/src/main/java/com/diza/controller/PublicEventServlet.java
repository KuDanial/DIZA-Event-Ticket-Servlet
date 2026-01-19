/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.diza.controller;

import com.diza.dao.EventDAO;
import com.diza.model.Event;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "PublicEventServlet", urlPatterns = {"/events"})
public class PublicEventServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        EventDAO dao = new EventDAO();
        List<Event> eventList = dao.getAllPublishedEvents();
        
        request.setAttribute("eventList", eventList);
        
        // Forward to events.jsp to display the data
        request.getRequestDispatcher("events.jsp").forward(request, response);
    }
}