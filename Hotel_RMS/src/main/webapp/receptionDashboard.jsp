<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="com.hotel.util.DBConnect" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");

    if (username == null || !"reception".equals(role)) {
        response.sendRedirect("login.jsp?msg=Unauthorized+access");
        return;
    }

    // Room availability by type
    Map<String, Integer> roomAvailability = new HashMap<>();
    int onsiteReservations = 0;

    try (Connection con = DBConnect.getConnection()) {
        PreparedStatement ps1 = con.prepareStatement(
            "SELECT room_type, COUNT(*) AS available_count FROM rooms WHERE status = 'Available' GROUP BY room_type"
        );
        ResultSet rs1 = ps1.executeQuery();
        while (rs1.next()) {
            roomAvailability.put(rs1.getString("room_type"), rs1.getInt("available_count"));
        }

        PreparedStatement ps2 = con.prepareStatement(
            "SELECT COUNT(*) FROM reservations WHERE status = 'Checked-In'"
        );
        ResultSet rs2 = ps2.executeQuery();
        if (rs2.next()) {
            onsiteReservations = rs2.getInt(1);
        }
    } catch (Exception e) {
        out.println("<p class='text-red-500 text-center'>Error loading room stats: " + e.getMessage() + "</p>");
    }

    // Load reservations
    List<Map<String, String>> reservations = new ArrayList<>();
    try (Connection con = DBConnect.getConnection()) {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM reservations ORDER BY check_in ASC");
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Map<String, String> booking = new HashMap<>();
            booking.put("id", rs.getString("id"));
            booking.put("username", rs.getString("username"));
            booking.put("room_type", rs.getString("room_type"));
            booking.put("check_in", rs.getString("check_in"));
            booking.put("check_out", rs.getString("check_out"));
            booking.put("guests", rs.getString("guests"));
            booking.put("status", rs.getString("status"));
            reservations.add(booking);
        }
    } catch (Exception e) {
        out.println("<p class='text-red-500 text-center mt-4'>Error loading reservations: " + e.getMessage() + "</p>");
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Reception Dashboard | LuxuryStay</title>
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
        <span class="text-gray-600 font-semibold">Welcome, <%= username %> (Reception)</span>
        <a href="editProfile.jsp" class="text-gray-600 hover:text-yellow-600 font-semibold">My Profile</a>
        <form action="LogoutServlet" method="post">
            <button type="submit" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md font-semibold">Logout</button>
        </form>
    </div>
</nav>

<!-- Main Content -->
<main class="flex-grow container mx-auto px-6 py-10">
    <h2 class="text-3xl font-bold text-center text-gray-800 mb-8">Reception Dashboard</h2>

    <!-- Room Stats -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-10 text-center">
        <div class="bg-blue-100 p-6 rounded-lg shadow">
            <h3 class="text-xl font-bold text-blue-700">Single Rooms</h3>
            <p class="text-3xl font-bold mt-2"><%= roomAvailability.getOrDefault("Single", 0) %></p>
        </div>
        <div class="bg-purple-100 p-6 rounded-lg shadow">
            <h3 class="text-xl font-bold text-purple-700">Double Rooms</h3>
            <p class="text-3xl font-bold mt-2"><%= roomAvailability.getOrDefault("Double", 0) %></p>
        </div>
        <div class="bg-pink-100 p-6 rounded-lg shadow">
            <h3 class="text-xl font-bold text-pink-700">Suite Rooms</h3>
            <p class="text-3xl font-bold mt-2"><%= roomAvailability.getOrDefault("Suite", 0) %></p>
        </div>
        <div class="bg-yellow-100 p-6 rounded-lg shadow">
            <h3 class="text-xl font-bold text-yellow-700">Onsite Guests</h3>
            <p class="text-3xl font-bold mt-2"><%= onsiteReservations %></p>
        </div>
    </div>

    <!-- Vertical Layout: Booking Form + Reservation Table -->
    <div class="space-y-8 mb-10">
        <!-- Booking Form with Toggle -->
        <div class="bg-white p-6 rounded-lg shadow-md">
            <button id="toggleBookingForm" 
                    class="bg-yellow-500 hover:bg-yellow-600 text-white px-6 py-2 rounded-md font-semibold mb-4">
                Book Room
            </button>

            <div id="bookingForm" style="display:none;">
                <h3 class="text-xl font-bold mb-4 text-gray-700">Book Room</h3>
                <form action="ReceptionBookingServlet" method="post" class="space-y-4">
                    <input type="text" name="username" placeholder="Guest Username" required
                           class="w-full border px-4 py-2 rounded-md">
                    <select name="room_type" required class="w-full border px-4 py-2 rounded-md">
                        <option value="">Select Room Type</option>
                        <option value="Single">Single</option>
                        <option value="Double">Double</option>
                        <option value="Suite">Suite</option>
                    </select>
                    <input type="date" name="check_in" required class="w-full border px-4 py-2 rounded-md">
                    <input type="date" name="check_out" required class="w-full border px-4 py-2 rounded-md">
                    <input type="number" name="guests" placeholder="Number of Guests" required
                           class="w-full border px-4 py-2 rounded-md">
                    <textarea name="requests" placeholder="Special Requests"
                              class="w-full border px-4 py-2 rounded-md"></textarea>
                    <button type="submit"
                            class="bg-yellow-500 hover:bg-yellow-600 text-white px-6 py-2 rounded-md font-semibold">
                        Book Room
                    </button>
                </form>
            </div>
        </div>

        <!-- Reservation Table -->
        <div class="bg-white p-6 rounded-lg shadow-md overflow-x-auto">
            <h3 class="text-xl font-bold mb-4 text-gray-700">Upcoming Reservations</h3>
            <table class="min-w-full border border-gray-200">
                <thead class="bg-yellow-100 text-yellow-800 uppercase text-sm">
                <tr>
                    <th class="py-3 px-6 text-left">Booking ID</th>
                    <th class="py-3 px-6 text-left">Guest</th>
                    <th class="py-3 px-6 text-left">Room Type</th>
                    <th class="py-3 px-6 text-left">Check-In</th>
                    <th class="py-3 px-6 text-left">Check-Out</th>
                    <th class="py-3 px-6 text-left">Guests</th>
                    <th class="py-3 px-6 text-left">Status / Actions</th>
                </tr>
                </thead>
                <tbody>
                <%
                    if (reservations.isEmpty()) {
                %>
                <tr>
                    <td colspan="7" class="text-center text-gray-500 py-6">No reservations found.</td>
                </tr>
                <%
                    } else {
                        for (Map<String, String> booking : reservations) {
                %>
                <tr class="border-t border-gray-200 hover:bg-gray-50">
                    <td class="py-3 px-6"><%= booking.get("id") %></td>
                    <td class="py-3 px-6"><%= booking.get("username") %></td>
                    <td class="py-3 px-6"><%= booking.get("room_type") %></td>
                    <td class="py-3 px-6"><%= booking.get("check_in") %></td>
                    <td class="py-3 px-6"><%= booking.get("check_out") %></td>
                    <td class="py-3 px-6"><%= booking.get("guests") %></td>
                    <td class="py-3 px-6">
                        <%= booking.get("status") %>
                        
                        <% if ("Pending".equals(booking.get("status"))) { %>
                            <form action="UpdateReservationStatusServlet" method="post" class="inline-block ml-2">
                                <input type="hidden" name="id" value="<%= booking.get("id") %>">
                                <input type="hidden" name="status" value="Checked-In">
                                <button type="submit"
                                        class="bg-green-500 hover:bg-green-600 text-white px-3 py-1 rounded text-sm">
                                    Assign Room
                                </button>
                            </form>
                        <% } else if ("Checked-In".equals(booking.get("status"))) { %>
                            <form action="UpdateReservationStatusServlet" method="post" class="inline-block ml-2">
                                <input type="hidden" name="id" value="<%= booking.get("id") %>">
                                <input type="hidden" name="status" value="Checked-Out">
                                <button type="submit"
                                        class="bg-red-500 hover:bg-red-600 text-white px-3 py-1 rounded text-sm">
                                    Check-Out
                                </button>
                            </form>

                            <!-- Record Payment Button -->
                            <form action="ReceptionPaymentServlet" method="post" class="inline-block ml-2">
                                <input type="hidden" name="reservation_id" value="<%= booking.get("id") %>">
                                <input type="hidden" name="amount" value="500.00"> <!-- Dynamic if needed -->
                                <input type="hidden" name="method" value="Cash">
                                <button type="submit"
                                        class="bg-blue-500 hover:bg-blue-600 text-white px-3 py-1 rounded text-sm">
                                    Record Payment
                                </button>
                            </form>
                        <% } %>
                    </td>
                </tr>
                <%
                        }
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</main>

<!-- Footer -->
<footer class="bg-white shadow-inner py-4 text-center text-gray-600">
    &copy; <%= Calendar.getInstance().get(Calendar.YEAR) %> LuxuryStay Hotels. All rights reserved.
</footer>

<!-- Toggle Script -->
<script>
    const toggleBtn = document.getElementById('toggleBookingForm');
    const bookingForm = document.getElementById('bookingForm');

    toggleBtn.addEventListener('click', () => {
        if (bookingForm.style.display === 'none') {
            bookingForm.style.display = 'block';
            toggleBtn.textContent = 'Hide Form';
        } else {
            bookingForm.style.display = 'none';
            toggleBtn.textContent = 'Book Room';
        }
    });
</script>

</body>
</html>
