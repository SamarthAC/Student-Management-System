<%@ page import="java.util.*" %>
<%@ page import="dao.StudentDAO" %>
<%@ page import="model.Student" %>

<html>
<head>
<title>Student List</title>

<style>
body {
    margin: 0;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(135deg, #74ebd5, #9face6);
    padding: 30px;
}

/* Page title */
h2 {
    color: white;
    text-align: center;
    text-shadow: 2px 2px 6px rgba(0,0,0,0.3);
}

/* Add button */
a[href="addStudent.jsp"] {
    display: inline-block;
    margin-bottom: 20px;
    padding: 10px 18px;
    background: #ffffff;
    color: #333;
    text-decoration: none;
    border-radius: 8px;
    font-weight: bold;
    transition: 0.3s;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}

a[href="addStudent.jsp"]:hover {
    background: #333;
    color: white;
}

/* Table styling */
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

/* Header */
th {
    background: #4a90e2;
    color: white;
    padding: 12px;
    text-align: left;
}

/* Cells */
td {
    padding: 12px;
    border-bottom: 1px solid #eee;
}

/* Hover row */
tr:hover {
    background: #f2f7ff;
}

/* Action links */
a {
    text-decoration: none;
    font-weight: bold;
}

/* Edit button */
a[href*="editStudent"] {
    color: #28a745;
}

a[href*="editStudent"]:hover {
    text-decoration: underline;
}

/* Delete button */
a[href*="deleteStudent"] {
    color: #dc3545;
}

a[href*="deleteStudent"]:hover {
    text-decoration: underline;
}
</style>

</head>

<body>

<h2>Student List</h2>

<a href="addStudent.jsp">+ Add New Student</a>

<br><br>

<table>

<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Course</th>
    <th>Actions</th>
</tr>

<%
StudentDAO dao = new StudentDAO();
List<Student> list = dao.getAllStudents();

for(Student s : list){
%>

<tr>

<td><%= s.getId() %></td>
<td><%= s.getName() %></td>
<td><%= s.getEmail() %></td>
<td><%= s.getCourse() %></td>

<td>
    <a href="editStudent.jsp?id=<%= s.getId() %>">Edit</a>
    |
    <a href="deleteStudent.jsp?id=<%= s.getId() %>">Delete</a>
</td>

</tr>

<%
}
%>

</table>

</body>
</html>