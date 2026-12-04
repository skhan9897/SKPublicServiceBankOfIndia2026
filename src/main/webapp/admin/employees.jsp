<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Directory | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - STAFF & BRANCH MANAGEMENT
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
                    <h4 class="fw-bold text-primary mb-4"><i class="bi bi-person-badge-fill me-2"></i>Bank Staff Directory & Branch Assignments</h4>

                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Emp Code</th>
                                    <th>Full Name</th>
                                    <th>Designation</th>
                                    <th>Branch Name</th>
                                    <th>Access Status</th>
                                </tr>
                            </thead>
                            <tbody id="empTableBody">
                                <tr>
                                    <td>EMP10001</td>
                                    <td class="fw-bold">Super Administrator</td>
                                    <td>SUPER ADMIN</td>
                                    <td>Connaught Place Main Branch</td>
                                    <td><span class="badge bg-success">FULL ACCESS</span></td>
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
        async function loadEmployees() {
            const res = await apiFetch('/admin/employees');
            if (res && res.success && res.data && res.data.length > 0) {
                const tbody = document.getElementById('empTableBody');
                tbody.innerHTML = '';
                res.data.forEach(e => {
                    const tr = document.createElement('tr');
                    tr.innerHTML = `
                        <td class="font-monospace fw-bold">\${e.employeeCode}</td>
                        <td class="fw-bold">\${e.fullName}</td>
                        <td><span class="badge bg-primary">\${e.designation}</span></td>
                        <td>\${e.branchName}</td>
                        <td><span class="badge bg-success">ACTIVE</span></td>
                    `;
                    tbody.appendChild(tr);
                });
            }
        }
        loadEmployees();
    </script>
</body>
</html>
