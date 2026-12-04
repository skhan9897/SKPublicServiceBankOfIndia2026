/* SKPublicServiceBankOfIndia Master JS Client */

function getContextPath() {
    const path = window.location.pathname;
    if (path.startsWith('/SKPublicServiceBankOfIndia')) {
        return '/SKPublicServiceBankOfIndia';
    }
    return '';
}

const CONTEXT_PATH = getContextPath();
const API_BASE = CONTEXT_PATH + '/api';

function getToken() {
    return localStorage.getItem('jwtToken');
}

function setToken(token) {
    localStorage.setItem('jwtToken', token);
}

function clearSession() {
    localStorage.removeItem('jwtToken');
    window.location.href = CONTEXT_PATH + '/login.jsp';
}

function showLoader() {
    let loader = document.getElementById('tricolorLoader');
    if (!loader) {
        loader = document.createElement('div');
        loader.id = 'tricolorLoader';
        loader.className = 'tricolor-loader-overlay';
        loader.innerHTML = `
            <div class="tricolor-spinner">
                <div class="tricolor-spinner-inner"><i class="bi bi-shield-check"></i></div>
            </div>
            <h5 class="mt-3 fw-bold text-primary">Processing Transaction...</h5>
            <small class="text-muted">SK Public Service Bank of India</small>
        `;
        document.body.appendChild(loader);
    }
    loader.classList.add('active');
}

function hideLoader() {
    const loader = document.getElementById('tricolorLoader');
    if (loader) {
        loader.classList.remove('active');
    }
}

async function apiFetch(endpoint, method = 'GET', body = null, showLoadingOverlay = true) {
    if (showLoadingOverlay) {
        showLoader();
    }
    const headers = {
        'Content-Type': 'application/json'
    };

    let token = getToken();
    if (token) {
        headers['Authorization'] = 'Bearer ' + token;
    }

    const config = {
        method: method,
        headers: headers
    };

    if (body) {
        config.body = JSON.stringify(body);
    }

    try {
        const response = await fetch(API_BASE + endpoint, config);
        let data = null;
        try {
            data = await response.json();
        } catch (ignored) {}

        if (showLoadingOverlay) {
            hideLoader();
        }
        if (data) {
            return data;
        }

        if (response.status === 401) {
            clearSession();
            return null;
        }

        return { success: false, message: 'Server response error (' + response.status + '). Please try again.' };
    } catch (err) {
        hideLoader();
        console.error('API Request Error:', err);
        return { success: false, message: 'Network connection issue or server starting. Please retry.' };
    }
}

function showAlert(message, type = 'danger') {
    const alertBox = document.getElementById('globalAlert');
    if (alertBox) {
        alertBox.className = `alert alert-${type} alert-dismissible fade show`;
        alertBox.innerHTML = `
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        `;
        alertBox.classList.remove('d-none');
    } else {
        alert(message);
    }
}

async function checkMaintenanceMode() {
    try {
        const response = await fetch(API_BASE + '/system/status');
        const res = await response.json();
        if (res && res.success && res.data && res.data.maintenanceMode) {
            let banner = document.getElementById('maintBanner');
            if (!banner) {
                banner = document.createElement('div');
                banner.id = 'maintBanner';
                banner.className = 'alert alert-warning text-center fw-bold sticky-top m-0 border-0 rounded-0 border-bottom border-warning shadow';
                banner.style.zIndex = '99999';
                banner.innerHTML = `<i class="bi bi-wrench-adjustable-circle-fill me-2"></i><strong>${res.data.maintenanceTitle || 'We Are Performing System Maintenance'}</strong> - ${res.data.maintenanceMessage || 'Our banking system is undergoing scheduled maintenance. Some services may be temporarily unavailable.'}`;
                document.body.insertBefore(banner, document.body.firstChild);
            }
        }
    } catch (ignored) {}
}

document.addEventListener('DOMContentLoaded', checkMaintenanceMode);
