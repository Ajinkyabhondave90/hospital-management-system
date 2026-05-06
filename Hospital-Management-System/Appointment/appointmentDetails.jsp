<%@ page import="java.sql.*" %>
<%@ page import="com.dao.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String id = request.getParameter("patient_id");

if(id == null){
    out.println("Invalid Request");
    return;
}

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM patient WHERE patient_id = ?");
ps.setInt(1, Integer.parseInt(id));

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Patient Details</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">

<style>
body {
    font-family: 'Inter', sans-serif;
    background: linear-gradient(135deg, #0d6efd, #0dcaf0);
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
}

.detail-card {
    background: white;
    border-radius: 20px;
    padding: 30px;
    width: 100%;
    max-width: 600px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.2);
    animation: fadeIn 0.5s ease-in-out;
}

@keyframes fadeIn {
    from {opacity:0; transform: translateY(20px);}
    to {opacity:1; transform: translateY(0);}
}

.header-title {
    font-weight: 700;
    color: #0d6efd;
}

.label {
    font-size: 0.85rem;
    color: #6c757d;
}

.value {
    font-weight: 600;
    font-size: 1rem;
}

.badge-active {
    background: #dcfce7;
    color: #15803d;
    padding: 6px 12px;
    border-radius: 20px;
    font-weight: 600;
}

.badge-inactive {
    background: #fee2e2;
    color: #b91c1c;
    padding: 6px 12px;
    border-radius: 20px;
    font-weight: 600;
}
</style>
</head>

<body>

<div class="detail-card">

<%
if(rs.next()) {

    java.sql.Date discharge = rs.getDate("discharge_date");
    boolean isActive = (discharge == null);
%>

<h3 class="header-title mb-4">
    <i class="bi bi-person-circle"></i> Patient Details
</h3>

<div class="row g-3">

    <div class="col-6">
        <div class="label">Full Name</div>
        <div class="value"><%= rs.getString("first_name") %> <%= rs.getString("last_name") %></div>
    </div>

    <div class="col-6">
        <div class="label">Gender</div>
        <div class="value"><%= rs.getString("gender") %></div>
    </div>

    <div class="col-6">
        <div class="label">Age</div>
        <div class="value"><%= rs.getInt("age") %></div>
    </div>

    <div class="col-6">
        <div class="label">Blood Group</div>
        <div class="value"><%= rs.getString("blood_group") %></div>
    </div>

    <div class="col-6">
        <div class="label">Disease</div>
        <div class="value"><%= rs.getString("disease") %></div>
    </div>

    <div class="col-6">
        <div class="label">Doctor</div>
        <div class="value"><%= rs.getString("doctor_name") %></div>
    </div>

    <div class="col-6">
        <div class="label">Admission Date</div>
        <div class="value"><%= rs.getDate("admission_date") %></div>
    </div>

    <div class="col-6">
        <div class="label">Status</div>
        <div>
            <% if(isActive){ %>
                <span class="badge-active">Active</span>
            <% } else { %>
                <span class="badge-inactive">Discharged</span>
            <% } %>
        </div>
    </div>

</div>

<div class="mt-4 text-end">
    <a href="appointments.jsp" class="btn btn-outline-primary rounded-pill px-4">
        <i class="bi bi-arrow-left"></i> Back
    </a>
</div>

<%
} else {
%>
<h4>No patient found</h4>
<%
}
con.close();
%>

</div>

</body>
</html>
