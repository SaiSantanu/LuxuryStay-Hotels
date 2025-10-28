<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="com.hotel.util.DBConnect" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");

    if (username == null || !"admin".equals(role)) {
        response.sendRedirect("login.jsp?msg=Unauthorized+access");
        return;
    }

    int totalRooms = 0, availableRooms = 0, bookedRooms = 0;
    int totalReservations = 0;
    double totalRevenue = 0.0;

    List<Map<String, String>> latestReservations = new ArrayList<>();
    List<Map<String, String>> latestPayments = new ArrayList<>();

    try (Connection con = DBConnect.getConnection()) {
        Statement st = con.createStatement();

        // Count rooms
        ResultSet rs1 = st.executeQuery("SELECT COUNT(*) FROM rooms");
        if (rs1.next()) totalRooms = rs1.getInt(1);

        // Available rooms
        ResultSet rs2 = st.executeQuery("SELECT COUNT(*) FROM rooms WHERE status='Available'");
        if (rs2.next()) availableRooms = rs2.getInt(1);

        // Booked rooms
        ResultSet rs3 = st.executeQuery("SELECT COUNT(*) FROM rooms WHERE status='Booked'");
        if (rs3.next()) bookedRooms = rs3.getInt(1);

        // Total reservations
        ResultSet rs4 = st.executeQuery("SELECT COUNT(*) FROM reservations");
        if (rs4.next()) totalReservations = rs4.getInt(1);

        // Total revenue
        ResultSet rs5 = st.executeQuery("SELECT COALESCE(SUM(amount),0) FROM payments WHERE payment_status='Paid'");
        if (rs5.next()) totalRevenue = rs5.getDouble(1);

        // Recent reservations
        ResultSet rs6 = st.executeQuery("SELECT id, username, room_type, check_in, check_out, status FROM reservations ORDER BY check_in DESC LIMIT 8");
        while (rs6.next()) {
            Map<String, String> res = new HashMap<>();
            res.put("id", rs6.getString("id"));
            res.put("username", rs6.getString("username"));
            res.put("room_type", rs6.getString("room_type"));
            res.put("check_in", rs6.getString("check_in"));
            res.put("check_out", rs6.getString("check_out"));
            res.put("status", rs6.getString("status"));
            latestReservations.add(res);
        }

        // Recent payments (no 'paid_on' column)
        ResultSet rs7 = st.executeQuery("SELECT booking_id, customer_name, amount, payment_method, payment_status, created_at FROM payments ORDER BY created_at DESC LIMIT 8");
        while (rs7.next()) {
            Map<String, String> pay = new HashMap<>();
            pay.put("booking_id", rs7.getString("booking_id"));
            pay.put("customer_name", rs7.getString("customer_name"));
            pay.put("amount", rs7.getString("amount"));
            pay.put("payment_method", rs7.getString("payment_method"));
            pay.put("payment_status", rs7.getString("payment_status"));
            pay.put("created_at", rs7.getString("created_at"));
            latestPayments.add(pay);
        }

    } catch (Exception e) {
        out.println("<p class='text-red-500 text-center mt-4'>Database Error: " + e.getMessage() + "</p>");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | LuxuryStay</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen flex flex-col">

<!-- Navbar -->
<nav class="bg-white shadow-md py-4 px-8 flex justify-between items-center">
    <div class="flex items-center space-x-2">
        <img src="assets/Image_and_Video/logo.png" alt="Hotel Logo" class="w-10 h-10">
        <span class="text-2xl font-bold text-yellow-600">LuxuryStay Hotels</span>
    </div>
    <div class="flex items-center space-x-6">
        <span class="text-gray-600 font-semibold">Welcome, <%= username %> (Admin)</span>
        <a href="editProfile.jsp" class="text-gray-600 hover:text-yellow-600 font-semibold">My Profile</a>
        <form action="LogoutServlet" method="post">
            <button type="submit" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md font-semibold">Logout</button>
        </form>
    </div>
</nav>

<!-- Dashboard -->
<main class="flex-grow container mx-auto px-6 py-10">
    <h2 class="text-3xl font-bold text-center text-gray-800 mb-8">Admin Dashboard</h2>

    <!-- Summary Stats -->
    <div class="grid grid-cols-1 md:grid-cols-5 gap-6 text-center mb-10">
        <div class="bg-blue-100 p-6 rounded-lg shadow">
            <h3 class="text-xl font-bold text-blue-700">Total Rooms</h3>
            <p class="text-3xl font-bold mt-2"><%= totalRooms %></p>
        </div>
        <div class="bg-green-100 p-6 rounded-lg shadow">
            <h3 class="text-xl font-bold text-green-700">Available</h3>
            <p class="text-3xl font-bold mt-2"><%= availableRooms %></p>
        </div>
        <div class="bg-yellow-100 p-6 rounded-lg shadow">
            <h3 class="text-xl font-bold text-yellow-700">Booked</h3>
            <p class="text-3xl font-bold mt-2"><%= bookedRooms %></p>
        </div>
        <div class="bg-purple-100 p-6 rounded-lg shadow">
            <h3 class="text-xl font-bold text-purple-700">Reservations</h3>
            <p class="text-3xl font-bold mt-2"><%= totalReservations %></p>
        </div>
        <div class="bg-pink-100 p-6 rounded-lg shadow">
            <h3 class="text-xl font-bold text-pink-700">Revenue</h3>
            <p class="text-3xl font-bold mt-2">₹<%= totalRevenue %></p>
        </div>
    </div>

    <!-- Recent Reservations -->
    <div class="bg-white p-6 rounded-lg shadow-md mb-10 overflow-x-auto">
        <h3 class="text-xl font-bold mb-4 text-gray-700">Recent Reservations</h3>
        <table class="min-w-full border border-gray-200">
            <thead class="bg-yellow-100 text-yellow-800 uppercase text-sm">
            <tr>
                <th class="py-3 px-6 text-left">Booking ID</th>
                <th class="py-3 px-6 text-left">Customer</th>
                <th class="py-3 px-6 text-left">Room Type</th>
                <th class="py-3 px-6 text-left">Check-In</th>
                <th class="py-3 px-6 text-left">Check-Out</th>
                <th class="py-3 px-6 text-left">Status</th>
            </tr>
            </thead>
            <tbody>
            <%
                if (latestReservations.isEmpty()) {
            %>
                <tr><td colspan="6" class="text-center text-gray-500 py-6">No reservations found.</td></tr>
            <%
                } else {
                    for (Map<String,String> res : latestReservations) {
            %>
            <tr class="border-t border-gray-200 hover:bg-gray-50">
                <td class="py-3 px-6"><%= res.get("id") %></td>
                <td class="py-3 px-6"><%= res.get("username") %></td>
                <td class="py-3 px-6"><%= res.get("room_type") %></td>
                <td class="py-3 px-6"><%= res.get("check_in") %></td>
                <td class="py-3 px-6"><%= res.get("check_out") %></td>
                <td class="py-3 px-6"><%= res.get("status") %></td>
            </tr>
            <% } } %>
            </tbody>
        </table>
    </div>

    <!-- Recent Payments -->
    <div class="bg-white p-6 rounded-lg shadow-md overflow-x-auto">
        <h3 class="text-xl font-bold mb-4 text-gray-700">Recent Payments</h3>
        <table class="min-w-full border border-gray-200">
            <thead class="bg-green-100 text-green-800 uppercase text-sm">
            <tr>
                <th class="py-3 px-6 text-left">Booking ID</th>
                <th class="py-3 px-6 text-left">Customer</th>
                <th class="py-3 px-6 text-left">Amount</th>
                <th class="py-3 px-6 text-left">Method</th>
                <th class="py-3 px-6 text-left">Status</th>
                <th class="py-3 px-6 text-left">Created At</th>
            </tr>
            </thead>
            <tbody>
            <%
                if (latestPayments.isEmpty()) {
            %>
                <tr><td colspan="6" class="text-center text-gray-500 py-6">No payments found.</td></tr>
            <%
                } else {
                    for (Map<String,String> pay : latestPayments) {
            %>
            <tr class="border-t border-gray-200 hover:bg-gray-50">
                <td class="py-3 px-6"><%= pay.get("booking_id") %></td>
                <td class="py-3 px-6"><%= pay.get("customer_name") %></td>
                <td class="py-3 px-6">₹<%= pay.get("amount") %></td>
                <td class="py-3 px-6"><%= pay.get("payment_method") %></td>
                <td class="py-3 px-6"><%= pay.get("payment_status") %></td>
                <td class="py-3 px-6"><%= pay.get("created_at") %></td>
            </tr>
            <% } } %>
            </tbody>
        </table>
    </div>
</main>

<footer class="bg-white shadow-inner py-4 text-center text-gray-600">
    &copy; <%= Calendar.getInstance().get(Calendar.YEAR) %> LuxuryStay Hotels. All rights reserved.
</footer>

</body>
</html>
