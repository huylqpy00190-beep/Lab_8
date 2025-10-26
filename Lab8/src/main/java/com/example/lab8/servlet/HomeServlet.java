package com.example.lab8.servlet;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home/*")
public class HomeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo(); // /index or /about or /contact
        String view = "/index.jsp"; // default

        if (pathInfo != null) {
            switch (pathInfo) {
                case "/index": view = "/index.jsp"; break;
                case "/about": view = "/about.jsp"; break;
                case "/contact": view = "/contact.jsp"; break;
                default: view = "/index.jsp";
            }
        }

        req.setAttribute("view", view);
        req.getRequestDispatcher("/layout.jsp").forward(req, resp);
    }
}
