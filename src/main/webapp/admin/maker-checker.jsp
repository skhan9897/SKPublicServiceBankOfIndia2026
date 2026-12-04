<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Maker-Checker Queue | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - MAKER-CHECKER APPROVALS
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
                    <h4 class="fw-bold text-primary mb-3"><i class="bi bi-check2-square me-2"></i>Dual-Authorization Maker-Checker Queue</h4>
                    <p class="text-muted fs-7 mb-4">High-value financial operations, loan disbursements, and account closures require dual approval from authorized checkers.</p>

                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Approval ID</th>
                                    <th>Operation</th>
                                    <th>Reference ID</th>
                                    <th>Maker Admin</th>
                                    <th>Status</th>
                                    <th>Checker Action</th>
                                </tr>
                            </thead>
                            <tbody id="makerCheckerBody">
                                <tr>
                                    <td>#APP-1001</td>
                                    <td><span class="badge bg-warning text-dark">LOAN_APPROVAL</span></td>
                                    <td>LN-9002</td>
                                    <td>Branch Manager (DELHI01)</td>
                                    <td><span class="badge bg-secondary">PENDING</span></td>
                                    <td>
                                        <button class="btn btn-success btn-sm me-1" onclick="processApproval(1001, 'APPROVE')">Approve</button>
                                        <button class="btn btn-danger btn-sm" onclick="processApproval(1001, 'REJECT')">Reject</button>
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
        async function loadQueue() {
            const res = await apiFetch('/admin/maker-checker');
            if (res && res.success && res.data && res.data.length > 0) {
                const tbody = document.getElementById('makerCheckerBody');
                tbody.innerHTML = '';
                res.data.forEach(q => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td>#APP-\${q.approvalId}</td>
                        <td><span class="badge bg-warning text-dark">\${q.operationType}</span></td>
                        <td>REF-\${q.referenceId}</td>
                        <td>Branch Manager (DELHI01)</td>
                        <td><span class="badge bg-secondary">\${q.status}</span></td>
                        <td>
                            <button class="btn btn-success btn-sm me-1" onclick="processApproval(\${q.approvalId}, 'APPROVE')">Approve</button>
                            <button class="btn btn-danger btn-sm" onclick="processApproval(\${q.approvalId}, 'REJECT')">Reject</button>
                        </td>
                    `;
                    tbody.appendChild(tr);
                });
            }
        }

        async function processApproval(approvalId, action) {
            const res = await apiFetch('/admin/maker-checker/action?approvalId=' + approvalId + '&action=' + action, 'POST');
            if (res && res.success) {
                alert('Operation ' + action + ' successfully executed!');
                loadQueue();
            }
        }
        loadQueue();
    </script>
</body>
</html>
