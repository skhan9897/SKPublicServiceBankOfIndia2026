<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String currentUri = request.getRequestURI();
%>
<div class="col-lg-3 col-md-4 mb-4 mb-md-0 no-print">
    <div class="card border-0 shadow-sm rounded-4 bg-dark text-white p-3">
        <div class="text-center pb-3 border-bottom border-secondary mb-3">
            <div class="ashoka-chakra-badge bg-white mx-auto mb-2" style="width:48px; height:48px; font-size:1.4rem;">
                <i class="bi bi-bank2 text-primary"></i>
            </div>
            <h6 class="fw-bold text-warning mb-0">SKPSBI ADMIN CONTROL</h6>
            <small class="text-muted fs-8">Super Admin Control Panel</small>
        </div>

        <div class="nav flex-column nav-pills custom-admin-nav">
            <a href="dashboard.jsp" class="nav-link <%= currentUri.contains("dashboard.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-speedometer2 me-2"></i>1. Dashboard Overview
            </a>
            <a href="customers.jsp" class="nav-link <%= currentUri.contains("customers.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-people-fill me-2"></i>2. Customer Management
            </a>
            <a href="accounts.jsp" class="nav-link <%= currentUri.contains("accounts.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-wallet2 me-2"></i>3. Account Management
            </a>
            <a href="transactions.jsp" class="nav-link <%= currentUri.contains("transactions.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-journal-text me-2"></i>4. Transaction Audit
            </a>
            <a href="payments.jsp" class="nav-link <%= currentUri.contains("payments.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-send-check me-2"></i>5. Payment & Receiver
            </a>
            <a href="transfers.jsp" class="nav-link <%= currentUri.contains("transfers.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-arrow-left-right me-2"></i>6. Money Transfer &amp; Fund Txn
            </a>
            <a href="deposits.jsp" class="nav-link <%= currentUri.contains("deposits.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-cash-stack me-2"></i>7. Deposits &amp; Withdrawals
            </a>
            <a href="kyc.jsp" class="nav-link <%= currentUri.contains("kyc.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-person-vcard me-2"></i>8. KYC & Compliance
            </a>
            <a href="cards.jsp" class="nav-link <%= currentUri.contains("cards.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-credit-card me-2"></i>10. Card Controls
            </a>
            <a href="fds.jsp" class="nav-link <%= currentUri.contains("fds.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-piggy-bank me-2"></i>11. FD & RD Deposits
            </a>
            <a href="loans.jsp" class="nav-link <%= currentUri.contains("loans.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-cash-coin me-2"></i>12. Loan Management
            </a>
            <a href="maker-checker.jsp" class="nav-link <%= currentUri.contains("maker-checker.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-check2-square me-2"></i>Maker-Checker Queue
            </a>
            <a href="employees.jsp" class="nav-link <%= currentUri.contains("employees.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-person-badge-fill me-2"></i>14. Staff & Branches
            </a>
            <a href="app-releases.jsp" class="nav-link <%= currentUri.contains("app-releases.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-android2 me-2"></i>17. Android Release Mgt
            </a>
            <a href="reports.jsp" class="nav-link <%= currentUri.contains("reports.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-file-earmark-bar-graph me-2"></i>18. Reports & Analytics
            </a>
            <a href="audit-logs.jsp" class="nav-link <%= currentUri.contains("audit-logs.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-shield-lock-fill me-2"></i>19. Security Audit Logs
            </a>
            <a href="system-status.jsp" class="nav-link <%= currentUri.contains("system-status.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-wrench-adjustable-circle-fill me-2"></i>System Status &amp; Maintenance
            </a>
            <a href="settings.jsp" class="nav-link <%= currentUri.contains("settings.jsp") ? "active bg-primary" : "text-light" %> mb-1 py-2">
                <i class="bi bi-gear-fill me-2"></i>20. System & Rate Settings
            </a>
        </div>
    </div>
</div>
