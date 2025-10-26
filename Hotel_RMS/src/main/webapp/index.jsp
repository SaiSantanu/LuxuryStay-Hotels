<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LuxuryStay Hotels | Hotel Reservation & Management System</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;600;700&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
        }
        .playfair {
            font-family: 'Playfair Display', serif;
        }
        .gold-gradient {
            background: linear-gradient(135deg, #D4AF37 0%, #BF953F 100%);
        }
        .gold-text {
            background: linear-gradient(135deg, #D4AF37 0%, #BF953F 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .hotel-card {
            transition: all 0.3s ease;
        }
        .hotel-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1),
                        0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }
        .nav-link::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: -4px;
            left: 0;
            background-color: #D4AF37;
            transition: width 0.3s ease;
        }
        .nav-link:hover::after {
            width: 100%;
        }
    </style>
</head>
<body class="bg-white text-gray-800">

<!-- Navigation -->
<nav class="fixed w-full bg-white z-50 shadow-md py-4">
    <div class="container mx-auto px-4 flex justify-between items-center">
        <div class="flex item-left">
            <img src="assets/Image_and_Video/logo.png" alt="Logo" class="h-10 mr-2">
            <h1 class="playfair text-2xl font-bold">LuxuryStay Hotels</h1>
        </div>
        
        <div class="hidden md:flex space-x-8">
            <a href="#home" class="nav-link relative py-2">Home</a>
            <a href="#rooms" class="nav-link relative py-2">Rooms</a>
            <a href="#dining" class="nav-link relative py-2">Dining</a>
            <a href="#offers" class="nav-link relative py-2">Offers</a>
            <a href="#contact" class="nav-link relative py-2">Contact</a>
        </div>
        
        <div class="flex items-center space-x-4">
            <a href="login.jsp" class="bg-transparent border border-[#D4AF37] text-[#D4AF37] px-4 py-2 rounded hover:bg-[#D4AF37] hover:text-white transition-colors">Login</a>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<section id="home" class="relative h-screen flex items-center justify-center text-center text-white">
  <video autoplay muted loop playsinline class="absolute top-0 left-0 w-full h-full object-cover">
    <source src="assets/Image_and_Video/vedio.mp4" type="video/mp4">
  </video>
  <div class="absolute inset-0 bg-black bg-opacity-50"></div>

  <div class="relative z-10 px-6">
    <h1 class="text-6xl md:text-7xl font-bold playfair mb-6">LuxuryStay Hotels</h1>
    <p class="text-2xl md:text-3xl mb-8 font-light tracking-wide">Where Elegance Meets Comfort</p>
    <a href="reservation.jsp" class="gold-gradient text-white px-10 py-4 rounded-lg shadow-lg hover:scale-110 transition-transform duration-300 text-lg font-semibold">
      Book Your Stay
    </a>
  </div>

  <div class="absolute bottom-8 z-10 animate-bounce">
    <a href="#intro">
      <svg xmlns="http://www.w3.org/2000/svg" class="w-8 h-8 text-white" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"/>
      </svg>
    </a>
  </div>
</section>

<!-- Intro Section -->
<section id="intro" class="relative h-auto flex flex-col md:flex-row items-center justify-center px-10 gap-12 py-16">
  <div class="w-full md:w-1/2 flex justify-center">
    <img src="assets/Image_and_Video/Welcome1.jpg" alt="Welcome" class="rounded-2xl shadow-2xl max-h-[500px] object-cover">
  </div>

  <div class="w-full md:w-1/2 text-center md:text-left">
    <h2 class="playfair text-5xl font-bold mb-6 leading-snug">
      Welcome to <span class="text-yellow-600">LuxuryStay</span>  
      <br><span class="text-gray-800">Where Elegance Meets Comfort</span>
    </h2>
    <p class="text-lg leading-relaxed mb-6 max-w-xl">
      Step into a world of refined indulgence at <b>Hotel LuxuryStay</b>, your sanctuary of sophistication and serenity. 
      Nestled in the heart of the city, our five-star retreat blends timeless elegance with modern amenities to offer an unforgettable experience.  
    </p>
    <p class="text-lg leading-relaxed mb-6 max-w-xl">
      From plush rooms and gourmet dining to rejuvenating spa treatments and personalized concierge services, every detail is crafted to perfection. 
      Discover the art of fine living—only at Hotel LuxuryStay.
    </p>
    <a href="reservation.jsp" class="gold-gradient text-white px-10 py-4 rounded-lg shadow-lg hover:scale-110 transition-transform duration-300 text-lg font-semibold">
      Reserve Now
    </a>
  </div>
