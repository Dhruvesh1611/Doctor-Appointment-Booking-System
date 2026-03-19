<%@ page import="java.util.List" %>
<%@ page import="com.student.jsp.model.Doctor" %>
<%@ include file="header.jsp" %>

<section class="py-5 bg-light">
    <div class="container py-4 mt-4">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-5">
            <div>
                <h2 class="fw-bold text-dark mb-1">Available <span class="text-primary">Specialists</span></h2>
                <p class="text-muted">Choose the right expert for your health needs</p>
            </div>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item"><a href="index.jsp" class="text-decoration-none">Home</a></li>
                    <li class="breadcrumb-item active">Doctors</li>
                </ol>
            </nav>
        </div>

        <div class="row g-4">
            <%
                List<Doctor> doctors = (List<Doctor>) request.getAttribute("doctors");
                if (doctors != null && !doctors.isEmpty()) {
                    for (Doctor d : doctors) {
            %>
            <div class="col-xl-3 col-lg-4 col-md-6">
                <div class="doctor-card h-100 p-4 text-center border-0 shadow-sm">
                    <div class="doctor-avatar shadow-sm border border-white border-4">
                        <i class="fas fa-user-md"></i>
                    </div>
                    <h5 class="fw-bold text-dark mb-1"><%= d.getName() %></h5>
                    <p class="text-primary small fw-semibold mb-3 text-uppercase tracking-wider"><%= d.getSpecialization() %></p>
                    
                    <div class="d-flex justify-content-center gap-2 mb-4">
                        <span class="badge bg-success-subtle text-success border border-success px-2 py-1 rounded-pill small">
                            <i class="fas fa-star me-1"></i> 4.9
                        </span>
                        <span class="badge bg-primary-subtle text-primary border border-primary px-2 py-1 rounded-pill small">
                            <i class="fas fa-clock me-1"></i> Available
                        </span>
                    </div>
                    
                    <a href="appointment?action=bookForm&doctorId=<%= d.getId() %>" class="btn btn-outline-primary w-100 rounded-pill py-2 fw-medium transition-base mt-auto">Book Appointment</a>
                </div>
            </div>
            <%      }
                } else { %>
            <div class="col-12 text-center py-5">
                <div class="avatar-lg bg-light text-muted rounded-circle d-inline-flex align-items-center justify-content-center p-4 mb-4" style="width: 100px; height: 100px;">
                    <i class="fas fa-search fs-1"></i>
                </div>
                <h3 class="fw-bold text-dark">No Doctors Found</h3>
                <p class="text-muted mb-4">We couldn't find any doctors at the moment. Please try again later.</p>
                <a href="doctors" class="btn btn-primary rounded-pill px-5">Refresh List</a>
            </div>
            <% } %>
        </div>
    </div>
</section>

<%@ include file="footer.jsp" %>
