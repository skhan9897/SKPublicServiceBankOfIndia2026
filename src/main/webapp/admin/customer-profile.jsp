<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Customer Command Profile | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100 py-4">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print mb-4">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - CUSTOMER COMMAND PROFILE
            </a>
            <div class="ms-auto">
                <a href="accounts.jsp" class="btn btn-outline-light btn-sm me-2"><i class="bi bi-arrow-left me-1"></i>Back to Accounts</a>
                <a href="../index.jsp" class="btn btn-outline-danger btn-sm">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container py-3">
        <!-- Profile Header Card -->
        <div class="card border-0 shadow-lg rounded-4 bg-white p-4 mb-4">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <span class="badge bg-danger px-3 py-1 mb-2 fw-bold"><i class="bi bi-shield-lock-fill me-1"></i>SUPER ADMIN AUTHORIZED COMMAND CENTER</span>
                    <h3 class="fw-bold text-dark mb-1" id="profileHolderName">Loading Customer...</h3>
                    <p class="text-muted mb-0 font-monospace">Account No: <span id="profileAccNum" class="fw-bold text-primary">---</span> | Customer ID: <span id="profileCustId">---</span></p>
                </div>
                <div class="col-md-4 text-md-end mt-3 mt-md-0">
                    <span class="badge bg-success fs-6 px-3 py-2" id="profileStatusBadge">ACTIVE</span>
                </div>
            </div>

            <hr class="my-4">

            <!-- Account Details Grid -->
            <div class="row g-3 text-dark">
                <div class="col-md-3">
                    <div class="p-3 bg-light rounded-3 border">
                        <small class="text-muted d-block">Available Balance</small>
                        <h4 class="fw-bold text-success mb-0" id="profileBalance">₹ 0.00</h4>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="p-3 bg-light rounded-3 border">
                        <small class="text-muted d-block">Account Type</small>
                        <h5 class="fw-bold text-primary mb-0" id="profileType">SAVINGS</h5>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="p-3 bg-light rounded-3 border">
                        <small class="text-muted d-block">Branch IFSC</small>
                        <h5 class="fw-bold text-dark mb-0 font-monospace">SKPB0000001</h5>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="p-3 bg-light rounded-3 border">
                        <small class="text-muted d-block">PAN / KYC Status</small>
                        <h5 class="fw-bold text-success mb-0"><i class="bi bi-check-circle-fill me-1"></i>VERIFIED</h5>
                    </div>
                </div>
            </div>
        </div>

        <!-- Admin Direct Action Controls Panel -->
        <div class="card border-0 shadow-lg rounded-4 bg-white p-4 mb-4">
            <h5 class="fw-bold text-danger mb-3"><i class="bi bi-sliders me-2"></i>Admin Direct Account Action Controls</h5>
            <div class="row g-3">
                <div class="col-md-3">
                    <button class="btn btn-success w-full py-3 fw-bold w-100" onclick="openDepositModal()"><i class="bi bi-cash-coin me-2"></i>Quick Deposit</button>
                </div>
                <div class="col-md-3">
                    <button class="btn btn-warning text-dark w-full py-3 fw-bold w-100" onclick="openWithdrawModal()"><i class="bi bi-dash-circle me-2"></i>Quick Withdrawal</button>
                </div>
                <div class="col-md-3">
                    <button class="btn btn-secondary w-full py-3 fw-bold w-100" id="freezeBtn" onclick="toggleFreezeAction()"><i class="bi bi-snow me-2"></i>Freeze / Unfreeze</button>
                </div>
                <div class="col-md-3">
                    <button class="btn btn-danger w-full py-3 fw-bold w-100" id="blockBtn" onclick="toggleBlockAction()"><i class="bi bi-lock me-2"></i>Block / Unblock</button>
                </div>
            </div>
        </div>

        <!-- Transaction Ledger -->
        <div class="card border-0 shadow-lg rounded-4 bg-white p-4">
            <h5 class="fw-bold text-primary mb-3"><i class="bi bi-journal-text me-2"></i>Account Statement &amp; Transaction Ledger</h5>
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Ref ID</th>
                            <th>Timestamp</th>
                            <th>Channel</th>
                            <th>Description</th>
                            <th>Amount</th>
                        </tr>
                    </thead>
                    <tbody id="profileTxnBody">
                        <tr>
                            <td colspan="5" class="text-center text-muted">Loading transactions...</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Quick Deposit Modal -->
    <div class="modal fade" id="depositModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg p-3">
                <div class="modal-header border-0">
                    <h5 class="modal-title fw-bold text-success"><i class="bi bi-cash-coin me-2"></i>Admin Quick Deposit</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-bold">Deposit Amount (₹)</label>
                        <input type="number" step="0.01" id="modalDepAmount" class="form-control form-control-lg" placeholder="10000.00">
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Narration</label>
                        <input type="text" id="modalDepNarration" class="form-control" value="Admin Cash Counter Deposit">
                    </div>
                    <button class="btn btn-success btn-lg w-100 fw-bold" onclick="submitAdminDeposit()"><i class="bi bi-check-circle me-2"></i>Confirm &amp; Credit Deposit</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Withdrawal Modal -->
    <div class="modal fade" id="withdrawModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow-lg p-3">
                <div class="modal-header border-0">
                    <h5 class="modal-title fw-bold text-danger"><i class="bi bi-dash-circle me-2"></i>Admin Quick Withdrawal</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-bold">Withdrawal Amount (₹)</label>
                        <input type="number" step="0.01" id="modalWitAmount" class="form-control form-control-lg" placeholder="5000.00">
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Branch / ATM Code</label>
                        <input type="text" id="modalWitBranch" class="form-control" value="Connaught Place Branch - Admin Counter">
                    </div>
                    <button class="btn btn-danger btn-lg w-100 fw-bold" onclick="submitAdminWithdrawal()"><i class="bi bi-check-circle me-2"></i>Confirm &amp; Debit Withdrawal</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="../assets/js/main.js"></script>
    <script>
        const urlParams = new URLSearchParams(window.location.search);
        const accountNum = urlParams.get('account') || '1000000001';
        let currentUserId = 1;

        async function loadCustomerProfile() {
            const res = await apiFetch('/admin/accounts');
            if (res && res.success && res.data) {
                const acc = res.data.find(a => a.accountNumber === accountNum) || res.data[0];
                if (acc) {
                    document.getElementById('profileHolderName').innerText = acc.customerName;
                    document.getElementById('profileAccNum').innerText = acc.accountNumber;
                    document.getElementById('profileCustId').innerText = 'CUST-' + acc.accountId;
                    document.getElementById('profileBalance').innerText = '₹ ' + acc.availableBalance.toLocaleString('en-IN', {minimumFractionDigits: 2});
                    document.getElementById('profileType').innerText = acc.typeName || 'SAVINGS';
                    document.getElementById('profileStatusBadge').innerText = acc.status;
                }
            }

            // Load transactions
            const txnRes = await apiFetch('/admin/transactions');
            if (txnRes && txnRes.success && txnRes.data) {
                const tbody = document.getElementById('profileTxnBody');
                tbody.innerHTML = '';
                txnRes.data.forEach(t => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td class="font-monospace fw-bold">\${t.transactionRef}</td>
                        <td>\${t.createdAt || '2025-05-15'}</td>
                        <td>\${t.channel || 'BRANCH'}</td>
                        <td>\${t.type} via \${t.mode || 'CASH'}</td>
                        <td class="fw-bold \${t.type === 'DEPOSIT' || t.type === 'CREDIT' ? 'text-success' : 'text-danger'}">₹ \${t.amount.toLocaleString('en-IN', {minimumFractionDigits: 2})}</td>
                    `;
                    tbody.appendChild(tr);
                });
            }
        }

        function openDepositModal() {
            new bootstrap.Modal(document.getElementById('depositModal')).show();
        }

        function openWithdrawModal() {
            new bootstrap.Modal(document.getElementById('withdrawModal')).show();
        }

        async function submitAdminDeposit() {
            const amount = parseFloat(document.getElementById('modalDepAmount').value);
            const narration = document.getElementById('modalDepNarration').value;
            if (!amount || amount <= 0) {
                alert('Please enter a valid deposit amount.');
                return;
            }
            const res = await apiFetch('/customer/deposits/request', 'POST', { accountNo: accountNum, amount, narration });
            if (res && res.success) {
                alert('Deposit Credited Successfully!');
                location.reload();
            } else {
                alert('Deposit Failed: ' + (res ? res.message : 'Unknown error'));
            }
        }

        async function submitAdminWithdrawal() {
            const amount = parseFloat(document.getElementById('modalWitAmount').value);
            const method = document.getElementById('modalWitBranch').value;
            if (!amount || amount <= 0) {
                alert('Please enter a valid withdrawal amount.');
                return;
            }
            const res = await apiFetch('/customer/withdrawals/request', 'POST', { accountNo: accountNum, amount, method });
            if (res && res.success) {
                alert('Withdrawal Debited Successfully!');
                location.reload();
            } else {
                alert('Withdrawal Failed: ' + (res ? res.message : 'Unknown error'));
            }
        }

        async function toggleFreezeAction() {
            const res = await apiFetch('/admin/customers/freeze?userId=' + currentUserId + '&freeze=true', 'POST');
            if (res && res.success) {
                alert('Account Freeze status toggled successfully.');
                location.reload();
            }
        }

        async function toggleBlockAction() {
            const res = await apiFetch('/admin/customers/block?userId=' + currentUserId + '&block=true', 'POST');
            if (res && res.success) {
                alert('Account Block status toggled successfully.');
                location.reload();
            }
        }

        loadCustomerProfile();
    </script>
</body>
</html>
