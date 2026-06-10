package com.restaurant.controller;

import java.io.IOException;

import com.restaurant.dao.OrderDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/requestBill")
public class RequestBillServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String tableId = request.getParameter("tableId");

        System.out.println("RequestBillServlet HIT");
        System.out.println("Order ID: " + orderId);

        OrderDAO dao = new OrderDAO();
        dao.requestBill(orderId);

        response.sendRedirect("customer/bill-requested.jsp?orderId=" + orderId + "&tableId=" + tableId);
    }
}