<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Withdraw Cash | SK Public Service Bank of India</title>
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
                    <li class="nav-item"><a class="nav-link active" href="withdraw.jsp">Withdraw Cash</a></li>
                    <li class="nav-item"><a class="nav-link" href="deposit.jsp">Add Money</a></li>
                    <li class="nav-item"><a class="nav-link" href="loans.jsp">Loans</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4 p-md-5 shadow-lg border-0 rounded-4 bg-white">
                    <h4 class="fw-bold text-primary mb-3"><i class="bi bi-cash-stack me-2"></i>Request Branch / ATM Cash Withdrawal</h4>
                    <p class="text-muted fs-7 mb-4">Request digital pre-authorization for branch cash withdrawal or ATM card cash-out.</p>

                    <form onsubmit="event.preventDefault(); submitWithdrawal();">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Withdrawal Amount (₹)</label>
                            <input type="number" id="wAmount" class="form-control form-control-lg" min="100" max="50000" placeholder="1000.00" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Withdrawal Method</label>
                            <select id="wMethod" class="form-select form-select-lg">
                                <option value="BRANCH_CASH">Branch Cash Withdrawal (Connaught Place Main)</option>
                                <option value="ATM_CARD">ATM Card Withdrawal</option>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-saffron btn-lg w-100 fw-bold"><i class="bi bi-check-circle-fill me-1"></i>Submit Withdrawal Request</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        async function submitWithdrawal() {
            const amt = parseFloat(document.getElementById('wAmount').value);
            const method = document.getElementById('wMethod').value;
            const res = await apiFetch('/customer/withdrawals/request', 'POST', { amount: amt, method: method });
            if (res && res.success) {
                alert('Withdrawal Request Submitted Successfully! Reference ID: #WDR-' + res.data.withdrawalId);
                window.location.href = 'dashboard.jsp';
            } else {
                alert('Failed to submit withdrawal request.');
            }
        }
    </script>
</body>
</html>
