<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #eef2f3;
        }
        nav {
            background-color: #2e86de;
            padding: 15px;
            text-align: center;
        }
        nav a {
            color: white;
            margin: 0 20px;
            text-decoration: none;
            font-weight: bold;
        }
        nav a:hover {
            text-decoration: underline;
        }
        .welcome {
            text-align: center;
            margin-top: 60px;
        }
    </style>
</head>
<body>

<nav>
    <a href="main.jsp">Home</a>
    <a href="view">View</a>
    <a href="search.jsp">Search</a>
    <a href="orders.jsp">My Orders</a>
    <a href="logout.jsp">Logout</a>
</nav>
</body>
</html>