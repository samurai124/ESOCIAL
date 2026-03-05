package org.example.esocial.controller;

import jakarta.servlet.Servlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.esocial.model.Employeur;
import org.example.esocial.service.EmployeurService;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/adminPanel")
public class AdminController extends HttpServlet {
    EmployeurService employeurService = new EmployeurService();
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException , IOException {
        List<Employeur> employeurs = employeurService.getAll();
        request.setAttribute("employeurs",employeurs);
        request.getRequestDispatcher("/WEB-INF/views/admin/manageEmployeurs.jsp").forward(request,response);
    }
}
