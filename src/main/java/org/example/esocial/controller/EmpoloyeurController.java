package org.example.esocial.controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.esocial.model.Employee;
import org.example.esocial.model.Employeur;
import org.example.esocial.service.EmployeeService;
import org.example.esocial.service.EmployeurService;

import java.io.IOException;
import java.util.List;


@WebServlet("/employeur")
public class EmpoloyeurController extends HttpServlet {

    EmployeeService employeeService = new EmployeeService();
    EmployeurService employeurService = new EmployeurService();

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException ,IOException {
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addEmployeurForm(request, response);
        } else if ("save".equals(action)) {
            saveEmployeur(request, response);
        } else if ("delet".equals(action)) {
            deletEmployeur(request,response);
        } else if ("panel".equals(action)) {
            panel(request,response);

        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }


    public void panel(HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {
        List<Employee> employees = employeeService.getAllEmployees();
        request.setAttribute("employees", employees);
        request.getRequestDispatcher("/WEB-INF/views/employee/listEmployees.jsp").forward(request,response);
    }



    public void addEmployeurForm(HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/addEmployeur.jsp").forward(request,response);
    }

    public void saveEmployeur(HttpServletRequest request, HttpServletResponse response) throws ServletException , IOException {
        String raisonSociale = request.getParameter("raisonSociale");
        String secteurActivite = request.getParameter("secteurActivite");
        employeurService.save(raisonSociale,secteurActivite);
        response.sendRedirect(request.getContextPath() + "/adminPanel");
    }

    public void deletEmployeur(HttpServletRequest request, HttpServletResponse response) throws ServletException , IOException {
        long id =Long.parseLong(request.getParameter("id"));
        employeurService.delete(id);
        response.sendRedirect(request.getContextPath() + "/adminPanel");
    }
}
