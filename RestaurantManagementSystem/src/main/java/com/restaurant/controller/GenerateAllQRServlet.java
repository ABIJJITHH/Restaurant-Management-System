package com.restaurant.controller;

import java.io.IOException;
import java.util.List;

import com.restaurant.dao.TableDAO;
import com.restaurant.model.RestaurantTable;
import com.restaurant.util.QRCodeGenerator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/generateAllQR")
public class GenerateAllQRServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        TableDAO dao = new TableDAO();
        List<RestaurantTable> tables = dao.getAllTables();

        for (RestaurantTable table : tables) {
            int tableId = table.getId();

            String url = "http://10.3.51.168:8044/RestaurantManagementSystem/table?tableId=" + tableId;
            String filePath = getServletContext().getRealPath("/qr/table_" + tableId + ".png");

            System.out.println("Generating QR file: table_" + tableId + ".png");
            System.out.println("QR URL content: " + url);

            QRCodeGenerator.generateQRCode(url, filePath);
        }

        response.sendRedirect("qrPage");
    }
}