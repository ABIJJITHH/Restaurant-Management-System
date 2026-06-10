package com.restaurant.controller;

import java.io.IOException;

import com.restaurant.dao.MenuDAO;
import com.restaurant.model.MenuItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/editMenuItem")
public class EditMenuItemServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));

        MenuDAO dao = new MenuDAO();
        MenuItem item = dao.getMenuItemById(id);

        request.setAttribute("item", item);
        request.getRequestDispatcher("admin/edit-menu-item.jsp").forward(request, response);
    }
}