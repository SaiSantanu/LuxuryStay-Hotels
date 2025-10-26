<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>LuxuryStay - Login</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 flex items-center justify-center min-h-screen">

  <div class="bg-white p-8 rounded-2xl shadow-lg w-full max-w-md">
    <h2 class="text-3xl font-bold text-center mb-6">Login</h2>

    <form action="LoginServlet" method="post" class="space-y-4">
      
      <!-- Role Selection -->
      <div>
        <label class="block font-semibold mb-1">Select Role</label>
        <select name="role" class="w-full border border-gray-300 rounded px-3 py-2 focus:outline-none focus:ring-2 focus:ring-yellow-500">
          <option value="customer">Customer</option>
          <option value="reception">Reception</option>
          <option value="manager">Manager</option>
          <option value="admin">Admin</option>
        </select>
      </div>

      <!-- Username -->
      <div>
        <label class="block font-semibold mb-1">Username</label>
        <input type="text" name="username" required class="w-full border border-gray-300 rounded px-3 py-2 focus:outline-none focus:ring-2 focus:ring-yellow-500">
      </div>

      <!-- Password -->
      <div>
        <label class="block font-semibold mb-1">Password</label>
        <input type="password" name="password" required class="w-full border border-gray-300 rounded px-3 py-2 focus:outline-none focus:ring-2 focus:ring-yellow-500">
      </div>

      <!-- Submit -->
      <button type="submit" class="w-full bg-yellow-600 text-white py-2 rounded-lg hover:bg-yellow-700 transition font-semibold">Login</button>

    </form>

    <p class="mt-4 text-center text-gray-600">
      Don’t have an account? 
      <a href="signup.jsp" class="text-yellow-600 font-semibold hover:underline">Sign Up</a>
    </p>
  </div>

</body>
</html>
    