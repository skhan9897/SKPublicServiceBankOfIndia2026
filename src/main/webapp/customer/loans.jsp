<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loan Applications & EMI Calculator | SK Public Service Bank of India</title>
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
                    <li class="nav-item"><a class="nav-link active" href="loans.jsp">Loans</a></li>
                    <li class="nav-item"><a class="nav-link" href="fd-rd.jsp">FD & RD</a></li>
                    <li class="nav-item"><a class="nav-link" href="bills.jsp">Bills</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="row g-4">
            <div class="col-md-6">
                <div class="card p-4 shadow-lg border-0 rounded-4 bg-white">
                    <h4 class="fw-bold text-primary mb-3"><i class="bi bi-calculator me-2"></i>EMI Calculator</h4>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Loan Principal Amount (₹)</label>
                        <input type="number" id="emiAmt" class="form-control" value="100000" oninput="calculateEmi()">
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Interest Rate (% p.a.)</label>
                        <input type="number" id="emiRate" class="form-control" value="10.5" step="0.1" oninput="calculateEmi()">
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Tenure (Months)</label>
                        <input type="number" id="emiMonths" class="form-control" value="12" oninput="calculateEmi()">
                    </div>

                    <div class="p-3 bg-light rounded-3 text-center">
                        <span class="text-muted fs-7 fw-semibold d-block">ESTIMATED MONTHLY EMI</span>
                        <h3 class="fw-bold text-success mb-0" id="emiResult">₹ 8,815.00</h3>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card p-4 shadow-lg border-0 rounded-4 bg-white">
                    <h4 class="fw-bold text-success mb-3"><i class="bi bi-file-earmark-text me-2"></i>Apply for Digital Loan</h4>
                    <form onsubmit="event.preventDefault(); submitLoanApp();">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Select Loan Type</label>
                            <select id="loanType" class="form-select">
                                <option value="PERSONAL_LOAN">Personal Loan (10.50% p.a.)</option>
                                <option value="HOME_LOAN">Home Loan (8.50% p.a.)</option>
                                <option value="VEHICLE_LOAN">Vehicle Loan (9.00% p.a.)</option>
                                <option value="EDUCATION_LOAN">Education Loan (7.50% p.a.)</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Required Loan Amount (₹)</label>
                            <input type="number" id="loanReqAmt" class="form-control" placeholder="100000.00" required>
                        </div>
                        <button type="submit" class="btn btn-saffron w-100 fw-bold py-2"><i class="bi bi-send-fill me-1"></i>Submit Loan Application</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        async function calculateEmi() {
            const p = parseFloat(document.getElementById('emiAmt').value) || 100000;
            const r = parseFloat(document.getElementById('emiRate').value) || 10.5;
            const m = parseInt(document.getElementById('emiMonths').value) || 12;

            const res = await apiFetch('/customer/loans/calculate-emi', 'POST', { amount: p, rate: r, months: m });
            if (res && res.success && res.data) {
                document.getElementById('emiResult').innerText = '₹ ' + res.data.monthlyEmi.toLocaleString('en-IN', {maximumFractionDigits: 2});
            }
        }

        async function submitLoanApp() {
            const lt = document.getElementById('loanType').value;
            const amt = parseFloat(document.getElementById('loanReqAmt').value);
            const res = await apiFetch('/customer/loans/apply', 'POST', { loanType: lt, amount: amt });
            if (res && res.success) {
                alert('Loan Application Submitted Successfully! Application ID: #LN-' + res.data.applicationId);
                window.location.href = 'dashboard.jsp';
            }
        }
    </script>
</body>
</html>