</section>

<!-- Rooms Section -->
<section id="rooms" class="py-16 bg-gray-50">
  <div class="container mx-auto px-4">
    <h2 class="playfair text-3xl font-bold text-center mb-10">Our Rooms</h2>
    <div class="grid md:grid-cols-3 gap-8">
      <div class="hotel-card bg-white rounded-lg overflow-hidden shadow-lg">
        <img src="assets/Image_and_Video/room2.jpg" alt="Room" class="w-full h-48 object-cover">
        <div class="p-6">
          <h3 class="text-xl font-semibold mb-2">Deluxe Room</h3>
          <p class="text-gray-600 mb-4">Spacious and comfortable with a great city view.</p>
          <a href="reservation.jsp" class="text-[#D4AF37] font-medium hover:underline">Book Now</a>
        </div>
      </div>
      <div class="hotel-card bg-white rounded-lg overflow-hidden shadow-lg">
        <img src="assets/Image_and_Video/room.jpg" alt="Suite" class="w-full h-48 object-cover">
        <div class="p-6">
          <h3 class="text-xl font-semibold mb-2">Executive Suite</h3>
          <p class="text-gray-600 mb-4">Luxury suite with separate living area and premium amenities.</p>
          <a href="reservation.jsp" class="text-[#D4AF37] font-medium hover:underline">Book Now</a>
        </div>
      </div>
      <div class="hotel-card bg-white rounded-lg overflow-hidden shadow-lg">
        <img src="assets/Image_and_Video/Suite-Pool-Access.jpg" alt="Villa" class="w-full h-48 object-cover">
        <div class="p-6">
          <h3 class="text-xl font-semibold mb-2">Private Villa</h3>
          <p class="text-gray-600 mb-4">Ultimate privacy and luxury with private pool access.</p>
          <a href="reservation.jsp" class="text-[#D4AF37] font-medium hover:underline">Book Now</a>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- Offers Section -->
<section id="offers" class="py-20 bg-white">
  <div class="container mx-auto px-6 text-center">
    <h2 class="playfair text-4xl font-bold mb-6">🌟 Exclusive Offers</h2>
    <p class="text-gray-600 mb-12 max-w-2xl mx-auto">
      Enjoy special discounts, seasonal packages, and our <b>LuxuryStay Membership Program</b>—designed to make every stay unforgettable.
    </p>
    <div class="relative bg-gray-50 rounded-2xl shadow-lg p-8 mb-12 max-w-4xl mx-auto text-left">
      <h3 class="text-2xl font-semibold mb-4">💎 LuxuryStay Membership</h3>
      <p class="text-gray-600 mb-6">
        Unlock privileges like <b>20% off year-round</b>, complimentary breakfast, spa access, flexible check-ins, and more.  
        Because at LuxuryStay, membership means more than just a room—it’s your passport to unforgettable moments.
      </p>
    </div>
    <div class="grid grid-cols-1 md:grid-cols-3 gap-8 mb-12">
      <div class="p-6 bg-gray-50 rounded-xl shadow hover:shadow-lg transition">
        <h4 class="text-xl font-semibold mb-2">🍷 Romantic Escape</h4>
        <p class="text-gray-600">Couple’s retreat with candlelight dinner & spa.</p>
      </div>
      <div class="p-6 bg-gray-50 rounded-xl shadow hover:shadow-lg transition">
        <h4 class="text-xl font-semibold mb-2">🏖️ Weekend Getaway</h4>
        <p class="text-gray-600">Special weekend packages with up to 15% off.</p>
      </div>
      <div class="p-6 bg-gray-50 rounded-xl shadow hover:shadow-lg transition">
        <h4 class="text-xl font-semibold mb-2">👨‍👩‍👧 Family Stay</h4>
        <p class="text-gray-600">Kids stay & dine free on select bookings.</p>
      </div>
    </div>
  </div>
