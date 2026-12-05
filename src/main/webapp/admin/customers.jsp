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
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - CUSTOMER REGISTRY &amp; CONTROLS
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
                        <h4 class="fw-bold text-primary mb-0"><i class="bi bi-people-fill me-2"></i>Customer Registry &amp; Restriction Controls</h4>
                        <input type="text" id="custSearch" class="form-control form-control-sm w-25" placeholder="Search by name/mobile/email..." onkeyup="filterCustomers()">
                    </div>

                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark fs-7">
                                <tr>
                                    <th>Customer ID</th>
                                    <th>Full Name</th>
                                    <th>Username</th>
                                    <th>Contact Info</th>
                                    <th>KYC Status</th>
                                    <th>Restriction Status</th>
                                    <th>Action Controls</th>
                                </tr>
                            </thead>
                            <tbody id="customerTableBody" class="fs-7">
                                <tr>
                                    <td class="font-monospace fw-bold">CUST100001</td>
                                    <td class="fw-bold">Rajesh Kumar</td>
                                    <td>demo_customer</td>
                                    <td>9876543210<br><small class="text-muted">customer@skpsbi.com</small></td>
                                    <td><span class="badge bg-success">VERIFIED</span></td>
                                    <td><span class="badge bg-success">ACTIVE</span></td>
                                    <td>
                                        <button class="btn btn-warning btn-sm me-1 fw-bold" onclick="toggleFreeze(2, true)">Freeze</button>
                                        <button class="btn btn-danger btn-sm fw-bold" onclick="toggleBlock(2, true)">Block</button>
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
                    const isBlocked = !c.isActive;
                    const isFrozen = c.isFrozen;

                    let statusBadge = '<span class="badge bg-success"><i class="bi bi-check-circle-fill me-1"></i>ACTIVE</span>';
                    if (isBlocked) {
                        statusBadge = '<span class="badge bg-danger"><i class="bi bi-slash-circle-fill me-1"></i>BLOCKED</span>';
                    } else if (isFrozen) {
                        statusBadge = '<span class="badge bg-warning text-dark"><i class="bi bi-exclamation-triangle-fill me-1"></i>FROZEN</span>';
                    }

                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td class="font-monospace fw-bold">\${c.customerNumber}</td>
                        <td class="fw-bold">\${c.fullName}</td>
                        <td>\${c.username}</td>
                        <td>\${c.mobile}<br><small class="text-muted">\${c.email}</small></td>
                        <td><span class="badge bg-success">\${c.kycStatus || 'VERIFIED'}</span></td>
                        <td>\${statusBadge}</td>
                        <td>
                            <a href="customer-profile.jsp?account=\${c.customerNumber}" class="btn btn-outline-primary btn-sm fw-bold me-1" title="View Customer Profile & Command Center" target="_blank">
                                <i class="bi bi-eye-fill"></i>
                            </a>
                            <button class="btn \${isFrozen ? 'btn-success' : 'btn-warning text-dark'} btn-sm fw-bold me-1" onclick="toggleFreeze(\${c.userId}, \${!isFrozen})">
                                \${isFrozen ? '<i class="bi bi-check-circle me-1"></i>Unfreeze' : '<i class="bi bi-snow me-1"></i>Freeze'}
                            </button>
                            <button class="btn \${isBlocked ? 'btn-success' : 'btn-danger'} btn-sm fw-bold" onclick="toggleBlock(\${c.userId}, \${!isBlocked})">
                                \${isBlocked ? '<i class="bi bi-unlock-fill me-1"></i>Unblock' : '<i class="bi bi-lock-fill me-1"></i>Block'}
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
                alert('Customer freeze status updated successfully.');
                loadCustomers();
            }
        }

        async function toggleBlock(userId, block) {
            const res = await apiFetch('/admin/customers/block?userId=' + userId + '&block=' + block, 'POST');
            if (res && res.success) {
                alert('Customer block status updated successfully.');
                loadCustomers();
            }
        }

        function filterCustomers() {
            const val = document.getElementById('custSearch').value.toLowerCase();
            const rows = document.querySelectorAll('#customerTableBody tr');
            rows.forEach(row => {
                const text = row.innerText.toLowerCase();
                row.style.display = text.includes(val) ? '' : 'none';
            });
        }

        loadCustomers();
    </script>
</body>
</html>
