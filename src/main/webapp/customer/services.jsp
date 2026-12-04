<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cheque & Banking Services | SK Public Service Bank of India</title>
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
                    <li class="nav-item"><a class="nav-link active" href="services.jsp">Services</a></li>
                    <li class="nav-item"><a class="nav-link" href="support.jsp">Support</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4 p-md-5 shadow-lg border-0 rounded-4 bg-white">
                    <h4 class="fw-bold text-primary mb-3"><i class="bi bi-book-fill me-2"></i>Request Cheque Book</h4>

                    <form onsubmit="event.preventDefault(); alert('Cheque Book Request Submitted Successfully! Tracking Ref: #CHQ-' + Date.now()); window.location.href='dashboard.jsp';">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Cheque Leaves</label>
                            <select class="form-select">
                                <option value="25">25 Leaves (Standard)</option>
                                <option value="50">50 Leaves</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Delivery Address</label>
                            <input type="text" class="form-control" value="Connaught Place, New Delhi - 110001">
                        </div>
                        <button type="submit" class="btn btn-saffron btn-lg w-100 fw-bold"><i class="bi bi-send-fill me-1"></i>Request Cheque Book</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
