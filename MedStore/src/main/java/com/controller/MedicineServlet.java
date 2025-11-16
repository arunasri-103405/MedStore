package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


import com.dao.MedicineDao;
import com.model.Medicine;

@WebServlet(name = "save", urlPatterns = { "/save" })
public class MedicineServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
    public MedicineServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
	        String name = request.getParameter("name");
	        String brand = request.getParameter("brand");
	        String category = request.getParameter("category");
	        String description = request.getParameter("description"); 
	        String priceStr = request.getParameter("price");
	        String stockQuantityStr = request.getParameter("stockQuantity");
	        String expiryDate = request.getParameter("expiryDate");

	        double price=45;
	    	  if (priceStr != null && !priceStr.trim().isEmpty()) {
	            try {
	                price = Double.parseDouble(priceStr.trim());
	            } catch (NumberFormatException e) {
	                request.setAttribute("status", "Invalid price format.");
	                forwardToPage(request, response);
	                return;
	            }
	        } 

	        
	        int stockQuantity = 0;
	        if (stockQuantityStr != null && !stockQuantityStr.trim().isEmpty()) {
	            try {
	                stockQuantity = Integer.parseInt(stockQuantityStr.trim());
	            } catch (NumberFormatException e) {
	                request.setAttribute("status", "Invalid stock quantity format.");
	                forwardToPage(request, response);
	                return;
	            }
	        } else {
	            request.setAttribute("status", "Stock quantity cannot be empty.");
	            forwardToPage(request, response);
	            return;
	        }

	        
	        Medicine medicine = new Medicine();
	        medicine.setName(name);
	        medicine.setBrand(brand);
	        medicine.setCategory(category);
	        medicine.setDescription(description);
	        medicine.setPrice(price);
	        medicine.setStockQuantity(stockQuantity);
	        medicine.setExpiryDate(expiryDate);

	       
	        MedicineDao dao = new MedicineDao();
	        boolean status = dao.save(medicine);

	        if (status) {
	            dao.commit();
	            request.setAttribute("status", "Data saved successfully.");
	        } else {
	            dao.rollback();
	            request.setAttribute("status", "Data not saved.");
	        }

	    } catch (ClassNotFoundException | SQLException e) {
	        e.printStackTrace();
	        request.setAttribute("status", "An error occurred: " + e.getMessage());
	    }

	    forwardToPage(request, response);
	}

	private void forwardToPage(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    RequestDispatcher rd = request.getRequestDispatcher("add.jsp");
	    rd.forward(request, response);
	}
}