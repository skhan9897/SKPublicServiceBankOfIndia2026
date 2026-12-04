<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Registration | SK Public Service Bank of India</title>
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
                        <div class="ashoka-chakra-badge bg-white shadow-sm mb-2">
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
                        <p class="text-muted fs-7">Complete the 3-step verification wizard to activate your digital bank account instantly.</p>
                    </div>

                    <!-- Step Progress Indicator -->
                    <div class="wizard-progress">
                        <div class="wizard-progress-bar" id="progressBar"></div>
                        <div class="wizard-step active" id="stepIndicator1">
                            <div class="wizard-step-circle">1</div>
                            <div class="wizard-step-title">Personal Details</div>
                        </div>
                        <div class="wizard-step" id="stepIndicator2">
                            <div class="wizard-step-circle">2</div>
                            <div class="wizard-step-title">Contact & KYC</div>
                        </div>
                        <div class="wizard-step" id="stepIndicator3">
                            <div class="wizard-step-circle">3</div>
                            <div class="wizard-step-title">Security & Account</div>
                        </div>
                    </div>

                    <div id="globalAlert" class="alert alert-danger d-none" role="alert"></div>

                    <form id="multiStepForm">

                        <!-- STEP 1: PERSONAL DETAILS -->
                        <div class="wizard-content-step active" id="wizardStep1">
                            <h5 class="fw-bold text-primary mb-3 border-bottom pb-2"><i class="bi bi-person-vcard me-2"></i>Step 1: Personal Profile</h5>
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
                                <button type="button" class="btn btn-saffron btn-lg px-4" onclick="goToStep(2)">Next: Contact & Identity <i class="bi bi-arrow-right ms-1"></i></button>
                            </div>
                        </div>

                        <!-- STEP 2: CONTACT & KYC -->
                        <div class="wizard-content-step d-none" id="wizardStep2">
                            <h5 class="fw-bold text-primary mb-3 border-bottom pb-2"><i class="bi bi-geo-alt-fill me-2"></i>Step 2: Contact & Identity Info</h5>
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
                                <button type="button" class="btn btn-outline-secondary btn-lg" onclick="goToStep(1)"><i class="bi bi-arrow-left me-1"></i> Back</button>
                                <button type="button" class="btn btn-saffron btn-lg px-4" onclick="goToStep(3)">Next: Account Security <i class="bi bi-arrow-right ms-1"></i></button>
                            </div>
                        </div>

                        <!-- STEP 3: SECURITY & CREDENTIALS -->
                        <div class="wizard-content-step d-none" id="wizardStep3">
                            <h5 class="fw-bold text-primary mb-3 border-bottom pb-2"><i class="bi bi-shield-lock-fill me-2"></i>Step 3: Security & Credentials</h5>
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
                                            I agree to the <a href="terms.jsp" class="text-primary fw-bold" target="_blank">Terms & Conditions</a> and authorize SK Public Service Bank of India to open a Digital Savings Account.
                                        </label>
                                    </div>
                                </div>
                            </div>
                            <div class="d-flex justify-content-between mt-4">
                                <button type="button" class="btn btn-outline-secondary btn-lg" onclick="goToStep(2)"><i class="bi bi-arrow-left me-1"></i> Back</button>
                                <button type="submit" class="btn btn-green btn-lg px-5 fw-bold"><i class="bi bi-check-circle-fill me-1"></i> Submit & Open Account</button>
                            </div>
                        </div>

                    </form>

                    <hr class="my-4">
                    <div class="text-center">
                        <p class="mb-0">Already have a bank account? <a href="login.jsp" class="fw-bold text-primary text-decoration-none">Login to Internet Banking</a></p>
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
                if (!document.getElementById('firstName').value || !document.getElementById('lastName').value) {
                    alert('Please fill in First Name and Last Name.');
                    return;
                }
            }
            if (step === 3 && currentStep === 2) {
                if (!document.getElementById('mobile').value || !document.getElementById('email').value || !document.getElementById('panNumber').value) {
                    alert('Please fill in Mobile, Email, and PAN details.');
                    return;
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

            const progressPercentage = ((currentStep - 1) / 2) * 70;
            document.getElementById('progressBar').style.width = progressPercentage + '%';
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        document.getElementById('multiStepForm').addEventListener('submit', async function(e) {
            e.preventDefault();
            const password = document.getElementById('regPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;

            if (password !== confirmPassword) {
                showAlert('Passwords do not match. Please re-enter.');
                return;
            }

            const body = {
                firstName: document.getElementById('firstName').value,
                lastName: document.getElementById('lastName').value,
                dob: document.getElementById('dob').value || '1995-01-01',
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

            const res = await apiFetch('/auth/register', 'POST', body);
            if (res && res.success) {
                // Auto-login newly registered customer
                const loginRes = await apiFetch('/auth/login', 'POST', {
                    username: body.username,
                    password: body.password
                });
                if (loginRes && loginRes.success) {
                    setToken(loginRes.data.token);
                    alert('Digital Savings Account Opened Successfully! Redirecting to your Digital Passbook...');
                    window.location.href = 'customer/passbook.jsp';
                } else {
                    alert('Account Created! Please login to view your Digital Passbook.');
                    window.location.href = 'login.jsp';
                }
            } else {
                showAlert(res ? res.message : 'Registration failed.');
            }
        });
    </script>
</body>
</html>
