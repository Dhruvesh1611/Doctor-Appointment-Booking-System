<%@ include file="header.jsp" %>

<div class="auth-wrapper py-5">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="glass-card shadow-lg p-5 border-0">
                    <div class="text-center mb-4">
                        <div class="avatar-lg bg-primary-subtle text-primary rounded-circle d-inline-flex align-items-center justify-content-center p-3 mb-3">
                            <i class="fas fa-user-plus fs-2"></i>
                        </div>
                        <h2 class="fw-bold text-dark">Patient Registration</h2>
                        <p class="text-muted small">Create your account to start booking appointments</p>
                    </div>
                    
                    <% if (request.getAttribute("error") != null) { %>
                        <div class="alert alert-danger border-0 shadow-sm rounded-3 mb-4" role="alert">
                            <i class="fas fa-exclamation-circle me-2"></i> <%= request.getAttribute("error") %>
                        </div>
                    <% } %>

                    <form method="post" action="register">
                        <div class="mb-4">
                            <label class="form-label fw-medium text-muted small text-uppercase tracking-wider">Full Name</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-0"><i class="fas fa-user text-muted"></i></span>
                                <input type="text" name="name" class="form-control bg-light border-0 py-2" placeholder="John Doe" required>
                            </div>
                        </div>
                        <div class="mb-4">
                            <label class="form-label fw-medium text-muted small text-uppercase tracking-wider">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-0"><i class="fas fa-envelope text-muted"></i></span>
                                <input type="email" name="email" class="form-control bg-light border-0 py-2" placeholder="name@example.com" required>
                            </div>
                        </div>
                        <div class="mb-5">
                            <label class="form-label fw-medium text-muted small text-uppercase tracking-wider">Password</label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-0"><i class="fas fa-key text-muted"></i></span>
                                <input type="password" name="password" class="form-control bg-light border-0 py-2" placeholder="********" required>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-primary w-100 rounded-pill py-3 fw-bold shadow-lg">Create Account</button>
                    </form>
                    
                    <div class="text-center mt-5">
                        <p class="text-muted small mb-0">Already have an account? <a href="login.jsp" class="text-primary fw-bold text-decoration-none">Login here</a></p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
