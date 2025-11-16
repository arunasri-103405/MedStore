<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Medicine" %>

<%
    Medicine medicine = (Medicine) request.getAttribute("medicine");
    String status = (String) request.getAttribute("status");
%>

<html>
<head>
    <title>Update Medicine</title>
    <style>
        * { box-sizing: border-box; }
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            background-image: url('img/add.png');
            background-size: cover;
            background-attachment: fixed;
            background-position: center;
            color: white;
            animation: fadeIn 1s ease;
        }
        nav {
            background-color: rgba(46, 134, 222, 0.95);
            padding: 15px;
            text-align: center;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        }
        nav a {
            color: white;
            margin: 0 15px;
            text-decoration: none;
            font-weight: bold;
            font-size: 18px;
            padding: 10px 18px;
            border-radius: 8px;
            transition: all 0.3s ease;
        }
        nav a:hover {
            background-color: #145ea8;
            transform: scale(1.1);
            box-shadow: 0 0 10px #1b6ec2;
        }
        .container {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 90vh;
            padding: 20px;
        }
        form {
            background: rgba(0, 0, 0, 0.65);
            backdrop-filter: blur(12px);
            padding: 30px 40px;
            border-radius: 15px;
            width: 100%;
            max-width: 600px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.5);
            animation: zoomIn 0.6s ease;
        }
        table {
            width: 100%;
            color: white;
        }
        td {
            padding: 10px;
        }
        h3 {
            color: #ffe600;
            text-align: center;
            margin-bottom: 15px;
        }
        input, textarea {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: none;
            background-color: rgba(255, 255, 255, 0.2);
            color: white;
            font-size: 15px;
            transition: 0.3s ease;
        }
        input:focus, textarea:focus {
            outline: none;
            box-shadow: 0 0 10px #46a1ff;
            background-color: rgba(255, 255, 255, 0.25);
        }
        input[type="submit"] {
            background: linear-gradient(45deg, #ffc107, #e0a800);
            color: white;
            padding: 12px;
            font-weight: bold;
            font-size: 16px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
        }
        input[type="submit"]:hover {
            background: linear-gradient(45deg, #e0a800, #c69500);
            transform: translateY(-2px);
            box-shadow: 0 0 15px #e0a800;
        }
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        @keyframes zoomIn {
            from { transform: scale(0.9); opacity: 0; }
            to { transform: scale(1); opacity: 1; }
        }
        @media only screen and (max-width: 600px) {
            form { padding: 20px; }
            nav a { display: block; margin: 8px 0; }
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

<div class="container">
    <form action="update" method="post">
        <table>

            <% if (status != null) { %>
                <tr>
                    <td colspan="2">
                        <h3><%= status %></h3>
                    </td>
                </tr>
            <% } %>

            <tr>
                <td>Enter Medicine ID:</td>
                <td><input type="number" name="medicineId" value="<%= medicine != null ? medicine.getMedicineId() : "" %>" readonly></td>
            </tr>
            <tr>
                <td>Enter Name:</td>
                <td><input type="text" name="name" value="<%= medicine != null ? medicine.getName() : "" %>" required></td>
            </tr>
            <tr>
                <td>Enter Brand:</td>
                <td><input type="text" name="brand" value="<%= medicine != null ? medicine.getBrand() : "" %>" required></td>
            </tr>
            <tr>
                <td>Enter Category:</td>
                <td><input type="text" name="category" value="<%= medicine != null ? medicine.getCategory() : "" %>" required></td>
            </tr>
            <tr>
                <td>Enter Description:</td>
                <td><textarea name="description" rows="4" required><%= medicine != null ? medicine.getDescription() : "" %></textarea></td>
            </tr>
            <tr>
                <td>Enter Price:</td>
                <td><input type="number" name="price" value="<%= medicine != null ? medicine.getPrice() : "" %>" required></td>
            </tr>
            <tr>
                <td>Enter Stock Quantity:</td>
                <td><input type="number" name="stockQuantity" value="<%= medicine != null ? medicine.getStockQuantity() : "" %>" required></td>
            </tr>
            <tr>
                <td>Enter Expiry Date:</td>
                <td><input type="date" name="expiryDate" value="<%= medicine != null ? medicine.getExpiryDate() : "" %>" required></td>
            </tr>
            <tr>
                <td colspan="2" align="center">
                    <input type="submit" value="Update Medicine">
                </td>
            </tr>
        </table>
    </form>
</div>

</body>
</html>
