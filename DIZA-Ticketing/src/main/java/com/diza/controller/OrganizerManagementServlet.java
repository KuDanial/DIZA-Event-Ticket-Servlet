package com.diza.controller;

import com.diza.dao.UserDAO;
import com.diza.dao.OrganizerDAO;
import com.diza.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "OrganizerManagementServlet", urlPatterns = {"/OrganizerManagementServlet"})
public class OrganizerManagementServlet extends HttpServlet {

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
            deleteOrganizer(request, response);
        } else {
            response.sendRedirect("manage-organizers.jsp?error=invalid_action");
        }
    }

    private void deleteOrganizer(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            String organizerIdParam = request.getParameter("organizerId");
            int organizerId = Integer.parseInt(organizerIdParam);

            UserDAO userDAO = new UserDAO();
            OrganizerDAO organizerDAO = new OrganizerDAO();

            // Delete organizer profile first
            organizerDAO.deleteOrganizerProfile(organizerId);

            // Delete user account
            boolean deleted = userDAO.deleteUser(organizerId);

            if (deleted) {
                response.sendRedirect("manage-organizers.jsp?success=Organizer+deleted+successfully");
            } else {
                response.sendRedirect("manage-organizers.jsp?error=Failed+to+delete+organizer");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("manage-organizers.jsp?error=Invalid+organizer+ID");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manage-organizers.jsp?error=An+error+occurred");
        }
    }
}
