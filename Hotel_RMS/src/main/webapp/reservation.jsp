<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp?msg=Please+login+first");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Book Your Stay | LuxuryStay Hotels</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen flex flex-col">

    <!-- Navbar -->
    <nav class="bg-white shadow-md py-4 px-8 flex justify-between items-center">
        <div class="flex items-center space-x-2">
            <img src="assets/Image_and_Video/logo.png" alt="Hotel Logo" class="w-10 h-10">
            <span class="text-2xl font-bold text-gray-800">LuxuryStay Hotels</span>
        </div>
        <div class="flex items-center space-x-6">
            <a href="customerDashboard.jsp" class="text-gray-600 hover:text-blue-600 font-semibold">Dashboard</a>
            <a href="myBookings.jsp" class="text-gray-600 hover:text-blue-600 font-semibold">My Bookings</a>
            <form action="LogoutServlet" method="post" class="inline">
                <button type="submit" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md font-semibold">Logout</button>
            </form>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="flex-grow container mx-auto px-6 py-10">
        <h1 class="text-3xl font-bold text-gray-800 mb-6 text-center">Book Your Stay</h1>

        <div class="max-w-2xl mx-auto bg-white shadow-lg rounded-lg p-8">
            <form action="ReservationServlet" method="post" class="space-y-6">

                <!-- Username -->
                <div>
                    <label class="block text-gray-700 font-semibold mb-2">Username</label>
                    <input type="text" name="username" value="<%= username %>" readonly 
                           class="w-full border border-gray-300 px-4 py-2 rounded-md bg-gray-100">
                </div>

                <!-- Room Type -->
                <div>
                    <label class="block text-gray-700 font-semibold mb-2">Room Type</label>
                    <select name="roomType" required 
                            class="w-full border border-gray-300 px-4 py-2 rounded-md">
                        <option value="">-- Select Room Type --</option>
                        <option value="Single">Single Room</option>
                        <option value="Double">Double Room</option>
                        <option value="Suite">Luxury Suite</option>
                    </select>
                </div>

                <!-- Check-in Date -->
                <div>
                    <label class="block text-gray-700 font-semibold mb-2">Check-in Date</label>
                    <input type="date" name="checkIn" required 
                           class="w-full border border-gray-300 px-4 py-2 rounded-md">
                </div>

                <!-- Check-out Date -->
                <div>
                    <label class="block text-gray-700 font-semibold mb-2">Check-out Date</label>
                    <input type="date" name="checkOut" required 
                           class="w-full border border-gray-300 px-4 py-2 rounded-md">
                </div>

                <!-- Number of Guests -->
                <div>
                    <label class="block text-gray-700 font-semibold mb-2">Number of Guests</label>
                    <input type="number" name="guests" min="1" max="10" required 
                           class="w-full border border-gray-300 px-4 py-2 rounded-md">
                </div>

                <!-- Special Requests -->
                <div>
                    <label class="block text-gray-700 font-semibold mb-2">Special Requests</label>
                    <textarea name="requests" rows="3" 
                              class="w-full border border-gray-300 px-4 py-2 rounded-md"
                              placeholder="Any special requests? (optional)"></textarea>
                </div>

                <!-- Submit -->
                <div class="text-center">
                    <button type="submit" 
                            class="bg-blue-600 hover:bg-blue-700 text-white font-semibold px-6 py-3 rounded-md">
                        Confirm Reservation
                    </button>
                </div>

            </form>
        </div>
    </main>

    <!-- Footer -->
    <footer class="bg-gray-800 text-white py-4 text-center">
        <p>&copy; 2025 LuxuryStay Hotels. All rights reserved.</p>
    </footer>

</body>
</html>
