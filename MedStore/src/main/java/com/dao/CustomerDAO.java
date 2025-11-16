package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.model.Customer;

public class CustomerDAO {
	
	Connection connection=null;

	public boolean save(Customer customer) throws ClassNotFoundException, SQLException {
		connection=ConnectionManager.getConnection();
		
		String query="insert into customer (name, email, password, phone_num, price) values(?,?,?,?,?)";
		
		PreparedStatement statement =connection.prepareStatement(query);
		
		statement.setString(1, customer.getName());
		statement.setString(2, customer.getEmail());
		statement.setString(3, customer.getPassword());
		statement.setString(4, customer.getPhone_num());
		statement.setDouble(5, customer.getPrice());
		
		int count= statement.executeUpdate();
		
		if (count ==  1) { 
			return true;
		}
		return false;
	}
	public void  commit() throws SQLException {
		   
		   connection.commit();
		   connection.close();
	   }
	   public void rollback() throws SQLException {
		   connection.rollback();
		    connection.close();
	   }
	public boolean chechkLogin(String email, String password) throws ClassNotFoundException, SQLException {

		Connection connection=ConnectionManager.getConnection();
		
		String query = "select count(*) from customer where email = ? and password = ?";
		   
		   PreparedStatement statement = connection.prepareStatement(query);
		   
		   statement.setString(1, email);
		   statement.setString(2, password);
		   
		   ResultSet set =statement.executeQuery();
		    int count = 0;
		    
		   if(set.next()) {
			   count = set.getInt(1);
		   }
	         if(count == 1) {
	        	 return true; 
	         }
		
		
		return false;
	}

}
