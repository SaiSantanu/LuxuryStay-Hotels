package com.hotel.servlet;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import com.hotel.util.DBConnect;

@WebServlet("/AdminDashboardServlet")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int totalRooms = 0, availableRooms = 0, totalReservations = 0;
        double totalRevenue = 0.0;

        List<Map<String, String>> reservations = new ArrayList<>();
        List<Map<String, String>> payments = new ArrayList<>();

        try (Connection con = DBConnect.getConnection()) {
            Statement st = con.createStatement();

            ResultSet rs1 = st.executeQuery("SELECT COUNT(*) FROM rooms");
            if (rs1.next()) totalRooms = rs1.getInt(1);

            ResultSet rs2 = st.executeQuery("SELECT COUNT(*) FROM rooms WHERE status = 'Available'");
            if (rs2.next()) availableRooms = rs2.getInt(1);

            ResultSet rs3 = st.executeQuery("SELECT COUNT(*) FROM reservations");
            if (rs3.next()) totalReservations = rs3.getInt(1);

            // FIX: payment_status not status
            ResultSet rs4 = st.executeQuery("SELECT COALESCE(SUM(amount),0) FROM payments WHERE payment_status = 'Paid'");
            if (rs4.next()) totalRevenue = rs4.getDouble(1);

            ResultSet rs5 = st.executeQuery("SELECT * FROM reservations ORDER BY check_in DESC LIMIT 10");
            while (rs5.next()) {
                Map<String, String> r = new HashMap<>();
                r.put("id", rs5.getString("id"));
                r.put("username", rs5.getString("username"));
                r.put("room_type", rs5.getString("room_type"));
                r.put("check_in", rs5.getString("check_in"));
                r.put("check_out", rs5.getString("check_out"));
                r.put("status", rs5.getString("status"));
                reservations.add(r);
            }

            ResultSet rs6 = st.executeQuery("SELECT * FROM payments ORDER BY paid_on DESC LIMIT 10");
            while (rs6.next()) {
                Map<String, String> p = new HashMap<>();
                p.put("booking_id", rs6.getString("booking_id"));
                p.put("customer_name", rs6.getString("customer_name"));
                p.put("amount", rs6.getString("amount"));
                p.put("payment_method", rs6.getString("payment_method"));
                p.put("payment_status", rs6.getString("payment_status"));
                p.put("paid_on", rs6.getString("paid_on"));
                payments.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Database Error: " + e.getMessage());
        }

        // Set data for JSP
        request.setAttribute("totalRooms", totalRooms);
        request.setAttribute("availableRooms", availableRooms);
        request.setAttribute("totalReservations", totalReservations);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("reservations", reservations);
        request.setAttribute("payments", payments);

        // Forward to JSP
        request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
    }
}
