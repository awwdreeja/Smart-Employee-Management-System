<%@ page import="com.ems.model.Employee" %>
<%
    Employee emp = (Employee) session.getAttribute("user");
    if(emp == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head><title>My Profile</title></head>
<body>
    <h2>Welcome, <%= emp.getName() %>!</h2>
    <p>Role Account type: <%= emp.getRole() %></p>
    <p>Registered System Email: <%= emp.getEmail() %></p>
    <br><a href="login.jsp">Logout</a>
</body>
</html>