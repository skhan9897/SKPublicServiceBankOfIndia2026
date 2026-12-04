<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Money & Cash Deposit | SK Public Service Bank of India</title>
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
                    <li class="nav-item"><a class="nav-link" href="withdraw.jsp">Withdraw Cash</a></li>
                    <li class="nav-item"><a class="nav-link active" href="deposit.jsp">Add Money</a></li>
                    <li class="nav-item"><a class="nav-link" href="loans.jsp">Loans</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4 p-md-5 shadow-lg border-0 rounded-4 bg-white">
                    <h4 class="fw-bold text-success mb-3"><i class="bi bi-plus-circle-fill me-2"></i>Add Money to Savings Account</h4>
                    <p class="text-muted fs-7 mb-4">Instantly load funds into your primary savings account via Online UPI or Net Banking.</p>

                    <form onsubmit="event.preventDefault(); submitAddMoney();">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Amount to Add (₹)</label>
                            <input type="number" id="depAmount" class="form-control form-control-lg" min="100" placeholder="5000.00" required>
                        </div>
                        <button type="submit" class="btn btn-green btn-lg w-100 fw-bold"><i class="bi bi-wallet-fill me-1"></i>Add Funds Instantly</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        async function submitAddMoney() {
            const amt = parseFloat(document.getElementById('depAmount').value);
            const res = await apiFetch('/customer/deposits/request', 'POST', { amount: amt });
            if (res && res.success) {
                alert('Funds Added Successfully! Your updated balance is now available in your passbook.');
                window.location.href = 'dashboard.jsp';
            } else {
                alert('Add money request failed.');
            }
        }
    </script>
</body>
</html>
