package com.restaurant.controller;

import java.io.IOException;

import com.restaurant.util.QRCodeGenerator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/generateQR")
public class QRCodeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int tableId = Integer.parseInt(request.getParameter("tableId"));

        // ✅ Fixed IP (your current network)
        String url = "http://10.3.51.168:8044/RestaurantManagementSystem/table?tableId=" + tableId;

        String filePath = getServletContext().getRealPath("/qr/table_" + tableId + ".png");

        System.out.println("Generating QR file: table_" + tableId + ".png");
        System.out.println("QR URL content: " + url);

        QRCodeGenerator.generateQRCode(url, filePath);

        response.sendRedirect("qrPage");
    }
}