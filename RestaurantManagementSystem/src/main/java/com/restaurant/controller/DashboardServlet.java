package com.restaurant.controller;

import java.io.IOException;

import com.restaurant.dao.OrderDAO;
import com.restaurant.dao.TableDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DashboardServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        TableDAO tableDAO = new TableDAO();
        OrderDAO orderDAO = new OrderDAO();

        request.setAttribute("totalTables", tableDAO.getTotalTablesCount());
        request.setAttribute("availableTables", tableDAO.getAvailableTablesCount());
        request.setAttribute("occupiedTables", tableDAO.getOccupiedTablesCount());
        request.setAttribute("totalOrders", orderDAO.getTotalOrdersCount());
        request.setAttribute("pendingBills", orderDAO.getPendingBillRequestsCount());

        request.getRequestDispatcher("admin/dashboard.jsp").forward(request, response);
    }
}