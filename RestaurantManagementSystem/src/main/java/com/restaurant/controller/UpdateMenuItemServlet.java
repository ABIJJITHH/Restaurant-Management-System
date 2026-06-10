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

@WebServlet("/updateMenuItem")
@MultipartConfig
public class UpdateMenuItemServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));
        String category = request.getParameter("category");
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        String foodType = request.getParameter("foodType");
        String existingImage = request.getParameter("existingImage");

        Part filePart = request.getPart("imageFile");
        String fileName = filePart.getSubmittedFileName();

        if (fileName == null || fileName.isEmpty()) {
            fileName = existingImage;
        } else {
            String uploadPath = getServletContext().getRealPath("/images/menu/");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            filePart.write(uploadPath + File.separator + fileName);
        }

        MenuItem item = new MenuItem();
        item.setId(id);
        item.setCategory(category);
        item.setName(name);
        item.setDescription(description);
        item.setPrice(price);
        item.setFoodType(foodType);
        item.setImage(fileName);

        MenuDAO dao = new MenuDAO();
        dao.updateMenuItem(item);

        response.sendRedirect("adminMenu");
    }
}