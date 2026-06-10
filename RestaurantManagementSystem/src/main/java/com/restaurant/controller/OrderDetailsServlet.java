package com.restaurant.controller;

import java.io.IOException;
import java.util.List;

import com.restaurant.dao.OrderDAO;
import com.restaurant.model.OrderItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/orderDetails")
public class OrderDetailsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int orderId = Integer.parseInt(request.getParameter("orderId"));

        OrderDAO dao = new OrderDAO();
        List<OrderItem> items = dao.getOrderItemsByOrderId(orderId);

        request.setAttribute("items", items);
        request.setAttribute("orderId", orderId);

        request.getRequestDispatcher("admin/order-details.jsp").forward(request, response);
    }
}