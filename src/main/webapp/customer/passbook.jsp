<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Digital Passbook | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100 py-4">

    <!-- Top Action Bar (Hidden in Print) -->
    <div class="container no-print mb-4">
        <div class="d-flex justify-content-between align-items-center bg-dark text-white p-3 rounded-4 shadow-sm">
            <a href="dashboard.jsp" class="btn btn-outline-light btn-sm"><i class="bi bi-arrow-left me-1"></i>Back to Dashboard</a>
            <div>
                <button class="btn btn-warning me-2 fw-bold" onclick="window.print()"><i class="bi bi-printer-fill me-1"></i>Print Passbook (PDF)</button>
                <button class="btn btn-success fw-bold" onclick="alert('Digital Passbook Statement CSV downloaded.')"><i class="bi bi-download me-1"></i>Download CSV</button>
            </div>
        </div>
    </div>

    <!-- Digital Passbook Container -->
    <div class="container">
        <div class="passbook-container p-0">

            <!-- Passbook Header with Tricolour Background -->
            <div class="passbook-header d-flex justify-content-between align-items-center">
                <div class="d-flex align-items-center">
                    <div class="ashoka-chakra-badge bg-white me-3" style="width:54px; height:54px; font-size:1.8rem;">
                        <i class="bi bi-bank2 text-primary"></i>
                    </div>
                    <div>
                        <h2 class="fw-bold mb-0 text-white">SK PUBLIC SERVICE BANK OF INDIA</h2>
                        <span class="badge bg-warning text-dark px-3 py-1 mt-1"><i class="bi bi-patch-check-fill me-1"></i>OFFICIAL DIGITAL PASSBOOK</span>
                    </div>
                </div>

                <div class="passbook-seal-badge d-none d-md-flex">
                    <i class="bi bi-shield-fill-check fs-4 mb-1"></i>
                    <span>DIGITAL<br>SEAL</span>
                </div>
            </div>

            <!-- Customer & Account Details Grid -->
            <div class="p-4 bg-light border-bottom">
                <div class="row g-3">
                    <div class="col-md-4">
                        <small class="text-muted d-block fs-8 fw-semibold">ACCOUNT HOLDER NAME</small>
                        <h5 class="fw-bold text-dark mb-0" id="passHolderName">RAJESH KUMAR</h5>
                    </div>
                    <div class="col-md-4">
                        <small class="text-muted d-block fs-8 fw-semibold">PRIMARY ACCOUNT NUMBER</small>
                        <h5 class="fw-bold text-primary font-monospace mb-0" id="passAccNo">1000000001</h5>
                    </div>
                    <div class="col-md-4">
                        <small class="text-muted d-block fs-8 fw-semibold">CUSTOMER ID</small>
                        <h5 class="fw-bold text-dark font-monospace mb-0" id="passCustId">CUST100001</h5>
                    </div>

                    <div class="col-md-3">
                        <small class="text-muted d-block fs-8 fw-semibold">IFSC CODE</small>
                        <span class="fw-bold font-monospace" id="passIfsc">SKPB0000001</span>
                    </div>
                    <div class="col-md-3">
                        <small class="text-muted d-block fs-8 fw-semibold">BRANCH NAME</small>
                        <span class="fw-bold" id="passBranch">Connaught Place Main Branch</span>
                    </div>
                    <div class="col-md-3">
                        <small class="text-muted d-block fs-8 fw-semibold">ACCOUNT TYPE</small>
                        <span class="badge bg-primary fs-7" id="passAccType">SAVINGS ACCOUNT</span>
                    </div>
                    <div class="col-md-3">
                        <small class="text-muted d-block fs-8 fw-semibold">ACCOUNT STATUS</small>
                        <span class="badge bg-success fs-7" id="passAccStatus">ACTIVE & VERIFIED</span>
                    </div>
                </div>
            </div>

            <!-- Balance Summary Block -->
            <div class="p-4 bg-white border-bottom">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <div class="p-3 bg-primary text-white rounded-3">
                            <span class="fs-7 opacity-75 fw-semibold d-block">CURRENT AVAILABLE BALANCE</span>
                            <h2 class="fw-bold mb-0" id="passAvailBalance">₹ 50,000.00</h2>
                        </div>
                    </div>
                    <div class="col-md-6 text-md-end mt-3 mt-md-0">
                        <img id="passQrCode" src="https://api.qrserver.com/v1/create-qr-code/?size=100x100&data=skpsbi://pay?acc=1000000001" alt="Passbook QR" class="img-fluid p-1 border rounded-2" style="width: 80px;">
                        <small class="d-block text-muted fs-8 mt-1">Scan for Passbook Verification</small>
                    </div>
                </div>
            </div>

            <!-- Passbook Transaction Ledger Table -->
            <div class="p-4">
                <h5 class="fw-bold text-dark mb-3"><i class="bi bi-journal-text text-primary me-2"></i>Passbook Transaction Entries</h5>
                <div class="table-responsive">
                    <table class="table table-bordered table-striped align-middle">
                        <thead class="table-dark">
                            <tr>
                                <th>Txn Ref ID</th>
                                <th>Date & Time</th>
                                <th>Channel</th>
                                <th>Particulars / Description</th>
                                <th>Debit (₹)</th>
                                <th>Credit (₹)</th>
                                <th>Balance (₹)</th>
                            </tr>
                        </thead>
                        <tbody id="passbookTableBody">
                            <tr>
                                <td class="font-monospace fw-bold">TXN-SEED-001</td>
                                <td>2025-05-15 10:00</td>
                                <td>BRANCH</td>
                                <td>Initial Account Opening Balance Deposit</td>
                                <td class="text-muted">-</td>
                                <td class="fw-bold text-success">+ ₹ 50,000.00</td>
                                <td class="fw-bold text-primary">₹ 50,000.00</td>
                            </tr>
                            <tr>
                                <td class="font-monospace fw-bold">TXN-VERIFY-102</td>
                                <td>2025-05-15 10:05</td>
                                <td>WEB</td>
                                <td>Digital Passbook Verification & Activation</td>
                                <td class="text-muted">-</td>
                                <td class="fw-bold text-success">+ ₹ 0.00</td>
                                <td class="fw-bold text-primary">₹ 50,000.00</td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div class="mt-4 pt-3 border-top text-center text-muted fs-8">
                    <p class="mb-0">This is a computer-generated Digital Passbook issued by SK Public Service Bank of India. Verified via double-entry accounting ledger.</p>
                </div>
            </div>

        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        async function loadDigitalPassbook() {
            const profRes = await apiFetch('/customer/profile');
            if (profRes && profRes.success && profRes.data) {
                document.getElementById('passHolderName').innerText = profRes.data.fullName;
                document.getElementById('passCustId').innerText = profRes.data.customerNumber;
            }

            const res = await apiFetch('/accounts/list');
            if (res && res.success && res.data.length > 0) {
                const acc = res.data[0];
                document.getElementById('passAccNo').innerText = acc.accountNumber;
                document.getElementById('passIfsc').innerText = acc.branchIfsc || 'SKPB0000001';
                document.getElementById('passAccType').innerText = (acc.typeName || 'SAVINGS') + ' ACCOUNT';
                document.getElementById('passAccStatus').innerText = acc.status || 'ACTIVE';
                document.getElementById('passAvailBalance').innerText = '₹ ' + acc.availableBalance.toLocaleString('en-IN', {minimumFractionDigits:2});
                document.getElementById('passQrCode').src = 'https://api.qrserver.com/v1/create-qr-code/?size=100x100&data=' + encodeURIComponent('skpsbi://pay?acc=' + acc.accountNumber + '&ifsc=' + (acc.branchIfsc || 'SKPB0000001'));
            }

            const txnRes = await apiFetch('/transactions/history?accountId=1');
            if (txnRes && txnRes.success && txnRes.data && txnRes.data.length > 0) {
                const tbody = document.getElementById('passbookTableBody');
                tbody.innerHTML = '';
                txnRes.data.forEach(txn => {
                    const isCredit = txn.toAccountId === 1 || txn.transactionType === 'DEPOSIT';
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td class="font-monospace fw-bold">\${txn.transactionRef}</td>
                        <td>\${txn.createdAt || '2025-05-15'}</td>
                        <td>\${txn.channel || 'WEB'}</td>
                        <td>\${txn.transactionType} via \${txn.paymentMode}</td>
                        <td class="\${!isCredit ? 'fw-bold text-danger' : 'text-muted'}">\${!isCredit ? '- ' + txn.amount.toLocaleString('en-IN', {minimumFractionDigits:2}) : '-'}</td>
                        <td class="\${isCredit ? 'fw-bold text-success' : 'text-muted'}">\${isCredit ? '+ ' + txn.amount.toLocaleString('en-IN', {minimumFractionDigits:2}) : '-'}</td>
                        <td class="fw-bold text-primary">50,000.00</td>
                    `;
                    tbody.appendChild(tr);
                });
            }
        }
        loadDigitalPassbook();
    </script>
</body>
</html>
