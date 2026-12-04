<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Login | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100 d-flex flex-column justify-content-center py-5">

    <div class="container my-auto">
        <div class="row justify-content-center">
            <div class="col-md-5">
                <div class="text-center mb-4">
                    <a href="index.jsp" class="text-decoration-none">
                        <div class="ashoka-chakra-badge bg-white shadow-sm mb-2">
                            <i class="bi bi-bank2"></i>
                        </div>
                        <h3 class="fw-bold tricolor-gradient-text m-0">SK PUBLIC SERVICE BANK</h3>
                    </a>
                </div>
                <div class="card p-4 p-md-5 shadow-lg border-0 rounded-4 bg-white">
                    <h4 class="fw-bold text-center mb-4 text-primary"><i class="bi bi-shield-lock-fill me-2"></i>Internet Banking Login</h4>

                    <div id="globalAlert" class="alert alert-danger d-none" role="alert"></div>

                    <form id="loginForm">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Username / Email / Mobile</label>
                            <input type="text" id="username" class="form-control form-control-lg" placeholder="Enter credential" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Password</label>
                            <input type="password" id="password" class="form-control form-control-lg" placeholder="Enter password" required>
                        </div>
                        <button type="submit" class="btn btn-saffron btn-lg w-100 py-2 fw-bold"><i class="bi bi-box-arrow-in-right me-1"></i>Secure Login</button>
                    </form>

                    <hr class="my-4">
                    <div class="text-center">
                        <p class="mb-2">New to SK Public Service Bank? <a href="register.jsp" class="fw-bold text-success text-decoration-none">Open an Account</a></p>
                        <a href="download.jsp" class="btn btn-outline-dark btn-sm rounded-pill"><i class="bi bi-android2 text-success me-1"></i>Download Official Android App (APK)</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="assets/js/main.js"></script>
    <script>
        document.getElementById('loginForm').addEventListener('submit', async function(e) {
            e.preventDefault();
            const username = document.getElementById('username').value;
            const password = document.getElementById('password').value;

            const res = await apiFetch('/auth/login', 'POST', { username, password });
            if (res && res.success) {
                setToken(res.data.token);
                window.location.href = 'customer/dashboard.jsp';
            } else {
                showAlert(res ? res.message : 'Login failed. Please check credentials.');
            }
        });
    </script>
</body>
</html>
