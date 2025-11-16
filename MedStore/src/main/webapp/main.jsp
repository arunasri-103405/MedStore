<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    HttpSession session1 = request.getSession(false);
    String userEmail = (String) session1.getAttribute("email");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Home - Medical Store</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #f0f4f8, #ffffff);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            animation: fadeIn 1s ease-in-out;
        }
        nav {
            background: #2e86de;
            padding: 20px 0;
            display: flex;
            justify-content: center;
            gap: 35px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            animation: slideDown 1s ease;
            z-index: 1000;
        }
        nav a {
            color: white;
            font-size: 18px;
            font-weight: 600;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 8px;
            transition: background-color 0.3s ease, transform 0.3s ease;
        }
        nav a:hover {
            background-color: #1b4f93;
            transform: scale(1.1);
        }

        .hero {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 60px 20px;
            text-align: center;
            background: url('img/medicine-bg.png') no-repeat center center/cover;
            color: #fff;
            animation: zoomIn 1.2s ease;
            position: relative;
        }
        .overlay {
            position: absolute;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background-color: rgba(46, 134, 222, 0.6);
            z-index: 0;
        }
        .welcome-box {
            z-index: 1;
            max-width: 700px;
            background: rgba(0, 0, 0, 0.5);
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
            backdrop-filter: blur(8px);
        }
        .welcome-box h2 {
            font-size: 42px;
            margin-bottom: 20px;
            color: #ffe600;
        }
        .welcome-box p {
            font-size: 18px;
            margin-top: 10px;
            line-height: 1.6;
        }
        .welcome-box strong {
            color: #fff;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        @keyframes slideDown {
            from { transform: translateY(-50px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
        @keyframes zoomIn {
            from { transform: scale(0.9); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }

        @media screen and (max-width: 768px) {
            nav {
                flex-direction: column;
                gap: 10px;
                padding: 10px;
            }
            .welcome-box h2 {
                font-size: 28px;
            }
            .welcome-box p {
                font-size: 16px;
            }
        }
    </style>
</head>
<body>

<nav>
    <a href="main.jsp">Home</a>
    <a href="add.jsp">Add</a>
    <a href="view">View</a>
    <a href="search.jsp">Search</a>
    <a href="logout.jsp">Logout</a>
</nav>

<div class="hero">
    <div class="overlay"></div>
    <div class="welcome-box">
        <h2>Welcome to Medical Store!</h2>
        <p><strong><%= userEmail %></strong></p>
        <p>Thank you for using our platform. You can manage and explore medicines using the options above.</p>
    </div>
</div>

</body>
</html>
