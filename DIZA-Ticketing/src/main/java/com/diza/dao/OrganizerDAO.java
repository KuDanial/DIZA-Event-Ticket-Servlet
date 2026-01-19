/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.diza.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.diza.model.OrganizerProfile;
import com.diza.util.DBConnection;

public class OrganizerDAO {

    public boolean createOrganizerProfile(OrganizerProfile profile) {
        boolean isSuccess = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO organizer_details (user_id, company_name, business_phone, business_email, website_url, about_description) VALUES (?, ?, ?, ?, ?, ?)";
            
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, profile.getUserId());
            ps.setString(2, profile.getCompanyName());
            ps.setString(3, profile.getBusinessPhone());
            ps.setString(4, profile.getBusinessEmail());
            ps.setString(5, profile.getWebsiteUrl());
            ps.setString(6, profile.getAboutDescription());

            int rows = ps.executeUpdate();
            if (rows > 0) isSuccess = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    public OrganizerProfile getProfileByUserId(int userId) {
        OrganizerProfile profile = null;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM organizer_details WHERE user_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                profile = new OrganizerProfile();
                profile.setUserId(userId);
                profile.setCompanyName(rs.getString("company_name"));
                profile.setBusinessPhone(rs.getString("business_phone"));
                profile.setBusinessEmail(rs.getString("business_email"));
                profile.setWebsiteUrl(rs.getString("website_url"));
                profile.setAboutDescription(rs.getString("about_description"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return profile;
    }

    public boolean updateOrganizerProfile(OrganizerProfile profile) {
        boolean isSuccess = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "UPDATE organizer_details SET company_name=?, business_phone=?, business_email=?, website_url=?, about_description=? WHERE user_id=?";
            
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, profile.getCompanyName());
            ps.setString(2, profile.getBusinessPhone());
            ps.setString(3, profile.getBusinessEmail());
            ps.setString(4, profile.getWebsiteUrl());
            ps.setString(5, profile.getAboutDescription());
            ps.setInt(6, profile.getUserId());

            int rows = ps.executeUpdate();
            if (rows > 0) isSuccess = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    public boolean deleteOrganizerProfile(int userId) {
        boolean isSuccess = false;
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "DELETE FROM organizer_details WHERE user_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);

            int rows = ps.executeUpdate();
            if (rows > 0) isSuccess = true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSuccess;
    }
}