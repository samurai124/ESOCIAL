package org.example.esocial.controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.esocial.model.Employee;
import org.example.esocial.service.EmployeeService;
import java.io.IOException;
import java.util.List;


@WebServlet("/employee")
public class EmployeeController extends HttpServlet {

    private EmployeeService employeeService = new EmployeeService();


    public void doGet(HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("addform".equals(action)) {
            addEmployeeForm(request, response);
        } else if ("list".equals(action)) {
            listEmployees(request, response);
        } else if ("delete".equals(action)) {
            deletEmployee(request,response);
        }
    }

    public void doPost(HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("save".equals(action)){
            saveEmployee(request,response);
        }
    }


    public void addEmployeeForm(HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/employee/addemployee.jsp").forward(request, response);
    }


    public void saveEmployee(HttpServletRequest request ,HttpServletResponse response) throws ServletException, IOException  {
        String name = request.getParameter("employee_name");
        double salaire =Double.parseDouble(request.getParameter("salary"));
        employeeService.save(name,salaire,14);
        response.sendRedirect(request.getContextPath() + "/employee?action=list");
    }



    public void listEmployees(HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {
        List<Employee> employees = employeeService.getAllEmployees();
        request.setAttribute("employees", employees);
        request.getRequestDispatcher("/WEB-INF/views/employee/listEmployees.jsp")
                .forward(request, response);
    }


    public void deletEmployee(HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {

        long id = Long.parseLong(request.getParameter("id"));
        employeeService.deleteEmployee(id);
        response.sendRedirect(request.getContextPath() + "/employee?action=list");


    }














    public void deletAllEmployee(HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {

    }


    public void findEmployee(HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {

    }

    public void updateEmployeeSalarie(HttpServletRequest request , HttpServletResponse response) throws ServletException, IOException {

    }
}
