package com.hotel.servlet;

import com.hotel.util.DBConnect;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateReservationStatusServlet")
public class UpdateReservationStatusServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String reservationId = request.getParameter("id");
        String newStatus = request.getParameter("status");

        try (Connection con = DBConnect.getConnection()) {

            // Step 1: Get room_type from reservation
            String roomType = null;
            PreparedStatement ps1 = con.prepareStatement("SELECT room_type FROM reservations WHERE id = ?");
            ps1.setString(1, reservationId);
            ResultSet rs1 = ps1.executeQuery();
            if (rs1.next()) {
                roomType = rs1.getString("room_type");
            }

            if ("Checked-In".equals(newStatus) && roomType != null) {
                // Step 2: Find one available room of that type
                PreparedStatement ps2 = con.prepareStatement(
                    "SELECT room_id FROM rooms WHERE room_type = ? AND status = 'Available' LIMIT 1"
                );
                ps2.setString(1, roomType);
                ResultSet rs2 = ps2.executeQuery();

                if (rs2.next()) {
                    int roomId = rs2.getInt("room_id");

                    // Step 3: Mark room as occupied
                    PreparedStatement ps3 = con.prepareStatement(
                        "UPDATE rooms SET status = 'Occupied' WHERE room_id = ?"
                    );
                    ps3.setInt(1, roomId);
                    ps3.executeUpdate();
                }
            }

            if ("Checked-Out".equals(newStatus)) {
                // Step 4: Release one occupied room of that type
                PreparedStatement ps4 = con.prepareStatement(
                    "SELECT room_id FROM rooms WHERE room_type = ? AND status = 'Occupied' LIMIT 1"
                );
                ps4.setString(1, roomType);
                ResultSet rs4 = ps4.executeQuery();

                if (rs4.next()) {
                    int roomId = rs4.getInt("room_id");

                    PreparedStatement ps5 = con.prepareStatement(
                        "UPDATE rooms SET status = 'Available' WHERE room_id = ?"
                    );
                    ps5.setInt(1, roomId);
                    ps5.executeUpdate();
                }
            }

            // Step 5: Update reservation status
            PreparedStatement ps6 = con.prepareStatement(
                "UPDATE reservations SET status = ? WHERE id = ?"
            );
            ps6.setString(1, newStatus);
            ps6.setString(2, reservationId);
            ps6.executeUpdate();

            response.sendRedirect("receptionDashboard.jsp?msg=Updated");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("receptionDashboard.jsp?msg=Error");
        }
    }
}