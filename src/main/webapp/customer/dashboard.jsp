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
<body class="tricolor-flag-bg min-vh-100 d-flex flex-column">

    <!-- Top Navigation Header -->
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

            <div class="d-none d-md-block mx-auto text-light italic fs-7 opacity-75 fw-semibold">
                Secure &bull; Simple &bull; Smart Banking
            </div>

            <div class="ms-auto d-flex align-items-center gap-3">
                <button class="btn btn-outline-light btn-sm position-relative border-0" onclick="speakText('You have 3 new notifications.')">
                    <i class="bi bi-bell-fill fs-5"></i>
                    <span class="position-absolute top-0 start-100 translate-middle badge rounded-circle bg-danger fs-8">3</span>
                </button>

                <a href="support.jsp" class="text-white text-decoration-none fs-7 fw-semibold d-none d-sm-flex align-items-center me-2">
                    <i class="bi bi-headset fs-5 me-1 text-warning"></i>Help
                </a>

                <div class="dropdown">
                    <a href="#" class="d-flex align-items-center text-white text-decoration-none dropdown-toggle" data-bs-toggle="dropdown">
                        <img src="https://ui-avatars.com/api/?name=Sajid+Khan&background=FF9933&color=fff" alt="User Profile" class="rounded-circle me-2 border border-2 border-warning" style="width:36px; height:36px;">
                        <span class="fw-bold fs-7 d-none d-sm-inline" id="headerProfileName">SAJID KHAN</span>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end shadow border-0 rounded-3 fs-7">
                        <li><a class="dropdown-menu-item dropdown-item" href="passbook.jsp"><i class="bi bi-book me-2 text-primary"></i>My Passbook</a></li>
                        <li><a class="dropdown-menu-item dropdown-item" href="services.jsp"><i class="bi bi-gear me-2 text-secondary"></i>Security Settings</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-menu-item dropdown-item text-danger fw-bold" href="#" onclick="clearSession()"><i class="bi bi-power me-2"></i>Logout</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <!-- Main 3-Column Dashboard Body -->
    <div class="container-fluid flex-grow-1 p-0">
        <div class="row g-0">

            <!-- LEFT SIDEBAR NAVIGATION (COLUMN 1) -->
            <div class="col-lg-2 col-md-3 banking-sidebar-dark p-3 no-print">
                <div class="nav flex-column nav-pills custom-admin-nav">
                    <a href="dashboard.jsp" class="nav-link active"><i class="bi bi-grid-fill me-2"></i>Dashboard</a>
                    <a href="passbook.jsp" class="nav-link"><i class="bi bi-wallet2 me-2"></i>My Accounts</a>
                    <a href="send-money.jsp" class="nav-link"><i class="bi bi-send-fill me-2"></i>Send Money</a>
                    <a href="upi-qr.jsp" class="nav-link"><i class="bi bi-qr-code me-2"></i>Receive Money</a>
                    <a href="send-money.jsp?tab=qr" class="nav-link"><i class="bi bi-qr-code-scan me-2"></i>Scan QR Code</a>
                    <a href="upi-qr.jsp" class="nav-link"><i class="bi bi-bank me-2"></i>UPI Services</a>
                    <a href="send-money.jsp?tab=mobile" class="nav-link"><i class="bi bi-phone-fill me-2"></i>Mobile Payment</a>
                    <a href="send-money.jsp?tab=bank" class="nav-link"><i class="bi bi-building me-2"></i>Bank Transfer</a>
                    <a href="send-money.jsp?tab=bank" class="nav-link"><i class="bi bi-arrow-left-right me-2"></i>IMPS / NEFT / RTGS</a>
                    <a href="deposit.jsp" class="nav-link"><i class="bi bi-plus-circle-fill me-2"></i>Add Money</a>
                    <a href="withdraw.jsp" class="nav-link"><i class="bi bi-cash-stack me-2"></i>Withdraw Money</a>
                    <a href="send-money.jsp?tab=request" class="nav-link"><i class="bi bi-hand-index-thumb-fill me-2"></i>Request Money</a>
                    <a href="send-money.jsp" class="nav-link"><i class="bi bi-person-check-fill me-2"></i>Beneficiary Management</a>
                    <a href="transactions.jsp" class="nav-link"><i class="bi bi-clock-history me-2"></i>Transaction History</a>
                    <a href="transactions.jsp" class="nav-link"><i class="bi bi-file-earmark-text me-2"></i>Account Statement</a>
                    <a href="loans.jsp" class="nav-link"><i class="bi bi-cash-coin me-2"></i>Loan Services</a>
                    <a href="fd-rd.jsp" class="nav-link"><i class="bi bi-piggy-bank me-2"></i>Fixed Deposit</a>
                    <a href="fd-rd.jsp" class="nav-link"><i class="bi bi-arrow-repeat me-2"></i>Recurring Deposit</a>
                    <a href="bills.jsp" class="nav-link"><i class="bi bi-receipt me-2"></i>Bill Payments</a>
                    <a href="bills.jsp" class="nav-link"><i class="bi bi-phone me-2"></i>Mobile Recharge</a>
                    <a href="bills.jsp" class="nav-link"><i class="bi bi-tv me-2"></i>DTH Recharge</a>
                    <a href="support.jsp" class="nav-link"><i class="bi bi-chat-dots-fill me-2"></i>Live Chat</a>
                    <a href="support.jsp" class="nav-link"><i class="bi bi-headset me-2"></i>Customer Support</a>
                    <a href="#" class="nav-link text-danger mt-3" onclick="clearSession()"><i class="bi bi-power me-2"></i>Logout</a>
                </div>
            </div>

            <!-- CENTER CONTENT AREA (COLUMN 2) -->
            <div class="col-lg-7 col-md-9 p-3 p-lg-4 border-end">

                <!-- Welcome Hero Banner -->
                <div class="card p-3 p-lg-4 border-0 shadow-sm rounded-4 bg-white mb-4">
                    <div class="row align-items-center">
                        <div class="col-auto">
                            <img src="https://ui-avatars.com/api/?name=Sajid+Khan&background=0D6EFD&color=fff" alt="Profile Avatar" class="rounded-circle border border-3 border-primary shadow-sm" style="width:72px; height:72px;">
                        </div>
                        <div class="col">
                            <span class="text-muted fs-7 fw-semibold">Welcome Back,</span>
                            <h2 class="fw-bold text-dark mb-0" id="dashCustName">SAJID KHAN</h2>
                            <small class="text-primary font-monospace fw-bold" id="dashCustId">Customer ID : CUST100001</small>
                        </div>
                        <div class="col-md-5 text-md-end mt-3 mt-md-0 d-none d-sm-block">
                            <div class="p-3 rounded-3 text-white shadow-sm d-inline-block text-start" style="background: linear-gradient(135deg, #0284C7 0%, #0369A1 100%); width: 220px;">
                                <small class="d-block text-light fs-8 fw-semibold">Your Trusted Banking Partner</small>
                                <span class="fw-bold fs-7 d-block mb-2">Always With You...</span>
                                <a href="passbook.jsp" class="btn btn-light text-primary btn-sm py-0 fw-bold fs-8">Bank Smart with SK Bank</a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Blue Gradient Balance Card -->
                <div class="balance-card-blue mb-4">
                    <div class="row align-items-center">
                        <div class="col-md-7">
                            <div class="d-flex align-items-center mb-1">
                                <span class="fs-7 opacity-90 me-2 fw-semibold">Available Balance</span>
                                <button class="btn btn-sm text-white p-0" onclick="toggleBalanceVisibility()" id="toggleBalBtn" title="Toggle Balance Visibility">
                                    <i class="bi bi-eye-fill fs-6"></i>
                                </button>
                            </div>
                            <h1 class="display-5 fw-bold mb-2 font-monospace" id="displayBalance">₹ 50,000.00</h1>
                            <span class="fs-7 opacity-90 font-monospace" id="displayMaskedAcc">Account No. : ****0001 | Savings Account</span>
                        </div>
                        <div class="col-md-5 mt-3 mt-md-0 text-md-end border-start border-white border-opacity-25 ps-md-4">
                            <p class="mb-1 fs-7"><i class="bi bi-check-circle-fill text-warning me-1"></i>Account Status : <span class="badge bg-success px-2 py-1">Active</span></p>
                            <p class="mb-1 fs-7 opacity-90"><i class="bi bi-geo-alt-fill me-1"></i>Branch : Connaught Place Main, New Delhi</p>
                            <p class="mb-2 fs-7 opacity-90"><i class="bi bi-bank me-1"></i>IFSC : SKPB0000001</p>
                            <button class="btn btn-light text-primary btn-sm fw-bold px-3 py-1 shadow-sm" onclick="loadDashboard()"><i class="bi bi-arrow-clockwise me-1"></i>Refresh</button>
                        </div>
                    </div>
                </div>

                <!-- 12 Quick Action Cards Grid (6x2) -->
                <h5 class="fw-bold text-dark mb-3"><i class="bi bi-lightning-charge-fill text-warning me-2"></i>Quick Actions</h5>
                <div class="row g-3 mb-4">
                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="send-money.jsp" class="quick-action-pastel qa-blue">
                            <i class="bi bi-send-fill quick-action-icon"></i>
                            <span class="quick-action-label">Send Money</span>
                        </a>
                    </div>
                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="upi-qr.jsp" class="quick-action-pastel qa-green">
                            <i class="bi bi-download quick-action-icon"></i>
                            <span class="quick-action-label">Receive Money</span>
                        </a>
                    </div>
                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="send-money.jsp?tab=qr" class="quick-action-pastel qa-purple">
                            <i class="bi bi-qr-code-scan quick-action-icon"></i>
                            <span class="quick-action-label">Scan QR</span>
                        </a>
                    </div>
                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="upi-qr.jsp" class="quick-action-pastel qa-cyan">
                            <i class="bi bi-qr-code quick-action-icon"></i>
                            <span class="quick-action-label">My QR</span>
                        </a>
                    </div>
                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="passbook.jsp" class="quick-action-pastel qa-teal">
                            <i class="bi bi-book-fill quick-action-icon"></i>
                            <span class="quick-action-label">My Passbook</span>
                        </a>
                    </div>
                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="cards.jsp" class="quick-action-pastel qa-orange">
                            <i class="bi bi-credit-card-2-front-fill quick-action-icon"></i>
                            <span class="quick-action-label">My Cards</span>
                        </a>
                    </div>

                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="send-money.jsp?tab=bank" class="quick-action-pastel qa-blue">
                            <i class="bi bi-building quick-action-icon"></i>
                            <span class="quick-action-label">Bank Transfer</span>
                        </a>
                    </div>
                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="upi-qr.jsp" class="quick-action-pastel qa-purple">
                            <i class="bi bi-qr-code quick-action-icon"></i>
                            <span class="quick-action-label">UPI Payment</span>
                        </a>
                    </div>
                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="send-money.jsp?tab=request" class="quick-action-pastel qa-green">
                            <i class="bi bi-hand-index-thumb-fill quick-action-icon"></i>
                            <span class="quick-action-label">Request Money</span>
                        </a>
                    </div>
                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="loans.jsp" class="quick-action-pastel qa-yellow">
                            <i class="bi bi-percent quick-action-icon"></i>
                            <span class="quick-action-label">Apply Loan</span>
                        </a>
                    </div>
                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="bills.jsp" class="quick-action-pastel qa-blue">
                            <i class="bi bi-receipt quick-action-icon"></i>
                            <span class="quick-action-label">Pay Bills</span>
                        </a>
                    </div>
                    <div class="col-6 col-sm-4 col-md-3 col-lg-2">
                        <a href="transactions.jsp" class="quick-action-pastel qa-green">
                            <i class="bi bi-file-earmark-bar-graph quick-action-icon"></i>
                            <span class="quick-action-label">View Statement</span>
                        </a>
                    </div>
                </div>

                <!-- Recent Transactions Table -->
                <div class="card p-4 border-0 shadow-sm rounded-4 bg-white mb-4">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="fw-bold text-dark mb-0"><i class="bi bi-clock-history text-primary me-2"></i>Recent Account Transactions</h5>
                        <a href="transactions.jsp" class="btn btn-outline-primary btn-sm fw-bold">View All <i class="bi bi-arrow-right me-1"></i></a>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light fs-7">
                                <tr>
                                    <th>Date &amp; Time</th>
                                    <th>Particulars</th>
                                    <th>Transaction ID</th>
                                    <th>Amount</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody id="dashTxnTable" class="fs-7">
                                <tr>
                                    <td>2025-05-15 10:00 AM</td>
                                    <td><i class="bi bi-arrow-down-left-circle-fill text-success me-1"></i>Initial Account Opening Balance Deposit</td>
                                    <td class="font-monospace fw-bold">TXN-SEED-001</td>
                                    <td class="fw-bold text-success">+ ₹ 50,000.00</td>
                                    <td><span class="badge bg-success"><i class="bi bi-check-circle-fill me-1"></i>Success</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

            </div>

            <!-- RIGHT SIDEBAR (COLUMN 3) -->
            <div class="col-lg-3 p-3 p-lg-4 bg-white">

                <!-- Live Notifications Feed -->
                <div class="mb-4">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h6 class="fw-bold text-dark mb-0"><i class="bi bi-bell-fill text-primary me-2"></i>Notifications</h6>
                        <a href="support.jsp" class="fs-8 text-primary fw-bold text-decoration-none">View All <i class="bi bi-arrow-right me-1"></i></a>
                    </div>

                    <div class="card border-0 bg-light p-3 rounded-3 mb-2">
                        <div class="d-flex align-items-start">
                            <div class="bg-success text-white rounded-circle p-2 me-2 d-flex align-items-center justify-content-center" style="width:32px; height:32px;">
                                <i class="bi bi-currency-rupee fs-6"></i>
                            </div>
                            <div>
                                <h6 class="fw-bold fs-7 mb-0">Payment Received</h6>
                                <p class="text-muted fs-8 mb-0"><strong class="text-success">+ ₹ 2,000</strong> from Amit Kumar</p>
                                <small class="text-muted fs-8 opacity-75">2 min ago</small>
                            </div>
                        </div>
                    </div>

                    <div class="card border-0 bg-light p-3 rounded-3 mb-2">
                        <div class="d-flex align-items-start">
                            <div class="bg-primary text-white rounded-circle p-2 me-2 d-flex align-items-center justify-content-center" style="width:32px; height:32px;">
                                <i class="bi bi-info-circle fs-6"></i>
                            </div>
                            <div>
                                <h6 class="fw-bold fs-7 mb-0">Loan Application Approved</h6>
                                <p class="text-muted fs-8 mb-0">Congratulations! Personal loan pre-approved.</p>
                                <small class="text-muted fs-8 opacity-75">10 min ago</small>
                            </div>
                        </div>
                    </div>

                    <div class="card border-0 bg-light p-3 rounded-3">
                        <div class="d-flex align-items-start">
                            <div class="bg-primary text-white rounded-circle p-2 me-2 d-flex align-items-center justify-content-center" style="width:32px; height:32px;">
                                <i class="bi bi-display fs-6"></i>
                            </div>
                            <div>
                                <h6 class="fw-bold fs-7 mb-1">Official Apps Available</h6>
                                <p class="text-muted fs-8 mb-2">Download official Android APK &amp; Windows Desktop Apps.</p>
                                <div class="d-flex gap-2">
                                    <a href="../api/app/download" class="btn btn-sm btn-success py-1 px-2 fs-8 fw-bold"><i class="bi bi-android2 me-1"></i>APK</a>
                                    <a href="../api/desktop/download" class="btn btn-sm btn-primary py-1 px-2 fs-8 fw-bold"><i class="bi bi-windows me-1"></i>Windows EXE</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Instant Loan Offer Banner -->
                <div class="loan-offer-banner mb-4">
                    <span class="badge bg-warning text-dark px-2 py-1 mb-2 fw-bold fs-8">INSTANT LOAN</span>
                    <h5 class="fw-bold text-white mb-2">Get Instant Loan Up to ₹5 Lakhs</h5>
                    <p class="fs-8 text-light opacity-90 mb-3">Minimal documentation, instant eligibility calculation, and 24-hour disbursement.</p>
                    <a href="loans.jsp" class="btn btn-warning btn-sm fw-bold px-4 py-2 text-dark shadow-sm">Apply Now</a>
                </div>

                <!-- Account Services Grid (6 Services) -->
                <div>
                    <h6 class="fw-bold text-dark mb-3"><i class="bi bi-grid-3x3-gap-fill text-primary me-2"></i>Account Services</h6>
                    <div class="row g-2">
                        <div class="col-6">
                            <a href="loans.jsp" class="account-service-card d-block">
                                <i class="bi bi-percent fs-3 text-warning mb-1 d-block"></i>
                                <span class="fw-bold fs-8">Loan Services</span>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="fd-rd.jsp" class="account-service-card d-block">
                                <i class="bi bi-piggy-bank fs-3 text-danger mb-1 d-block"></i>
                                <span class="fw-bold fs-8">FD / RD</span>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="cards.jsp" class="account-service-card d-block">
                                <i class="bi bi-shield-check fs-3 text-primary mb-1 d-block"></i>
                                <span class="fw-bold fs-8">Insurance</span>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="cards.jsp" class="account-service-card d-block">
                                <i class="bi bi-credit-card-2-front fs-3 text-primary mb-1 d-block"></i>
                                <span class="fw-bold fs-8">Card Services</span>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="services.jsp" class="account-service-card d-block">
                                <i class="bi bi-book fs-3 text-info mb-1 d-block"></i>
                                <span class="fw-bold fs-8">Cheque Book</span>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="support.jsp" class="account-service-card d-block">
                                <i class="bi bi-headset fs-3 text-primary mb-1 d-block"></i>
                                <span class="fw-bold fs-8">Complaints</span>
                            </a>
                        </div>
                    </div>
                </div>

            </div>

        </div>
    </div>

    <!-- Bottom Security Status Bar -->
    <div class="bottom-fixed-bar py-2 px-3 no-print">
        <div class="container-fluid d-flex justify-content-between align-items-center flex-wrap gap-2">
            <div>
                <i class="bi bi-shield-lock-fill text-success me-1"></i>Your data is secure with 256-bit SSL encryption
            </div>
            <div>
                <span class="badge bg-success me-3"><i class="bi bi-circle-fill me-1"></i>Server Status : Online</span>
                <small class="text-muted">Last Login : <span id="dashLastLogin">Just Now</span></small>
            </div>
            <div>
                <a href="support.jsp" class="btn btn-primary btn-sm rounded-pill px-3 fw-bold"><i class="bi bi-chat-dots-fill me-1"></i>Need Help? Chat Now</a>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="../assets/js/main.js"></script>
    <script src="../assets/js/voice-announcement.js"></script>
    <script>
        let rawBalance = 50000.00;
        let isBalanceHidden = false;

        function toggleBalanceVisibility() {
            isBalanceHidden = !isBalanceHidden;
            const balElem = document.getElementById('displayBalance');
            const btnElem = document.getElementById('toggleBalBtn');
            if (isBalanceHidden) {
                balElem.innerText = '₹ ••••••••';
                btnElem.innerHTML = '<i class="bi bi-eye-slash-fill fs-6"></i>';
            } else {
                balElem.innerText = '₹ ' + rawBalance.toLocaleString('en-IN', {minimumFractionDigits: 2});
                btnElem.innerHTML = '<i class="bi bi-eye-fill fs-6"></i>';
            }
        }

        async function loadDashboard(showLoader = true) {
            const profRes = await apiFetch('/customer/profile', 'GET', null, showLoader);
            if (profRes && profRes.success && profRes.data) {
                document.getElementById('dashCustName').innerText = profRes.data.fullName;
                document.getElementById('headerProfileName').innerText = profRes.data.fullName;
                document.getElementById('dashCustId').innerText = 'Customer ID : ' + profRes.data.customerNumber;
            }

            const res = await apiFetch('/accounts/list', 'GET', null, showLoader);
            if (res && res.success && res.data.length > 0) {
                const acc = res.data[0];
                rawBalance = acc.availableBalance || 50000.00;
                if (!isBalanceHidden) {
                    document.getElementById('displayBalance').innerText = '₹ ' + rawBalance.toLocaleString('en-IN', {minimumFractionDigits: 2});
                }
                document.getElementById('displayMaskedAcc').innerText = 'Account No. : ****' + acc.accountNumber.substring(acc.accountNumber.length - 4) + ' | ' + (acc.typeName || 'Savings Account');
            }

            const notifRes = await apiFetch('/notifications/unread-count', 'GET', null, showLoader);
            if (notifRes && notifRes.success && notifRes.data) {
                // Keep notification status updated
            }
        }
        loadDashboard(true);
        // Real-time background auto-polling every 4 seconds WITHOUT loading overlay
        setInterval(() => loadDashboard(false), 4000);
    </script>
</body>
</html>
