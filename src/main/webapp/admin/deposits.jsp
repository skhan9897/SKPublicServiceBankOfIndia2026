<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Deposit & Withdrawal Management | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - DEPOSIT & WITHDRAWAL MANAGEMENT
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
                <div class="row g-4 mb-4">
                    <!-- Deposit Form Card -->
                    <div class="col-lg-6">
                        <div class="card p-4 border-0 shadow-sm rounded-4 bg-white h-100">
                            <h4 class="fw-bold text-success mb-3"><i class="bi bi-piggy-bank me-2"></i>Process Cash / Branch Deposit</h4>
                            <form id="depositForm" onsubmit="handleDeposit(event)" class="row g-3">
                                <div class="col-12">
                                    <label class="form-label fw-bold">Customer Account Number</label>
                                    <input type="text" class="form-control" id="depAccount" required placeholder="1000000001" value="1000000001">
                                </div>
                                <div class="col-12">
                                    <label class="form-label fw-bold">Deposit Amount (₹)</label>
                                    <input type="number" step="0.01" class="form-control" id="depAmount" required placeholder="10000.00">
                                </div>
                                <div class="col-12">
                                    <label class="form-label fw-bold">Deposit Narration / Source</label>
                                    <input type="text" class="form-control" id="depNarration" value="Branch Cash Counter Deposit">
                                </div>
                                <div class="col-12 mt-3">
                                    <button type="submit" class="btn btn-success fw-bold px-4 py-2 w-100"><i class="bi bi-plus-circle-fill me-2"></i>Credit Deposit to Ledger</button>
                                </div>
                            </form>
                            <div id="depResult" class="mt-2"></div>
                        </div>
                    </div>

                    <!-- Withdrawal Form Card -->
                    <div class="col-lg-6">
                        <div class="card p-4 border-0 shadow-sm rounded-4 bg-white h-100">
                            <h4 class="fw-bold text-danger mb-3"><i class="bi bi-cash-stack me-2"></i>Process Branch Cash Withdrawal</h4>
                            <form id="withdrawForm" onsubmit="handleWithdrawal(event)" class="row g-3">
                                <div class="col-12">
                                    <label class="form-label fw-bold">Customer Account Number</label>
                                    <input type="text" class="form-control" id="witAccount" required placeholder="1000000001" value="1000000001">
                                </div>
                                <div class="col-12">
                                    <label class="form-label fw-bold">Withdrawal Amount (₹)</label>
                                    <input type="number" step="0.01" class="form-control" id="witAmount" required placeholder="5000.00">
                                </div>
                                <div class="col-12">
                                    <label class="form-label fw-bold">ATM / Branch Code</label>
                                    <input type="text" class="form-control" id="witBranch" value="Connaught Place Branch - ATM #01">
                                </div>
                                <div class="col-12 mt-3">
                                    <button type="submit" class="btn btn-danger fw-bold px-4 py-2 w-100"><i class="bi bi-dash-circle-fill me-2"></i>Debit Withdrawal from Ledger</button>
                                </div>
                            </form>
                            <div id="witResult" class="mt-2"></div>
                        </div>
                    </div>
                </div>

                <div class="card p-4 border-0 shadow-sm rounded-4 bg-white">
                    <h4 class="fw-bold text-primary mb-3"><i class="bi bi-list-check me-2"></i>Recent Deposit & Withdrawal Ledger</h4>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Ref ID</th>
                                    <th>Type</th>
                                    <th>Amount</th>
                                    <th>Mode</th>
                                    <th>Status</th>
                                    <th>Timestamp</th>
                                </tr>
                            </thead>
                            <tbody id="depositTableBody">
                                <tr>
                                    <td class="font-monospace">DEP-10924</td>
                                    <td><span class="badge bg-success">DEPOSIT</span></td>
                                    <td class="fw-bold text-success">+ ₹ 25,000.00</td>
                                    <td>BRANCH_CASH</td>
                                    <td><span class="badge bg-success">SUCCESS</span></td>
                                    <td>2025-05-15 12:10</td>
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
        async function handleDeposit(event) {
            event.preventDefault();
            const accountNo = document.getElementById('depAccount').value;
            const amount = parseFloat(document.getElementById('depAmount').value);
            const narration = document.getElementById('depNarration').value;

            const res = await apiFetch('/customer/deposits/request', 'POST', { accountNo, amount, narration });
            const resultDiv = document.getElementById('depResult');
            if (res && res.success) {
                resultDiv.innerHTML = '<div class="alert alert-success fw-bold py-2 fs-8">Deposit Credited Successfully!</div>';
                document.getElementById('depositForm').reset();
            } else {
                resultDiv.innerHTML = '<div class="alert alert-danger fw-bold py-2 fs-8">Deposit Failed: ' + (res ? res.message : 'Error') + '</div>';
            }
        }

        async function handleWithdrawal(event) {
            event.preventDefault();
            const accountNo = document.getElementById('witAccount').value;
            const amount = parseFloat(document.getElementById('witAmount').value);
            const method = document.getElementById('witBranch').value;

            const res = await apiFetch('/customer/withdrawals/request', 'POST', { accountNo, amount, method });
            const resultDiv = document.getElementById('witResult');
            if (res && res.success) {
                resultDiv.innerHTML = '<div class="alert alert-success fw-bold py-2 fs-8">Withdrawal Processed Successfully!</div>';
                document.getElementById('withdrawForm').reset();
            } else {
                resultDiv.innerHTML = '<div class="alert alert-danger fw-bold py-2 fs-8">Withdrawal Failed: ' + (res ? res.message : 'Error') + '</div>';
            }
        }
    </script>
</body>
</html>
