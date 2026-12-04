<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loan Management | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - LOAN MANAGEMENT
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
                <div class="card p-4 border-0 shadow-sm rounded-4 bg-white">
                    <h4 class="fw-bold text-primary mb-4"><i class="bi bi-cash-coin me-2"></i>Loan Applications & Disbursement Queue</h4>

                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>App ID</th>
                                    <th>Customer Name</th>
                                    <th>Loan Product</th>
                                    <th>Amount</th>
                                    <th>Status</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody id="loanTableBody">
                                <tr>
                                    <td>#LN-9002</td>
                                    <td class="fw-bold">Rajesh Kumar</td>
                                    <td>PERSONAL LOAN</td>
                                    <td class="fw-bold text-primary">₹ 2,00,000.00</td>
                                    <td><span class="badge bg-warning text-dark">PENDING</span></td>
                                    <td>
                                        <button class="btn btn-success btn-sm me-1" onclick="alert('Loan sent to Maker-Checker Queue for disbursement.')">Disburse</button>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        async function loadLoans() {
            const res = await apiFetch('/admin/loans');
            if (res && res.success && res.data && res.data.length > 0) {
                const tbody = document.getElementById('loanTableBody');
                tbody.innerHTML = '';
                res.data.forEach(l => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td>#LN-\${l.applicationId}</td>
                        <td class="fw-bold">\${l.customerName}</td>
                        <td>\${l.loanType}</td>
                        <td class="fw-bold text-primary">₹ \${l.requestedAmount.toLocaleString('en-IN', {minimumFractionDigits: 2})}</td>
                        <td><span class="badge bg-warning text-dark">\${l.status}</span></td>
                        <td>
                            <button class="btn btn-success btn-sm me-1" onclick="alert('Loan sent to Maker-Checker Queue.')">Disburse</button>
                        </td>
                    `;
                    tbody.appendChild(tr);
                });
            }
        }
        loadLoans();
    </script>
</body>
</html>
