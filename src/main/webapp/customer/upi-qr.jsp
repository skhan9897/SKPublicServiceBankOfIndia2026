<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My UPI VPA & Payment QR | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bank-header sticky-top">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="dashboard.jsp">
                <i class="bi bi-bank2 text-warning fs-2 me-2"></i>
                <div>
                    <span class="d-block lh-1 fw-bold">SK PUBLIC SERVICE BANK</span>
                </div>
            </a>
            <div class="collapse navbar-collapse" id="dashNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="send-money.jsp">Send Money</a></li>
                    <li class="nav-item"><a class="nav-link active" href="upi-qr.jsp">My UPI & QR</a></li>
                    <li class="nav-item"><a class="nav-link" href="cards.jsp">Cards</a></li>
                    <li class="nav-item"><a class="nav-link" href="transactions.jsp">Statement</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6 text-center">
                <div class="card p-4 p-md-5 shadow-lg border-0 rounded-4 bg-white">
                    <div class="ashoka-chakra-badge mx-auto mb-2">
                        <i class="bi bi-qr-code"></i>
                    </div>
                    <h4 class="fw-bold tricolor-gradient-text mb-1" id="custName">RAJESH KUMAR</h4>
                    <span class="badge bg-success px-3 py-1 mb-3">Primary UPI VPA: <span id="vpaId">demo_customer@skpsbi</span></span>

                    <div class="p-3 bg-light rounded-4 mb-3 d-inline-block">
                        <img id="qrImage" src="https://api.qrserver.com/v1/create-qr-code/?size=220x220&data=skpsbi://pay?acc=1000000001&name=RAJESH+KUMAR&ifsc=SKPB0000001" alt="SK Payment QR" class="img-fluid rounded-3 border">
                    </div>

                    <p class="text-muted fs-7 mb-0"><i class="bi bi-shield-check text-success me-1"></i>Scan this QR or send money to your UPI VPA to receive payments directly into your primary savings account.</p>
                </div>
            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        async function loadUpiProfile() {
            const res = await apiFetch('/upi/profile');
            if (res && res.success && res.data) {
                document.getElementById('custName').innerText = res.data.customerName;
                document.getElementById('vpaId').innerText = res.data.primaryVpa;
                document.getElementById('qrImage').src = 'https://api.qrserver.com/v1/create-qr-code/?size=220x220&data=' + encodeURIComponent(res.data.qrCodePayload);
            }
        }
        loadUpiProfile();
    </script>
</body>
</html>
