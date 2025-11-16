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
            background: linear-gradient(to right, #dfe9f3, #ffffff);
            animation: fadeIn 1s ease-in;
        }
        nav {
            background-color: #2e86de;
            padding: 20px;
            display: flex;
            justify-content: center;
            gap: 30px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            animation: slideDown 1s ease-in-out;
        }
        nav a {
            color: white;
            font-size: 18px;
            text-decoration: none;
            font-weight: 600;
            transition: transform 0.3s, background-color 0.3s;
            padding: 8px 14px;
            border-radius: 6px;
        }
        nav a:hover {
            background-color: #145ea8;
            transform: scale(1.1);
        }
        .welcome {
            text-align: center;
            margin-top: 80px;
            animation: zoomIn 1s ease-in-out;
        }
        .welcome h2 {
            font-size: 36px;
            color: #2e86de;
            margin-bottom: 15px;
        }
        .welcome p {
            font-size: 18px;
            color: #333;
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        @keyframes slideDown {
            from { transform: translateY(-100%); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        @keyframes zoomIn {
            from { transform: scale(0.8); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }
    </style>
</head>
<body>

<nav>
    <a href="main.jsp">Home</a>
    <a href="view.jsp">View</a>
    <a href="search.jsp">Search</a>
    <a href="orders.jsp">My Orders</a>
    <a href="logout.jsp">Logout</a>
</nav>

<div class="welcome">
    <h2>Welcome to Medical Store!</h2>
    <p> <strong><%= userEmail %></strong></p>
    <p>Use the navigation above to explore your options.</p>
</div>

</body>
</html>
