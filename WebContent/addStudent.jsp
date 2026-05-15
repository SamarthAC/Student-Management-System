<%@ page import="dao.StudentDAO" %>
<%@ page import="model.Student" %>

<%
if(request.getParameter("submit") != null){

    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String course = request.getParameter("course");

    Student s = new Student();

    s.setName(name);
    s.setEmail(email);
    s.setCourse(course);

    StudentDAO dao = new StudentDAO();

    dao.addStudent(s);

    response.sendRedirect("listStudents.jsp");
}
%>

<html>
<head>
<title>Add Student</title>
<link rel="stylesheet" href="style.css">

<style>
/* Form container */
form {
    background: #ffffff;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    width: 350px;
}

/* Page layout */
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

/* Heading */
h2 {
    color: white;
    margin-bottom: 20px;
    text-shadow: 2px 2px 6px rgba(0,0,0,0.3);
}

/* Input fields */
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

/* Submit button */
input[type="submit"] {
    width: 100%;
    padding: 10px;
    background: #4a90e2;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

input[type="submit"]:hover {
    background: #2c6fb7;
    transform: scale(1.03);
}
</style>

</head>

<body>

<h2>Add Student</h2>

<form method="post">

Name:
<input type="text" name="name" required>

Email:
<input type="text" name="email" required>

Course:
<input type="text" name="course" required>

<input type="submit" name="submit" value="Add">

</form>

</body>
</html>