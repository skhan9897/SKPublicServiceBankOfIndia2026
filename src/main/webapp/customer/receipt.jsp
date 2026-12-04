<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Official Payment Receipt | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100 py-4">

    <!-- Top Action Bar (Hidden in Print View) -->
    <div class="container no-print mb-4" style="max-width: 600px;">
        <div class="d-flex justify-content-between align-items-center bg-dark text-white p-3 rounded-4 shadow-sm">
            <a href="dashboard.jsp" class="btn btn-outline-light btn-sm"><i class="bi bi-arrow-left me-1"></i>Dashboard</a>
            <div>
                <button class="btn btn-warning me-2 fw-bold" onclick="window.print()"><i class="bi bi-printer-fill me-1"></i>Print PDF</button>
                <button class="btn btn-success me-2 fw-bold" onclick="downloadPdfReceipt()"><i class="bi bi-download me-1"></i>Download PDF</button>
                <button class="btn btn-info text-white fw-bold" onclick="shareReceipt()"><i class="bi bi-share-fill me-1"></i>Share</button>
            </div>
        </div>
    </div>

    <!-- Official Payment Receipt Card -->
    <div class="container" style="max-width: 600px;">
        <div class="card p-0 shadow-lg border-0 rounded-4 bg-white overflow-hidden passbook-container" id="receiptCard">

            <!-- Receipt Header with Tricolour Background -->
            <div class="passbook-header text-center py-4">
                <div class="ashoka-chakra-badge bg-white mx-auto mb-2" style="width:54px; height:54px; font-size:1.8rem;">
                    <i class="bi bi-bank2 text-primary"></i>
                </div>
                <h3 class="fw-bold text-white mb-1">SK PUBLIC SERVICE BANK OF INDIA</h3>
                <span class="badge bg-success px-3 py-1 fs-7"><i class="bi bi-check-circle-fill me-1"></i>PAYMENT SUCCESSFUL</span>
            </div>

            <div class="p-4 p-md-5">

                <!-- Amount Banner -->
                <div class="text-center py-3 bg-light rounded-4 border mb-4">
                    <small class="text-muted fw-semibold d-block">TOTAL AMOUNT TRANSFERRED</small>
                    <h1 class="fw-bold text-success mb-0" id="rcptAmount">₹ 1,000.00</h1>
                    <small class="badge bg-info text-dark mt-1" id="rcptMode">INTERNAL TRANSFER</small>
                </div>

                <!-- Transaction Details Grid -->
                <div class="row g-3 fs-7 mb-4">
                    <div class="col-6 border-bottom pb-2">
                        <small class="text-muted d-block fw-semibold">TRANSACTION REF ID</small>
                        <span class="fw-bold font-monospace text-primary" id="rcptRef">TXN-1712345678-901</span>
                    </div>
                    <div class="col-6 border-bottom pb-2 text-end">
                        <small class="text-muted d-block fw-semibold">DATE &amp; TIME</small>
                        <span class="fw-bold" id="rcptTime">2025-05-15 10:15</span>
                    </div>

                    <div class="col-6 border-bottom pb-2">
                        <small class="text-muted d-block fw-semibold">SENDER NAME</small>
                        <span class="fw-bold" id="rcptSenderName">RAJESH KUMAR</span>
                    </div>
                    <div class="col-6 border-bottom pb-2 text-end">
                        <small class="text-muted d-block fw-semibold">SENDER ACCOUNT</small>
                        <span class="fw-bold font-monospace">1000XXXX01</span>
                    </div>

                    <div class="col-6 border-bottom pb-2">
                        <small class="text-muted d-block fw-semibold">VERIFIED RECIPIENT</small>
                        <span class="fw-bold text-success" id="rcptReceiverName">VERIFIED RECIPIENT</span>
                    </div>
                    <div class="col-6 border-bottom pb-2 text-end">
                        <small class="text-muted d-block fw-semibold">BANK / IFSC</small>
                        <span class="fw-bold font-monospace">SKPB0000001</span>
                    </div>

                    <div class="col-6">
                        <small class="text-muted d-block fw-semibold">TRANSFER FEE / CHARGES</small>
                        <span class="fw-bold text-dark">₹ 0.00</span>
                    </div>
                    <div class="col-6 text-end">
                        <small class="text-muted d-block fw-semibold">PAYMENT STATUS</small>
                        <span class="badge bg-success">SUCCESS</span>
                    </div>
                </div>

                <!-- Receipt QR Code & Stamp -->
                <div class="d-flex justify-content-between align-items-center pt-3 border-top">
                    <div>
                        <div class="passbook-seal-badge" style="width:64px; height:64px; font-size:0.6rem;">
                            <i class="bi bi-shield-fill-check fs-5"></i>
                            <span>VERIFIED<br>RECEIPT</span>
                        </div>
                    </div>
                    <div class="text-end">
                        <img id="rcptQrCode" src="https://api.qrserver.com/v1/create-qr-code/?size=100x100&data=TXN-1712345678-901" alt="Receipt QR" class="img-fluid p-1 border rounded-2" style="width: 70px;">
                        <small class="d-block text-muted fs-8 mt-1">Scan to Verify Receipt</small>
                    </div>
                </div>

                <div class="mt-4 pt-3 border-top text-center text-muted fs-8">
                    <p class="mb-0">This is an official computer-generated Payment Receipt issued by SK Public Service Bank of India. Verified via double-entry accounting ledger.</p>
                </div>

            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        const urlParams = new URLSearchParams(window.location.search);
        const txnRef = urlParams.get('ref') || 'TXN-' + Date.now();

        async function loadReceiptDetails() {
            const res = await apiFetch('/payments/receipt/' + encodeURIComponent(txnRef));
            if (res && res.success && res.data) {
                document.getElementById('rcptRef').innerText = res.data.transactionRef;
                document.getElementById('rcptAmount').innerText = '₹ ' + (res.data.amount || 1000).toLocaleString('en-IN', {minimumFractionDigits: 2});
                document.getElementById('rcptMode').innerText = (res.data.paymentMode || 'INTERNAL') + ' TRANSFER';
                document.getElementById('rcptTime').innerText = res.data.createdAt || 'Just Now';
                document.getElementById('rcptSenderName').innerText = res.data.senderName || 'RAJESH KUMAR';
                document.getElementById('rcptReceiverName').innerText = res.data.receiverName || 'VERIFIED RECIPIENT';
                document.getElementById('rcptQrCode').src = 'https://api.qrserver.com/v1/create-qr-code/?size=100x100&data=' + encodeURIComponent('skpsbi://receipt?ref=' + res.data.transactionRef);
            }
        }

        function downloadPdfReceipt() {
            window.print();
        }

        async function shareReceipt() {
            const ref = document.getElementById('rcptRef').innerText;
            const amt = document.getElementById('rcptAmount').innerText;
            const rec = document.getElementById('rcptReceiverName').innerText;
            const shareText = `Official Payment Receipt - SK Public Service Bank of India\nRef ID: ${ref}\nAmount: ${amt}\nSent To: ${rec}\nStatus: SUCCESS\nView Online: ${window.location.href}`;

            if (navigator.share) {
                try {
                    await navigator.share({
                        title: 'SKPSBI Payment Receipt',
                        text: shareText,
                        url: window.location.href
                    });
                } catch (e) {
                    copyShareText(shareText);
                }
            } else {
                copyShareText(shareText);
            }
        }

        function copyShareText(text) {
            navigator.clipboard.writeText(text);
            alert('Payment Receipt Details Copied to Clipboard! You can now paste and share via WhatsApp or Email.');
        }

        loadReceiptDetails();
    </script>
</body>
</html>
