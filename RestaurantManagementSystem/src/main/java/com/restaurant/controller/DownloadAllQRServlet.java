package com.restaurant.controller;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/downloadAllQR")
public class DownloadAllQRServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String qrFolderPath = getServletContext().getRealPath("/qr");
        File qrFolder = new File(qrFolderPath);

        if (!qrFolder.exists() || !qrFolder.isDirectory()) {
            response.setContentType("text/plain");
            response.getWriter().write("QR folder not found.");
            return;
        }

        File[] files = qrFolder.listFiles((dir, name) -> name.toLowerCase().endsWith(".png"));

        if (files == null || files.length == 0) {
            response.setContentType("text/plain");
            response.getWriter().write("No QR files available to download.");
            return;
        }

        response.setContentType("application/zip");
        response.setHeader("Content-Disposition", "attachment; filename=all_table_qr_codes.zip");

        ZipOutputStream zipOut = new ZipOutputStream(response.getOutputStream());

        byte[] buffer = new byte[1024];

        for (File file : files) {
            FileInputStream fis = new FileInputStream(file);
            zipOut.putNextEntry(new ZipEntry(file.getName()));

            int length;
            while ((length = fis.read(buffer)) >= 0) {
                zipOut.write(buffer, 0, length);
            }

            zipOut.closeEntry();
            fis.close();
        }

        zipOut.finish();
        zipOut.close();
    }
}