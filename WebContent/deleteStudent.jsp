<%@ page import="dao.StudentDAO" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

StudentDAO dao = new StudentDAO();

dao.deleteStudent(id);

response.sendRedirect("listStudents.jsp");
%>