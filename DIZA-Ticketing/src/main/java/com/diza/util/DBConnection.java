/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.diza.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // 1. Database Credentials
    // Change "root" and "password" to match YOUR MySQL Workbench credentials
    private static final String URL = "jdbc:mysql://localhost:3306/diza_ticketing_db";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "admin"; // Leave empty if you have no password

    // 2. The Connection Method
    public static Connection getConnection() {
        Connection connection = null;
        try {
            // Load the MySQL Driver (New standard for MySQL 8.0+)
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Establish the connection
            connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            
            // Optional: Print success to console (helps debugging)
            System.out.println("DB Connection Success!");
            
        } catch (ClassNotFoundException e) {
            System.out.println("MySQL Driver not found! Check pom.xml dependency.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Connection Failed! Check URL, User, or Password.");
            e.printStackTrace();
        }
        return connection;
    }
    
    // 3. Test Main Method (Run this file strictly to test connection)
    public static void main(String[] args) {
        getConnection();
    }
}
