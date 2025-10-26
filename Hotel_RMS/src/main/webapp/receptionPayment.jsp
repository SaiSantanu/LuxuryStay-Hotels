<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Payment Record</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 flex items-center justify-center min-h-screen">
<div class="bg-white p-8 rounded-lg shadow-md w-full max-w-md">
    <h2 class="text-2xl font-bold text-center mb-6 text-gray-800">Add Payment Record</h2>

    <% String success = request.getParameter("success");
       String error = request.getParameter("error");
       if (success != null) { %>
        <div class="bg-green-100 text-green-800 p-3 rounded mb-4 text-center">
            <%= java.net.URLDecoder.decode(success, "UTF-8") %>
        </div>
    <% } else if (error != null) { %>
        <div class="bg-red-100 text-red-800 p-3 rounded mb-4 text-center">
            <%= java.net.URLDecoder.decode(error, "UTF-8") %>
        </div>
    <% } %>

    <form action="ReceptionPaymentServlet" method="post" class="space-y-4">
        <input type="text" name="booking_id" placeholder="Booking ID" required
               class="w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-blue-500" />

        <input type="text" name="customer_name" placeholder="Customer Name" required
               class="w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-blue-500" />

        <input type="number" step="0.01" name="amount" placeholder="Amount" required
               class="w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-blue-500" />

        <select name="payment_method" required
                class="w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-blue-500">
            <option value="">Select Payment Method</option>
            <option value="Cash">Cash</option>
            <option value="Card">Card</option>
            <option value="UPI">UPI</option>
        </select>

        <select name="payment_status" required
                class="w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-blue-500">
            <option value="">Select Payment Status</option>
            <option value="Paid">Paid</option>
            <option value="Pending">Pending</option>
        </select>

        <button type="submit"
                class="w-full bg-blue-600 text-white py-2 rounded-md hover:bg-blue-700 transition duration-300">
            Record Payment
        </button>
    </form>

    <p class="text-center mt-4">
        <a href="receptionDashboard.jsp" class="text-blue-600 hover:underline">Back to Dashboard</a>
    </p>
</div>
</body>
</html>
