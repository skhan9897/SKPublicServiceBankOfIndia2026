<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Open Digital Savings Account | SK Public Service Bank of India</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="tricolor-flag-bg min-vh-100 py-5">

    <div class="container my-auto">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10">

                <!-- Branding Header -->
                <div class="text-center mb-4">
                    <a href="index.jsp" class="text-decoration-none">
                        <div class="ashoka-chakra-badge bg-white shadow-sm mb-2 mx-auto">
                            <i class="bi bi-bank2"></i>
                        </div>
                        <h2 class="fw-bold tricolor-gradient-text m-0">SK PUBLIC SERVICE BANK OF INDIA</h2>
                        <span class="badge bg-dark text-warning px-3 py-1 mt-1"><i class="bi bi-shield-check me-1"></i>Government Recognized Digital Banking Institution</span>
                    </a>
                </div>

                <!-- Registration Wizard Card -->
                <div class="card p-4 p-md-5 shadow-lg border-0 rounded-4 bg-white position-relative">

                    <div class="text-center mb-4">
                        <h4 class="fw-bold text-success"><i class="bi bi-person-plus-fill me-2"></i>Open Digital Savings Account</h4>
                        <p class="text-muted fs-7">Complete the professional 3-step verification wizard to instantly activate your government-recognized savings account &amp; virtual RuPay debit card.</p>
                    </div>

                    <!-- Step Progress Indicator -->
                    <div class="wizard-progress mb-4">
                        <div class="wizard-progress-bar" id="progressBar" style="width: 0%;"></div>
                        <div class="wizard-step active" id="stepIndicator1">
                            <div class="wizard-step-circle">1</div>
                            <div class="wizard-step-title">Personal Info</div>
                        </div>
                        <div class="wizard-step" id="stepIndicator2">
                            <div class="wizard-step-circle">2</div>
                            <div class="wizard-step-title">Contact &amp; KYC</div>
                        </div>
                        <div class="wizard-step" id="stepIndicator3">
                            <div class="wizard-step-circle">3</div>
                            <div class="wizard-step-title">Account Security</div>
                        </div>
                    </div>

                    <div id="globalAlert" class="alert alert-danger d-none shadow-sm rounded-3" role="alert"></div>

                    <form id="multiStepForm">

                        <!-- STEP 1: PERSONAL DETAILS -->
                        <div class="wizard-content-step" id="wizardStep1">
                            <h5 class="fw-bold text-primary mb-3 border-bottom pb-2"><i class="bi bi-person-vcard me-2"></i>Step 1 of 3: Personal Profile</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold">First Name <span class="text-danger">*</span></label>
                                    <input type="text" id="firstName" class="form-control form-control-lg" placeholder="e.g. Rajesh" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold">Last Name <span class="text-danger">*</span></label>
                                    <input type="text" id="lastName" class="form-control form-control-lg" placeholder="e.g. Kumar" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold">Date of Birth <span class="text-danger">*</span></label>
                                    <input type="date" id="dob" class="form-control form-control-lg" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold">Gender <span class="text-danger">*</span></label>
                                    <select id="gender" class="form-select form-select-lg">
                                        <option value="MALE">Male</option>
                                        <option value="FEMALE">Female</option>
                                        <option value="OTHER">Other</option>
                                    </select>
                                </div>
                            </div>
                            <div class="d-flex justify-content-end mt-4">
                                <button type="button" class="btn btn-saffron btn-lg px-4 fw-bold" onclick="goToStep(2)">Next: Contact &amp; KYC <i class="bi bi-arrow-right ms-2"></i></button>
                            </div>
                        </div>

                        <!-- STEP 2: CONTACT & KYC -->
                        <div class="wizard-content-step d-none" id="wizardStep2">
                            <h5 class="fw-bold text-primary mb-3 border-bottom pb-2"><i class="bi bi-geo-alt-fill me-2"></i>Step 2 of 3: Contact &amp; Identity Verification</h5>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold">Mobile Number <span class="text-danger">*</span></label>
                                    <input type="tel" id="mobile" class="form-control form-control-lg" placeholder="10-digit mobile number" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold">Email Address <span class="text-danger">*</span></label>
                                    <input type="email" id="email" class="form-control form-control-lg" placeholder="name@example.com" required>
                                </div>
                                <div class="col-md-12">
                                    <label class="form-label fw-semibold">PAN Card Number <span class="text-danger">*</span></label>
                                    <input type="text" id="panNumber" class="form-control form-control-lg text-uppercase" placeholder="e.g. ABCDE1234F" required>
                                </div>
                                <div class="col-md-12">
                                    <label class="form-label fw-semibold">Permanent Address <span class="text-danger">*</span></label>
                                    <input type="text" id="address" class="form-control form-control-lg" placeholder="House/Flat No, Street, Locality" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label fw-semibold">City <span class="text-danger">*</span></label>
                                    <input type="text" id="city" class="form-control form-control-lg" placeholder="City" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label fw-semibold">State <span class="text-danger">*</span></label>
                                    <input type="text" id="state" class="form-control form-control-lg" placeholder="State" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label fw-semibold">Pincode <span class="text-danger">*</span></label>
                                    <input type="text" id="pincode" class="form-control form-control-lg" placeholder="6-digit pincode" required>
                                </div>
                            </div>
                            <div class="d-flex justify-content-between mt-4">
                                <button type="button" class="btn btn-outline-secondary btn-lg px-4" onclick="goToStep(1)"><i class="bi bi-arrow-left me-2"></i>Back</button>
                                <button type="button" class="btn btn-saffron btn-lg px-4 fw-bold" onclick="goToStep(3)">Next: Security <i class="bi bi-arrow-right ms-2"></i></button>
                            </div>
                        </div>

                        <!-- STEP 3: SECURITY & CREDENTIALS -->
                        <div class="wizard-content-step d-none" id="wizardStep3">
                            <h5 class="fw-bold text-primary mb-3 border-bottom pb-2"><i class="bi bi-shield-lock-fill me-2"></i>Step 3 of 3: Security &amp; Online Access</h5>
                            <div class="row g-3">
                                <div class="col-md-12">
                                    <label class="form-label fw-semibold">Internet Banking Username <span class="text-danger">*</span></label>
                                    <input type="text" id="regUsername" class="form-control form-control-lg" placeholder="Choose unique username" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold">Password <span class="text-danger">*</span></label>
                                    <input type="password" id="regPassword" class="form-control form-control-lg" placeholder="Strong password" required>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-semibold">Confirm Password <span class="text-danger">*</span></label>
                                    <input type="password" id="confirmPassword" class="form-control form-control-lg" placeholder="Re-enter password" required>
                                </div>
                                <div class="col-md-12 mt-3">
                                    <div class="form-check">
                                        <input class="form-check-input" type="checkbox" id="termsCheck" required>
                                        <label class="form-check-label fs-7" for="termsCheck">
                                            I agree to the <a href="terms.jsp" class="text-primary fw-bold" target="_blank">Terms &amp; Conditions</a> and authorize SK Public Service Bank of India to open my Digital Savings Account.
                                        </label>
                                    </div>
                                </div>
                            </div>
                            <div class="d-flex justify-content-between mt-4">
                                <button type="button" class="btn btn-outline-secondary btn-lg px-4" onclick="goToStep(2)"><i class="bi bi-arrow-left me-2"></i>Back</button>
                                <button type="submit" class="btn btn-green btn-lg px-5 fw-bold shadow"><i class="bi bi-check-circle-fill me-2"></i>Open Savings Account</button>
                            </div>
                        </div>

                    </form>

                    <!-- Professional Multi-Step Loading Overlay -->
                    <div id="loadingOverlay" class="position-absolute top-0 start-0 w-100 h-100 bg-white bg-opacity-95 rounded-4 d-none flex-column align-items-center justify-content-center z-3">
                        <div class="spinner-border text-success mb-3" style="width: 3.5rem; height: 3.5rem;" role="status"></div>
                        <h4 class="fw-bold text-dark mb-1" id="loadingTitle">Processing Account Opening...</h4>
                        <p class="text-muted fs-7 mb-0" id="loadingSubtitle">Please wait while we initialize your secure banking vault.</p>
                    </div>

                    <hr class="my-4">
                    <div class="text-center">
                        <p class="mb-0 fs-7">Already have a bank account? <a href="login.jsp" class="fw-bold text-primary text-decoration-none">Login to Internet Banking</a></p>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <script src="assets/js/main.js"></script>
    <script>
        let currentStep = 1;

        function goToStep(step) {
            if (step === 2 && currentStep === 1) {
                if (!document.getElementById('firstName').value || !document.getElementById('lastName').value || !document.getElementById('dob').value) {
                    alert('Please fill in First Name, Last Name, and Date of Birth.');
                    return;
                }
            }
            if (step === 3 && currentStep === 2) {
                if (!document.getElementById('mobile').value || !document.getElementById('email').value || !document.getElementById('panNumber').value || !document.getElementById('address').value) {
                    alert('Please fill in Mobile, Email, PAN, and Address details.');
                    return;
                }
                // Auto-generate professional unique username
                const fName = document.getElementById('firstName').value.trim().toLowerCase().replace(/[^a-z0-9]/g, '');
                const lName = document.getElementById('lastName').value.trim().toLowerCase().replace(/[^a-z0-9]/g, '');
                const unameInput = document.getElementById('regUsername');
                if (!unameInput.value) {
                    const randomSuffix = Math.floor(Math.random() * 9000 + 1000);
                    unameInput.value = (fName ? fName : 'user') + (lName ? '.' + lName : '') + randomSuffix;
                }
            }

            document.getElementById('wizardStep' + currentStep).classList.add('d-none');
            document.getElementById('stepIndicator' + currentStep).classList.remove('active');
            if (step > currentStep) {
                document.getElementById('stepIndicator' + currentStep).classList.add('completed');
            }

            currentStep = step;
            document.getElementById('wizardStep' + currentStep).classList.remove('d-none');
            document.getElementById('stepIndicator' + currentStep).classList.add('active');

            const progressPercentage = ((currentStep - 1) / 2) * 100;
            document.getElementById('progressBar').style.width = progressPercentage + '%';
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        // Initialize step 1 active view
        document.getElementById('wizardStep1').classList.remove('d-none');

        document.getElementById('multiStepForm').addEventListener('submit', async function(e) {
            e.preventDefault();
            const password = document.getElementById('regPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;

            if (password !== confirmPassword) {
                alert('Passwords do not match. Please re-enter.');
                return;
            }

            const overlay = document.getElementById('loadingOverlay');
            const titleEl = document.getElementById('loadingTitle');
            const subtitleEl = document.getElementById('loadingSubtitle');
            overlay.classList.remove('d-none');
            overlay.classList.add('d-flex');

            // Step-by-step professional loading animation messages
            titleEl.innerText = 'Verifying PAN & KYC Details...';
            subtitleEl.innerText = 'Connecting with National Identity Verification gateway.';
            await new Promise(r => setTimeout(r, 900));

            titleEl.innerText = 'Provisioning Bank Account...';
            subtitleEl.innerText = 'Generating unique 10-digit savings account number.';
            await new Promise(r => setTimeout(r, 900));

            titleEl.innerText = 'Issuing Virtual RuPay Debit Card...';
            subtitleEl.innerText = 'Setting up instant UPI VPA and double-entry ledger.';
            await new Promise(r => setTimeout(r, 900));

            const body = {
                firstName: document.getElementById('firstName').value,
                lastName: document.getElementById('lastName').value,
                dob: document.getElementById('dob').value,
                gender: document.getElementById('gender').value,
                mobile: document.getElementById('mobile').value,
                email: document.getElementById('email').value,
                panNumber: document.getElementById('panNumber').value,
                address: document.getElementById('address').value,
                city: document.getElementById('city').value,
                state: document.getElementById('state').value,
                pincode: document.getElementById('pincode').value,
                username: document.getElementById('regUsername').value,
                password: password
            };

            titleEl.innerText = 'Finalizing Registration...';
            subtitleEl.innerText = 'Saving credentials into secure database vault.';

            const res = await apiFetch('/auth/register', 'POST', body);
            if (res && res.success) {
                titleEl.innerText = 'Account Opened Successfully! 🎉';
                subtitleEl.innerText = 'Auto-logging you into your Digital Passbook...';
                await new Promise(r => setTimeout(r, 1000));

                const loginRes = await apiFetch('/auth/login', 'POST', {
                    username: body.username,
                    password: body.password
                });
                if (loginRes && loginRes.success) {
                    setToken(loginRes.data.token);
                    window.location.href = 'customer/passbook.jsp';
                } else {
                    window.location.href = 'login.jsp';
                }
            } else {
                overlay.classList.remove('d-flex');
                overlay.classList.add('d-none');
                alert(res ? res.message : 'Registration failed.');
            }
        });
    </script>
</body>
</html>
