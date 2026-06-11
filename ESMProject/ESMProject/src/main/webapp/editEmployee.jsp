<%@ page import="com.ems.model.Employee" %>
<% Employee emp = (Employee) request.getAttribute("employee"); %>
<!DOCTYPE html>
<html>
<head><title>Edit Employee</title></head>
<body>
    <h2>Modify Employee Information</h2>
    <form action="EmployeeCRUDServlet" method="post">
        <input type="hidden" name="id" value="<%= emp.getId() %>">
        Full Name: <input type="text" name="name" value="<%= emp.getName() %>" required><br><br>
        Email: <input type="email" name="email" value="<%= emp.getEmail() %>" required><br><br>
        Department: <input type="text" name="department" value="<%= emp.getDepartment() %>"><br><br>
        Salary: <input type="number" step="0.01" name="salary" value="<%= emp.getSalary() %>" required><br><br>
        Role: 
        <select name="role">
            <option value="employee" <%= "employee".equals(emp.getRole())?"selected":"" %>>Employee</option>
            <option value="admin" <%= "admin".equals(emp.getRole())?"selected":"" %>>Admin</option>
        </select><br><br>
        <input type="submit" value="Update Profile">
    </form>
</body>
</html>