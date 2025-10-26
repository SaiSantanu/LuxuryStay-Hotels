package com.hotel.servlet;

import com.hotel.util.DBConnect;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ReservationServlet")
public class ReservationServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String roomType = request.getParameter("roomType");
        String checkIn = request.getParameter("checkIn");
        String checkOut = request.getParameter("checkOut");
        String guests = request.getParameter("guests");
        String requests = request.getParameter("requests");

        try (Connection con = DBConnect.getConnection()) {
            String sql = "INSERT INTO reservations (username, room_type, check_in, check_out, guests, requests) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, roomType);
            ps.setString(3, checkIn);
            ps.setString(4, checkOut);
            ps.setInt(5, Integer.parseInt(guests));
            ps.setString(6, requests);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                response.sendRedirect("myBookings.jsp?msg=Booked");
            } else {
                response.sendRedirect("index.jsp?msg=Failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?msg=Error");
        }
    }
}