<?php
// Start session to track user state
session_start();

// Output the HTML content
echo '<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BizTrack - Business Management Solution</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-white text-gray-900 font-sans overflow-x-hidden">
    <header class="relative z-10 bg-white text-gray-900 py-5 shadow-sm">
        <nav class="flex justify-between items-center max-w-7xl mx-auto px-6">
            <div class="logo h-12">
                <img src="https://via.placeholder.com/150x50/ffffff/2563eb?text=BizTrack+Logo" alt="BizTrack Logo" class="h-full w-auto">
            </div>
            <div class="nav-links flex space-x-8">
                <a href="#about" class="text-gray-700 no-underline transition-colors duration-300 hover:text-blue-600">About</a>
                <a href="/BizTrack_Project/customer/login.php" class="bg-blue-600 text-white px-5 py-2 rounded-lg font-semibold transition-all duration-300 hover:bg-blue-700 hover:-translate-y-1 no-underline">Login</a>
                <a href="signup.php" class="bg-white text-blue-600 border border-blue-600 px-5 py-2 rounded-lg font-semibold transition-all duration-300 hover:bg-blue-50 hover:-translate-y-1 no-underline">Sign Up</a>
            </div>
        </nav>
    </header>

    <section class="relative z-10 bg-gradient-to-br from-blue-50 to-white text-gray-900 py-24 px-6 text-center">
        <div class="max-w-4xl mx-auto">
            <h1 class="text-5xl md:text-7xl font-bold mb-6 bg-gradient-to-r from-blue-600 to-blue-800 bg-clip-text text-transparent">Track Your Business</h1>
            <p class="text-xl md:text-2xl mb-10 max-w-2xl mx-auto text-gray-600 leading-relaxed">Streamline your laundry and milktea operations with real-time tracking and management tools.</p>
            <div class="mb-12">
                <h3 class="text-2xl font-semibold mb-6 text-gray-800">Our Main Services:</h3>
                <div class="flex justify-center flex-wrap gap-6">
                    <div class="bg-white shadow-lg border border-gray-200 p-6 rounded-xl text-center min-w-[200px] hover:shadow-xl transition-all duration-300 hover:-translate-y-1">
                        <div class="text-4xl mb-3">🧺</div>
                        <h4 class="text-lg font-semibold mb-2 text-gray-800">Laundry Services</h4>
                        <p class="text-sm text-gray-600">Washing, Drying, Folding & Delivery</p>
                    </div>
                    <div class="bg-white shadow-lg border border-gray-200 p-6 rounded-xl text-center min-w-[200px] hover:shadow-xl transition-all duration-300 hover:-translate-y-1">
                        <div class="text-4xl mb-3">🍵</div>
                        <h4 class="text-lg font-semibold mb-2 text-gray-800">Milktea Services</h4>
                        <p class="text-sm text-gray-600">Order Tracking & Inventory</p>
                    </div>
                </div>
            </div>
            <div class="flex justify-center gap-4">
                <a href="signup.php" class="bg-blue-600 text-white px-8 py-4 rounded-lg font-semibold text-lg transition-all duration-300 hover:bg-blue-700 hover:-translate-y-1 hover:shadow-lg">Get Started</a>
                <a href="/BizTrack_Project/customer/login.php" class="bg-white text-blue-600 border-2 border-blue-600 px-8 py-4 rounded-lg font-semibold text-lg transition-all duration-300 hover:bg-blue-50 hover:-translate-y-1">Login</a>
            </div>
        </div>
    </section>

    <section class="py-16 px-6 bg-gray-50" id="services">
        <div class="max-w-6xl mx-auto">
            <h2 class="text-center mb-12 text-4xl font-bold text-gray-800">Our Services</h2>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
                <div class="bg-white p-8 rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 hover:-translate-y-2 border border-gray-100">
                    <div class="text-5xl mb-4">🧺</div>
                    <h3 class="text-2xl font-semibold mb-4 text-gray-800">Laundry Shop Services</h3>
                    <p class="text-gray-600 mb-6 leading-relaxed"><strong>Washing:</strong> Professional cleaning using premium, fabric-safe detergents.<br>
                    <strong>Drying:</strong> Efficient drying to ensure clothes are ready quickly.<br>
                    <strong>Folding:</strong> Neat folding and packaging for pickup.<br>
                    Track your laundry orders from washing to delivery.</p>
                    <a href="customer/laundry-tracker.php" class="inline-block bg-blue-600 text-white px-6 py-3 rounded-lg font-semibold hover:bg-blue-700 transition-colors">Track Laundry</a>
                </div>
                <div class="bg-white p-8 rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 hover:-translate-y-2 border border-gray-100">
                    <div class="text-5xl mb-4">🍵</div>
                    <h3 class="text-2xl font-semibold mb-4 text-gray-800">Milktea Shop Services</h3>
                    <p class="text-gray-600 mb-6 leading-relaxed">Track orders, manage inventory, and monitor customer preferences for your milktea business.<br>
                    From order placement to delivery, keep everything organized.</p>
                    <a href="customer/milktea-tracker.php" class="inline-block bg-blue-600 text-white px-6 py-3 rounded-lg font-semibold hover:bg-blue-700 transition-colors">Track Milktea</a>
                </div>
            </div>
        </div>
    </section>

    <section class="bg-blue-600 py-16 px-6 text-center text-white">
        <div class="max-w-4xl mx-auto">
            <h2 class="text-4xl font-bold mb-6">Ready to transform your business?</h2>
            <p class="text-xl mb-8 opacity-90">Perfect for small businesses and startups</p>
            <a href="signup.php" class="inline-block bg-white text-blue-600 px-8 py-4 rounded-lg font-semibold text-lg transition-all duration-300 hover:bg-gray-100 hover:-translate-y-1 hover:shadow-lg">Sign Up Now</a>
        </div>
    </section>

    <footer class="bg-gray-900 text-center py-8 text-white">
        <p class="text-gray-400">&copy; 2026 BizTrack. All rights reserved.</p>
    </footer>
</body>
</html>';