<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FD & RD Deposit Management | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - FD & RD DEPOSITS
            </a>
            <div class="ms-auto">
                <a href="dashboard.jsp" class="btn btn-outline-light btn-sm me-2">Admin Dashboard</a>
                <a href="../index.jsp" class="btn btn-outline-danger btn-sm">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container-fluid py-4">
        <div class="row">
            <jsp:include page="sidebar.jsp" />

            <div class="col-lg-9 col-md-8">
                <div class="card p-4 border-0 shadow-sm rounded-4 bg-white mb-4">
                    <h4 class="fw-bold text-primary mb-3"><i class="bi bi-piggy-bank me-2"></i>Fixed Deposit (FD) & Recurring Deposit (RD) Management</h4>
                    <p class="text-muted fs-7">Manage high-yield public FD/RD schemes, maturity calculations, and interest payout ledgers.</p>

                    <div class="row g-4 mb-4">
                        <div class="col-md-4">
                            <div class="p-3 bg-light rounded-3 text-center border">
                                <h6 class="text-muted">Total Active FDs</h6>
                                <h3 class="fw-bold text-primary mb-0">1,420</h3>
                                <small class="text-success fw-bold">₹ 48.50 Crores Portfolio</small>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="p-3 bg-light rounded-3 text-center border">
                                <h6 class="text-muted">Standard FD Rate</h6>
                                <h3 class="fw-bold text-success mb-0">7.25% p.a.</h3>
                                <small class="text-muted">Senior Citizens: +0.50% Extra</small>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="p-3 bg-light rounded-3 text-center border">
                                <h6 class="text-muted">Recurring Deposit Rate</h6>
                                <h3 class="fw-bold text-warning text-dark mb-0">6.80% p.a.</h3>
                                <small class="text-muted">Flexible Monthly Installments</small>
                            </div>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>FD / RD Account</th>
                                    <th>Customer Name</th>
                                    <th>Deposit Type</th>
                                    <th>Principal Amount</th>
                                    <th>Interest Rate</th>
                                    <th>Maturity Amount</th>
                                    <th>Status</th>
                                </tr>
                            </thead>
                            <tbody>
                                <tr>
                                    <td class="font-monospace fw-bold">FD-908124</td>
                                    <td class="fw-bold">Amit Kumar</td>
                                    <td><span class="badge bg-primary">FIXED DEPOSIT</span></td>
                                    <td class="fw-bold text-success">₹ 1,50,000.00</td>
                                    <td>7.25% (1 Year)</td>
                                    <td class="fw-bold text-success">₹ 1,61,087.00</td>
                                    <td><span class="badge bg-success">ACTIVE</span></td>
                                </tr>
                                <tr>
                                    <td class="font-monospace fw-bold">RD-440192</td>
                                    <td class="fw-bold">Priya Sharma</td>
                                    <td><span class="badge bg-warning text-dark">RECURRING DEPOSIT</span></td>
                                    <td class="fw-bold text-success">₹ 5,000 / mo</td>
                                    <td>6.80% (2 Years)</td>
                                    <td class="fw-bold text-success">₹ 1,28,450.00</td>
                                    <td><span class="badge bg-success">ACTIVE</span></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
</body>
</html>
