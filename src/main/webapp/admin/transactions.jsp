<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Transaction Ledger Audit | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - TRANSACTION & LEDGER AUDIT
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
                    <h4 class="fw-bold text-primary mb-4"><i class="bi bi-journal-text me-2"></i>Double-Entry Transaction Ledger Audit</h4>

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
                            <tbody id="txnAuditBody">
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

    <script src="../assets/js/main.js"></script>
    <script>
        async function loadAuditTxns() {
            const res = await apiFetch('/admin/transactions');
            if (res && res.success && res.data && res.data.length > 0) {
                const tbody = document.getElementById('txnAuditBody');
                tbody.innerHTML = '';
                res.data.forEach(txn => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td class="font-monospace fw-bold">\${txn.transactionRef}</td>
                        <td class="fw-bold text-success">+ ₹ \${txn.amount.toLocaleString('en-IN', {minimumFractionDigits: 2})}</td>
                        <td>\${txn.channel || 'WEB'}</td>
                        <td><span class="badge bg-primary">\${txn.type}</span></td>
                        <td>\${txn.mode || 'INTERNAL'}</td>
                        <td><span class="badge bg-success">\${txn.status}</span></td>
                        <td>\${txn.createdAt || '2025-05-15'}</td>
                    `;
                    tbody.appendChild(tr);
                });
            }
        }
        loadAuditTxns();
    </script>
</body>
</html>
