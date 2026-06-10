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

@WebServlet("/table")
public class MenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	String tableId = request.getParameter("tableId");
    	System.out.println("MenuServlet tableId = [" + tableId + "]");
    	request.setAttribute("tableId", tableId);

        MenuDAO dao = new MenuDAO();
        List<MenuItem> menuList = dao.getAllMenuItems();

        request.setAttribute("tableId", tableId);
        request.setAttribute("menuList", menuList);

        request.getRequestDispatcher("customer/menu.jsp").forward(request, response);
    }
}