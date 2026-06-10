package com.restaurant.controller;

import java.io.IOException;

import com.restaurant.dao.OrderDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updatePayment")
public class UpdatePaymentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String tableId = request.getParameter("tableId");
        String paymentMethod = request.getParameter("paymentMethod");

        String paymentStatus = "Pending";

        if ("Cash".equals(paymentMethod)) {
            paymentStatus = "Pay at Counter";
        } else if ("UPI".equals(paymentMethod)) {
            paymentStatus = "UPI Selected";
        }

        OrderDAO dao = new OrderDAO();
        dao.updatePayment(orderId, paymentMethod, paymentStatus);

        response.sendRedirect("customer/payment-success.jsp?orderId=" + orderId + "&tableId=" + tableId);
    }
}