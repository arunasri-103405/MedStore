<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Us - Medical Store</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #e3f2fd, #ffffff);
            margin: 0;
            padding: 0;
            animation: fadeInBody 1.5s ease;
        }

        @keyframes fadeInBody {
            from { opacity: 0; transform: scale(0.98); }
            to { opacity: 1; transform: scale(1); }
        }

  
        .navbar {
            background-color: rgba(255, 255, 255, 0.9);
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            backdrop-filter: blur(10px);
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
            position: relative;
            transition: color 0.3s;
        }

        .navbar ul li a::after {
            content: '';
            position: absolute;
            width: 0%;
            height: 2px;
            bottom: -4px;
            left: 0;
            background-color: #0072ff;
            transition: 0.4s ease;
        }

        .navbar ul li a:hover::after {
            width: 100%;
        }

        .navbar ul li a:hover {
            color: #0072ff;
        }
        .container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 30px;
            background-color: #fefefe;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            animation: zoomIn 0.8s ease-in-out;
        }

        h2 {
            color: #2e86de;
            margin-bottom: 20px;
            text-align: center;
            animation: fadeInText 1s ease;
        }

        .store-info {
            font-size: 18px;
            line-height: 1.7;
            color: #333;
            margin-bottom: 30px;
            text-align: center;
            animation: fadeInText 1.2s ease;
        }

        .branches {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 20px;
        }

        .branch {
            background-color: #eaf3fc;
            border: 1px solid #c9e1f2;
            border-radius: 10px;
            padding: 20px;
            transition: transform 0.4s, box-shadow 0.3s;
            animation: slideUp 0.6s ease forwards;
        }

        .branch:hover {
            transform: translateY(-5px) scale(1.02);
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
        }

        .branch h4 {
            margin-bottom: 10px;
            color: #2e86de;
        }

        .branch p {
            margin: 5px 0;
            color: #333;
        }

        @keyframes fadeInText {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes slideDown {
            from { transform: translateY(-100%); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        @keyframes zoomIn {
            from { transform: scale(0.9); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        @media screen and (max-width: 600px) {
            nav {
                flex-direction: column;
                gap: 10px;
            }
        }
    </style>
</head>
<body>

 <!-- Navigation Bar -->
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

<div class="container">
    <h2>Contact Us</h2>
    <div class="store-info">
        <p><strong>Medistore</strong> is your trusted destination for quality medicines and healthcare products. We serve thousands of customers daily with safe, reliable, and on-time deliveries.</p>
        <p>If you need support, have questions about your orders, or want to reach out to one of our branches, check the contact details below.</p>
    </div>

    <div class="branches">
        <div class="branch">
            <h4>Head Office - Mumbai</h4>
            <p><strong>Phone:</strong> +91 9876543210</p>
            <p><strong>Email:</strong> support@medistore.com</p>
            <p><strong>Address:</strong> 101 Health Street, Andheri East, Mumbai - 400069</p>
        </div>

        <div class="branch">
            <h4>Bangalore Branch</h4>
            <p><strong>Phone:</strong> +91 9812345672</p>
            <p><strong>Email:</strong> bangalore@medistore.com</p>
            <p><strong>Address:</strong> 3rd Floor, MedTech Tower, Indiranagar, Bangalore - 560038</p>
        </div>

        <div class="branch">
            <h4>Chennai Branch</h4>
            <p><strong>Phone:</strong> +91 9801234567</p>
            <p><strong>Email:</strong> chennai@medistore.com</p>
            <p><strong>Address:</strong> 8, Pharmacy Street, T. Nagar, Chennai - 600017</p>
        </div>
    </div>
</div>

</body>
</html>
