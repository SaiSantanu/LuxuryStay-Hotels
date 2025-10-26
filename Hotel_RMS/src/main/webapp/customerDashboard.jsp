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
    <title>Customer Dashboard | LuxuryStay Hotels</title>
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
            <a href="index.jsp" class="text-gray-600 hover:text-blue-600 font-semibold">Home</a>
            <a href="reservation.jsp" class="text-gray-600 hover:text-blue-600 font-semibold">Book Room</a>
            <a href="myBookings.jsp" class="text-gray-600 hover:text-blue-600 font-semibold">My Bookings</a>
            <form action="LogoutServlet" method="post" class="inline">
                <button type="submit" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md font-semibold">Logout</button>
            </form>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="flex-grow container mx-auto px-6 py-10">
        <h1 class="text-3xl font-bold text-gray-800 mb-6">Welcome, <%= username %> 👋</h1>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">

            <!-- Card 1 -->
            <div class="bg-white shadow-lg rounded-lg p-6 hover:shadow-2xl transition">
                <h2 class="text-xl font-semibold text-gray-800 mb-2">Book a Room</h2>
                <p class="text-gray-600 mb-4">Explore our luxury rooms and suites. Book your perfect stay now.</p>
                <a href="reservation.jsp" class="bg-blue-500 text-white px-4 py-2 rounded-md hover:bg-blue-600">Book Now</a>
            </div>

            <!-- Card 2 -->
            <div class="bg-white shadow-lg rounded-lg p-6 hover:shadow-2xl transition">
                <h2 class="text-xl font-semibold text-gray-800 mb-2">My Reservations</h2>
                <p class="text-gray-600 mb-4">View your upcoming and past bookings, manage your stays easily.</p>
                <a href="myBookings.jsp" class="bg-green-500 text-white px-4 py-2 rounded-md hover:bg-green-600">View Bookings</a>
            </div>

            <!-- Card 3 -->
            <div class="bg-white shadow-lg rounded-lg p-6 hover:shadow-2xl transition">
                <h2 class="text-xl font-semibold text-gray-800 mb-2">Profile Settings</h2>
                <p class="text-gray-600 mb-4">Update your profile information and password.</p>
                <a href="profile.jsp" class="bg-yellow-500 text-white px-4 py-2 rounded-md hover:bg-yellow-600">Edit Profile</a>
            </div>

        </div>
    </main>

    <!-- Footer -->
    <footer class="bg-gray-800 text-white py-4 text-center">
        <p>&copy; 2025 LuxuryStay Hotels. All rights reserved.</p>
    </footer>

</body>
</html>
