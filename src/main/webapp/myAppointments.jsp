<%@ page import="java.util.List" %>
<%@ page import="com.student.jsp.model.Appointment" %>
<%@ include file="header.jsp" %>

<section class="py-5 bg-light">
    <div class="container py-4 mt-4">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-5">
            <div>
                <h2 class="fw-bold text-dark mb-1">My <span class="text-primary">Appointments</span></h2>
                <p class="text-muted">Tracking your past and upcoming health visits</p>
            </div>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb mb-0">
                    <li class="breadcrumb-item"><a href="index.jsp" class="text-decoration-none">Home</a></li>
                    <li class="breadcrumb-item active">My Appointments</li>
                </ol>
            </nav>
        </div>

        <div class="card border-0 shadow-sm rounded-4 overflow-hidden mb-5">
            <div class="table-responsive">
                <table class="table custom-table table-hover mb-0 border-0">
                    <thead>
                        <tr class="align-middle border-0">
                            <th class="ps-4">No.</th>
                            <th>Doctor</th>
                            <th>Date</th>
                            <th>Time</th>
                            <th class="text-center">Status</th>
                            <th class="text-end pe-4">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Appointment> list = (List<Appointment>) request.getAttribute("appointments");
                            if (list != null && !list.isEmpty()) {
                                int count = 1;
                                for (Appointment a : list) {
                        %>
                        <tr class="align-middle border-0">
                            <td class="ps-4 fw-semibold text-muted">#<%= count++ %></td>
                            <td>
                                <div class="d-flex align-items-center py-2">
                                    <div class="rounded-circle bg-primary-subtle text-primary d-flex align-items-center justify-content-center me-3" style="width: 40px; height: 40px;">
                                        <i class="fas fa-user-md fs-5"></i>
                                    </div>
                                    <div>
                                        <p class="mb-0 fw-bold text-dark">Dr. Specialization</p>
                                        <p class="mb-0 small text-muted">ID: <%= a.getDoctorId() %></p>
                                    </div>
                                </div>
                            </td>
                            <td>
                                <p class="mb-0 fw-medium text-dark"><i class="far fa-calendar-alt text-muted me-2"></i><%= a.getDate() %></p>
                            </td>
                            <td>
                                <p class="mb-0 fw-medium text-dark"><i class="far fa-clock text-muted me-2"></i><%= a.getTime() %></p>
                            </td>
                            <td class="text-center">
                                <span class="badge bg-success-subtle text-success border border-success px-3 py-1 rounded-pill small fw-semibold">Confirmed</span>
                            </td>
                            <td class="text-end pe-4">
                                <button class="btn btn-light btn-sm rounded-pill px-3 fw-medium">View Detail</button>
                            </td>
                        </tr>
                        <%      }
                            } else { %>
                        <tr>
                            <td colspan="6" class="text-center py-5 border-0">
                                <div class="p-5">
                                    <div class="avatar-lg bg-light text-muted rounded-circle d-inline-flex align-items-center justify-content-center p-4 mb-3" style="width: 80px; height: 80px;">
                                        <i class="fas fa-calendar-times fs-1"></i>
                                    </div>
                                    <h5 class="fw-bold text-dark">No Appointments Found</h5>
                                    <p class="text-muted mb-4">You haven't booked any appointments yet. Start your journey today.</p>
                                    <a href="doctors" class="btn btn-primary rounded-pill px-5">Book Your First Appointment</a>
                                </div>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</section>

<%@ include file="footer.jsp" %>
