<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Money Transfer & Fund Management | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - MONEY TRANSFER & FUND MANAGEMENT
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
                    <h4 class="fw-bold text-primary mb-3"><i class="bi bi-arrow-left-right me-2"></i>Execute Admin Fund Transfer</h4>
                    <p class="text-muted fs-7">Transfer funds securely between customer accounts backed by atomic double-entry ledger verification.</p>

                    <form id="adminTransferForm" onsubmit="handleAdminTransfer(event)" class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label fw-bold">From Account Number</label>
                            <input type="text" class="form-control" id="fromAcc" required placeholder="1000000001" value="1000000001">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold">To Account Number</label>
                            <input type="text" class="form-control" id="toAcc" required placeholder="1000000002">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold">Amount (₹)</label>
                            <input type="number" step="0.01" class="form-control" id="transferAmount" required placeholder="5000.00">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold">Payment Mode</label>
                            <select class="form-select" id="paymentMode">
                                <option value="IMPS">IMPS (Instant 24/7)</option>
                                <option value="NEFT">NEFT (National Electronic)</option>
                                <option value="RTGS">RTGS (High Value Real-Time)</option>
                                <option value="INTERNAL">INTERNAL LEDGER TRANSFER</option>
                            </select>
                        </div>
                        <div class="col-12 mt-3">
                            <button type="submit" class="btn btn-primary fw-bold px-4 py-2"><i class="bi bi-send-fill me-2"></i>Execute Transfer</button>
                        </div>
                    </form>
                    <div id="transferResult" class="mt-3"></div>
                </div>

                <div class="card p-4 border-0 shadow-sm rounded-4 bg-white">
                    <h4 class="fw-bold text-primary mb-3"><i class="bi bi-clock-history me-2"></i>Recent Fund Transfers Ledger</h4>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Ref ID</th>
                                    <th>Amount</th>
                                    <th>Mode</th>
                                    <th>Status</th>
                                    <th>Timestamp</th>
                                </tr>
                            </thead>
                            <tbody id="transferTableBody">
                                <tr>
                                    <td class="font-monospace">TXN-984210</td>
                                    <td class="fw-bold text-success">₹ 10,000.00</td>
                                    <td>IMPS</td>
                                    <td><span class="badge bg-success">SUCCESS</span></td>
                                    <td>2025-05-15 11:20</td>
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
        async function handleAdminTransfer(event) {
            event.preventDefault();
            const fromAccountNumber = document.getElementById('fromAcc').value;
            const toAccountNumber = document.getElementById('toAcc').value;
            const amount = parseFloat(document.getElementById('transferAmount').value);
            const paymentMode = document.getElementById('paymentMode').value;
            const idempotencyKey = 'ADMIN-' + Date.now();

            const res = await apiFetch('/transactions/transfer', 'POST', {
                fromAccountNumber,
                toAccountNumber,
                amount,
                paymentMode,
                idempotencyKey
            });

            const resultDiv = document.getElementById('transferResult');
            if (res && res.success) {
                resultDiv.innerHTML = '<div class="alert alert-success fw-bold"><i class="bi bi-check-circle-fill me-2"></i>Transfer Successful! Ref ID: ' + (res.data ? res.data.transactionRef : 'OK') + '</div>';
                document.getElementById('adminTransferForm').reset();
                loadTransfers();
            } else {
                resultDiv.innerHTML = '<div class="alert alert-danger fw-bold"><i class="bi bi-exclamation-triangle-fill me-2"></i>Transfer Failed: ' + (res ? res.message : 'Unknown error') + '</div>';
            }
        }

        async function loadTransfers() {
            const res = await apiFetch('/admin/transactions');
            if (res && res.success && res.data && res.data.length > 0) {
                const tbody = document.getElementById('transferTableBody');
                tbody.innerHTML = '';
                res.data.forEach(t => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td class="font-monospace">\${t.transactionRef}</td>
                        <td class="fw-bold text-success">₹ \${t.amount.toLocaleString('en-IN', {minimumFractionDigits: 2})}</td>
                        <td>\${t.mode || 'IMPS'}</td>
                        <td><span class="badge bg-success">\${t.status}</span></td>
                        <td>\${t.createdAt || '2025-05-15'}</td>
                    `;
                    tbody.appendChild(tr);
                });
            }
        }
        loadTransfers();
    </script>
</body>
</html>
