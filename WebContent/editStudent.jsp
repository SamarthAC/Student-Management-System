<%@ page import="dao.StudentDAO" %>
<%@ page import="model.Student" %>

<%
StudentDAO dao = new StudentDAO();

int id = Integer.parseInt(request.getParameter("id"));

Student s = dao.getStudentById(id);

if(request.getParameter("update") != null){

    s.setName(request.getParameter("name"));
    s.setEmail(request.getParameter("email"));
    s.setCourse(request.getParameter("course"));

    dao.updateStudent(s);

    response.sendRedirect("listStudents.jsp");
}
%>

<html>
<head>
<title>Edit Student</title>
<link rel="stylesheet" href="style.css">

<style>
body {
    margin: 0;
    font-family: Arial, Helvetica, sans-serif;
    background: linear-gradient(135deg, #74ebd5, #9face6);
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    flex-direction: column;
}

h2 {
    color: white;
    margin-bottom: 20px;
    text-shadow: 2px 2px 6px rgba(0,0,0,0.3);
}

/* Card form */
form {
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    width: 350px;
}

/* Inputs */
input[type="text"] {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    margin-bottom: 15px;
    border: 1px solid #ccc;
    border-radius: 6px;
    outline: none;
    transition: 0.3s;
}

input[type="text"]:focus {
    border-color: #4a90e2;
    box-shadow: 0 0 5px rgba(74,144,226,0.5);
}

/* Update button */
input[type="submit"] {
    width: 100%;
    padding: 10px;
    background: #28a745;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

input[type="submit"]:hover {
    background: #1f7a33;
    transform: scale(1.03);
}
</style>

</head>

<body>

<h2>Edit Student</h2>

<form method="post">

Name:
<input type="text" name="name" value="<%= s.getName() %>" required>

Email:
<input type="text" name="email" value="<%= s.getEmail() %>" required>

Course:
<input type="text" name="course" value="<%= s.getCourse() %>" required>

<input type="submit" name="update" value="Update">

</form>

</body>
</html>