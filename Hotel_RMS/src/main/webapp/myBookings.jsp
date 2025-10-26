<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Bookings | LuxuryStay</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://unpkg.com/@heroicons/vue@2.0.16/dist/heroicons.min.js"></script>
</head>
<body class="bg-gradient-to-br from-blue-50 to-gray-100 min-h-screen flex flex-col">

<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Map<String, String>> bookings = new ArrayList<>();
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel_rms", "root", "Sai#1234");

        String sql = "SELECT * FROM reservations WHERE username = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, username);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Map<String, String> booking = new HashMap<>();
            booking.put("id", rs.getString("id"));
            booking.put("room_type", rs.getString("room_type"));
            booking.put("check_in", rs.getString("check_in"));
            booking.put("check_out", rs.getString("check_out"));
            booking.put("guests", rs.getString("guests"));
            booking.put("requests", rs.getString("requests"));
            bookings.add(booking);
        }
        rs.close();
        ps.close();
        conn.close();
    } catch (Exception e) {
        out.println("<p class='text-red-500 text-center mt-4'>Error loading bookings: " + e.getMessage() + "</p>");
    }
%>

<!-- Navbar -->
<nav class="bg-white shadow-md py-4 px-8 flex justify-between items-center">
    <div class="flex items-center space-x-2">
        <img src="assets/Image_and_Video/logo.png" alt="Hotel Logo" class="w-10 h-10">
        <span class="text-2xl font-bold text-gray-800">LuxuryStay Hotels</span>
    </div>
    <div class="flex items-center space-x-6">
        <a href="index.jsp" class="text-gray-600 hover:text-blue-600 font-semibold">Home</a>
        <a href="customerDashboard.jsp" class="text-gray-600 hover:text-blue-600 font-semibold">Dashboard</a>
        <form action="LogoutServlet" method="post" class="inline">
            <button type="submit" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md font-semibold">Logout</button>
        </form>
    </div>
</nav>

<!-- Main Content -->
<main class="flex-grow container mx-auto px-6 py-10">
    <h2 class="text-4xl font-bold text-center text-blue-700 mb-4">Welcome, <%= username %>!</h2>
    <p class="text-center text-gray-600 mb-8">Here are your current reservations:</p>

    <div class="overflow-x-auto bg-white shadow-xl rounded-lg">
        <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-blue-100 text-blue-800 uppercase text-sm font-semibold">
                <tr>
                    <th class="py-3 px-6 text-left">Booking ID</th>
                    <th class="py-3 px-6 text-left">Room Type</th>
                    <th class="py-3 px-6 text-left">Check-In</th>
                    <th class="py-3 px-6 text-left">Check-Out</th>
                    <th class="py-3 px-6 text-left">Guests</th>
                    <th class="py-3 px-6 text-left">Requests</th>
                </tr>
            </thead>
            <tbody class="divide-y divide-gray-100">
            <%
                if (bookings.isEmpty()) {
            %>
                <tr>
                    <td colspan="6" class="text-center text-gray-500 py-6">No bookings found.</td>
                </tr>
            <%
                } else {
                    for (Map<String, String> booking : bookings) {
            %>
                <tr class="hover:bg-blue-50 transition duration-200">
                    <td class="py-3 px-6"><%= booking.get("id") %></td>
                    <td class="py-3 px-6"><%= booking.get("room_type") %></td>
                    <td class="py-3 px-6"><%= booking.get("check_in") %></td>
                    <td class="py-3 px-6"><%= booking.get("check_out") %></td>
                    <td class="py-3 px-6"><%= booking.get("guests") %></td>
                    <td class="py-3 px-6"><%= booking.get("requests") %></td>
                </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>
</main>

<!-- Footer -->
<footer class="bg-gray-800 text-white py-4 text-center">
    <p>&copy; 2025 LuxuryStay Hotels. All rights reserved.</p>
</footer>

</body>
</html>