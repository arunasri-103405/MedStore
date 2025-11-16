<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Medical Store | Home</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;700&display=swap" rel="stylesheet">

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
        }

        header {
            background: white;
            padding: 15px 50px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
        }

        .logo {
            font-size: 30px;
            font-weight: 800;
            color: #007bff;
        }

        nav {
            float: right;
        }

        nav a {
            margin: 0 15px;
            text-decoration: none;
            font-size: 18px;
            color: #444;
            transition: 0.3s;
            position: relative;
        }

        nav a:hover {
            color: #00bcd4;
        }

        nav a::after {
            content: "";
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0%;
            height: 2px;
            background: #00bcd4;
            transition: 0.3s;
        }

        nav a:hover::after {
            width: 100%;
        }

        .carousel,
        .carousel-inner,
        .carousel-item,
        .carousel-item img {
            height: 100vh;
            width: 100%;
        }

        .carousel-item img {
            object-fit: cover;
        }

        .carousel-caption-custom {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: rgba(0, 0, 0, 0.5);
            padding: 40px;
            border-radius: 10px;
            color: #fff;
            text-align: center;
            backdrop-filter: blur(5px);
            animation: fadeIn 1s ease-in-out;
        }

        .carousel-caption-custom h1 {
            font-size: 48px;
            font-weight: bold;
            color: #fff;
            text-shadow: 0 0 10px #00ffff;
            transition: 0.3s ease;
        }

        .carousel-caption-custom h1:hover {
            transform: scale(1.05);
            color: #00eaff;
        }

        .carousel-caption-custom p {
            font-size: 20px;
            margin-top: 15px;
        }

        .carousel-caption-custom a {
            margin-top: 25px;
            display: inline-block;
            padding: 12px 30px;
            background-color: #00bcd4;
            border-radius: 30px;
            font-size: 18px;
            color: white;
            text-decoration: none;
            transition: 0.3s ease;
        }

        .carousel-caption-custom a:hover {
            background: #00e6ff;
            color: #000;
            box-shadow: 0 0 15px #00e6ff;
        }

        @keyframes fadeIn {
            0% { opacity: 0; transform: translate(-50%, -60%); }
            100% { opacity: 1; transform: translate(-50%, -50%); }
        }

        .carousel-wrapper {
            padding-top: 80px;
        }
    </style>
</head>
<body>

<header>
    <div class="logo">Medi<span style="color:#20b2aa;">Store</span></div>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="register.jsp">Register</a>
        <a href="login.jsp">Login</a>
        <a href="aboutus.jsp">About Us</a>
        <a href="contactus.jsp">Contact Us</a>
        
    </nav>
</header>

<div class="carousel-wrapper">
    <div id="mainCarousel" class="carousel slide" data-bs-ride="carousel" data-bs-interval="2500">
        <div class="carousel-inner">
            <!-- Slide 1 -->
            <div class="carousel-item active">
                <img src="img/banner1.png">
                <div class="carousel-caption-custom">
                    <h1>Your Trusted Medical Partner</h1>
                    <p>We bring essential medicines closer to your doorstep, with care and accuracy.</p>
                    <a href="store.jsp">Visit Store</a>
                </div>
            </div>

            <!-- Slide 2 -->
            <div class="carousel-item">
                <img src="img/banner2.png">
                <div class="carousel-caption-custom">
                    <h1>Fast Delivery & Expert Service</h1>
                    <p>Serving you with reliable delivery and dedicated support.</p>
                    <a href="aboutus.jsp">Know Us</a>
                </div>
            </div>

            <!-- Slide 3 -->
            <div class="carousel-item">
                <img src="img/add.png">
                <div class="carousel-caption-custom">
                    <h1>Join Thousands of Happy Users</h1>
                    <p>Be a part of our growing family. Your health, our mission.</p>
                    <a href="register.jsp">Register Now</a>
                </div>
            </div>

            <!-- Slide 4: NEW & ATTRACTIVE -->
            <div class="carousel-item">
                <img src="https://images.pexels.com/photos/4492093/pexels-photo-4492093.jpeg?auto=compress&cs=tinysrgb&w=600" alt="Slide 4">
                <div class="carousel-caption-custom">
                    <h1 style="color:#ffe600;">24x7 Health Access</h1>
                    <p>Empowering you with non-stop access to quality medicines and support.</p>
                    <a href="contactus.jsp">Contact Us</a>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