</section>

<!-- Footer -->
<footer class="bg-[#1c1c4d] text-gray-200 py-12">
  <div class="container mx-auto px-6 grid grid-cols-1 md:grid-cols-4 gap-10">
    <div>
      <h3 class="text-lg font-semibold text-yellow-500 mb-4">About Us</h3>
      <ul class="space-y-2">
        <li><a href="about.jsp" class="hover:text-yellow-400">Our Story</a></li>
        <li><a href="awards.jsp" class="hover:text-yellow-400">Awards</a></li>
        <li><a href="careers.jsp" class="hover:text-yellow-400">Careers</a></li>
        <li><a href="contact.jsp" class="hover:text-yellow-400">Contact Us</a></li>
      </ul>
    </div>
    <div>
      <h3 class="text-lg font-semibold text-yellow-500 mb-4">More</h3>
      <ul class="space-y-2">
        <li><a href="giftcard.jsp" class="hover:text-yellow-400">Gift Card</a></li>
        <li><a href="membership.jsp" class="hover:text-yellow-400">Membership</a></li>
        <li><a href="events.jsp" class="hover:text-yellow-400">Events & Experiences</a></li>
        <li><a href="partners.jsp" class="hover:text-yellow-400">Partners</a></li>
      </ul>
    </div>
    <div>
      <h3 class="text-lg font-semibold text-yellow-500 mb-4">News</h3>
      <ul class="space-y-2">
        <li><a href="press.jsp" class="hover:text-yellow-400">Press Room</a></li>
        <li><a href="upcoming.jsp" class="hover:text-yellow-400">Upcoming Hotels</a></li>
        <li><a href="media.jsp" class="hover:text-yellow-400">News & Media</a></li>
      </ul>
    </div>
    <div>
      <h3 class="text-lg font-semibold text-yellow-500 mb-4">Subscribe</h3>
      <p class="text-sm mb-4">Get the latest stories and inspirations from LuxuryStay, right in your inbox.</p>
      <form class="flex mb-4">
        <input type="email" placeholder="Enter email" class="w-full px-3 py-2 rounded-l-md text-black focus:outline-none">
        <button type="submit" class="bg-yellow-500 px-4 rounded-r-md hover:bg-yellow-600">Submit</button>
      </form>
      <div class="flex space-x-4 mt-6">
        <a href="#" class="hover:text-yellow-400"><i class="fab fa-facebook text-xl"></i></a>
        <a href="#" class="hover:text-yellow-400"><i class="fab fa-instagram text-xl"></i></a>
        <a href="#" class="hover:text-yellow-400"><i class="fab fa-youtube text-xl"></i></a>
      </div>
    </div>
  </div>
  <div class="mt-10 border-t border-gray-600 pt-6 text-center text-sm text-gray-400">
    <p>© 2025 LuxuryStay Hotels & Resorts</p>
    <div class="mt-2 space-x-4">
      <a href="privacy.jsp" class="hover:text-yellow-400">Privacy Policy</a>
      <a href="terms.jsp" class="hover:text-yellow-400">Terms & Conditions</a>
      <a href="sitemap.jsp" class="hover:text-yellow-400">Sitemap</a>
    </div>
  </div>
</footer>

<script src="https://kit.fontawesome.com/yourkitid.js" crossorigin="anonymous"></script>
</body>
</html>
