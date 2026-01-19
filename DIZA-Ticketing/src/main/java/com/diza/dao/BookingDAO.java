/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.diza.dao;

import com.diza.model.Booking;
import com.diza.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    public boolean createBooking(Booking booking) {
        boolean isSuccess = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO bookings (user_id, event_id, quantity, total_price, payment_method, status) VALUES (?, ?, ?, ?, ?, 'confirmed')";
            
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, booking.getUserId());
            ps.setInt(2, booking.getEventId());
            ps.setInt(3, booking.getQuantity());
            ps.setBigDecimal(4, booking.getTotalPrice());
            ps.setString(5, booking.getPaymentMethod());

            int rows = ps.executeUpdate();
            if (rows > 0) isSuccess = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    public List<Booking> getBookingsByUser(int userId) {
        List<Booking> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT b.*, e.title, e.image_path FROM bookings b " +
                         "JOIN events e ON b.event_id = e.id " +
                         "WHERE b.user_id = ? ORDER BY b.booking_date DESC";
                         
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Booking b = new Booking();
                b.setId(rs.getInt("id"));
                b.setUserId(userId);
                b.setEventId(rs.getInt("event_id"));
                b.setQuantity(rs.getInt("quantity"));
                b.setTotalPrice(rs.getBigDecimal("total_price"));
                b.setPaymentMethod(rs.getString("payment_method"));
                b.setStatus(rs.getString("status"));
                b.setBookingDate(rs.getTimestamp("booking_date").toLocalDateTime());
                
                b.setEventTitle(rs.getString("title"));
                b.setEventImage(rs.getString("image_path"));
                
                list.add(b);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}