<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Dashboard | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg bank-header sticky-top">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center" href="dashboard.jsp">
                <i class="bi bi-bank2 text-warning fs-2 me-2"></i>
                <div>
                    <span class="d-block lh-1 fw-bold">SK PUBLIC SERVICE BANK</span>
                    <small class="fs-8 text-light font-monospace opacity-75">CUSTOMER INTERNET BANKING</small>
                </div>
            </a>
            <div class="collapse navbar-collapse" id="dashNav">
                <ul class="navbar-nav ms-auto mb-2 mb-lg-0 align-items-lg-center">
                    <li class="nav-item"><a class="nav-link active" href="dashboard.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="../download.jsp"><i class="bi bi-android2 text-warning me-1"></i>App Download</a></li>
                    <li class="nav-item"><a class="nav-link" href="passbook.jsp"><i class="bi bi-book me-1"></i>Passbook</a></li>
                    <li class="nav-item"><a class="nav-link" href="transfer.jsp">Fund Transfer</a></li>
                    <li class="nav-item"><a class="nav-link" href="cards.jsp">Cards</a></li>
                    <li class="nav-item"><a class="nav-link" href="transactions.jsp">Statement</a></li>
                    <li class="nav-item ms-lg-2">
                        <button class="btn btn-outline-warning btn-sm position-relative me-2" onclick="speakText('You have no new unread notifications.')">
                            <i class="bi bi-bell-fill"></i>
                            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" id="notifBadge">1</span>
                        </button>
                    </li>
                    <li class="nav-item ms-lg-2"><button class="btn btn-outline-light btn-sm" onclick="clearSession()"><i class="bi bi-power me-1"></i>Logout</button></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-4">
        <!-- Welcome Banner -->
        <div class="card p-4 shadow-sm border-0 mb-4 bg-white rounded-4">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h3 class="fw-bold text-primary mb-1">Welcome back, <span id="custName">Valued Customer</span>!</h3>
                    <p class="text-muted mb-0"><i class="bi bi-shield-check text-success me-1"></i>Account Status: <span class="badge bg-success">ACTIVE & VERIFIED</span> | Branch: Connaught Place Main (SKPB0000001)</p>
                </div>
                <div class="col-md-4 text-md-end mt-3 mt-md-0">
                    <a href="transfer.jsp" class="btn btn-saffron me-2"><i class="bi bi-send me-1"></i>Send Money</a>
                    <a href="cards.jsp" class="btn btn-green"><i class="bi bi-credit-card me-1"></i>View Cards</a>
                </div>
            </div>
        </div>

        <!-- Android App Download Card -->
        <div class="card p-3 border-0 shadow-sm mb-4 bg-dark text-white rounded-4 border-start border-4 border-warning">
            <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
                <div class="d-flex align-items-center">
                    <div class="bg-success text-white rounded-circle p-2 me-3 d-flex align-items-center justify-content-center" style="width:48px; height:48px;">
                        <i class="bi bi-android2 fs-3"></i>
                    </div>
                    <div>
                        <h6 class="fw-bold mb-0 text-warning"><i class="bi bi-patch-check-fill me-1"></i>Official SKPSBI Android App (v1.0.0)</h6>
                        <small class="text-muted fs-8">Download official APK for 24/7 Mobile Banking, Instant UPI & Passbook access on Android.</small>
                    </div>
                </div>
                <div>
                    <a href="../api/app/download" class="btn btn-warning btn-sm fw-bold me-2"><i class="bi bi-download me-1"></i>Download APK (15 MB)</a>
                    <a href="../download.jsp" class="btn btn-outline-light btn-sm"><i class="bi bi-qr-code me-1"></i>Scan QR</a>
                </div>
            </div>
        </div>

        <!-- Account Summary Cards -->
        <div class="row g-4 mb-4">
            <div class="col-md-4">
                <div class="card p-4 border-0 shadow-sm rounded-4 bg-primary text-white h-100">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span class="fs-6 opacity-75 fw-semibold">Primary Savings Account</span>
                        <i class="bi bi-wallet2 fs-3 opacity-75"></i>
                    </div>
                    <h2 class="fw-bold mb-1" id="availableBalance">₹ 50,000.00</h2>
                    <p class="fs-7 mb-0 opacity-75">Account No: <span id="accNo">1000000001</span></p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 border-0 shadow-sm rounded-4 bg-success text-white h-100">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span class="fs-6 opacity-75 fw-semibold">Ledger Balance</span>
                        <i class="bi bi-journal-check fs-3 opacity-75"></i>
                    </div>
                    <h2 class="fw-bold mb-1" id="ledgerBalance">₹ 50,000.00</h2>
                    <p class="fs-7 mb-0 opacity-75">Double-Entry Ledger Verified</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card p-4 border-0 shadow-sm rounded-4 bg-dark text-white h-100">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <span class="fs-6 opacity-75 fw-semibold">Daily Transfer Limit</span>
                        <i class="bi bi-speedometer fs-3 opacity-75"></i>
                    </div>
                    <h2 class="fw-bold mb-1">₹ 1,00,000.00</h2>
                    <p class="fs-7 mb-0 text-warning">Remaining: ₹ 1,00,000.00</p>
                </div>
            </div>
        </div>

        <!-- Recent Transactions -->
        <div class="card p-4 shadow-sm border-0 rounded-4 bg-white">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h5 class="fw-bold mb-0 text-primary"><i class="bi bi-clock-history me-2"></i>Recent Account Transactions</h5>
                <a href="transactions.jsp" class="btn btn-outline-primary btn-sm">View Full Passbook</a>
            </div>
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>Ref ID</th>
                            <th>Type</th>
                            <th>Channel</th>
                            <th>Amount</th>
                            <th>Status</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody id="txnTableBody">
                        <tr>
                            <td>TXN-SEED-001</td>
                            <td><span class="badge bg-info text-dark">DEPOSIT</span></td>
                            <td>BRANCH</td>
                            <td class="fw-bold text-success">+ ₹ 50,000.00</td>
                            <td><span class="badge bg-success">SUCCESS</span></td>
                            <td>2025-05-15 10:00</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script src="../assets/js/voice-announcement.js"></script>
    <script>
        async function loadDashboard() {
            const profRes = await apiFetch('/customer/profile');
            if (profRes && profRes.success && profRes.data) {
                document.getElementById('custName').innerText = profRes.data.fullName;
            }

            const res = await apiFetch('/accounts/list');
            if (res && res.success && res.data.length > 0) {
                const acc = res.data[0];
                document.getElementById('availableBalance').innerText = '₹ ' + acc.availableBalance.toLocaleString('en-IN');
                document.getElementById('ledgerBalance').innerText = '₹ ' + acc.ledgerBalance.toLocaleString('en-IN');
                document.getElementById('accNo').innerText = acc.accountNumber;
            }

            const notifRes = await apiFetch('/notifications/unread-count');
            if (notifRes && notifRes.success && notifRes.data) {
                document.getElementById('notifBadge').innerText = notifRes.data.unreadCount || 0;
            }
        }
        loadDashboard();
    </script>
</body>
</html>
