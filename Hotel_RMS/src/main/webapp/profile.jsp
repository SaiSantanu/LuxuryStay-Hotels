<%@ page import="java.sql.*" %>
<%@ page import="com.hotel.util.DBConnect" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp?msg=Please+login+first");
        return;
    }

    String fullname = "";
    String email = "";
    String role = "";

    try (Connection con = DBConnect.getConnection()) {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE username = ?");
        ps.setString(1, username);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            fullname = rs.getString("fullname");
            email = rs.getString("email");
            role = rs.getString("role");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Profile | LuxuryStay Hotels</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gradient-to-br from-yellow-50 to-gray-100 min-h-screen flex flex-col">

<!-- Navbar -->
<nav class="bg-white shadow-md py-4 px-8 flex justify-between items-center fixed w-full z-10">
    <div class="flex items-center space-x-2">
        <img src="assets/Image_and_Video/logo.png" alt="Hotel Logo" class="w-10 h-10">
        <span class="text-2xl font-bold text-black-600">LuxuryStay Hotels</span>
    </div>
    <div class="flex items-center space-x-6">
        <a href="customerDashboard.jsp" class="text-gray-600 hover:text-yellow-600 font-semibold">Dashboard</a>
        <a href="myBookings.jsp" class="text-gray-600 hover:text-yellow-600 font-semibold">My Bookings</a>
        <form action="LogoutServlet" method="post">
            <button type="submit" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md font-semibold">Logout</button>
        </form>
    </div>
</nav>

<!-- Profile Section -->
<main class="flex-grow container mx-auto px-6 pt-32 pb-10">
    <div class="max-w-lg mx-auto bg-white p-8 rounded-2xl shadow-2xl border border-yellow-100">
        <h2 class="text-3xl font-bold text-center text-gray-800 mb-6">My Profile</h2>

        <div class="space-y-4 text-gray-700">
            <div>
                <label class="font-semibold text-gray-600">Username:</label>
                <p class="bg-gray-100 border border-gray-300 rounded-md px-4 py-2"><%= username %></p>
            </div>
            <div>
                <label class="font-semibold text-gray-600">Full Name:</label>
                <p class="bg-gray-100 border border-gray-300 rounded-md px-4 py-2"><%= fullname %></p>
            </div>
            <div>
                <label class="font-semibold text-gray-600">Email:</label>
                <p class="bg-gray-100 border border-gray-300 rounded-md px-4 py-2"><%= email %></p>
            </div>
            <div>
                <label class="font-semibold text-gray-600">Role:</label>
                <p class="bg-gray-100 border border-gray-300 rounded-md px-4 py-2"><%= role %></p>
            </div>
        </div>

        <div class="text-center mt-8">
            <a href="editProfile.jsp"
               class="bg-yellow-500 hover:bg-yellow-600 text-white font-semibold px-6 py-3 rounded-md transition">
                Edit Profile
            </a>
        </div>
    </div>
</main>

<!-- Footer -->
<footer class="bg-gray-800 text-white py-4 text-center">
    <p>&copy; 2025 LuxuryStay Hotels. All rights reserved.</p>
</footer>

<!-- Optional Success Popup (after redirect from editProfile.jsp) -->
<script>
    const msg = new URLSearchParams(window.location.search).get("msg");
    if (msg === "Updated") {
        alert("✅ Profile updated successfully!");
        // Clean URL (remove ?msg=Updated)
        window.history.replaceState({}, document.title, "profile.jsp");
    }
</script>

</body>
</html>
