<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Payment & Send Money | SK Public Service Bank of India</title>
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
                    <small class="fs-8 text-light font-monospace opacity-75">SMART MULTI-METHOD PAYMENTS</small>
                </div>
            </a>
            <div class="collapse navbar-collapse" id="dashNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="dashboard.jsp">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link active" href="send-money.jsp">Send Money</a></li>
                    <li class="nav-item"><a class="nav-link" href="upi-qr.jsp">My UPI & QR</a></li>
                    <li class="nav-item"><a class="nav-link" href="cards.jsp">Cards</a></li>
                    <li class="nav-item"><a class="nav-link" href="transactions.jsp">Statement</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">

                <div class="card p-4 p-md-5 shadow-lg border-0 rounded-4 bg-white">
                    <h3 class="fw-bold text-primary mb-3"><i class="bi bi-send-check-fill me-2"></i>Smart Multi-Method Send Money</h3>
                    <p class="text-muted fs-7 mb-4">Select your preferred payment method. Recipient name and bank details will be verified before payment execution.</p>

                    <div id="globalAlert" class="alert alert-danger d-none" role="alert"></div>

                    <!-- Payment Method Tabs -->
                    <ul class="nav nav-pills nav-justified mb-4 bg-light p-2 rounded-3" id="paymentTabs" role="tablist">
                        <li class="nav-item" role="presentation">
                            <button class="nav-link active fw-bold" id="mobile-tab" data-bs-toggle="tab" data-bs-target="#mobilePane" type="button"><i class="bi bi-phone me-1"></i>Mobile</button>
                        </li>
                        <li class="nav-item" role="presentation">
                            <button class="nav-link fw-bold" id="upi-tab" data-bs-toggle="tab" data-bs-target="#upiPane" type="button"><i class="bi bi-qr-code me-1"></i>UPI ID</button>
                        </li>
                        <li class="nav-item" role="presentation">
                            <button class="nav-link fw-bold" id="qr-tab" data-bs-toggle="tab" data-bs-target="#qrPane" type="button"><i class="bi bi-camera me-1"></i>Scan QR</button>
                        </li>
                        <li class="nav-item" role="presentation">
                            <button class="nav-link fw-bold" id="bank-tab" data-bs-toggle="tab" data-bs-target="#bankPane" type="button"><i class="bi bi-bank me-1"></i>Account+IFSC</button>
                        </li>
                    </ul>

                    <div class="tab-content" id="paymentTabContent">

                        <!-- TAB A: MOBILE NUMBER PAYMENT -->
                        <div class="tab-pane fade show active" id="mobilePane" role="tabpanel">
                            <form onsubmit="event.preventDefault(); verifyAndPay('MOBILE');">
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Recipient Registered Mobile Number</label>
                                    <input type="tel" id="mobileNumberInput" class="form-control form-control-lg" placeholder="e.g. 9876543210" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Amount (₹)</label>
                                    <input type="number" id="mobileAmountInput" class="form-control form-control-lg" min="1" step="0.01" placeholder="1000.00" required>
                                </div>
                                <button type="submit" class="btn btn-saffron btn-lg w-100 py-2 fw-bold"><i class="bi bi-shield-check me-1"></i>Verify Recipient & Continue</button>
                            </form>
                        </div>

                        <!-- TAB B: UPI ID PAYMENT -->
                        <div class="tab-pane fade" id="upiPane" role="tabpanel">
                            <form onsubmit="event.preventDefault(); verifyAndPay('UPI');">
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Recipient UPI VPA (ID)</label>
                                    <input type="text" id="upiIdInput" class="form-control form-control-lg" placeholder="username@skpsbi or user@upi" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Amount (₹)</label>
                                    <input type="number" id="upiAmountInput" class="form-control form-control-lg" min="1" step="0.01" placeholder="1000.00" required>
                                </div>
                                <button type="submit" class="btn btn-saffron btn-lg w-100 py-2 fw-bold"><i class="bi bi-shield-check me-1"></i>Verify Recipient & Continue</button>
                            </form>
                        </div>

                        <!-- TAB C: QR CODE PAYMENT -->
                        <div class="tab-pane fade" id="qrPane" role="tabpanel">
                            <form onsubmit="event.preventDefault(); verifyAndPay('QR');">
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Paste QR Payload / Enter SK QR URI</label>
                                    <input type="text" id="qrInput" class="form-control form-control-lg" placeholder="skpsbi://pay?acc=1000000001&ifsc=SKPB0000001" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Amount (₹)</label>
                                    <input type="number" id="qrAmountInput" class="form-control form-control-lg" min="1" step="0.01" placeholder="1000.00" required>
                                </div>
                                <button type="submit" class="btn btn-saffron btn-lg w-100 py-2 fw-bold"><i class="bi bi-shield-check me-1"></i>Verify QR & Continue</button>
                            </form>
                        </div>

                        <!-- TAB D: BANK ACCOUNT & IFSC -->
                        <div class="tab-pane fade" id="bankPane" role="tabpanel">
                            <form onsubmit="event.preventDefault(); verifyAndPay('ACCOUNT');">
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Bank Account Number</label>
                                    <input type="text" id="accNumberInput" class="form-control form-control-lg" placeholder="1000000001" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">IFSC Code</label>
                                    <input type="text" id="ifscInput" class="form-control form-control-lg text-uppercase" value="SKPB0000001" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Amount (₹)</label>
                                    <input type="number" id="bankAmountInput" class="form-control form-control-lg" min="1" step="0.01" placeholder="1000.00" required>
                                </div>
                                <button type="submit" class="btn btn-saffron btn-lg w-100 py-2 fw-bold"><i class="bi bi-shield-check me-1"></i>Verify Account & Continue</button>
                            </form>
                        </div>

                    </div>

                </div>

            </div>
        </div>
    </div>

    <!-- VERIFIED RECEIVER CONFIRMATION MODAL -->
    <div class="modal fade" id="verifiedReceiverModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 rounded-4 shadow-lg">
                <div class="modal-header bg-success text-white">
                    <h5 class="modal-title fw-bold"><i class="bi bi-patch-check-fill me-2"></i>RECEIVER VERIFIED</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">

                    <div class="text-center mb-4">
                        <div class="ashoka-chakra-badge bg-light mx-auto mb-2" style="width:60px; height:60px; font-size:2rem;">
                            <i class="bi bi-person-check-fill text-success"></i>
                        </div>
                        <h4 class="fw-bold text-dark mb-1" id="recFullName">RAJESH KUMAR</h4>
                        <span class="badge bg-success px-3 py-1" id="recProvider">SK Public Service Bank of India</span>
                    </div>

                    <div class="p-3 bg-light rounded-3 mb-3">
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted fs-7">Masked Account:</span>
                            <span class="fw-bold font-monospace" id="recAccount">1000XXXX01</span>
                        </div>
                        <div class="d-flex justify-content-between mb-2">
                            <span class="text-muted fs-7">IFSC / Provider:</span>
                            <span class="fw-bold font-monospace" id="recIfsc">SKPB0000001</span>
                        </div>
                        <div class="d-flex justify-content-between">
                            <span class="text-muted fs-7">Transfer Amount:</span>
                            <span class="fw-bold text-success fs-5" id="recAmount">₹ 1,000.00</span>
                        </div>
                    </div>

                    <div class="alert alert-warning p-2 fs-8 mb-3">
                        <i class="bi bi-exclamation-triangle-fill me-1"></i><strong>Notice:</strong> Please verify the recipient's name and payment details carefully before proceeding.
                    </div>

                </div>
                <div class="modal-footer bg-light border-0 justify-content-between">
                    <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel Payment</button>
                    <button type="button" class="btn btn-green px-4 fw-bold" onclick="executeVerifiedPayment()"><i class="bi bi-send-fill me-1"></i>Confirm &amp; Send Funds</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="../assets/js/main.js"></script>
    <script>
        let currentTargetAccount = '';
        let currentTargetAmount = 0;

        async function verifyAndPay(type) {
            let endpoint = '';
            let body = {};

            if (type === 'MOBILE') {
                const mob = document.getElementById('mobileNumberInput').value;
                currentTargetAmount = parseFloat(document.getElementById('mobileAmountInput').value);
                endpoint = '/payments/verify/mobile';
                body = { mobileNumber: mob };
            } else if (type === 'UPI') {
                const upi = document.getElementById('upiIdInput').value;
                currentTargetAmount = parseFloat(document.getElementById('upiAmountInput').value);
                endpoint = '/payments/verify/upi';
                body = { upiId: upi };
            } else if (type === 'QR') {
                const qr = document.getElementById('qrInput').value;
                currentTargetAmount = parseFloat(document.getElementById('qrAmountInput').value);
                endpoint = '/payments/verify/qr';
                body = { qrPayload: qr };
            } else if (type === 'ACCOUNT') {
                const acc = document.getElementById('accNumberInput').value;
                const ifsc = document.getElementById('ifscInput').value;
                currentTargetAmount = parseFloat(document.getElementById('bankAmountInput').value);
                endpoint = '/payments/verify/account';
                body = { accountNumber: acc, ifscCode: ifsc };
            }

            const res = await apiFetch(endpoint, 'POST', body);
            if (res && res.success && res.data && res.data.verificationStatus === 'VERIFIED') {
                document.getElementById('recFullName').innerText = res.data.receiverFullName;
                document.getElementById('recAccount').innerText = res.data.maskedAccountNumber || 'VERIFIED_VPA';
                document.getElementById('recIfsc').innerText = res.data.ifscCode || res.data.providerName;
                document.getElementById('recProvider').innerText = res.data.bankName;
                document.getElementById('recAmount').innerText = '₹ ' + currentTargetAmount.toLocaleString('en-IN', {minimumFractionDigits: 2});
                currentTargetAccount = res.data.accountNumber || '1000000001';

                const modal = new bootstrap.Modal(document.getElementById('verifiedReceiverModal'));
                modal.show();
            } else {
                showAlert(res ? (res.data ? res.data.message : res.message) : 'Verification failed.');
            }
        }

        async function executeVerifiedPayment() {
            const res = await apiFetch('/transactions/transfer', 'POST', {
                fromAccountNumber: '1000000001',
                toAccountNumber: currentTargetAccount,
                amount: currentTargetAmount,
                paymentMode: 'INTERNAL',
                idempotencyKey: 'PAY-' + Date.now()
            });

            if (res && res.success) {
                alert('Payment Executed Successfully! Generating Digital Receipt...');
                window.location.href = 'receipt.jsp?ref=' + encodeURIComponent(res.data.transactionRef);
            } else {
                alert('Payment failed: ' + (res ? res.message : 'Unknown error'));
            }
        }
    </script>
</body>
</html>
