package com.hotel.servlet;

import com.hotel.util.DBConnect;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ReceptionBookingServlet")
public class ReceptionBookingServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String roomType = request.getParameter("room_type");
        String checkIn = request.getParameter("check_in");
        String checkOut = request.getParameter("check_out");
        String guests = request.getParameter("guests");
        String requests = request.getParameter("requests");

        try (Connection con = DBConnect.getConnection()) {
            String sql = "INSERT INTO reservations (username, room_type, check_in, check_out, guests, requests, status) VALUES (?, ?, ?, ?, ?, ?, 'Pending')";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, roomType);
            ps.setString(3, checkIn);
            ps.setString(4, checkOut);
            ps.setString(5, guests);
            ps.setString(6, requests);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                response.sendRedirect("receptionDashboard.jsp?msg=Booked");
            } else {
                response.sendRedirect("receptionDashboard.jsp?msg=Failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("receptionDashboard.jsp?msg=Error");
        }
    }
}