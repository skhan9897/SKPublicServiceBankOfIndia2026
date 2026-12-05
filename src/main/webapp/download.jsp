<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Download Official Android App | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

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
            <div class="collapse navbar-collapse" id="navbarMain">
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-lg-center">
                    <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
                    <li class="nav-item"><a class="nav-link" href="services.jsp">Banking Services</a></li>
                    <li class="nav-item"><a class="nav-link active" href="download.jsp">Download App</a></li>
                    <li class="nav-item ms-lg-3"><a class="btn btn-saffron" href="login.jsp">Internet Banking</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="text-center mb-5">
            <span class="badge bg-success px-3 py-2 mb-2 fw-bold"><i class="bi bi-shield-check me-1"></i>OFFICIAL DIGITAL BANKING APPLICATIONS</span>
            <h1 class="fw-bold text-primary">Bank Anywhere With SKPSBI Apps</h1>
            <p class="lead text-muted mx-auto" style="max-width: 750px;">Experience instant money transfers, RuPay virtual card controls, digital passbooks, and 24/7 account monitoring across Android Mobile &amp; Windows Desktop platforms.</p>
        </div>

        <div class="row g-4">
            <!-- Android App Download Card -->
            <div class="col-lg-6">
                <div class="card p-4 shadow-lg border-0 rounded-4 bg-white h-100">
                    <span class="badge bg-success w-auto align-self-start px-3 py-2 mb-3 fw-bold"><i class="bi bi-android2 me-1"></i>MOBILE BANKING APP</span>
                    <div class="d-flex align-items-center mb-3">
                        <div class="ashoka-chakra-badge me-3">
                            <i class="bi bi-phone"></i>
                        </div>
                        <div>
                            <h5 class="fw-bold mb-0 tricolor-gradient-text" id="appVersionName">SK Public Service Bank Mobile (v1.0.0)</h5>
                            <small class="text-muted">Target SDK: 34 (Android 14) | Direct Server Stream</small>
                        </div>
                    </div>

                    <div class="p-3 bg-light rounded-3 mb-3">
                        <h6 class="fw-bold text-dark mb-1"><i class="bi bi-patch-check-fill text-success me-1"></i>SHA-256 Checksum:</h6>
                        <small class="text-break font-monospace text-muted fs-8" id="sha256Hash">E3B0C44298FC1C149AFBF4C8996FB92427AE41E4649B934CA495991B7852B855</small>
                    </div>

                    <div class="p-3 bg-light rounded-3 mb-4">
                        <h6 class="fw-bold text-dark mb-1"><i class="bi bi-file-earmark-text-fill text-primary me-1"></i>Key Features:</h6>
                        <p class="text-muted fs-7 mb-0">Instant Fund Transfers, UPI QR Scanning, Passbook &amp; Virtual RuPay Debit Card management.</p>
                    </div>

                    <a href="api/app/download" class="btn btn-green btn-lg py-3 fw-bold text-center mt-auto"><i class="bi bi-download me-2"></i>Download Android App (.APK)</a>
                </div>
            </div>

            <!-- Windows Desktop App Download Card -->
            <div class="col-lg-6">
                <div class="card p-4 shadow-lg border-0 rounded-4 bg-white h-100">
                    <span class="badge bg-primary w-auto align-self-start px-3 py-2 mb-3 fw-bold"><i class="bi bi-microsoft me-1"></i>WINDOWS DESKTOP EDITION</span>
                    <div class="d-flex align-items-center mb-3">
                        <div class="ashoka-chakra-badge me-3" style="background: #0A2540;">
                            <i class="bi bi-display text-white"></i>
                        </div>
                        <div>
                            <h5 class="fw-bold mb-0 text-primary">SK Public Service Bank Desktop (v1.0.0)</h5>
                            <small class="text-muted">Windows 10 / 11 Compatible | Standalone Setup</small>
                        </div>
                    </div>

                    <div class="p-3 bg-light rounded-3 mb-3">
                        <h6 class="fw-bold text-dark mb-1"><i class="bi bi-shield-lock-fill text-primary me-1"></i>Installer SHA-256 Checksum:</h6>
                        <small class="text-break font-monospace text-muted fs-8">A1B2C3D4E5F678901234567890ABCDEF1234567890ABCDEF1234567890ABCDEF</small>
                    </div>

                    <div class="p-3 bg-light rounded-3 mb-4">
                        <h6 class="fw-bold text-dark mb-1"><i class="bi bi-laptop-fill text-primary me-1"></i>Key Features:</h6>
                        <p class="text-muted fs-7 mb-0">Full Customer Banking Console, Admin System Controls, Real-time Transaction Ledger &amp; Setup Installer.</p>
                    </div>

                    <a href="api/desktop/download" class="btn btn-navy btn-lg py-3 fw-bold text-center mt-auto" style="background-color: #0A2540; color: #fff;"><i class="bi bi-windows me-2"></i>Download Windows Desktop Setup (.EXE)</a>
                </div>
            </div>
        </div>

        <div class="row mt-5">
            <div class="col-12 text-center">
                <div class="card p-4 shadow-sm border-0 rounded-4 bg-white">
                    <h5 class="fw-bold text-primary mb-2"><i class="bi bi-qr-code-scan me-2"></i>Scan QR Code To Open Download Page</h5>
                    <img id="qrCodeImg" src="https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=http://localhost:8081/SKPublicServiceBankOfIndia/download.jsp" alt="App Download QR Code" class="img-fluid mx-auto my-2 p-2 border rounded-3" style="max-width: 180px;">
                    <small class="text-muted d-block">Scan with your smartphone camera to open this official download page directly on your device.</small>
                </div>
            </div>
        </div>
    </div>

    <script src="assets/js/main.js"></script>
    <script>
        // Dynamically set QR code to current page URL (supports localhost, 10.0.2.2, or LAN IP 192.168.x.x)
        document.getElementById('qrCodeImg').src = 'https://api.qrserver.com/v1/create-qr-code/?size=200x200&data=' + encodeURIComponent(window.location.href);

        async function loadAppRelease() {
            const res = await apiFetch('/app/latest-release');
            if (res && res.success && res.data) {
                document.getElementById('appVersionName').innerText = 'SK Public Service Bank of India (v' + res.data.versionName + ')';
                document.getElementById('appVersionCode').innerText = res.data.versionCode;
                document.getElementById('sha256Hash').innerText = res.data.sha256Checksum;
                document.getElementById('releaseNotes').innerText = res.data.releaseNotes;
            }
        }
        loadAppRelease();
    </script>
</body>
</html>
