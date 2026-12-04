<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fixed Deposit & Recurring Deposit | SK Public Service Bank of India</title>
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
                    <li class="nav-item"><a class="nav-link" href="loans.jsp">Loans</a></li>
                    <li class="nav-item"><a class="nav-link active" href="fd-rd.jsp">FD & RD</a></li>
                    <li class="nav-item"><a class="nav-link" href="bills.jsp">Bills</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4 p-md-5 shadow-lg border-0 rounded-4 bg-white">
                    <h4 class="fw-bold text-primary mb-3"><i class="bi bi-piggy-bank me-2"></i>Open Fixed Deposit (FD)</h4>
                    <p class="text-muted fs-7 mb-4">Earn up to 7.00% p.a. guaranteed return on Fixed Deposit investments.</p>

                    <form onsubmit="event.preventDefault(); alert('FD Opened Successfully! Your FD Certificate has been generated.'); window.location.href='dashboard.jsp';">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Principal Deposit Amount (₹)</label>
                            <input type="number" class="form-control form-control-lg" min="1000" placeholder="10000.00" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Tenure</label>
                            <select class="form-select form-select-lg">
                                <option value="12">12 Months (7.00% p.a.)</option>
                                <option value="24">24 Months (7.25% p.a.)</option>
                                <option value="36">36 Months (7.50% p.a.)</option>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-saffron btn-lg w-100 fw-bold"><i class="bi bi-shield-lock-fill me-1"></i>Open FD Instantly</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
