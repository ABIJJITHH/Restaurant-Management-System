package com.restaurant.controller;

import java.io.IOException;

import com.restaurant.dao.OrderDAO;
import com.restaurant.dao.TableDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/completePayment")
public class CompletePaymentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String paymentMethod = request.getParameter("paymentMethod");

        OrderDAO orderDAO = new OrderDAO();
        TableDAO tableDAO = new TableDAO();

        int tableId = orderDAO.getTableIdByOrderId(orderId);

        String paymentStatus = "";
        if ("Cash".equals(paymentMethod)) {
            paymentStatus = "Cash Paid";
        } else if ("UPI".equals(paymentMethod)) {
            paymentStatus = "UPI Paid";
        }

        orderDAO.completePayment(orderId, paymentStatus);
        tableDAO.updateTableStatus(tableId, "Available");

        response.sendRedirect("customer/payment-completed.jsp?orderId=" + orderId + "&tableId=" + tableId);
    }
}