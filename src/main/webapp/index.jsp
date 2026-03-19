<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<section class="hero-section">
    <div class="container mt-5">
        <div class="row align-items-center">
            <div class="col-lg-6 mb-5 mb-lg-0">
                <span class="badge bg-primary-subtle text-primary border border-primary px-3 py-2 rounded-pill mb-3 fw-semibold">
                    <i class="fas fa-check-circle me-1"></i> Trusted by 10,000+ Patients
                </span>
                <h1 class="hero-title text-dark">Your Health, Our <span class="text-primary">Priority</span></h1>
                <p class="lead text-muted mb-4 fs-5 py-2 pe-lg-5">
                    Connect with leading specialists and book appointments in seconds. Experience seamless healthcare management at your fingertips.
                </p>
                <div class="d-flex gap-3 mt-4">
                    <% if (session.getAttribute("patientId") == null) { %>
                        <a href="register.jsp" class="btn btn-primary rounded-pill px-5 py-3 fs-5 shadow-lg">Get Started <i class="fas fa-arrow-right ms-2"></i></a>
                        <a href="login.jsp" class="btn btn-outline-dark rounded-pill px-5 py-3 fs-5">Login</a>
                    <% } else { %>
                        <a href="doctors" class="btn btn-primary rounded-pill px-5 py-3 fs-5 shadow-lg">Book Appointment <i class="fas fa-calendar-check ms-2"></i></a>
                    <% } %>
                </div>
            </div>
            <div class="col-lg-6 d-none d-lg-block">
                <div class="hero-image-container ps-lg-5">
                    <!-- Representing with an icon/illustration look -->
                    <div class="p-5 bg-white rounded-5 shadow-lg d-flex align-items-center justify-content-center" style="height: 400px; border: 1px solid rgba(14, 165, 233, 0.1);">
                        <i class="fas fa-user-md text-primary opacity-25" style="font-size: 15rem;"></i>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="py-5 bg-white">
    <div class="container py-5">
        <div class="text-center mb-5">
            <h2 class="fw-bold text-dark">Why Choose <span class="text-primary">DocAppoint?</span></h2>
            <p class="text-muted">We provide the best tools for managing your health journey.</p>
        </div>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="p-4 rounded-4 border border-light h-100 hover-lift text-center">
                    <div class="avatar-lg bg-info-subtle text-info rounded-circle d-inline-flex align-items-center justify-content-center p-3 mb-4">
                        <i class="fas fa-search fs-2"></i>
                    </div>
                    <h4 class="fw-bold mb-3">Find Specialists</h4>
                    <p class="text-muted">Search from our curated list of expert doctors across various specializations.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="p-4 rounded-4 border border-light h-100 hover-lift text-center">
                    <div class="avatar-lg bg-primary-subtle text-primary rounded-circle d-inline-flex align-items-center justify-content-center p-3 mb-4">
                        <i class="fas fa-clock fs-2"></i>
                    </div>
                    <h4 class="fw-bold mb-3">Instant Booking</h4>
                    <p class="text-muted">Choose your preferred date and time and book your appointment in seconds.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="p-4 rounded-4 border border-light h-100 hover-lift text-center">
                    <div class="avatar-lg bg-success-subtle text-success rounded-circle d-inline-flex align-items-center justify-content-center p-3 mb-4">
                        <i class="fas fa-history fs-2"></i>
                    </div>
                    <h4 class="fw-bold mb-3">Track History</h4>
                    <p class="text-muted">Keep all your past and upcoming appointments organized in one secure place.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="footer.jsp" %>
