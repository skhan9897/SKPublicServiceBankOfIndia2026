<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Utility Bill Payments & Recharge | SK Public Service Bank of India</title>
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
                    <li class="nav-item"><a class="nav-link" href="fd-rd.jsp">FD & RD</a></li>
                    <li class="nav-item"><a class="nav-link active" href="bills.jsp">Bills & Recharge</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4 p-md-5 shadow-lg border-0 rounded-4 bg-white">
                    <h4 class="fw-bold text-primary mb-3"><i class="bi bi-receipt me-2"></i>Utility Bill Payment & Mobile Recharge</h4>

                    <form onsubmit="event.preventDefault(); payBill();">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Bill Category</label>
                            <select id="billCat" class="form-select">
                                <option value="ELECTRICITY">Electricity Bill</option>
                                <option value="MOBILE_RECHARGE">Mobile Prepaid Recharge</option>
                                <option value="DTH">DTH Recharge</option>
                                <option value="WATER">Water Bill</option>
                                <option value="GAS">Piped Gas / LPG</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Consumer / Mobile Number</label>
                            <input type="text" id="billConsumer" class="form-control" placeholder="Consumer Ref Number" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Amount (₹)</label>
                            <input type="number" id="billAmt" class="form-control" placeholder="500.00" required>
                        </div>
                        <button type="submit" class="btn btn-green btn-lg w-100 fw-bold"><i class="bi bi-credit-card-fill me-1"></i>Pay Bill Now</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        async function payBill() {
            const cat = document.getElementById('billCat').value;
            const amt = parseFloat(document.getElementById('billAmt').value);
            const res = await apiFetch('/customer/bills/pay', 'POST', { category: cat, amount: amt });
            if (res && res.success) {
                alert('Bill Payment Successful! Transaction Ref: ' + res.data.transactionRef);
                window.location.href = 'receipt.jsp?ref=' + encodeURIComponent(res.data.transactionRef);
            }
        }
    </script>
</body>
</html>
