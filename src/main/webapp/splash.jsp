<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="tricolor-flag-bg vh-100 d-flex flex-column justify-content-center align-items-center text-center">

    <div class="card p-5 shadow-lg border-0 rounded-4 bg-white text-center" style="max-width: 480px; width: 90%;">
        <div class="ashoka-chakra-badge mx-auto mb-3">
            <i class="bi bi-bank2 fs-2"></i>
        </div>
        <h2 class="fw-bold tricolor-gradient-text mb-1">SK PUBLIC SERVICE BANK</h2>
        <h5 class="fw-bold text-warning mb-2">🇮🇳 APNE INDIA KI BANK 🇮🇳</h5>
        <p class="text-success fw-bold mb-4">Developed by Sajid Khan</p>

        <div class="progress mb-3" style="height: 8px;">
            <div id="splashProgress" class="progress-bar bg-success progress-bar-striped progress-bar-animated" style="width: 0%;"></div>
        </div>
        <small class="text-muted fw-semibold" id="splashStatus">Initializing Secure Encrypted Session...</small>
    </div>

    <script src="assets/js/main.js"></script>
    <script>
        let prog = 0;
        const bar = document.getElementById('splashProgress');
        const status = document.getElementById('splashStatus');

        const interval = setInterval(() => {
            prog += 20;
            bar.style.width = prog + '%';

            if (prog === 40) status.innerText = 'Connecting to Double-Entry Ledger Engine...';
            if (prog === 80) status.innerText = 'Verifying Security Certificates...';

            if (prog >= 100) {
                clearInterval(interval);
                const token = getToken();
                if (token) {
                    window.location.href = 'customer/dashboard.jsp';
                } else {
                    window.location.href = 'login.jsp';
                }
            }
        }, 400);
    </script>
</body>
</html>
