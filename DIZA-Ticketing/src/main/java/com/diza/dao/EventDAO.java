/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.diza.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.diza.model.Event;
import com.diza.util.DBConnection;

public class EventDAO {

    public List<Event> getAllPublishedEvents() {
        List<Event> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM events WHERE status = 'published' ORDER BY event_date ASC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(mapRowToEvent(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Event> getAllEvents() {
        List<Event> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM events ORDER BY created_at DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(mapRowToEvent(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Event> getEventsByOrganizer(int organizerId) {
        List<Event> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM events WHERE organizer_id = ? ORDER BY created_at DESC";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, organizerId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(mapRowToEvent(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean createEvent(Event event) {
        boolean isSuccess = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO events (organizer_id, title, event_date, venue_name, venue_address, capacity, price, status, image_path) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            
            ps.setInt(1, event.getOrganizerId());
            ps.setString(2, event.getTitle());
            ps.setObject(3, event.getEventDate());
            ps.setString(4, event.getVenueName());
            ps.setString(5, event.getVenueAddress());
            ps.setInt(6, event.getCapacity());
            ps.setBigDecimal(7, event.getPrice());
            ps.setString(8, "draft");
            ps.setString(9, event.getImagePath());

            int rows = ps.executeUpdate();
            if (rows > 0) isSuccess = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    public boolean updateEvent(Event event) {
        boolean isSuccess = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE events SET title=?, description=?, event_date=?, venue_name=?, venue_address=?, capacity=?, price=?, image_path=?, status=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            
            ps.setString(1, event.getTitle());
            ps.setString(2, event.getDescription());
            ps.setObject(3, event.getEventDate());
            ps.setString(4, event.getVenueName());
            ps.setString(5, event.getVenueAddress());
            ps.setInt(6, event.getCapacity());
            ps.setBigDecimal(7, event.getPrice());
            ps.setString(8, event.getImagePath());
            ps.setString(9, event.getStatus());
            ps.setInt(10, event.getId());

            int rows = ps.executeUpdate();
            if (rows > 0) isSuccess = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    public Event getEventById(int eventId) {
        Event event = null;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM events WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, eventId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                event = mapRowToEvent(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return event;
    }

    public boolean updateEventStatus(int eventId, String status) {
        boolean isSuccess = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE events SET status = ? WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, eventId);

            int rows = ps.executeUpdate();
            if (rows > 0) isSuccess = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    private Event mapRowToEvent(ResultSet rs) throws SQLException {
        Event e = new Event();
        e.setId(rs.getInt("id"));
        e.setOrganizerId(rs.getInt("organizer_id"));
        e.setTitle(rs.getString("title"));
        e.setEventDate(rs.getTimestamp("event_date").toLocalDateTime());
        e.setVenueName(rs.getString("venue_name"));
        e.setVenueAddress(rs.getString("venue_address"));
        e.setCapacity(rs.getInt("capacity"));
        e.setPrice(rs.getBigDecimal("price"));
        e.setStatus(rs.getString("status"));
        e.setImagePath(rs.getString("image_path"));
        return e;
    }

    public boolean deleteEvent(int eventId) {
        boolean isSuccess = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "DELETE FROM events WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, eventId);

            int rows = ps.executeUpdate();
            if (rows > 0) isSuccess = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }
}
