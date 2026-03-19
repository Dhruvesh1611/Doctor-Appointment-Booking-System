<%@ page import="com.student.jsp.model.Doctor" %>
<%@ include file="header.jsp" %>

<div class="auth-wrapper py-5 bg-light">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6 col-lg-5">
                <div class="glass-card shadow-lg p-5 border-0">
                    <div class="text-center mb-5">
                        <div class="avatar-lg bg-primary-subtle text-primary rounded-circle d-inline-flex align-items-center justify-content-center p-3 mb-3">
                            <i class="fas fa-calendar-check fs-2"></i>
                        </div>
                        <h2 class="fw-bold text-dark">Book Appointment</h2>
                        <p class="text-muted small">Choose your preferred schedule</p>
                    </div>

                    <%
                        Doctor d = (Doctor) request.getAttribute("doctor");
                        if (d == null) {
                    %>
                        <div class="text-center py-4">
                            <i class="fas fa-user-slash fs-1 text-muted mb-3"></i>
                            <h4 class="fw-bold">Doctor Not Found</h4>
                            <p class="text-muted mb-4">We couldn't retrieve the doctor's information.</p>
                            <a href="doctors" class="btn btn-outline-primary rounded-pill px-4">Back to List</a>
                        </div>
                    <% } else { %>
                        <div class="p-4 rounded-4 bg-light mb-5 border-0 text-center">
                            <div class="doctor-avatar shadow-sm bg-white mb-3" style="width: 80px; height: 80px; font-size: 2rem;">
                                <i class="fas fa-user-md"></i>
                            </div>
                            <h5 class="fw-bold mb-1"><%= d.getName() %></h5>
                            <span class="badge bg-primary-subtle text-primary border border-primary px-3 py-1 rounded-pill small mb-0 fw-semibold text-uppercase tracking-wider"><%= d.getSpecialization() %></span>
                        </div>

                        <form method="post" action="appointment">
                            <input type="hidden" name="action" value="book">
                            <input type="hidden" name="doctorId" value="<%= d.getId() %>">
                            
                            <div class="mb-4">
                                <label class="form-label fw-medium text-muted small text-uppercase tracking-wider">Appointment Date</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white border-end-0"><i class="fas fa-calendar-day text-muted"></i></span>
                                    <input type="date" name="date" class="form-control border-start-0 py-2" required>
                                </div>
                            </div>
                            
                            <div class="mb-5">
                                <label class="form-label fw-medium text-muted small text-uppercase tracking-wider">Available Time</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white border-end-0"><i class="fas fa-clock text-muted"></i></span>
                                    <input type="time" name="time" class="form-control border-start-0 py-2" required>
                                </div>
                            </div>
                            
                            <button type="submit" class="btn btn-primary w-100 rounded-pill py-3 fw-bold shadow-lg">Confirm Booking</button>
                            <div class="text-center mt-4">
                                <a href="doctors" class="text-muted small text-decoration-none"><i class="fas fa-arrow-left me-1"></i> Browse other doctors</a>
                            </div>
                        </form>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
