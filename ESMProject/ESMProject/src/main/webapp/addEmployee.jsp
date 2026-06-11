<!DOCTYPE html>
<html>
<head><title>Add Employee</title></head>
<body>
    <h2>Create Employee Record</h2>
    <form action="EmployeeCRUDServlet" method="post">
        Username: <input type="text" name="username" required><br><br>
        Password: <input type="password" name="password" required><br><br>
        Full Name: <input type="text" name="name" required><br><br>
        Email: <input type="email" name="email" required><br><br>
        Department: <input type="text" name="department"><br><br>
        Salary: <input type="number" step="0.01" name="salary" required><br><br>
        Role: 
        <select name="role">
            <option value="employee">Employee</option>
            <option value="admin">Admin</option>
        </select><br><br>
        <input type="submit" value="Save Record">
    </form>
</body>
</html>