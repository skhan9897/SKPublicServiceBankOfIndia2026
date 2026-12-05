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

    <!-- Payment Receipt Modal -->
    <div class="modal fade" id="receiptModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg">
                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title fw-bold"><i class="bi bi-receipt me-2"></i>Official Fund Transfer Receipt</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4" id="receiptContent">
                    <div class="text-center pb-3 border-bottom mb-3">
                        <i class="bi bi-bank2 text-primary fs-1"></i>
                        <h5 class="fw-bold text-dark mb-0">SK PUBLIC SERVICE BANK OF INDIA</h5>
                        <small class="text-muted">Atomic Double-Entry Ledger Transaction</small>
                    </div>
                    <div class="mb-3">
                        <div class="d-flex justify-content-between mb-1"><span class="text-muted">Transaction Ref:</span><strong class="font-monospace" id="rcptRef">TXN-998821</strong></div>
                        <div class="d-flex justify-content-between mb-1"><span class="text-muted">From Account:</span><strong id="rcptFrom">1000000001</strong></div>
                        <div class="d-flex justify-content-between mb-1"><span class="text-muted">To Account:</span><strong id="rcptTo">1000000002</strong></div>
                        <div class="d-flex justify-content-between mb-1"><span class="text-muted">Transfer Mode:</span><strong id="rcptMode">IMPS</strong></div>
                        <div class="d-flex justify-content-between mb-1"><span class="text-muted">Amount:</span><strong id="rcptAmount" class="text-success fs-5">₹ 5,000.00</strong></div>
                        <div class="d-flex justify-content-between mb-1"><span class="text-muted">Status:</span><span class="badge bg-success">SUCCESS</span></div>
                        <div class="d-flex justify-content-between mb-1"><span class="text-muted">Timestamp:</span><strong id="rcptTime">2025-05-15 15:22:00</strong></div>
                    </div>
                    <div class="p-3 bg-light rounded-3 text-center">
                        <small class="text-muted"><i class="bi bi-shield-check-fill text-success me-1"></i>Double-Entry Accounting Ledger Synchronized Successfully.</small>
                    </div>
                </div>
                <div class="modal-footer bg-light border-0">
                    <button type="button" class="btn btn-secondary fw-bold" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary fw-bold" onclick="window.print()"><i class="bi bi-printer-fill me-1"></i>Print / Download Receipt</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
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
                resultDiv.innerHTML = '<div class="alert alert-success fw-bold"><i class="bi bi-check-circle-fill me-2"></i>Transfer Successful!</div>';
                document.getElementById('adminTransferForm').reset();
                loadTransfers();

                // Show Receipt Modal
                document.getElementById('rcptRef').innerText = res.data && res.data.transactionRef ? res.data.transactionRef : 'TXN-' + Date.now();
                document.getElementById('rcptFrom').innerText = fromAccountNumber;
                document.getElementById('rcptTo').innerText = toAccountNumber;
                document.getElementById('rcptMode').innerText = paymentMode;
                document.getElementById('rcptAmount').innerText = '₹ ' + amount.toLocaleString('en-IN', {minimumFractionDigits: 2});
                document.getElementById('rcptTime').innerText = new Date().toLocaleString();
                new bootstrap.Modal(document.getElementById('receiptModal')).show();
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
                        <td class="fw-bold text-success">₹ \${t.amount.toLocaleString('en-IN', {minimumFractionDigits: '2'})}</td>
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
