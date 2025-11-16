<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Medical Store - Register</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            background: url('img/banner2.png');
            background-size: cover;
            font-family: 'Segoe UI', sans-serif;
            overflow-x: hidden;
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

        /* Animation Keyframes */
        @keyframes slideFade {
            0% {
                transform: translateY(-50px);
                opacity: 0;
            }
            100% {
                transform: translateY(0);
                opacity: 1;
            }
        }

        /* Register Container */
        .register-container {
            width: 420px;
            margin: 60px auto;
            background: rgba(255, 255, 255, 0.2);
            padding: 30px;
            border-radius: 16px;
            backdrop-filter: blur(15px);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.25);
            animation: slideFade 1s ease;
            transition: transform 0.3s ease;
        }

        .register-container:hover {
            transform: scale(1.02);
        }

        .register-container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #0072ff;
            font-size: 26px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            margin-bottom: 6px;
            color: #333;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            background: rgba(255, 255, 255, 0.9);
            transition: all 0.3s ease;
        }

       

        .form-btn {
            text-align: center;
        }

        .form-btn input {
            background: linear-gradient(to right, #0072ff, #00c6ff);
            color: white;
            padding: 10px 25px;
            border: none;
            border-radius: 25px;
            font-weight: bold;
            cursor: pointer;
            font-size: 15px;
            box-shadow: 0 4px 10px rgba(0,114,255,0.3);
            transition: transform 0.3s ease;
        }

        .form-btn input:hover {
            transform: translateY(-3px);
            background: linear-gradient(to right, #005ac1, #00aaff);
        }
        .form-group input,
.form-group select {
    width: 100%;
    padding: 12px;
    font-size: 14px;
    border: none;
    border-radius: 8px;
    box-sizing: border-box;
    background: rgba(255, 255, 255, 0.9);
    transition: all 0.3s ease;
    appearance: none;
    -webkit-appearance: none;
    -moz-appearance: none;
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

    <!-- Register Form Section -->
    <div class="register-container">
        <h2>Create an Account</h2>
        <form action='saveuser'>
        
        <%if(request.getAttribute("status") != null){ %>
						
						<h1><%=request.getAttribute("status")%></h1>
						<% } %>
						
						
            <div class="form-group">
                <label for="fullname">Full Name</label>
                <input type="text" name="name" id="fullname" required>
            </div>

            <div class="form-group">
                <label for="email">Email ID</label>
                <input type="email" name="email" id="email" required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" name="password" id="password" required>
            </div>

            <div class="form-group">
                <label for="phone num">Phone Number</label>
                <input type="text" name="phone_num" id="phone num" required>
            </div>

            <div class="form-btn">
                <input type="submit" value="Register">
            </div>
        </form>
    </div>

</body>
</html>
