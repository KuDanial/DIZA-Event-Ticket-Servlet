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

@WebServlet(name = "AttendeeManagementServlet", urlPatterns = {"/AttendeeManagementServlet"})
public class AttendeeManagementServlet extends HttpServlet {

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
            deleteAttendee(request, response);
        } else {
            response.sendRedirect("manage-attendees.jsp?error=invalid_action");
        }
    }

    private void deleteAttendee(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            String attendeeIdParam = request.getParameter("attendeeId");
            int attendeeId = Integer.parseInt(attendeeIdParam);

            UserDAO userDAO = new UserDAO();
            boolean deleted = userDAO.deleteUser(attendeeId);

            if (deleted) {
                response.sendRedirect("manage-attendees.jsp?success=Attendee+deleted+successfully");
            } else {
                response.sendRedirect("manage-attendees.jsp?error=Failed+to+delete+attendee");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("manage-attendees.jsp?error=Invalid+attendee+ID");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manage-attendees.jsp?error=An+error+occurred");
        }
    }
}
