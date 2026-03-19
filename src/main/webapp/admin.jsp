<%@ page import="java.util.List" %>
<%@ page import="com.student.jsp.model.Doctor" %>
<%@ include file="header.jsp" %>

<section class="py-5 bg-light">
    <div class="container py-4 mt-4">
        <div class="row g-5">
            <div class="col-lg-4">
                <div class="glass-card shadow-lg p-4 border-0 mb-4 sticky-top" style="top: 100px;">
                    <div class="text-center mb-4">
                        <div class="avatar-lg bg-primary-subtle text-primary rounded-circle d-inline-flex align-items-center justify-content-center p-3 mb-3">
                            <i class="fas fa-plus-circle fs-2"></i>
                        </div>
                        <h3 class="fw-bold text-dark">Add Doctor</h3>
                        <p class="text-muted small">Register a new specialist</p>
                    </div>

                    <form method="post" action="admin">
                        <input type="hidden" name="action" value="add">
                        <div class="mb-3">
                            <label class="form-label fw-medium text-muted small text-uppercase tracking-wider">Doctor Name</label>
                            <input type="text" name="name" class="form-control border-0 bg-light py-2" placeholder="e.g. Dr. John Smith" required>
                        </div>
                        <div class="mb-4">
                            <label class="form-label fw-medium text-muted small text-uppercase tracking-wider">Specialization</label>
                            <input type="text" name="specialization" class="form-control border-0 bg-light py-2" placeholder="e.g. Cardiology" required>
                        </div>
                        <button type="submit" class="btn btn-primary w-100 rounded-pill py-3 fw-bold shadow-sm">Add New Doctor</button>
                    </form>
                </div>
            </div>

            <div class="col-lg-8">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h3 class="fw-bold text-dark mb-0">Manage <span class="text-primary">Doctors</span></h3>
                    <span class="badge bg-white shadow-sm text-dark border p-2 px-3 rounded-pill fw-medium">
                        Total: <%= request.getAttribute("doctors") != null ? ((List)request.getAttribute("doctors")).size() : 0 %>
                    </span>
                </div>

                <div class="card border-0 shadow-sm rounded-4 overflow-hidden">
                    <div class="table-responsive">
                        <table class="table custom-table table-hover mb-0 border-0">
                            <thead>
                                <tr class="align-middle border-0">
                                    <th class="ps-4">ID</th>
                                    <th>Doctor Info</th>
                                    <th>Specialization</th>
                                    <th class="text-end pe-4">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    List<Doctor> doctors = (List<Doctor>) request.getAttribute("doctors");
                                    if (doctors != null && !doctors.isEmpty()) {
                                        for (Doctor d : doctors) {
                                %>
                                <tr class="align-middle border-0">
                                    <td class="ps-4 text-muted fw-bold">#<%= d.getId() %></td>
                                    <td>
                                        <div class="d-flex align-items-center py-2">
                                            <div class="rounded-circle bg-info-subtle text-info d-flex align-items-center justify-content-center me-3" style="width: 40px; height: 40px;">
                                                <i class="fas fa-user-md fs-5"></i>
                                            </div>
                                            <p class="mb-0 fw-bold text-dark"><%= d.getName() %></p>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="badge bg-primary-subtle text-primary border border-primary px-3 py-1 rounded-pill small fw-semibold"><%= d.getSpecialization() %></span>
                                    </td>
                                    <td class="text-end pe-4">
                                        <form method="post" action="admin" style="display:inline">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="<%= d.getId() %>">
                                            <button type="submit" class="btn btn-outline-danger btn-sm rounded-pill px-3 fw-medium">
                                                <i class="fas fa-trash-alt me-1"></i> Delete
                                            </button>
                                        </form>
                                    </td>
                                </tr>
                                <%      }
                                    } else { %>
                                <tr>
                                    <td colspan="4" class="text-center py-5 border-0">
                                        <p class="text-muted mb-0">No doctors available. Add one to get started.</p>
                                    </td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="footer.jsp" %>
