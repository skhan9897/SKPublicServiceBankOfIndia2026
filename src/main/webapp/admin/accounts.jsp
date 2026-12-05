<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bank Account Management | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - ACCOUNT MANAGEMENT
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
                    <h4 class="fw-bold text-primary mb-4"><i class="bi bi-wallet2 me-2"></i>Bank Accounts & Account Applications Queue</h4>

                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Account Number</th>
                                    <th>Account Holder</th>
                                    <th>Type</th>
                                    <th>Available Balance</th>
                                    <th>Status</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody id="accountTableBody">
                                <tr>
                                    <td class="font-monospace fw-bold">1000000001</td>
                                    <td>Rajesh Kumar</td>
                                    <td><span class="badge bg-primary">SAVINGS</span></td>
                                    <td class="fw-bold text-success">₹ 50,000.00</td>
                                    <td><span class="badge bg-success">ACTIVE</span></td>
                                    <td>
                                        <a href="../customer/passbook.jsp" class="btn btn-outline-primary btn-sm" target="_blank">View Passbook</a>
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        async function loadAccounts() {
            const res = await apiFetch('/admin/accounts');
            if (res && res.success && res.data && res.data.length > 0) {
                const tbody = document.getElementById('accountTableBody');
                tbody.innerHTML = '';
                res.data.forEach(acc => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td class="font-monospace fw-bold">\${acc.accountNumber}</td>
                        <td>\${acc.customerName}</td>
                        <td><span class="badge bg-primary">\${acc.typeName}</span></td>
                        <td class="fw-bold text-success">₹ \${acc.availableBalance.toLocaleString('en-IN', {minimumFractionDigits: 2})}</td>
                        <td><span class="badge bg-success">\${acc.status}</span></td>
                        <td>
                            <a href="customer-profile.jsp?account=\${acc.accountNumber}" class="btn btn-outline-primary btn-sm fw-bold px-2 py-1" title="View Admin Customer Command Center" target="_blank">
                                <i class="bi bi-eye-fill me-1"></i>View Profile
                            </a>
                        </td>
                    `;
                    tbody.appendChild(tr);
                });
            }
        }
        loadAccounts();
    </script>
</body>
</html>
