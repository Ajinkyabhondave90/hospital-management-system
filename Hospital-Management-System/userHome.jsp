<%@ page session="true" %>
<%
String role = (String) session.getAttribute("role");
if (role == null || !role.equals("user")) {
    response.sendRedirect("index.html");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>MediCare | User Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background-color: #f0f2f5;
    font-family: 'Segoe UI', sans-serif;
}
.navbar-custom {
    background: #0f172a;
    padding: 12px 20px;
}
.navbar-brand {
    color: white;
    font-weight: bold;
}
.navbar-brand span {
    color: #3b82f6;
}
.card-box {
    border-radius: 16px;
    padding: 25px;
    color: white;
    transition: 0.3s;
}
.card-box:hover {
    transform: translateY(-5px);
}
.btn-custom {
    border-radius: 12px;
    padding: 12px;
    font-weight: 600;
}
</style>
</head>

<body>

<!-- HEADER -->
<nav class="navbar navbar-custom">
    <div class="container">
        <span class="navbar-brand">Medi<span>Care</span></span>

        <!-- FIXED LOGOUT -->
        <a href="<%=request.getContextPath()%>/index.html" class="btn btn-danger btn-sm">
            Logout
        </a>
    </div>
</nav>

<!-- MAIN -->
<div class="container mt-5">

    <!-- FIXED TEXT -->
    <h2 class="fw-bold mb-4">User Dashboard</h2>

    <div class="row g-4">

        <!-- Add Patient -->
        <div class="col-md-3">
            <div class="card-box bg-primary">
                <h5>Add Patient</h5>
                <p>Register new patient</p>
                <a href="<%=request.getContextPath()%>/Patient/register.jsp" class="btn btn-light btn-custom w-100">
                    Open
                </a>
            </div>
        </div>

        <!-- View Patients -->
        <div class="col-md-3">
            <div class="card-box bg-success">
                <h5>View Patients</h5>
                <p>Check patient records</p>
                <a href="<%=request.getContextPath()%>/Patient/viewPatients.jsp" class="btn btn-light btn-custom w-100">
                    View
                </a>
            </div>
        </div>

        <!-- Billing -->
        <div class="col-md-3">
            <div class="card-box bg-warning text-dark">
                <h5>Billing</h5>
                <p>Pay and manage bills</p>
                <a href="<%=request.getContextPath()%>/Bills/billing.jsp" class="btn btn-dark btn-custom w-100">
                    Open
                </a>
            </div>
        </div>

        <!-- ✅ NEW: View Doctors -->
        <div class="col-md-3">
            <div class="card-box bg-info text-dark">
                <h5>Doctors</h5>
                <p>View available doctors</p>
                <a href="<%=request.getContextPath()%>/Doctor/viewDoctors.jsp" class="btn btn-dark btn-custom w-100">
                    View
                </a>
            </div>
        </div>

    </div>

</div>

</body>
</html>