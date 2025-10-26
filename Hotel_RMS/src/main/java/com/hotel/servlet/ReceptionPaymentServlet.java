package com.hotel.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ReceptionPaymentServlet")
public class ReceptionPaymentServlet extends HttpServlet {

    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/hotel_rms";
    private static final String JDBC_USER = "root";
    private static final String JDBC_PASS = "Sai#1234"; // replace with your password

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String bookingIdStr = request.getParameter("booking_id");
        String customerName = request.getParameter("customer_name");
        String amountStr = request.getParameter("amount");
        String paymentMethod = request.getParameter("payment_method");
        String paymentStatus = request.getParameter("payment_status");

        System.out.println("DEBUG: booking_id=" + bookingIdStr);
        System.out.println("DEBUG: customer_name=" + customerName);
        System.out.println("DEBUG: amount=" + amountStr);
        System.out.println("DEBUG: payment_method=" + paymentMethod);
        System.out.println("DEBUG: payment_status=" + paymentStatus);

        try {
            if (bookingIdStr == null || amountStr == null || customerName == null ||
                paymentMethod == null || paymentStatus == null) {
                throw new IllegalArgumentException("All fields are required!");
            }

            int bookingId = Integer.parseInt(bookingIdStr.trim());
            double amount = Double.parseDouble(amountStr.trim());

            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASS)) {
                System.out.println("✅ Connected to MySQL");

                String sql = "INSERT INTO payments (booking_id, customer_name, amount, payment_method, payment_status) VALUES (?, ?, ?, ?, ?)";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setInt(1, bookingId);
                ps.setString(2, customerName);
                ps.setDouble(3, amount);
                ps.setString(4, paymentMethod);
                ps.setString(5, paymentStatus);

                int rows = ps.executeUpdate();

                if (rows > 0) {
                    response.sendRedirect("receptionPayment.jsp?success=" + java.net.URLEncoder.encode("Payment recorded successfully", "UTF-8"));
                } else {
                    response.sendRedirect("receptionPayment.jsp?error=" + java.net.URLEncoder.encode("Failed to record payment", "UTF-8"));
                }
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("receptionPayment.jsp?error=" + java.net.URLEncoder.encode("Invalid number format: " + e.getMessage(), "UTF-8"));
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("receptionPayment.jsp?error=" + java.net.URLEncoder.encode("Database Error: " + e.getMessage(), "UTF-8"));
        }
    }
}
