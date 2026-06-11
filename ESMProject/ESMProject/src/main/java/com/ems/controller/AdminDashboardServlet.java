package com.ems.controller;

import com.ems.dao.EmployeeDAO;
import com.ems.model.Employee;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/AdminDashboardServlet")
public class AdminDashboardServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int page = 1;
        int recordsPerPage = 5; // Rows visible per screen
        
        if (request.getParameter("page") != null) {
            page = Integer.parseInt(request.getParameter("page"));
        }
        
        String sortBy = request.getParameter("sortBy") != null ? request.getParameter("sortBy") : "id";
        String sortOrder = request.getParameter("sortOrder") != null ? request.getParameter("sortOrder") : "ASC";

        EmployeeDAO dao = new EmployeeDAO();
        int startRecord = (page - 1) * recordsPerPage + 1;
        
        List<Employee> list = dao.getPaginatedEmployees(startRecord, recordsPerPage, sortBy, sortOrder);
        int noOfRecords = dao.getTotalCount();
        int noOfPages = (int) Math.ceil((double) noOfRecords / recordsPerPage);

        request.setAttribute("employeeList", list);
        request.setAttribute("noOfPages", noOfPages);
        request.setAttribute("currentPage", page);
        request.setAttribute("sortBy", sortBy);
        request.setAttribute("sortOrder", sortOrder);

        request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
    }
}