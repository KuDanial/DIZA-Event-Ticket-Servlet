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

@WebServlet(name = "AdminManagementServlet", urlPatterns = {"/AdminManagementServlet"})
public class AdminManagementServlet extends HttpServlet {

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
            deleteAdmin(request, response);
        } else {
            response.sendRedirect("manage-admins.jsp?error=invalid_action");
        }
    }

    private void deleteAdmin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            String adminIdParam = request.getParameter("adminId");
            int adminId = Integer.parseInt(adminIdParam);

            UserDAO userDAO = new UserDAO();
            boolean deleted = userDAO.deleteUser(adminId);

            if (deleted) {
                response.sendRedirect("manage-admins.jsp?success=Admin+deleted+successfully");
            } else {
                response.sendRedirect("manage-admins.jsp?error=Failed+to+delete+admin");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("manage-admins.jsp?error=Invalid+admin+ID");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("manage-admins.jsp?error=An+error+occurred");
        }
    }
}
