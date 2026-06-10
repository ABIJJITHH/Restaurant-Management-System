package com.restaurant.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.restaurant.model.MenuItem;
import com.restaurant.util.DBConnection;

public class MenuDAO {

    public List<MenuItem> getAllMenuItems() {
        List<MenuItem> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM menu_items";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                MenuItem item = new MenuItem();
                item.setId(rs.getInt("id"));
                item.setCategory(rs.getString("category"));
                item.setName(rs.getString("name"));
                item.setDescription(rs.getString("description"));
                item.setPrice(rs.getDouble("price"));
                item.setFoodType(rs.getString("food_type"));
                item.setImage(rs.getString("image"));
                list.add(item);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public MenuItem getMenuItemById(int id) {
        MenuItem item = null;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM menu_items WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                item = new MenuItem();
                item.setId(rs.getInt("id"));
                item.setCategory(rs.getString("category"));
                item.setName(rs.getString("name"));
                item.setDescription(rs.getString("description"));
                item.setPrice(rs.getDouble("price"));
                item.setFoodType(rs.getString("food_type"));
                item.setImage(rs.getString("image"));
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return item;
    }

    public void addMenuItem(MenuItem item) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO menu_items(category, name, description, price, food_type, image) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, item.getCategory());
            ps.setString(2, item.getName());
            ps.setString(3, item.getDescription());
            ps.setDouble(4, item.getPrice());
            ps.setString(5, item.getFoodType());
            ps.setString(6, item.getImage());

            ps.executeUpdate();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void updateMenuItem(MenuItem item) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "UPDATE menu_items SET category=?, name=?, description=?, price=?, food_type=?, image=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, item.getCategory());
            ps.setString(2, item.getName());
            ps.setString(3, item.getDescription());
            ps.setDouble(4, item.getPrice());
            ps.setString(5, item.getFoodType());
            ps.setString(6, item.getImage());
            ps.setInt(7, item.getId());

            ps.executeUpdate();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void deleteMenuItem(int id) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM menu_items WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            ps.executeUpdate();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<MenuItem> getItemsByOrderId(int orderId) {
        List<MenuItem> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT m.name, m.image, oi.quantity " +
                         "FROM order_items oi " +
                         "JOIN menu_items m ON oi.menu_item_id = m.id " +
                         "WHERE oi.order_id = ?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                MenuItem item = new MenuItem();
                item.setName(rs.getString("name"));
                item.setImage(rs.getString("image"));
                item.setQuantity(rs.getInt("quantity"));
                list.add(item);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}