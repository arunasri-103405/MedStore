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

@WebServlet(name = "search", urlPatterns = { "/search" })
public class SearchMedicineServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public SearchMedicineServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	String query = request.getParameter("query");

        try {
            int id = Integer.parseInt(query);  
            MedicineDao dao = new MedicineDao();
            Medicine medicine = dao.searchMedicineById(id);
            request.setAttribute("medicine", medicine);
            dao.close();
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Invalid ID or error occurred.");
        }

        request.getRequestDispatcher("search.jsp").forward(request, response);
    }
}
