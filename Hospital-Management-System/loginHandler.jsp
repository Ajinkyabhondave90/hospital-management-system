<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
String user = request.getParameter("username");
String pass = request.getParameter("password");

// Admin credentials
String ADMIN_ID = "Abhijit";
String ADMIN_KEY = "hospital@123";

// User credentials
String USER_ID = "user";
String USER_KEY = "123";

if (user != null && pass != null) {

    if (user.equals(ADMIN_ID) && pass.equals(ADMIN_KEY)) {
        session.setAttribute("adminSession", user); // old system compatibility
        session.setAttribute("role", "admin");      // new role
        response.sendRedirect("home.jsp");

    } else if (user.equals(USER_ID) && pass.equals(USER_KEY)) {
        session.setAttribute("role", "user");       // user role
        response.sendRedirect("userHome.jsp");

    } else {
        out.println("<script>alert('Invalid Credentials'); window.location.href='index.html';</script>");
    }

} else {
    response.sendRedirect("index.html");
}
%>