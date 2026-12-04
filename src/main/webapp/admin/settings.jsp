<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>System & Rate Settings | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - SYSTEM & RATE SETTINGS
            </a>
            <div class="ms-auto">
                <a href="dashboard.jsp" class="btn btn-outline-light btn-sm me-2">Admin Dashboard</a>
                <a href="../index.jsp" class="btn btn-outline-danger btn-sm">Logout</a>
            </div>
        </div>
    </nav>

    <div class="container-fluid py-4">
        <div class="row">
            <jsp:include page="sidebar.jsp" />

            <div class="col-lg-9 col-md-8">
                <div class="card p-4 border-0 shadow-sm rounded-4 bg-white">
                    <h4 class="fw-bold text-primary mb-4"><i class="bi bi-gear-fill me-2"></i>System Settings, Interest Rates & Transfer Limits</h4>

                    <form onsubmit="event.preventDefault(); alert('Settings saved successfully.');">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Savings Annual Interest Rate (%)</label>
                                <input type="text" class="form-control" value="3.50">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Daily Transfer Limit (₹)</label>
                                <input type="text" class="form-control" value="100000.00">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Fixed Deposit Max Rate (%)</label>
                                <input type="text" class="form-control" value="7.00">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Personal Loan Min Rate (%)</label>
                                <input type="text" class="form-control" value="10.50">
                            </div>
                        </div>
                        <button type="submit" class="btn btn-success fw-bold px-4 mt-4">Save & Apply Configurations</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
