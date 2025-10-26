package com.hotel.servlet;

import com.hotel.util.DBConnect;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
        throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnect.getConnection();
            String sql = "SELECT * FROM users WHERE username=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                // Start session
                HttpSession session = request.getSession();
                session.setAttribute("username", rs.getString("username"));
                session.setAttribute("role", rs.getString("role"));

                // Redirect based on role
                String role = rs.getString("role");
                if ("admin".equals(role)) {
                    response.sendRedirect("adminDashboard.jsp");
                } else if ("manager".equals(role)) {
                    response.sendRedirect("managerDashboard.jsp");
                } else if ("reception".equals(role)) {
                    response.sendRedirect("receptionDashboard.jsp");
                } else {
                    response.sendRedirect("customerDashboard.jsp");
                }
            } else {
                response.sendRedirect("login.jsp?msg=Invalid");
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?msg=Error");
        }
    }
}
