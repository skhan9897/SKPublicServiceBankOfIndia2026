<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SK Public Service Bank of India | Trusted Modern Digital Banking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <!-- Top Info Bar -->
    <div class="bg-dark text-white py-1 fs-7">
        <div class="container d-flex justify-content-between align-items-center">
            <div>
                <i class="bi bi-telephone-fill text-warning me-2"></i>Toll Free: 1800-11-2233 |
                <i class="bi bi-envelope-fill text-warning ms-3 me-2"></i>support@skpublicservicebankofindia.com
            </div>
            <div>
                <a href="admin/login.jsp" class="text-white text-decoration-none me-3"><i class="bi bi-person-lock me-1"></i>Admin Portal</a>
                <span class="badge bg-success">IFSC: SKPB0000001</span>
            </div>
        </div>
    </div>

    <!-- Navigation Header -->
    <nav class="navbar navbar-expand-lg bank-header sticky-top">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="index.jsp">
                <i class="bi bi-bank2 text-warning fs-2 me-2"></i>
                <div>
                    <span class="d-block lh-1 fw-bold">SK PUBLIC SERVICE BANK</span>
                    <small class="fs-8 text-light font-monospace opacity-75">GOVERNMENT RECOGNIZED DIGITAL BANK</small>
                </div>
            </a>
            <button class="navbar-toggler text-white" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarMain">
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-lg-center">
                    <li class="nav-item"><a class="nav-link active" href="index.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="download.jsp"><i class="bi bi-android2 text-success me-1"></i>Android App</a></li>
                    <li class="nav-item"><a class="nav-link" href="about.jsp">About Us</a></li>
                    <li class="nav-item"><a class="nav-link" href="services.jsp">Banking Services</a></li>
                    <li class="nav-item"><a class="nav-link" href="contact.jsp">Contact Us</a></li>
                    <li class="nav-item ms-lg-3"><a class="btn btn-outline-light me-2" href="login.jsp"><i class="bi bi-box-arrow-in-right me-1"></i>Internet Banking</a></li>
                    <li class="nav-item"><a class="btn btn-saffron" href="register.jsp"><i class="bi bi-person-plus me-1"></i>Open Account</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Banner -->
    <section class="hero-banner text-center text-lg-start">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-7">
                    <span class="badge bg-warning text-dark px-3 py-2 mb-3 fw-bold"><i class="bi bi-shield-check me-1"></i>100% SECURE DIGITAL BANKING</span>
                    <h1 class="hero-title mb-3">Empowering India with Seamless Digital Banking</h1>
                    <p class="lead mb-4 opacity-90">Experience instantaneous money transfers, high-yield fixed deposits, instant virtual debit cards, and automated loans with 24/7 double-entry ledger security.</p>
                    <div class="d-flex flex-column flex-sm-row gap-3">
                        <a href="register.jsp" class="btn btn-saffron btn-lg px-4 py-3"><i class="bi bi-lightning-charge me-2"></i>Open Digital Savings Account</a>
                        <a href="login.jsp" class="btn btn-outline-light btn-lg px-4 py-3"><i class="bi bi-speedometer2 me-2"></i>Customer Login</a>
                    </div>
                </div>
                <div class="col-lg-5 mt-5 mt-lg-0 text-center">
                    <div class="card p-4 shadow-lg border-0 text-dark bg-white rounded-4">
                        <h4 class="fw-bold mb-3 text-primary"><i class="bi bi-shield-lock me-2"></i>Quick Login</h4>
                        <form id="quickLoginForm" onsubmit="event.preventDefault(); window.location.href='login.jsp';">
                            <div class="mb-3 text-start">
                                <label class="form-label fw-semibold">Customer ID / Username</label>
                                <input type="text" class="form-control form-control-lg" placeholder="Enter Username" required>
                            </div>
                            <div class="mb-3 text-start">
                                <label class="form-label fw-semibold">Password</label>
                                <input type="password" class="form-control form-control-lg" placeholder="Enter Password" required>
                            </div>
                            <button type="submit" class="btn btn-green btn-lg w-100 py-2"><i class="bi bi-lock-fill me-1"></i>Secure Login</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- OFFICIAL MOBILE APP DOWNLOAD BANNER -->
    <section class="py-4 bg-dark text-white border-top border-bottom border-warning">
        <div class="container">
            <div class="card bg-gradient p-4 border-0 rounded-4 shadow-lg text-white" style="background: linear-gradient(135deg, #000080 0%, #138808 100%);">
                <div class="row align-items-center">
                    <div class="col-lg-2 text-center mb-3 mb-lg-0">
                        <div class="bg-white text-success rounded-circle d-inline-flex align-items-center justify-content-center shadow" style="width:90px; height:90px;">
                            <i class="bi bi-android2 fs-1"></i>
                        </div>
                    </div>
                    <div class="col-lg-7 text-center text-lg-start mb-3 mb-lg-0">
                        <span class="badge bg-warning text-dark px-3 py-1 mb-2 fw-bold"><i class="bi bi-patch-check-fill me-1"></i>OFFICIAL ANDROID APP (v1.0.0)</span>
                        <h3 class="fw-bold mb-1">Download SK Public Service Bank Mobile App</h3>
                        <p class="mb-0 fs-7 opacity-90">Experience 24/7 Mobile Banking, Instant UPI Money Transfers, Passbook Access, and Virtual Debit Cards right on your Android phone.</p>
                    </div>
                    <div class="col-lg-3 text-center text-lg-end">
                        <a href="api/app/download" class="btn btn-warning btn-lg fw-bold px-4 py-3 shadow mb-2 w-100"><i class="bi bi-download me-2"></i>Download APK (15 MB)</a>
                        <a href="download.jsp" class="btn btn-outline-light btn-sm w-100"><i class="bi bi-qr-code-scan me-1"></i>Scan QR / Download Page</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Services Overview -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <h6 class="text-success fw-bold text-uppercase">Our Core Offerings</h6>
                <h2 class="fw-bold">Comprehensive Public Service Banking</h2>
            </div>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card feature-card p-4 text-center h-100">
                        <div class="feature-icon mx-auto"><i class="bi bi-wallet2"></i></div>
                        <h4 class="fw-bold">Savings Accounts</h4>
                        <p class="text-muted">High 3.50% annual interest rate with zero minimum balance options and instant UPI integration.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card feature-card p-4 text-center h-100">
                        <div class="feature-icon mx-auto"><i class="bi bi-arrow-left-right"></i></div>
                        <h4 class="fw-bold">Instant Transfers</h4>
                        <p class="text-muted">24/7 IMPS, NEFT, RTGS & internal account transfers backed by atomic double-entry ledger safety.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card feature-card p-4 text-center h-100">
                        <div class="feature-icon mx-auto"><i class="bi bi-credit-card"></i></div>
                        <h4 class="fw-bold">Virtual RuPay Debit Cards</h4>
                        <p class="text-muted">Instant virtual card generation with dynamic online limit controls and one-tap lock features.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="row g-4">
                <div class="col-md-4">
                    <h5 class="text-white fw-bold mb-3"><i class="bi bi-bank2 me-2 text-warning"></i>SK Public Service Bank of India</h5>
                    <p>Official Public Service Banking institution dedicated to delivering high-speed, secure, and modern financial services to every citizen across India.</p>
                </div>
                <div class="col-md-4">
                    <h5 class="text-white fw-bold mb-3">Quick Links</h5>
                    <ul class="list-unstyled">
                        <li><a href="about.jsp">About Our Institution</a></li>
                        <li><a href="services.jsp">Banking Products</a></li>
                        <li><a href="privacy.jsp">Privacy Policy</a></li>
                        <li><a href="terms.jsp">Terms and Conditions</a></li>
                    </ul>
                </div>
                <div class="col-md-4">
                    <h5 class="text-white fw-bold mb-3">Branch & ATM Support</h5>
                    <p class="mb-1"><i class="bi bi-geo-alt-fill text-warning me-2"></i>Head Office: Connaught Place, New Delhi - 110001</p>
                    <p class="mb-1"><i class="bi bi-telephone-fill text-warning me-2"></i>Hotline: 1800-11-2233</p>
                </div>
            </div>
            <hr class="border-secondary my-4">
            <div class="text-center">
                <p class="mb-0 fs-7">&copy; 2025 SK Public Service Bank of India. All Rights Reserved. Double-Entry Accounting Ledger Synchronized.</p>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="assets/js/main.js"></script>
</body>
</html>
