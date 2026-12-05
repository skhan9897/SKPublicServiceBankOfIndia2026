<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="bg-light min-vh-100 d-flex flex-column">

    <!-- Top Admin Header -->
    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning py-2 no-print">
        <div class="container-fluid px-3 px-lg-4">
            <a class="navbar-brand d-flex align-items-center" href="dashboard.jsp">
                <div class="ashoka-chakra-badge bg-white me-2" style="width:38px; height:38px; font-size:1.2rem;">
                    <i class="bi bi-bank2 text-primary"></i>
                </div>
                <div>
                    <span class="d-block lh-1 fw-bold text-white fs-6">SK Public Service Bank</span>
                    <small class="fs-8 text-warning font-monospace">Bank of India</small>
                </div>
            </a>

            <div class="d-none d-md-flex align-items-center ms-4 me-auto">
                <i class="bi bi-shield-lock-fill text-warning fs-5 me-2"></i>
                <div>
                    <h6 class="fw-bold text-white mb-0 fs-6">Admin Dashboard</h6>
                    <small class="text-muted fs-8">Manage &bull; Monitor &bull; Control</small>
                </div>
            </div>

            <div class="ms-auto d-flex align-items-center gap-3">
                <span class="badge bg-success px-3 py-2 fs-8"><i class="bi bi-circle-fill me-1"></i>System Online</span>
                <a href="system-status.jsp" class="btn btn-warning btn-sm fw-bold text-dark"><i class="bi bi-cpu-fill me-1"></i>Live Control Panel</a>

                <button class="btn btn-outline-light btn-sm position-relative border-0" onclick="fetchAdminStats()">
                    <i class="bi bi-bell-fill fs-5"></i>
                    <span class="position-absolute top-0 start-100 translate-middle badge rounded-circle bg-danger fs-8">5</span>
                </button>

                <div class="dropdown">
                    <a href="#" class="d-flex align-items-center text-white text-decoration-none dropdown-toggle" data-bs-toggle="dropdown">
                        <img src="https://ui-avatars.com/api/?name=Admin+Super&background=0D6EFD&color=fff" alt="Admin Avatar" class="rounded-circle me-2 border border-2 border-warning" style="width:36px; height:36px;">
                        <div>
                            <span class="fw-bold fs-7 d-block leading-none">Admin</span>
                            <small class="text-warning fs-8 leading-none">(Super Admin)</small>
                        </div>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end shadow border-0 rounded-3 fs-7">
                        <li><a class="dropdown-item" href="system-status.jsp"><i class="bi bi-cpu me-2 text-primary"></i>System Status</a></li>
                        <li><a class="dropdown-item" href="settings.jsp"><i class="bi bi-gear me-2 text-secondary"></i>Settings</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item text-danger fw-bold" href="../index.jsp"><i class="bi bi-power me-2"></i>Logout</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <!-- Main Admin Dashboard Body -->
    <div class="container-fluid flex-grow-1 p-0">
        <div class="row g-0">

            <!-- LEFT SIDEBAR NAVIGATION (COLUMN 1) -->
            <jsp:include page="sidebar.jsp" />

            <!-- CENTER MAIN MONITORING CONTENT (COLUMN 2) -->
            <div class="col-lg-9 col-md-8 p-3 p-lg-4">

                <!-- 8 Primary Metric Cards (4x2 Grid) -->
                <div class="row g-3 mb-4">
                    <div class="col-xl-3 col-md-6">
                        <a href="customers.jsp" class="text-decoration-none d-block h-100">
                            <div class="card p-3 border-0 shadow-sm bg-primary text-white rounded-4 h-100 hover-card">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <span class="fs-8 opacity-75 fw-semibold d-block">Total Customers</span>
                                        <h2 class="fw-bold mb-0 mt-1" id="statTotalCust">0</h2>
                                    </div>
                                    <i class="bi bi-people-fill fs-1 opacity-50"></i>
                                </div>
                                <small class="fs-8 text-light opacity-90 mt-2 d-block"><i class="bi bi-shield-check me-1"></i>Click to Manage Customers <i class="bi bi-arrow-right ms-1"></i></small>
                            </div>
                        </a>
                    </div>

                    <div class="col-xl-3 col-md-6">
                        <a href="customers.jsp" class="text-decoration-none d-block h-100">
                            <div class="card p-3 border-0 shadow-sm bg-success text-white rounded-4 h-100 hover-card">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <span class="fs-8 opacity-75 fw-semibold d-block">Active Customers</span>
                                        <h2 class="fw-bold mb-0 mt-1" id="statActiveCust">0</h2>
                                    </div>
                                    <i class="bi bi-check-circle-fill fs-1 opacity-50"></i>
                                </div>
                                <small class="fs-8 text-light opacity-90 mt-2 d-block"><i class="bi bi-check2-all me-1"></i>View Active Registry <i class="bi bi-arrow-right ms-1"></i></small>
                            </div>
                        </a>
                    </div>

                    <div class="col-xl-3 col-md-6">
                        <a href="customers.jsp" class="text-decoration-none d-block h-100">
                            <div class="card p-3 border-0 shadow-sm bg-danger text-white rounded-4 h-100 hover-card">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <span class="fs-8 opacity-75 fw-semibold d-block">Blocked Customers</span>
                                        <h2 class="fw-bold mb-0 mt-1" id="statBlockedCust">0</h2>
                                    </div>
                                    <i class="bi bi-slash-circle-fill fs-1 opacity-50"></i>
                                </div>
                                <small class="fs-8 text-light opacity-90 mt-2 d-block"><i class="bi bi-lock-fill me-1"></i>Manage Restrictions <i class="bi bi-arrow-right ms-1"></i></small>
                            </div>
                        </a>
                    </div>

                    <div class="col-xl-3 col-md-6">
                        <a href="accounts.jsp" class="text-decoration-none d-block h-100">
                            <div class="card p-3 border-0 shadow-sm text-white rounded-4 h-100 hover-card" style="background-color: #8B5CF6;">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <span class="fs-8 opacity-75 fw-semibold d-block">Total Accounts</span>
                                        <h2 class="fw-bold mb-0 mt-1" id="statTotalAcc">0</h2>
                                    </div>
                                    <i class="bi bi-bank fs-1 opacity-50"></i>
                                </div>
                                <small class="fs-8 text-light opacity-90 mt-2 d-block"><i class="bi bi-wallet2 me-1"></i>Manage Bank Accounts <i class="bi bi-arrow-right ms-1"></i></small>
                            </div>
                        </a>
                    </div>

                    <div class="col-xl-3 col-md-6">
                        <a href="deposits.jsp" class="text-decoration-none d-block h-100">
                            <div class="card p-3 border-0 shadow-sm text-white rounded-4 h-100 hover-card" style="background-color: #06B6D4;">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <span class="fs-8 opacity-75 fw-semibold d-block">Today's Deposits</span>
                                        <h2 class="fw-bold mb-0 mt-1" id="statDeposits">₹ 0.00</h2>
                                    </div>
                                    <i class="bi bi-wallet2 fs-1 opacity-50"></i>
                                </div>
                                <small class="fs-8 text-light opacity-90 mt-2 d-block"><i class="bi bi-journal-plus me-1"></i>Process Deposits <i class="bi bi-arrow-right ms-1"></i></small>
                            </div>
                        </a>
                    </div>

                    <div class="col-xl-3 col-md-6">
                        <a href="deposits.jsp" class="text-decoration-none d-block h-100">
                            <div class="card p-3 border-0 shadow-sm text-white rounded-4 h-100 hover-card" style="background-color: #F59E0B;">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <span class="fs-8 opacity-75 fw-semibold d-block">Today's Withdrawals</span>
                                        <h2 class="fw-bold mb-0 mt-1" id="statWithdrawals">₹ 0.00</h2>
                                    </div>
                                    <i class="bi bi-cash-stack fs-1 opacity-50"></i>
                                </div>
                                <small class="fs-8 text-light opacity-90 mt-2 d-block"><i class="bi bi-journal-minus me-1"></i>Process Withdrawals <i class="bi bi-arrow-right ms-1"></i></small>
                            </div>
                        </a>
                    </div>

                    <div class="col-xl-3 col-md-6">
                        <a href="transfers.jsp" class="text-decoration-none d-block h-100">
                            <div class="card p-3 border-0 shadow-sm bg-success text-white rounded-4 h-100 hover-card">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <span class="fs-8 opacity-75 fw-semibold d-block">Today's Transfers</span>
                                        <h2 class="fw-bold mb-0 mt-1" id="statTransfers">₹ 0.00</h2>
                                    </div>
                                    <i class="bi bi-arrow-left-right fs-1 opacity-50"></i>
                                </div>
                                <small class="fs-8 text-light opacity-90 mt-2 d-block"><i class="bi bi-journal-check me-1"></i>Manage Fund Transfers <i class="bi bi-arrow-right ms-1"></i></small>
                            </div>
                        </a>
                    </div>

                    <div class="col-xl-3 col-md-6">
                        <a href="transactions.jsp" class="text-decoration-none d-block h-100">
                            <div class="card p-3 border-0 shadow-sm bg-primary text-white rounded-4 h-100 hover-card">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <span class="fs-8 opacity-75 fw-semibold d-block">Successful Payments</span>
                                        <h2 class="fw-bold mb-0 mt-1" id="statSuccessPay">0</h2>
                                    </div>
                                    <i class="bi bi-shield-check fs-1 opacity-50"></i>
                                </div>
                                <small class="fs-8 text-light opacity-90 mt-2 d-block"><i class="bi bi-list-check me-1"></i>Audit Transactions <i class="bi bi-arrow-right ms-1"></i></small>
                            </div>
                        </a>
                    </div>
                            <small class="fs-8 text-light opacity-90 mt-2 d-block"><i class="bi bi-patch-check-fill me-1"></i>Verified Transactions</small>
                        </div>
                    </div>
                </div>

                <!-- Middle Section: 3 Columns (Chart + Recent Activity + System Status & Quick Actions) -->
                <div class="row g-3 mb-4">

                    <!-- Column 1: Transaction Overview Chart -->
                    <div class="col-xl-5 col-lg-6">
                        <div class="card p-3 border-0 shadow-sm rounded-4 bg-white h-100">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <h6 class="fw-bold text-dark mb-0"><i class="bi bi-bar-chart-fill text-primary me-2"></i>Transaction Overview (Last 7 Days)</h6>
                                <select class="form-select form-select-sm w-auto fs-8">
                                    <option>Last 7 Days</option>
                                    <option>This Month</option>
                                </select>
                            </div>
                            <div style="height:220px;">
                                <canvas id="txnBarChart"></canvas>
                            </div>
                        </div>
                    </div>

                    <!-- Column 2: Recent Activities Feed -->
                    <div class="col-xl-4 col-lg-6">
                        <div class="card p-3 border-0 shadow-sm rounded-4 bg-white h-100">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <h6 class="fw-bold text-dark mb-0"><i class="bi bi-clock-history text-primary me-2"></i>Recent Activities</h6>
                                <a href="transactions.jsp" class="fs-8 text-primary fw-bold text-decoration-none">View All <i class="bi bi-arrow-right"></i></a>
                            </div>

                            <div class="d-flex align-items-center p-2 mb-2 bg-light rounded-3">
                                <div class="bg-success text-white rounded-circle p-2 me-2 d-flex align-items-center justify-content-center" style="width:32px; height:32px;">
                                    <i class="bi bi-arrow-down-left fs-6"></i>
                                </div>
                                <div class="flex-grow-1">
                                    <h6 class="fw-bold fs-8 mb-0">Money Received</h6>
                                    <small class="text-muted fs-8">₹ 5,000 from Amit Kumar</small>
                                </div>
                                <small class="text-muted fs-8">2 min ago</small>
                            </div>

                            <div class="d-flex align-items-center p-2 mb-2 bg-light rounded-3">
                                <div class="bg-danger text-white rounded-circle p-2 me-2 d-flex align-items-center justify-content-center" style="width:32px; height:32px;">
                                    <i class="bi bi-arrow-up-right fs-6"></i>
                                </div>
                                <div class="flex-grow-1">
                                    <h6 class="fw-bold fs-8 mb-0">Money Sent</h6>
                                    <small class="text-muted fs-8">₹ 2,000 to Priya Sharma</small>
                                </div>
                                <small class="text-muted fs-8">5 min ago</small>
                            </div>

                            <div class="d-flex align-items-center p-2 mb-2 bg-light rounded-3">
                                <div class="bg-primary text-white rounded-circle p-2 me-2 d-flex align-items-center justify-content-center" style="width:32px; height:32px;">
                                    <i class="bi bi-file-earmark-text fs-6"></i>
                                </div>
                                <div class="flex-grow-1">
                                    <h6 class="fw-bold fs-8 mb-0">Loan Application</h6>
                                    <small class="text-muted fs-8">Applied for Personal Loan</small>
                                </div>
                                <small class="text-muted fs-8">10 min ago</small>
                            </div>

                            <div class="d-flex align-items-center p-2 bg-light rounded-3">
                                <div class="bg-info text-white rounded-circle p-2 me-2 d-flex align-items-center justify-content-center" style="width:32px; height:32px;">
                                    <i class="bi bi-person-check fs-6"></i>
                                </div>
                                <div class="flex-grow-1">
                                    <h6 class="fw-bold fs-8 mb-0">KYC Approved</h6>
                                    <small class="text-muted fs-8">Customer KYC Verified</small>
                                </div>
                                <small class="text-muted fs-8">15 min ago</small>
                            </div>
                        </div>
                    </div>

                    <!-- Column 3: System Status & Quick Actions -->
                    <div class="col-xl-3 col-lg-12">
                        <div class="card p-3 border-0 shadow-sm rounded-4 bg-white mb-3">
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <h6 class="fw-bold text-dark mb-0"><i class="bi bi-activity text-primary me-2"></i>System Status</h6>
                                <span class="badge bg-success fs-8"><i class="bi bi-check-circle-fill me-1"></i>Healthy</span>
                            </div>
                            <div class="fs-8">
                                <div class="d-flex justify-content-between py-1 border-bottom"><span class="text-muted"><i class="bi bi-check-circle-fill text-success me-1"></i>Database Connection</span><strong class="text-success">OK</strong></div>
                                <div class="d-flex justify-content-between py-1 border-bottom"><span class="text-muted"><i class="bi bi-check-circle-fill text-success me-1"></i>Payment Gateway</span><strong class="text-success">OK</strong></div>
                                <div class="d-flex justify-content-between py-1 border-bottom"><span class="text-muted"><i class="bi bi-check-circle-fill text-success me-1"></i>UPI Services</span><strong class="text-success">OK</strong></div>
                                <div class="d-flex justify-content-between py-1"><span class="text-muted"><i class="bi bi-check-circle-fill text-success me-1"></i>SMS &amp; Email Engine</span><strong class="text-success">OK</strong></div>
                            </div>
                        </div>

                        <!-- Quick Actions Grid (6 Clickable Buttons) -->
                        <div class="card p-3 border-0 shadow-sm rounded-4 bg-white">
                            <h6 class="fw-bold text-dark mb-2"><i class="bi bi-lightning-charge-fill text-warning me-2"></i>Quick Actions</h6>
                            <div class="row g-2">
                                <div class="col-4">
                                    <a href="transfers.jsp" class="account-service-card d-block p-2">
                                        <i class="bi bi-arrow-left-right fs-4 text-primary d-block"></i>
                                        <span class="fs-8 fw-bold">Money Transfer</span>
                                    </a>
                                </div>
                                <div class="col-4">
                                    <a href="deposits.jsp" class="account-service-card d-block p-2">
                                        <i class="bi bi-cash-stack fs-4 text-success d-block"></i>
                                        <span class="fs-8 fw-bold">Deposits / Cash</span>
                                    </a>
                                </div>
                                <div class="col-4">
                                    <a href="fds.jsp" class="account-service-card d-block p-2">
                                        <i class="bi bi-piggy-bank fs-4 text-warning d-block"></i>
                                        <span class="fs-8 fw-bold">FD &amp; RD Schemes</span>
                                    </a>
                                </div>

                                <div class="col-4">
                                    <a href="customers.jsp" class="account-service-card d-block p-2">
                                        <i class="bi bi-people fs-4 text-info d-block"></i>
                                        <span class="fs-8 fw-bold">Customers</span>
                                    </a>
                                </div>
                                <div class="col-4">
                                    <a href="accounts.jsp" class="account-service-card d-block p-2">
                                        <i class="bi bi-wallet2 fs-4 text-danger d-block"></i>
                                        <span class="fs-8 fw-bold">Accounts</span>
                                    </a>
                                </div>
                                <div class="col-4">
                                    <a href="reports.jsp" class="account-service-card d-block p-2">
                                        <i class="bi bi-file-earmark-bar-graph fs-4 text-primary d-block"></i>
                                        <span class="fs-8 fw-bold">Reports</span>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>

                <!-- Bottom Section: Pending Requests & Security Alerts -->
                <div class="row g-3">
                    <div class="col-xl-6 col-lg-6">
                        <div class="card p-3 border-0 shadow-sm rounded-4 bg-white h-100">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <h6 class="fw-bold text-dark mb-0"><i class="bi bi-list-task text-primary me-2"></i>Pending Requests</h6>
                                <a href="maker-checker.jsp" class="fs-8 text-primary fw-bold text-decoration-none">View All <i class="bi bi-arrow-right"></i></a>
                            </div>

                            <div class="d-flex justify-content-between align-items-center p-2 mb-2 bg-light rounded-3">
                                <div><i class="bi bi-file-earmark-text text-primary me-2"></i><strong>Loan Application Pending</strong></div>
                                <span class="badge bg-warning text-dark font-monospace fs-7" id="countPendingLoans">24</span>
                            </div>
                            <div class="d-flex justify-content-between align-items-center p-2 mb-2 bg-light rounded-3">
                                <div><i class="bi bi-person-vcard text-info me-2"></i><strong>KYC Verification Pending</strong></div>
                                <span class="badge bg-warning text-dark font-monospace fs-7" id="countPendingKyc">18</span>
                            </div>
                            <div class="d-flex justify-content-between align-items-center p-2 mb-2 bg-light rounded-3">
                                <div><i class="bi bi-cash-stack text-success me-2"></i><strong>Withdrawal Requests</strong></div>
                                <span class="badge bg-warning text-dark font-monospace fs-7" id="countPendingWithdrawals">12</span>
                            </div>
                            <div class="d-flex justify-content-between align-items-center p-2 bg-light rounded-3">
                                <div><i class="bi bi-headset text-danger me-2"></i><strong>Support Tickets</strong></div>
                                <span class="badge bg-warning text-dark font-monospace fs-7" id="countPendingTickets">32</span>
                            </div>
                        </div>
                    </div>

                    <div class="col-xl-6 col-lg-6">
                        <div class="card p-3 border-0 shadow-sm rounded-4 bg-white h-100">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <h6 class="fw-bold text-dark mb-0"><i class="bi bi-shield-exclamation text-danger me-2"></i>Security Alerts</h6>
                                <a href="audit-logs.jsp" class="fs-8 text-primary fw-bold text-decoration-none">View All <i class="bi bi-arrow-right"></i></a>
                            </div>

                            <div class="alert alert-danger py-2 px-3 fs-8 mb-2">
                                <i class="bi bi-exclamation-triangle-fill me-1"></i><strong>Unusual Login Attempt</strong> - 2 hrs ago (IP: 192.168.1.45)
                            </div>
                            <div class="alert alert-warning py-2 px-3 fs-8 mb-2">
                                <i class="bi bi-phone me-1"></i><strong>New Device Login</strong> - 3 hrs ago (Customer CUST100003)
                            </div>
                            <div class="alert alert-success py-2 px-3 fs-8 mb-0">
                                <i class="bi bi-check-circle-fill me-1"></i><strong>Security Check Completed</strong> - Today, 09:30 AM
                            </div>
                        </div>
                    </div>
                </div>

            </div>

        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="../assets/js/main.js"></script>
    <script>
        let chartInstance = null;

        function initChart() {
            const ctx = document.getElementById('txnBarChart').getContext('2d');
            chartInstance = new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: ['08 Apr', '09 Apr', '10 Apr', '11 Apr', '12 Apr', '14 Apr'],
                    datasets: [
                        { label: 'Deposits', data: [27, 31, 25, 20, 23, 30], backgroundColor: '#3B82F6' },
                        { label: 'Withdrawals', data: [23, 27, 16, 12, 15, 23], backgroundColor: '#F59E0B' },
                        { label: 'Transfers', data: [20, 29, 19, 18, 20, 33], backgroundColor: '#10B981' }
                    ]
                },
                options: { responsive: true, maintainAspectRatio: false }
            });
        }

        async function fetchAdminStats() {
            const res = await apiFetch('/admin/dashboard-stats', 'GET', null, false);
            if (res && res.success && res.data) {
                document.getElementById('statTotalCust').innerText = (res.data.totalCustomers != null ? res.data.totalCustomers : 0).toLocaleString();
                document.getElementById('statActiveCust').innerText = (res.data.activeCustomers != null ? res.data.activeCustomers : 0).toLocaleString();
                document.getElementById('statBlockedCust').innerText = (res.data.blockedCustomers != null ? res.data.blockedCustomers : 0).toLocaleString();
                document.getElementById('statTotalAcc').innerText = (res.data.totalAccounts != null ? res.data.totalAccounts : 0).toLocaleString();

                if (res.data.todaysDeposits != null) document.getElementById('statDeposits').innerText = '₹ ' + res.data.todaysDeposits.toLocaleString('en-IN', {minimumFractionDigits: 2});
                if (res.data.todaysWithdrawals != null) document.getElementById('statWithdrawals').innerText = '₹ ' + res.data.todaysWithdrawals.toLocaleString('en-IN', {minimumFractionDigits: 2});
                if (res.data.todaysTransfers != null) document.getElementById('statTransfers').innerText = '₹ ' + res.data.todaysTransfers.toLocaleString('en-IN', {minimumFractionDigits: 2});
                document.getElementById('statSuccessPay').innerText = (res.data.successfulPayments != null ? res.data.successfulPayments : 0).toLocaleString();

                if (res.data.pendingLoans != null) document.getElementById('countPendingLoans').innerText = res.data.pendingLoans;
                if (res.data.pendingKyc != null) document.getElementById('countPendingKyc').innerText = res.data.pendingKyc;
                if (res.data.pendingWithdrawals != null) document.getElementById('countPendingWithdrawals').innerText = res.data.pendingWithdrawals;
                if (res.data.pendingTickets != null) document.getElementById('countPendingTickets').innerText = res.data.pendingTickets;
            }
        }

        initChart();
        fetchAdminStats();

        // 2-Second Live Database Real-Time Polling Engine
        setInterval(fetchAdminStats, 2000);
    </script>
</body>
</html>
