package com.restaurant.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import com.restaurant.model.Order;
import com.restaurant.model.OrderItem;

import com.restaurant.util.DBConnection;

public class OrderDAO {

    public int createOrder(int tableId, double totalAmount) {
        int orderId = 0;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO orders (table_id, total_amount, status, bill_requested) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS);

            ps.setInt(1, tableId);
            ps.setDouble(2, totalAmount);
            ps.setString(3, "Pending");
            ps.setBoolean(4, false);

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orderId;
    }

    public void insertOrderItem(int orderId, int menuItemId, int quantity) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO order_items (order_id, menu_item_id, quantity) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, orderId);
            ps.setInt(2, menuItemId);
            ps.setInt(3, quantity);

            ps.executeUpdate();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM orders ORDER BY id DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getInt("id"));
                order.setTableId(rs.getInt("table_id"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setStatus(rs.getString("status"));
                order.setBillRequested(rs.getBoolean("bill_requested"));
                orders.add(order);
                order.setPaymentMethod(rs.getString("payment_method"));
                order.setPaymentStatus(rs.getString("payment_status"));
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
    }
    
    public List<OrderItem> getOrderItemsByOrderId(int orderId) {
        List<OrderItem> items = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT oi.*, m.name, m.price FROM order_items oi " +
                         "JOIN menu_items m ON oi.menu_item_id = m.id " +
                         "WHERE oi.order_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                OrderItem item = new OrderItem();
                item.setId(rs.getInt("id"));
                item.setOrderId(rs.getInt("order_id"));
                item.setMenuItemId(rs.getInt("menu_item_id"));
                item.setQuantity(rs.getInt("quantity"));
                item.setItemName(rs.getString("name"));
                item.setItemPrice(rs.getDouble("price"));
                items.add(item);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return items;
    }

    public void requestBill(int orderId) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "UPDATE orders SET bill_requested = 1, status = 'Bill Requested' WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, orderId);

            int rows = ps.executeUpdate();
            System.out.println("Rows updated: " + rows);

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public void updatePayment(int orderId, String paymentMethod, String paymentStatus) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "UPDATE orders SET payment_method = ?, payment_status = ? WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, paymentMethod);
            ps.setString(2, paymentStatus);
            ps.setInt(3, orderId);

            ps.executeUpdate();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public void completePayment(int orderId, String paymentStatus) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "UPDATE orders SET status = ?, payment_status = ? WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, "Completed");
            ps.setString(2, paymentStatus);
            ps.setInt(3, orderId);

            ps.executeUpdate();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    public int getTableIdByOrderId(int orderId) {
        int tableId = 0;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT table_id FROM orders WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                tableId = rs.getInt("table_id");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return tableId;
    }
    
    public int getTotalOrdersCount() {
        int count = 0;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT COUNT(*) FROM orders";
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

    public int getPendingBillRequestsCount() {
        int count = 0;

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT COUNT(*) FROM orders WHERE bill_requested = 1 AND status != 'Completed'";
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

    public List<Order> getActiveKitchenOrders() {
        List<Order> orders = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM orders WHERE status IN ('Pending', 'Preparing', 'Ready', 'Served') ORDER BY id DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getInt("id"));
                order.setTableId(rs.getInt("table_id"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setStatus(rs.getString("status"));
                order.setBillRequested(rs.getBoolean("bill_requested"));
                order.setPaymentMethod(rs.getString("payment_method"));
                order.setPaymentStatus(rs.getString("payment_status"));
                orders.add(order);
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
    }

    public void updateOrderStatus(int orderId, String status) {
        try {
            Connection con = DBConnection.getConnection();
            String sql = "UPDATE orders SET status = ? WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, status);
            ps.setInt(2, orderId);
            ps.executeUpdate();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}