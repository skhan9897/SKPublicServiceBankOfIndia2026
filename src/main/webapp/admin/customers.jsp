<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Management | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - CUSTOMER MANAGEMENT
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
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h4 class="fw-bold text-primary mb-0"><i class="bi bi-people-fill me-2"></i>Customer Registry & Restriction Controls</h4>
                        <input type="text" id="custSearch" class="form-control form-control-sm w-25" placeholder="Search by name/mobile/email..." onkeyup="filterCustomers()">
                    </div>

                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Customer ID</th>
                                    <th>Full Name</th>
                                    <th>Username</th>
                                    <th>Contact Info</th>
                                    <th>KYC Status</th>
                                    <th>Restriction</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody id="customerTableBody">
                                <tr>
                                    <td>CUST100001</td>
                                    <td class="fw-bold">Rajesh Kumar</td>
                                    <td>demo_customer</td>
                                    <td>9876543210<br><small class="text-muted">customer@skpsbi.com</small></td>
                                    <td><span class="badge bg-success">VERIFIED</span></td>
                                    <td><span class="badge bg-success">ACTIVE</span></td>
                                    <td>
                                        <button class="btn btn-danger btn-sm" onclick="toggleFreeze(2, true)">Freeze Account</button>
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
        async function loadCustomers() {
            const res = await apiFetch('/admin/customers');
            if (res && res.success && res.data && res.data.length > 0) {
                const tbody = document.getElementById('customerTableBody');
                tbody.innerHTML = '';
                res.data.forEach(c => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td class="font-monospace fw-bold">\${c.customerNumber}</td>
                        <td class="fw-bold">\${c.fullName}</td>
                        <td>\${c.username}</td>
                        <td>\${c.mobile}<br><small class="text-muted">\${c.email}</small></td>
                        <td><span class="badge bg-success">\${c.kycStatus || 'VERIFIED'}</span></td>
                        <td>\${c.isFrozen ? '<span class="badge bg-danger">FROZEN</span>' : '<span class="badge bg-success">ACTIVE</span>'}</td>
                        <td>
                            <button class="btn \${c.isFrozen ? 'btn-success' : 'btn-danger'} btn-sm" onclick="toggleFreeze(\${c.userId}, \${!c.isFrozen})">
                                \${c.isFrozen ? 'Unfreeze' : 'Freeze'}
                            </button>
                        </td>
                    `;
                    tbody.appendChild(tr);
                });
            }
        }

        async function toggleFreeze(userId, freeze) {
            const res = await apiFetch('/admin/customers/freeze?userId=' + userId + '&freeze=' + freeze, 'POST');
            if (res && res.success) {
                alert('Customer freeze status updated.');
                loadCustomers();
            }
        }

        loadCustomers();
    </script>
</body>
</html>
