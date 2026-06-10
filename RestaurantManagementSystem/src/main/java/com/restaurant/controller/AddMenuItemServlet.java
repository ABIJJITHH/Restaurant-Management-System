package com.restaurant.controller;

import java.io.File;
import java.io.IOException;

import com.restaurant.dao.MenuDAO;
import com.restaurant.model.MenuItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/addMenuItem")
@MultipartConfig
public class AddMenuItemServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Retrieve form data
        String category = request.getParameter("category");
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        String foodType = request.getParameter("foodType");

        // Handle image upload
        Part filePart = request.getPart("imageFile");
        String fileName = filePart.getSubmittedFileName();

        // Define upload path
        String uploadPath = getServletContext().getRealPath("/images/menu/");
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        // Save file
        filePart.write(uploadPath + File.separator + fileName);

        // Create MenuItem object
        MenuItem item = new MenuItem();
        item.setCategory(category);
        item.setName(name);
        item.setDescription(description);
        item.setPrice(price);
        item.setFoodType(foodType);
        item.setImage(fileName);

        // Save to database
        MenuDAO dao = new MenuDAO();
        dao.addMenuItem(item);

        response.sendRedirect("adminMenu");
    }
}