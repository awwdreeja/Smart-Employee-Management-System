package com.ems.controller;

import com.ems.dao.EmployeeDAO;
import com.ems.model.Employee;
import com.ems.util.EmailUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/EmployeeCRUDServlet")
public class EmployeeCRUDServlet extends HttpServlet {
    private EmployeeDAO dao = new EmployeeDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.deleteEmployee(id);
            response.sendRedirect("AdminDashboardServlet");
        } else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Employee emp = dao.getEmployeeById(id);
            request.setAttribute("employee", emp);
            request.getRequestDispatcher("editEmployee.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String department = request.getParameter("department");
        double salary = Double.parseDouble(request.getParameter("salary"));
        String role = request.getParameter("role");

        Employee emp = new Employee();
        emp.setName(name);
        emp.setEmail(email);
        emp.setDepartment(department);
        emp.setSalary(salary);
        emp.setRole(role);

        if (idStr == null || idStr.isEmpty()) {
            // New Employee Creation Action
            emp.setUsername(request.getParameter("username"));
            emp.setPassword(request.getParameter("password"));
            if(dao.addEmployee(emp)) {
                EmailUtil.sendEmail(email, "Welcome to EMS", "Hello " + name + ",\nYour employee profile has been successfully created.");
            }
        } else {
            // Existing Employee Modification Action
            int id = Integer.parseInt(idStr);
            emp.setId(id);
            if(dao.updateEmployee(emp)) {
                EmailUtil.sendEmail(email, "Profile Updated", "Hello " + name + ",\nYour profile information has been modified by the administrator.");
            }
        }
        response.sendRedirect("AdminDashboardServlet");
    }
}