package com.restaurant.controller;

import java.io.IOException;

import java.util.List;

import com.restaurant.dao.TableDAO;
import com.restaurant.model.RestaurantTable;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/tables")
public class TablesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
        // session check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        TableDAO dao = new TableDAO();
        List<RestaurantTable> tables = dao.getAllTables();

        request.setAttribute("tables", tables);

        request.getRequestDispatcher("admin/tables.jsp").forward(request, response);
    }
}