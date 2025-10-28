<%@ page import="java.sql.*" %>
<%@ page import="com.hotel.util.DBConnect" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp?msg=Please+login+first");
        return;
    }

    String name = "", email = "", password = "", role = "";

    try (Connection con = DBConnect.getConnection()) {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE username = ?");
        ps.setString(1, username);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            name = rs.getString("fullname");
            email = rs.getString("email");
            password = rs.getString("password");
            role = rs.getString("role");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }

    String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Profile | LuxuryStay</title>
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
        <form action="LogoutServlet" method="post">
            <button type="submit" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md font-semibold">Logout</button>
        </form>
    </div>
</nav>

<!-- Edit Form -->
<main class="flex-grow container mx-auto px-6 pt-32 pb-10">
    <div class="max-w-lg mx-auto bg-white p-8 rounded-xl shadow-2xl">
        <h2 class="text-3xl font-bold text-center text-gray-800 mb-6">Edit Profile</h2>

        <form action="UpdateProfileServlet" method="post" class="space-y-6">
            <div>
                <label class="block text-gray-700 font-semibold mb-2">Username</label>
                <input type="text" name="username" value="<%= username %>" readonly
                       class="w-full border border-gray-300 px-4 py-2 rounded-md bg-gray-100">
            </div>
            <div>
                <label class="block text-gray-700 font-semibold mb-2">Full Name</label>
                <input type="text" name="fullname" value="<%= name %>" required
                       class="w-full border border-gray-300 px-4 py-2 rounded-md">
            </div>
            <div>
                <label class="block text-gray-700 font-semibold mb-2">Email</label>
                <input type="email" name="email" value="<%= email %>" required
                       class="w-full border border-gray-300 px-4 py-2 rounded-md">
            </div>
            <div>
                <label class="block text-gray-700 font-semibold mb-2">Password</label>
                <input type="password" name="password" value="<%= password %>" required
                       class="w-full border border-gray-300 px-4 py-2 rounded-md">
            </div>
            <div class="text-center">
                <button type="submit"
                        class="bg-yellow-500 hover:bg-yellow-600 text-white font-semibold px-6 py-3 rounded-md transition">
                    Update Profile
                </button>
            </div>
        </form>
    </div>
</main>

<!-- Footer -->
<footer class="bg-gray-800 text-white py-4 text-center">
    <p>&copy; 2025 LuxuryStay Hotels. All rights reserved.</p>
</footer>

<!-- Alerts and Redirects -->
<script>
    const msg = new URLSearchParams(window.location.search).get("msg");
    if (msg === "Updated") {
        alert("✅ Profile updated successfully!");
        window.location.href = "profile.jsp";
    } else if (msg === "Failed") {
        alert("⚠️ Profile update failed. Please try again.");
    } else if (msg === "Error") {
        alert("❌ An error occurred while updating your profile.");
    }
</script>

</body>
</html>
