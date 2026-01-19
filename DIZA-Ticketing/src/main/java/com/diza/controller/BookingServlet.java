/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.diza.controller;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

import com.diza.dao.BookingDAO;
import com.diza.model.Booking;
import com.diza.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "BookingServlet", urlPatterns = {"/booking"})
public class BookingServlet extends HttpServlet {

    // VIEW TICKETS
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        BookingDAO dao = new BookingDAO();
        List<Booking> bookings = dao.getBookingsByUser(user.getId());
        
        request.setAttribute("bookingList", bookings);
        request.getRequestDispatcher("tickets.jsp").forward(request, response);
    }

    // PROCESS PAYMENT
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        Booking booking = new Booking();
        booking.setUserId(user.getId());
        booking.setEventId(Integer.parseInt(request.getParameter("eventId")));
        booking.setQuantity(Integer.parseInt(request.getParameter("quantity")));
        booking.setTotalPrice(new BigDecimal(request.getParameter("totalPrice")));
        booking.setPaymentMethod(request.getParameter("paymentMethod"));

        BookingDAO dao = new BookingDAO();
        boolean success = dao.createBooking(booking);

        if (success) {
            response.sendRedirect("tickets.jsp"); // Redirect directly to ticket history
        } else {
            response.sendRedirect("booking.jsp?error=failed");
        }
    }
}