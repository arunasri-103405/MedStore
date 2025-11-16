package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.CustomerDAO;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		
		HttpSession session =request.getSession();
		
		if(email.equals("admin@gmail.com") && password.equals("Admin@123")) {
			session.setAttribute("email",email );
			response.sendRedirect("main.jsp");
			
		}
		else {
			CustomerDAO dao = new CustomerDAO();
			try {
				boolean status=dao.chechkLogin(email,password);
				if(status) {
					session.setAttribute("email", email);
					response.sendRedirect("customer.jsp");
				} else {
					request.setAttribute("status", "Incorrect Email or Password");
					RequestDispatcher dispatcher=request.getRequestDispatcher("login.jsp");
					dispatcher.forward(request, response);
				}
			} catch (ClassNotFoundException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
	}

}
