package com.controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.MedicineDao;

/**
 * Servlet implementation class DeleteMedicineServlet
 */
@WebServlet(name = "delete", urlPatterns = { "/delete" })
public class DeleteMedicineServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DeleteMedicineServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
            int medicineId = Integer.parseInt(request.getParameter("medicineId"));

            MedicineDao dao = new MedicineDao();
            boolean status = dao.delete(medicineId);

            if (status) {
                dao.commit();
                //request.setAttribute("status", "Medicine deleted successfully.");
            } else {
                dao.rollback();
               // request.setAttribute("status", "Failed to delete medicine.");
            }
        } catch (Exception e) {
            e.printStackTrace();
           // request.setAttribute("status", "An error occurred: " + e.getMessage());
        }

        RequestDispatcher rd = request.getRequestDispatcher("view");
        rd.forward(request, response);
    }
	}


