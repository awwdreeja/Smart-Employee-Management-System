<%@ page import="java.util.List" %>
<%@ page import="com.ems.model.Employee" %>
<!DOCTYPE html>
<html>
<head><title>Admin Dashboard</title></head>
<body>
    <h2>Administrator Control Panel</h2>
    <a href="addEmployee.jsp">Add New Employee Record</a> | <a href="login.jsp">Logout</a>
    <br><br>

    <%
        String currentSortOrder = (String) request.getAttribute("sortOrder");
        String nextSortOrder = "ASC".equals(currentSortOrder) ? "DESC" : "ASC";
    %>

    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th>
            <th><a href="AdminDashboardServlet?sortBy=name&sortOrder=<%=nextSortOrder%>">Name</a></th>
            <th>Email</th>
            <th><a href="AdminDashboardServlet?sortBy=department&sortOrder=<%=nextSortOrder%>">Department</a></th>
            <th><a href="AdminDashboardServlet?sortBy=salary&sortOrder=<%=nextSortOrder%>">Salary</a></th>
            <th>Actions</th>
        </tr>
        <%
            List<Employee> list = (List<Employee>) request.getAttribute("employeeList");
            if(list != null){
                for(Employee e : list) {
        %>
        <tr>
            <td><%= e.getId() %></td>
            <td><%= e.getName() %></td>
            <td><%= e.getEmail() %></td>
            <td><%= e.getDepartment() %></td>
            <td><%= e.getSalary() %></td>
            <td>
                <a href="EmployeeCRUDServlet?action=edit&id=<%=e.getId()%>">Edit</a> | 
                <a href="EmployeeCRUDServlet?action=delete&id=<%=e.getId()%>" onclick="return confirm('Delete record?')">Delete</a>
            </td>
        </tr>
        <%      }
            } 
        %>
    </table>

    <br>
    <%
        int currentPage = (Integer) request.getAttribute("currentPage");
        int noOfPages = (Integer) request.getAttribute("noOfPages");
        String sortBy = (String) request.getAttribute("sortBy");
        
        for(int i = 1; i <= noOfPages; i++) {
            if(i == currentPage) {
    %>
                <strong><%= i %></strong>
    <%      } else { %>
                <a href="AdminDashboardServlet?page=<%=i%>&sortBy=<%=sortBy%>&sortOrder=<%=currentSortOrder%>"><%=i%></a>
    <%      }
        } 
    %>
</body>
</html>