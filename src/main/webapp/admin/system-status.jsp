<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>System Health & Maintenance Center | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100">

    <nav class="navbar navbar-expand-lg bg-dark navbar-dark sticky-top border-bottom border-warning no-print">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-warning" href="dashboard.jsp">
                <i class="bi bi-bank2 me-2"></i>SKPSBI ADMIN - SYSTEM STATUS & MAINTENANCE CENTER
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

                <!-- Status Banner -->
                <div class="card p-4 border-0 shadow-sm rounded-4 bg-white mb-4">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h4 class="fw-bold text-primary mb-1"><i class="bi bi-cpu-fill me-2"></i>System Health &amp; Maintenance Control Center</h4>
                            <p class="text-muted fs-7 mb-0">Control system-wide maintenance mode, update customer notices, and monitor server health 24/7.</p>
                        </div>
                        <div>
                            <span class="badge bg-success fs-6 px-3 py-2" id="currentStatusBadge"><i class="bi bi-check-circle-fill me-1"></i>OPERATIONAL</span>
                        </div>
                    </div>
                </div>

                <!-- Maintenance Control Card -->
                <div class="card p-4 border-0 shadow-sm rounded-4 bg-white mb-4">
                    <h5 class="fw-bold text-dark mb-3"><i class="bi bi-wrench-adjustable-circle-fill text-warning me-2"></i>Maintenance Mode Configuration</h5>

                    <form onsubmit="event.preventDefault(); updateMaintenanceMode();">
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Maintenance Status</label>
                            <select id="maintModeSelect" class="form-select form-select-lg">
                                <option value="false">OPERATIONAL (Website &amp; App Active)</option>
                                <option value="true">MAINTENANCE MODE (Display Maintenance Notice)</option>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Maintenance Notice Title</label>
                            <input type="text" id="maintTitle" class="form-control" value="We Are Performing System Maintenance">
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Customer Notice Message</label>
                            <textarea id="maintMsg" class="form-control" rows="3">Our banking system is currently undergoing scheduled maintenance or technical updates. Some services may be temporarily unavailable. Please try again shortly.</textarea>
                        </div>

                        <button type="submit" class="btn btn-warning fw-bold px-4 py-2"><i class="bi bi-save-fill me-1"></i>Save &amp; Apply Maintenance Settings</button>
                    </form>
                </div>

            </div>
        </div>
    </div>

    <script src="../assets/js/main.js"></script>
    <script>
        async function loadSystemStatus() {
            const res = await apiFetch('/system/status');
            if (res && res.success && res.data) {
                const isMaint = res.data.maintenanceMode;
                document.getElementById('maintModeSelect').value = isMaint ? "true" : "false";
                document.getElementById('maintTitle').value = res.data.maintenanceTitle || "We Are Performing System Maintenance";
                document.getElementById('maintMsg').value = res.data.maintenanceMessage || "Our banking system is currently undergoing scheduled maintenance or technical updates.";

                const badge = document.getElementById('currentStatusBadge');
                if (isMaint) {
                    badge.className = 'badge bg-warning text-dark fs-6 px-3 py-2';
                    badge.innerHTML = '<i class="bi bi-exclamation-triangle-fill me-1"></i>MAINTENANCE MODE';
                } else {
                    badge.className = 'badge bg-success fs-6 px-3 py-2';
                    badge.innerHTML = '<i class="bi bi-check-circle-fill me-1"></i>OPERATIONAL';
                }
            }
        }

        async function updateMaintenanceMode() {
            const mode = document.getElementById('maintModeSelect').value;
            const title = document.getElementById('maintTitle').value;
            const msg = document.getElementById('maintMsg').value;

            const res = await apiFetch('/system/status?mode=' + mode + '&title=' + encodeURIComponent(title) + '&message=' + encodeURIComponent(msg), 'POST');
            if (res && res.success) {
                alert('System Maintenance Status Updated Successfully!');
                loadSystemStatus();
            } else {
                alert('Error updating maintenance status.');
            }
        }

        loadSystemStatus();
    </script>
</body>
</html>
