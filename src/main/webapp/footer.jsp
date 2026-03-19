    <footer class="footer mt-auto py-5 bg-dark text-white shadow-lg">
        <div class="container text-center">
            <div class="row align-items-center mb-4">
                <div class="col-md-12">
                    <div class="logo-icon mb-3 fs-2 text-primary">
                        <i class="fas fa-heartbeat"></i>
                    </div>
                </div>
                <div class="col-md-12">
                    <p class="text-secondary fw-semibold mb-2 fs-5">DocAppoint</p>
                    <p class="text-secondary opacity-75">Professional Healthcare Appointment Management System</p>
                </div>
            </div>
            <div class="row pt-4 border-top border-secondary opacity-25">
                <div class="col-md-12">
                    <p class="mb-0 text-secondary">&copy; 2026 DocAppoint. Built for Excellence in Healthcare.</p>
                </div>
            </div>
        </div>
    </footer>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Custom JS -->
    <script>
        // Form field focus effects and placeholder management
        document.querySelectorAll('.form-control').forEach(field => {
            field.addEventListener('focus', () => {
                field.parentElement.classList.add('focused');
            });
            field.addEventListener('blur', () => {
                if (field.value === "") {
                    field.parentElement.classList.remove('focused');
                }
            });
        });
    </script>
</body>
</html>
