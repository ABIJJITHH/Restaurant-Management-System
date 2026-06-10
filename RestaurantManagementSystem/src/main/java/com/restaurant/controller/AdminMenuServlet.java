package com.restaurant.controller;

import java.io.IOException;
import java.util.List;

import com.restaurant.dao.MenuDAO;
import com.restaurant.model.MenuItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminMenu")
public class AdminMenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        MenuDAO dao = new MenuDAO();
        List<MenuItem> menuList = dao.getAllMenuItems();

        request.setAttribute("menuList", menuList);
        request.getRequestDispatcher("admin/menu.jsp").forward(request, response);
    }
}