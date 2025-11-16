<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>


<!DOCTYPE html>
<html>

    
<body>
    <h2>Delete Medicine</h2>
    
    <% String status = (String) request.getAttribute("status"); %>
    <% if (status != null) { %>
        <p style="color: red;"><%= status %></p>
    <% } %>

    <form action="delete" method="get">
        <label for="medicineId"></label>
        <input type="number" name="medicineId" required>
        <button type="submit">Delete</button>
    </form>

   
    
</body>
</html>
