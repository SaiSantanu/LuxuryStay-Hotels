package com.hotel.servlet;

import com.hotel.util.DBConnect;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection con = DBConnect.getConnection()) {
            String sql = "UPDATE users SET fullname = ?, email = ?, password = ? WHERE username = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, fullname);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, username);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                response.sendRedirect("profile.jsp?msg=Updated");
            } else {
                response.sendRedirect("editProfile.jsp?msg=Failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("editProfile.jsp?msg=Error");
        }
    }
}
