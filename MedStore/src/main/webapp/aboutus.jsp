<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Medical Store - About Us</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #e3f2fd, #ffffff);
            font-family: 'Segoe UI', sans-serif;
        }

        /* Navbar Styles */
        .navbar {
            background-color: #ffffff;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .navbar .logo {
            font-size: 24px;
            font-weight: bold;
            color: #0072ff;
        }

        .navbar ul {
            list-style: none;
            margin: 0;
            padding: 0;
            display: flex;
        }

        .navbar ul li {
            margin: 0 15px;
        }

        .navbar ul li a {
            text-decoration: none;
            color: #333;
            font-weight: bold;
            transition: all 0.3s ease-in-out;
        }

        .navbar ul li a:hover {
            color: #0072ff;
            text-shadow: 0 0 8px #0072ff;
        }

        /* About Section */
        .about-section {
            padding: 60px 20px;
            text-align: center;
        }

        .about-section h1 {
            color: #0072ff;
            font-size: 36px;
            margin-bottom: 20px;
            animation: fadeInDown 1s ease;
        }

        .about-section p {
            font-size: 18px;
            color: #444;
            max-width: 800px;
            margin: 0 auto 40px;
            animation: fadeIn 1.2s ease;
        }

        /* Card Container */
        .card-container {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 30px;
            padding: 20px;
        }

        .card {
            width: 300px;
            background: #ffffff;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            padding: 25px;
            transition: transform 0.4s ease, box-shadow 0.4s;
            cursor: pointer;
            animation: floatUp 1s ease forwards;
        }

        .card:hover {
            transform: translateY(-10px) scale(1.03);
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
        }

        .card h3 {
            color: #0072ff;
            font-size: 22px;
            margin-bottom: 10px;
        }

        .card p {
            color: #555;
            font-size: 16px;
        }

        /* Animations */
        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes floatUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <div class="logo">MediStore</div>
    <ul>
        <li><a href="index.jsp">Home</a></li>
        <li><a href="register.jsp">Register</a></li>
        <li><a href="login.jsp">Login</a></li>
        <li><a href="aboutus.jsp">About Us</a></li>
        <li><a href="contactus.jsp">Contact Us</a></li>
        <li><a href="logout.jsp">Logout</a></li>
    </ul>
</div>

<!-- About Section -->
<div class="about-section">
    <h1>Welcome to MediStore</h1>
    <p>
        MediStore is your one-stop solution for ordering medicines and healthcare products online. 
        Our mission is to provide affordable, authentic, and timely delivery of essential medicines 
        to both customers and healthcare providers.
    </p>

    <div class="card-container">
        <div class="card">
            <h3>Our Vision</h3>
            <p>To make healthcare accessible and convenient through digital innovation and personalized services.</p>
        </div>
        <div class="card">
            <h3>Our Mission</h3>
            <p>Delivering quality medicines and excellent support with transparency, trust, and care.</p>
        </div>
        <div class="card">
            <h3>Why Choose Us</h3>
            <p>Quick delivery, 24/7 support, certified pharmacists, and verified products to serve you better.</p>
        </div>
    </div>
</div>

</body>
</html>
