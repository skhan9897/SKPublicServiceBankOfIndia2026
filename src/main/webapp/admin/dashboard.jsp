<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Super Admin Control Dashboard | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <!-- Top Admin Header -->
    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI SUPER ADMIN CONTROL PANEL
            </a>
            <div class="ms-auto d-flex align-items-center">
                <span class="badge bg-danger me-3 px-3 py-2"><i class="bi bi-shield-lock-fill me-1"></i>SUPER ADMIN</span>
                <button class="btn btn-outline-warning btn-sm me-2" onclick="fetchAdminStats()"><i class="bi bi-arrow-clockwise me-1"></i>Refresh Data</button>
                <a href="../index.jsp" class="btn btn-outline-light btn-sm"><i class="bi bi-power me-1"></i>Logout</a>
            </div>
        </div>
    </nav>

    <div class="container-fluid py-4">
        <div class="row">

            <!-- Sidebar Navigation Include -->
            <jsp:include page="sidebar.jsp" />

            <!-- Main Content Area -->
            <div class="col-lg-9 col-md-8">

                <!-- Quick Summary Bar -->
                <div class="card p-4 border-0 shadow-sm rounded-4 bg-white mb-4">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h3 class="fw-bold tricolor-gradient-text mb-1">Super Admin Live Command Center</h3>
                            <small class="text-muted"><i class="bi bi-circle-fill text-success fs-8 me-1"></i>Double-Entry Accounting Ledger Synchronized | MySQL 8.0 Live</small>
                        </div>
                        <div>
                            <a href="reports.jsp" class="btn btn-primary btn-sm me-1"><i class="bi bi-file-earmark-pdf me-1"></i>Export Financial Reports</a>
                        </div>
                    </div>
                </div>

                <!-- 8 Database Statistic Cards -->
                <div class="row g-3 mb-4">
                    <div class="col-xl-3 col-md-6">
                        <div class="card p-3 border-0 shadow-sm bg-primary text-white rounded-4 h-100">
                            <span class="fs-8 opacity-75 fw-semibold">TOTAL CUSTOMERS</span>
                            <h2 class="fw-bold mb-0 mt-1" id="totalCust">1</h2>
                            <small class="fs-8 text-light opacity-75">100% Verified Identities</small>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6">
                        <div class="card p-3 border-0 shadow-sm bg-success text-white rounded-4 h-100">
                            <span class="fs-8 opacity-75 fw-semibold">ACTIVE BANK ACCOUNTS</span>
                            <h2 class="fw-bold mb-0 mt-1" id="activeAcc">1</h2>
                            <small class="fs-8 text-light opacity-75">Active Savings & Current</small>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6">
                        <div class="card p-3 border-0 shadow-sm bg-danger text-white rounded-4 h-100">
                            <span class="fs-8 opacity-75 fw-semibold">FROZEN ACCOUNTS</span>
                            <h2 class="fw-bold mb-0 mt-1" id="frozenAcc">0</h2>
                            <small class="fs-8 text-light opacity-75">Restricted / Compliance</small>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6">
                        <div class="card p-3 border-0 shadow-sm bg-warning text-dark rounded-4 h-100">
                            <span class="fs-8 opacity-90 fw-bold">SUCCESSFUL TXNS</span>
                            <h2 class="fw-bold mb-0 mt-1" id="totalTxns">1</h2>
                            <small class="fs-8 text-dark fw-semibold">Double-Entry Audited</small>
                        </div>
                    </div>

                    <div class="col-xl-3 col-md-6">
                        <div class="card p-3 border-0 shadow-sm bg-dark text-white rounded-4 h-100">
                            <span class="fs-8 opacity-75 fw-semibold">TOTAL DEPOSITS</span>
                            <h2 class="fw-bold mb-0 mt-1" id="totalDep">₹ 50,000.00</h2>
                            <small class="fs-8 text-warning">Ledger Balanced</small>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6">
                        <div class="card p-3 border-0 shadow-sm bg-info text-white rounded-4 h-100">
                            <span class="fs-8 opacity-75 fw-semibold">PENDING KYC QUEUE</span>
                            <h2 class="fw-bold mb-0 mt-1">0</h2>
                            <small class="fs-8 text-light opacity-75">Verification Pending</small>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6">
                        <div class="card p-3 border-0 shadow-sm bg-secondary text-white rounded-4 h-100">
                            <span class="fs-8 opacity-75 fw-semibold">LOAN APPLICATIONS</span>
                            <h2 class="fw-bold mb-0 mt-1">0</h2>
                            <small class="fs-8 text-light opacity-75">Credit Review Pending</small>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6">
                        <div class="card p-3 border-0 shadow-sm bg-success text-white rounded-4 h-100">
                            <span class="fs-8 opacity-75 fw-semibold">APP RELEASES</span>
                            <h2 class="fw-bold mb-0 mt-1" id="pubReleases">1</h2>
                            <small class="fs-8 text-light opacity-75">Published v1.0.0 APK</small>
                        </div>
                    </div>
                </div>

                <!-- Live Transaction Audit List -->
                <div class="card p-4 border-0 shadow-sm rounded-4 bg-white">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="fw-bold text-primary mb-0"><i class="bi bi-clock-history me-2"></i>Live Master Transaction Audit Queue</h5>
                        <a href="transactions.jsp" class="btn btn-outline-primary btn-sm">Full Transaction Audit</a>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Ref ID</th>
                                    <th>Amount</th>
                                    <th>Channel</th>
                                    <th>Type</th>
                                    <th>Mode</th>
                                    <th>Status</th>
                                    <th>Timestamp</th>
                                </tr>
                            </thead>
                            <tbody id="dashTxnTable">
                                <tr>
                                    <td class="font-monospace fw-bold">TXN-SEED-001</td>
                                    <td class="fw-bold text-success">+ ₹ 50,000.00</td>
                                    <td>BRANCH</td>
                                    <td><span class="badge bg-success">DEPOSIT</span></td>
                                    <td>INTERNAL</td>
                                    <td><span class="badge bg-success">SUCCESS</span></td>
                                    <td>2025-05-15 10:00</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="../assets/js/main.js"></script>
    <script>
        async function fetchAdminStats() {
            const res = await apiFetch('/admin/dashboard-stats');
            if (res && res.success && res.data) {
                document.getElementById('totalCust').innerText = res.data.totalCustomers || 1;
                document.getElementById('activeAcc').innerText = res.data.activeAccounts || 1;
                document.getElementById('frozenAcc').innerText = res.data.frozenAccounts || 0;
                document.getElementById('totalTxns').innerText = res.data.successfulTransactions || 1;
                document.getElementById('pubReleases').innerText = res.data.publishedReleases || 1;
                if (res.data.totalDeposits) {
                    document.getElementById('totalDep').innerText = '₹ ' + res.data.totalDeposits.toLocaleString('en-IN', {minimumFractionDigits: 2});
                }
            }

            const txnsRes = await apiFetch('/admin/transactions');
            if (txnsRes && txnsRes.success && txnsRes.data && txnsRes.data.length > 0) {
                const tbody = document.getElementById('dashTxnTable');
                tbody.innerHTML = '';
                txnsRes.data.slice(0, 5).forEach(txn => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td class="font-monospace fw-bold">\${txn.transactionRef}</td>
                        <td class="fw-bold text-success">+ ₹ \${txn.amount.toLocaleString('en-IN', {minimumFractionDigits: 2})}</td>
                        <td>\${txn.channel || 'WEB'}</td>
                        <td><span class="badge bg-primary">\${txn.type}</span></td>
                        <td>\${txn.mode || 'INTERNAL'}</td>
                        <td><span class="badge bg-success">\${txn.status}</span></td>
                        <td>\${txn.createdAt || 'Just Now'}</td>
                    `;
                    tbody.appendChild(tr);
                });
            }
        }
        fetchAdminStats();
    </script>
</body>
</html>
