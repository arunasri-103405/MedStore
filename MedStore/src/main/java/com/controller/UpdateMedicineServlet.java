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

@WebServlet(name = "update", urlPatterns = { "/update" })
public class UpdateMedicineServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UpdateMedicineServlet() {
        super();
    }
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int medicineId = Integer.parseInt(request.getParameter("medicineId"));
            MedicineDao dao = new MedicineDao();
            Medicine medicine = dao.getMedicineById(medicineId);

            request.setAttribute("medicine", medicine);
            RequestDispatcher rd = request.getRequestDispatcher("update.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view");
        }
    }


    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int medicineId = Integer.parseInt(request.getParameter("medicineId"));
            String name = request.getParameter("name");
            String brand = request.getParameter("brand");
            String category = request.getParameter("category");
            String description = request.getParameter("description");
            double price = Double.parseDouble(request.getParameter("price"));
            int stockQuantity = Integer.parseInt(request.getParameter("stockQuantity"));
            String expiryDate = request.getParameter("expiryDate");
            
            Medicine medicine = new Medicine();
            medicine.setMedicineId(medicineId);
            medicine.setName(name);
            medicine.setBrand(brand);
            medicine.setCategory(category);
            medicine.setDescription(description);
            medicine.setPrice(price);
            medicine.setStockQuantity(stockQuantity);
            medicine.setExpiryDate(expiryDate);

            MedicineDao dao = new MedicineDao();
            boolean status = dao.update(medicine);

            if (status) {
                dao.commit();
                request.setAttribute("status", "Medicine updated successfully.");
            } else {
                dao.rollback();
                request.setAttribute("status", "Failed to update medicine.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("status", "An error occurred: " + e.getMessage());
        }
        
        RequestDispatcher rd = request.getRequestDispatcher("update.jsp");
        rd.forward(request, response);
        
        
    }
}
