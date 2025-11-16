package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.model.Medicine;

public class MedicineDao {
    private static final MedicineDao medicineDAO = null;
	private Connection connection;

    public MedicineDao() throws ClassNotFoundException, SQLException {
        connection = ConnectionManager.getConnection();
        connection.setAutoCommit(false); 
    }

    public boolean save(Medicine medicine) throws SQLException {
        String query = "INSERT INTO medicine(name, brand, category, description, price, stockQuantity, expiryDate) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, medicine.getName());
            ps.setString(2, medicine.getBrand());
            ps.setString(3, medicine.getCategory());
            ps.setString(4, medicine.getDescription());
            ps.setDouble(5, medicine.getPrice());
            ps.setInt(6, medicine.getStockQuantity());
            ps.setDate(7, java.sql.Date.valueOf(medicine.getExpiryDate())); 
            int result = ps.executeUpdate();
            return result > 0; 
        }
    }

    public void commit() throws SQLException {
        if (connection != null) {
            connection.commit();
        }
    }

    public void rollback() throws SQLException {
        if (connection != null) {
            connection.rollback();
        }
    }

    public void close() throws SQLException {
        if (connection != null) {
            connection.close();
        }
    }
  
	public List<Medicine> searchMedicines(String keyword) throws SQLException {
		List<Medicine> medicines = new ArrayList<>();
	    String query = "SELECT * FROM medicine WHERE name LIKE ? OR band LIKE ? OR category LIKE ?";

	    try (PreparedStatement ps = connection.prepareStatement(query)) {
	        String searchKeyword = "%" + keyword + "%";
	        ps.setString(1, searchKeyword);
	        ps.setString(2, searchKeyword);
	        ps.setString(3, searchKeyword);
	        
	        try (ResultSet rs = ps.executeQuery()) {
	            while (rs.next()) {
	                Medicine medicine = new Medicine();
	                medicine.setMedicineId(rs.getInt("medicineId"));
	                medicine.setName(rs.getString("name"));
	                medicine.setBrand(rs.getString("brand"));
	                medicine.setCategory(rs.getString("category"));
	                medicine.setDescription(rs.getString("description"));
	                medicine.setPrice(rs.getDouble("price"));
	                medicine.setStockQuantity(rs.getInt("stockQuantity"));
	                medicine.setExpiryDate(rs.getString("expiryDate"));
	                medicines.add(medicine);
	            }
	        }
	    }
	    return medicines;
	}


    public List<Medicine> getAllMedicines() throws SQLException {
        List<Medicine> medicines = new ArrayList<>();
        String query = "SELECT * FROM medicine";
        
        try (PreparedStatement ps = connection.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Medicine medicine = new Medicine();
                medicine.setMedicineId(rs.getInt("medicineId"));
                medicine.setName(rs.getString("name"));
                medicine.setBrand(rs.getString("brand"));
                medicine.setCategory(rs.getString("category"));
                medicine.setDescription(rs.getString("description"));
                medicine.setPrice(rs.getDouble("price"));
                medicine.setStockQuantity(rs.getInt("stockQuantity"));
                medicine.setExpiryDate(rs.getString("expiryDate"));
                medicines.add(medicine);
            }
        }
        return medicines;
    }

    public boolean update(Medicine medicine) throws SQLException {
        String query = "UPDATE medicine SET name=?, brand=?, category=?, description=?, price=?, stockQuantity=?, expiryDate=? WHERE medicineId=?";
        
        try (PreparedStatement ps = connection.prepareStatement(query)) {
            ps.setString(1, medicine.getName());
            ps.setString(2, medicine.getBrand());
            ps.setString(3, medicine.getCategory());
            ps.setString(4, medicine.getDescription());
            ps.setDouble(5, medicine.getPrice());
            ps.setInt(6, medicine.getStockQuantity());
            ps.setDate(7, java.sql.Date.valueOf(medicine.getExpiryDate()));
            ps.setInt(8, medicine.getMedicineId());
            
            int result = ps.executeUpdate();
            return result > 0;
        }
    
	
    }

	public boolean delete(int medicineId) throws SQLException {
		String query = "DELETE FROM medicine WHERE medicineId=?";
	    
	    try (PreparedStatement ps = connection.prepareStatement(query)) {
	        ps.setInt(1, medicineId);
	        int result = ps.executeUpdate();
	        return result > 0;
	    }
		
	}

	public Medicine searchMedicineById(int id) throws SQLException {
		
		Medicine med = null;
	    String sql = "SELECT * FROM medicine WHERE medicineId = ?";

	    try (PreparedStatement ps = connection.prepareStatement(sql)) {
	        ps.setInt(1, id);
	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            med = new Medicine();
	            med.setMedicineId(rs.getInt("medicineId"));
	            med.setName(rs.getString("name"));
	            med.setBrand(rs.getString("brand"));
	            med.setCategory(rs.getString("category"));
	            med.setDescription(rs.getString("description"));
	            med.setPrice(rs.getDouble("price"));
	            med.setStockQuantity(rs.getInt("stockQuantity"));
	            med.setExpiryDate(rs.getString("expiryDate"));
	        }
	    }

	    return med;
	}
	
	
	public Medicine getMedicineById(int id) throws SQLException {
		Medicine medi = null;
	    String sql = "SELECT * FROM medicine WHERE medicineId = ?";

	    try (PreparedStatement psi = connection.prepareStatement(sql)) {
	        psi.setInt(1, id);
	        ResultSet rsi = psi.executeQuery();

	        if (rsi.next()) {
	            medi = new Medicine();
	            medi.setMedicineId(rsi.getInt("medicineId"));
	            medi.setName(rsi.getString("name"));
	            medi.setBrand(rsi.getString("brand"));
	            medi.setCategory(rsi.getString("category"));
	            medi.setDescription(rsi.getString("description"));
	            medi.setPrice(rsi.getDouble("price"));
	            medi.setStockQuantity(rsi.getInt("stockQuantity"));
	            medi.setExpiryDate(rsi.getString("expiryDate"));
	        }
	    }

	    return medi;
	}

}
