<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Google Fonts: Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-light bg-white sticky-top shadow-sm">
        <div class="container py-1">
            <a class="navbar-brand d-flex align-items-center" href="index.jsp">
                <div class="logo-icon me-2">
                    <i class="fas fa-heartbeat text-primary fs-3"></i>
                </div>
                <span class="fw-bold fs-4 tracking-tight text-dark">Doc<span class="text-primary">Appoint</span></span>
            </a>
            <button class="navbar-toggler border-0 shadow-none" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item">
                        <a class="nav-link px-3 fw-medium" href="index.jsp">Home</a>
                    </li>
                    <% if (session.getAttribute("patientId") != null) { %>
                        <li class="nav-item">
                            <a class="nav-link px-3 fw-medium" href="doctors">Find Doctors</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link px-3 fw-medium" href="appointment?action=my">My Appointments</a>
                        </li>
                        <% if ("admin".equals(session.getAttribute("role"))) { %>
                            <li class="nav-item">
                                <a class="nav-link px-3 fw-medium text-danger" href="admin.jsp">Admin</a>
                            </li>
                        <% } %>
                        <li class="nav-item ms-lg-3">
                            <div class="dropdown">
                                <button class="btn btn-primary rounded-pill px-4 dropdown-toggle d-flex align-items-center" type="button" id="userDropdown" data-bs-toggle="dropdown">
                                    <i class="fas fa-user-circle me-2"></i>
                                    <%= session.getAttribute("patientName") %>
                                </button>
                                <ul class="dropdown-menu dropdown-menu-end border-0 shadow-lg mt-3">
                                    <li><a class="dropdown-item py-2 px-4" href="logout"><i class="fas fa-sign-out-alt me-2 text-muted"></i>Logout</a></li>
                                </ul>
                            </div>
                        </li>
                    <% } else { %>
                        <li class="nav-item ms-lg-3">
                            <a class="btn btn-outline-primary rounded-pill px-4 me-2" href="login.jsp">Login</a>
                        </li>
                        <li class="nav-item">
                            <a class="btn btn-primary rounded-pill px-4" href="register.jsp">Register</a>
                        </li>
                    <% } %>
                </ul>
            </div>
        </div>
    </nav>
