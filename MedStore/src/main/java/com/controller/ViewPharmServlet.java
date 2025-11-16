package com.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.MedicineDao;
import com.model.Medicine;

/**
 * Servlet implementation class ViewPharmServlet
 */
@WebServlet(name = "view", urlPatterns = { "/view" })
public class ViewPharmServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ViewPharmServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            MedicineDao dao = new MedicineDao();
            List<Medicine> medicineList = dao.getAllMedicines();
            request.setAttribute("medicineList", medicineList);
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            request.setAttribute("status", "An error occurred: " + e.getMessage());
        }

        
        RequestDispatcher rd = request.getRequestDispatcher("view.jsp");
        rd.forward(request, response);
    }
}
