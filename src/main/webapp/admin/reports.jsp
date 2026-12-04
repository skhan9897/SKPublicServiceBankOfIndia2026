<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reports & Financial Analytics | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - REPORTS & ANALYTICS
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
                        <h4 class="fw-bold text-primary mb-0"><i class="bi bi-file-earmark-bar-graph me-2"></i>Financial Statement & Audit Reports</h4>
                        <button class="btn btn-success fw-bold" onclick="downloadCsvReport()"><i class="bi bi-download me-1"></i>Download CSV Report</button>
                    </div>

                    <div class="p-4 bg-light rounded-4 border mb-4">
                        <h5 class="fw-bold text-dark mb-2">Master Audit Summary Report</h5>
                        <p class="text-muted fs-7">Includes customer growth, active savings/current deposits, ledger balances, daily transaction volume, and KYC compliance status.</p>
                        <span class="badge bg-success">Status: Verified & Balanced</span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        function downloadCsvReport() {
            const csvContent = "data:text/csv;charset=utf-8,Report,Timestamp,TotalCustomers,TotalDeposits\nSKPSBI Master Audit Report," + new Date().toISOString() + ",1,50000.00";
            const encodedUri = encodeURI(csvContent);
            const link = document.createElement("a");
            link.setAttribute("href", encodedUri);
            link.setAttribute("download", "SKPSBI_Master_Audit_Report.csv");
            document.body.appendChild(link);
            link.click();
        }
    </script>
</body>
</html>
