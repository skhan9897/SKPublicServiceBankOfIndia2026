<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Payment Control | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - PAYMENT CONTROL & AUDIT
            </a>
            <div class="ms-auto">
                <a href="dashboard.jsp" class="btn btn-outline-light btn-sm me-2">Admin Dashboard</a>
                <a href="../index.jsp" class="btn btn-outline-danger btn-sm">Exit Admin</a>
            </div>
        </div>
    </nav>

    <div class="container py-4">
        <div class="card p-4 border-0 shadow-sm rounded-4 bg-white mb-4">
            <h5 class="fw-bold text-primary mb-3"><i class="bi bi-shield-check me-2"></i>Receiver Verification Audit Logs</h5>
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>Log ID</th>
                            <th>Sender ID</th>
                            <th>Identifier Type</th>
                            <th>Target Identifier</th>
                            <th>Verified Receiver Name</th>
                            <th>Status</th>
                            <th>Timestamp</th>
                        </tr>
                    </thead>
                    <tbody id="verificationLogBody">
                        <tr>
                            <td>#LOG-5001</td>
                            <td>CUST100001</td>
                            <td><span class="badge bg-primary">MOBILE</span></td>
                            <td>9876543210</td>
                            <td class="fw-bold text-success">RAJESH KUMAR</td>
                            <td><span class="badge bg-success">VERIFIED</span></td>
                            <td>Just Now</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
