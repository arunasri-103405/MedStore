<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Medicine" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Medicines - Medical Store</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }
        body {
            background-image: url('https://images.pexels.com/photos/139398/thermometer-headache-pain-pills-139398.jpeg?cs=srgb&dl=pexels-pixabay-139398.jpg&fm=jpg');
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
            transition: transform 0.3s, background-color 0.3s;
            padding: 8px 14px;
            border-radius: 6px;
        }
        nav a:hover {
            background-color: #145ea8;
            transform: scale(1.1);
        }

        center {
            margin-top: 40px;
            animation: zoomIn 1s ease-in-out;
        }

        table {
            background-color: rgba(255, 255, 255, 0.95);
            border-collapse: collapse;
            width: 90%;
            max-width: 1200px;
            box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.3);
            border-radius: 10px;
            overflow: hidden;
        }
        th {
            background-color: #007bff;
            color: white;
            padding: 12px;
            text-align: center;
            font-size: 16px;
        }
        td {
            padding: 10px;
            text-align: center;
            font-size: 14px;
            color: #333;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        tr:nth-child(odd) {
            background-color: #ffffff;
        }
        tr:hover {
            background-color: #d1ecf1;
            cursor: pointer;
        }
        a.action-btn {
            text-decoration: none;
            font-weight: bold;
            color: white;
            background-color: #28a745;
            padding: 5px 10px;
            border-radius: 5px;
            transition: 0.3s;
        }
        a.action-btn:hover {
            background-color: #218838;
        }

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
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Band</th>
                <th>Category</th>
                <th>Description</th>
                <th>Price</th>
                <th>Stock</th>
                <th>Expiry Date</th>
                <th colspan="2">Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            List<Medicine> medicineList = (List<Medicine>) request.getAttribute("medicineList");
            if (medicineList != null && !medicineList.isEmpty()) {
                for (Medicine med : medicineList) {
        %>
            <tr>
                <td><%= med.getMedicineId() %></td>
                <td><%= med.getName() %></td>
                <td><%= med.getBrand() %></td>
                <td><%= med.getCategory() %></td>
                <td><%= med.getDescription() %></td>
                <td>₹<%= med.getPrice() %></td>
                <td><%= med.getStockQuantity() %></td>
                <td><%= med.getExpiryDate() %></td>
                
                <td><a href="update?medicineId=<%= med.getMedicineId() %>"class="action-btn">Update</a></td>
                

                <td><a href="delete?medicineId=<%= med.getMedicineId() %>" class="action-btn" style="background-color: #dc3545;">Delete</a></td>
            </tr>
        <%
                }
            } else {
        %>
            <tr><td colspan="10" style="text-align:center;">No medicine data found.</td></tr>
        <%
            }
        %>
        </tbody>
    </table>
</center>

</body>
</html>
