package com.restaurant.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.restaurant.model.RestaurantTable;
import com.restaurant.util.DBConnection;

public class TableDAO {

    public List<RestaurantTable> getAllTables() {
        List<RestaurantTable> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM restaurant_tables";
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                RestaurantTable t = new RestaurantTable();
                t.setId(rs.getInt("id"));
                t.setTableNumber(rs.getInt("table_number"));
                t.setSeats(rs.getInt("seats"));
                t.setStatus(rs.getString("status"));

                list.add(t);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    
    
    public void updateTableStatus(int tableId, String status) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE restaurant_tables SET status=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, tableId);
            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public int getTotalTablesCount() {
        int count = 0;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT COUNT(*) FROM restaurant_tables";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    public int getAvailableTablesCount() {
        int count = 0;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT COUNT(*) FROM restaurant_tables WHERE status = 'Available'";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    public int getOccupiedTablesCount() {
        int count = 0;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT COUNT(*) FROM restaurant_tables WHERE status = 'Occupied'";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }
    
}