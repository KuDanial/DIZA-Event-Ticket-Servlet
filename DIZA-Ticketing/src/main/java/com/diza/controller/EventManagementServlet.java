package com.diza.controller;

import java.io.IOException;

import com.diza.dao.EventDAO;
import com.diza.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "EventManagementServlet", urlPatterns = {"/EventManagementServlet"})
public class EventManagementServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            deleteEvent(request, response);
        } else {
            response.sendRedirect("manage-events.jsp?error=invalid_action");
        }
    }

    private void deleteEvent(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            String eventIdParam = request.getParameter("eventId");
            int eventId = Integer.parseInt(eventIdParam);

            EventDAO eventDAO = new EventDAO();
            boolean deleted = eventDAO.deleteEvent(eventId);

            if (deleted) {
                response.sendRedirect("manage-events.jsp?success=Event+deleted+successfully");
            } else {
                response.sendRedirect("manage-events.jsp?error=Failed+to+delete+event");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("manage-events.jsp?error=Invalid+event+ID");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manage-events.jsp?error=An+error+occurred");
        }
    }
}
