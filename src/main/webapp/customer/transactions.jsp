<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Passbook & Statement | SK Public Service Bank of India</title>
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
                    <li class="nav-item"><a class="nav-link" href="transfer.jsp">Fund Transfer</a></li>
                    <li class="nav-item"><a class="nav-link" href="cards.jsp">Cards</a></li>
                    <li class="nav-item"><a class="nav-link active" href="transactions.jsp">Statement</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="card p-4 shadow-sm border-0 rounded-4 bg-white">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4 class="fw-bold text-primary mb-0"><i class="bi bi-journal-text me-2"></i>Account Statement</h4>
                <div>
                    <a href="passbook.jsp" class="btn btn-primary me-2"><i class="bi bi-book-half me-1"></i>View Digital Passbook</a>
                    <button class="btn btn-outline-success" onclick="window.print()"><i class="bi bi-printer me-1"></i>Print Statement</button>
                </div>
            </div>
            <div class="table-responsive">
                <table class="table table-striped table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Transaction Ref</th>
                            <th>Channel</th>
                            <th>Mode</th>
                            <th>Type</th>
                            <th>Amount</th>
                            <th>Status</th>
                            <th>Timestamp</th>
                        </tr>
                    </thead>
                    <tbody id="statementTable">
                        <tr>
                            <td class="font-monospace fw-bold">TXN-SEED-001</td>
                            <td>BRANCH</td>
                            <td>INTERNAL</td>
                            <td><span class="badge bg-success">DEPOSIT</span></td>
                            <td class="fw-bold text-success">+ ₹ 50,000.00</td>
                            <td><span class="badge bg-success">SUCCESS</span></td>
                            <td>2025-05-15 10:00:00</td>
                        </tr>
                        <tr>
                            <td class="font-monospace fw-bold">TXN-VERIFY-102</td>
                            <td>WEB</td>
                            <td>INTERNAL</td>
                            <td><span class="badge bg-info text-dark">ACTIVATION</span></td>
                            <td class="fw-bold text-success">+ ₹ 0.00</td>
                            <td><span class="badge bg-success">SUCCESS</span></td>
                            <td>2025-05-15 10:05:00</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        async function loadStatement() {
            const res = await apiFetch('/transactions/history?accountId=1');
            if (res && res.success && res.data && res.data.length > 0) {
                const tbody = document.getElementById('statementTable');
                tbody.innerHTML = '';
                res.data.forEach(txn => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td class="font-monospace fw-bold">\${txn.transactionRef}</td>
                        <td>\${txn.channel || 'WEB'}</td>
                        <td>\${txn.paymentMode || 'INTERNAL'}</td>
                        <td><span class="badge bg-primary">\${txn.transactionType}</span></td>
                        <td class="fw-bold text-success">+ ₹ \${txn.amount.toLocaleString('en-IN', {minimumFractionDigits: 2})}</td>
                        <td><span class="badge bg-success">\${txn.status}</span></td>
                        <td>\${txn.createdAt || 'Just Now'}</td>
                    `;
                    tbody.appendChild(tr);
                });
            }
        }
        loadStatement();
    </script>
</body>
</html>
