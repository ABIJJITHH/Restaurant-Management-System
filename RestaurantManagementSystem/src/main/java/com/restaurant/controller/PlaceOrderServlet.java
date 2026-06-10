package com.restaurant.controller;

import java.io.IOException;

import org.json.JSONArray;
import org.json.JSONObject;

import com.restaurant.dao.OrderDAO;
import com.restaurant.dao.TableDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	String tableIdStr = request.getParameter("tableId");
    	System.out.println("raw tableId param = [" + tableIdStr + "]");

    	if (tableIdStr == null) {
    	    throw new ServletException("tableId parameter is missing");
    	}

    	tableIdStr = tableIdStr.replaceAll("[^0-9]", "");

    	if (tableIdStr.isEmpty()) {
    	    throw new ServletException("tableId is invalid after cleanup");
    	}

    	int tableId = Integer.parseInt(tableIdStr);
    	String cartData = request.getParameter("cartData");

        OrderDAO orderDAO = new OrderDAO();
        TableDAO tableDAO = new TableDAO();

        double totalAmount = 0;

        JSONArray cartArray = new JSONArray(cartData);

        for (int i = 0; i < cartArray.length(); i++) {
            JSONObject obj = cartArray.getJSONObject(i);
            double price = obj.getDouble("price");
            int quantity = obj.getInt("quantity");
            totalAmount += price * quantity;
        }

        int orderId = orderDAO.createOrder(tableId, totalAmount);

        for (int i = 0; i < cartArray.length(); i++) {
            JSONObject obj = cartArray.getJSONObject(i);
            int menuItemId = obj.getInt("id");
            int quantity = obj.getInt("quantity");

            orderDAO.insertOrderItem(orderId, menuItemId, quantity);
        }

        tableDAO.updateTableStatus(tableId, "Occupied");

        response.sendRedirect("customer/order-success.jsp?orderId=" + orderId + "&tableId=" + tableId);
    }
}