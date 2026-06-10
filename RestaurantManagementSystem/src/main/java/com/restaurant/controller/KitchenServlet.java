package com.restaurant.controller;

import java.io.IOException;
import java.util.List;

import com.restaurant.dao.MenuDAO;
import com.restaurant.dao.OrderDAO;
import com.restaurant.model.MenuItem;
import com.restaurant.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/kitchen")
public class KitchenServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        OrderDAO orderDAO = new OrderDAO();
        MenuDAO menuDAO = new MenuDAO();

        List<Order> orders = orderDAO.getAllOrders();

        if (orders != null) {
            for (Order order : orders) {
                List<MenuItem> items = menuDAO.getItemsByOrderId(order.getId());
                order.setItems(items);
            }
        }

        request.setAttribute("orders", orders);
        request.getRequestDispatcher("admin/kitchen.jsp").forward(request, response);
    }
}