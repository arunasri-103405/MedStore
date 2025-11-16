<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Search Medicine - Medical Store</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            background-image: url('https://media.istockphoto.com/id/1491276743/photo/side-view-of-a-male-hands-searching-for-something-from-the-drawer-working-as-a-pharmacist.jpg?s=612x612&w=0&k=20&c=Hd9YJcXnsWznQggKadeN-_NwTvpBvynC2r2D-O5_xW4=');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            font-family: 'Segoe UI', sans-serif;
            animation: fadeIn 1s ease-in;
        }

        nav {
            background-color: #2e86de;
            padding: 15px;
            text-align: center;
            animation: slideDown 1s ease-in-out;
        }

        nav a {
            color: white;
            margin: 0 20px;
            text-decoration: none;
            font-weight: bold;
            font-size: 18px;
            padding: 8px 14px;
            border-radius: 6px;
            transition: background-color 0.3s, transform 0.3s;
        }

        nav a:hover {
            background-color: #145ea8;
            transform: scale(1.1);
        }

        center {
            margin-top: 60px;
            animation: zoomIn 1s ease-in-out;
        }

        h2, h3 {
            color: white;
            text-shadow: 1px 1px 5px black;
            margin-bottom: 15px;
        }

        form {
            background-color: rgba(255, 255, 255, 0.9);
            padding: 25px;
            border-radius: 10px;
            display: inline-block;
            box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.4);
        }

        input[type="number"] {
            padding: 10px;
            width: 220px;
            font-size: 16px;
            border-radius: 5px;
            border: 1px solid #ccc;
            margin-right: 10px;
            outline: none;
        }

        input[type="submit"] {
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #218838;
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
            from { transform: scale(0.9); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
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

<center>
    <h2>Search Medicine by ID</h2>
    <form action="search" method="get">
        <input type="number" name="query" placeholder="Enter medicine ID" required>
        <input type="submit" value="Search">
    </form>

    <br><br>
    <h3>Result:</h3>

<%@ page import="com.model.Medicine" %>
<%
    Medicine med = (Medicine) request.getAttribute("medicine");
    if (med != null) {
%>
    <table border="1" style="margin-top: 20px; background-color: white; border-collapse: collapse;">
        <tr><th>ID</th><td><%= med.getMedicineId() %></td></tr>
        <tr><th>Name</th><td><%= med.getName() %></td></tr>
        <tr><th>Brand</th><td><%= med.getBrand() %></td></tr>
        <tr><th>Category</th><td><%= med.getCategory() %></td></tr>
        <tr><th>Description</th><td><%= med.getDescription() %></td></tr>
        <tr><th>Price</th><td>₹<%= med.getPrice() %></td></tr>
        <tr><th>Stock</th><td><%= med.getStockQuantity() %></td></tr>
        <tr><th>Expiry</th><td><%= med.getExpiryDate() %></td></tr>
    </table>
<%
    } else if (request.getParameter("query") != null) {
%>
    <p style="color: red;">No medicine found with that ID.</p>
<%
    }
%>

</center>

</body>
</html>   