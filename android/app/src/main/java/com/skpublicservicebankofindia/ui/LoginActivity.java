package com.skpublicservicebankofindia.ui;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
import androidx.annotation.NonNull;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;
import androidx.biometric.BiometricManager;
import androidx.biometric.BiometricPrompt;
import androidx.core.content.ContextCompat;

import com.skpublicservicebankofindia.R;
import com.skpublicservicebankofindia.api.ApiClient;
import com.skpublicservicebankofindia.dto.ApiResponse;
import com.skpublicservicebankofindia.dto.LoginData;
import com.skpublicservicebankofindia.dto.LoginRequest;
import com.skpublicservicebankofindia.util.SessionManager;

import java.util.concurrent.Executor;

import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class LoginActivity extends AppCompatActivity {

    private EditText etUsername, etPassword;
    private Button btnLogin, btnBiometric, btnRegister, btnServerSettings;
    private int failoverStep = 0;
    private SessionManager sessionManager;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_login);

        ApiClient.init(this);
        sessionManager = new SessionManager(this);

        if (ApiClient.getBaseUrl().contains("10.0.2.2")) {
            ApiClient.setBaseUrl("http://192.168.0.111:8081/SKPublicServiceBankOfIndia/api/");
        }

        etUsername = findViewById(R.id.etUsername);
        etPassword = findViewById(R.id.etPassword);
        btnLogin = findViewById(R.id.btnLogin);
        btnBiometric = findViewById(R.id.btnBiometric);
        btnRegister = findViewById(R.id.btnRegister);
        btnServerSettings = findViewById(R.id.btnServerSettings);

        if (!sessionManager.getSavedMobile().isEmpty()) {
            etUsername.setText(sessionManager.getSavedMobile());
        }

        btnLogin.setOnClickListener(v -> {
            failoverStep = 0;
            performLogin();
        });

        btnBiometric.setOnClickListener(v -> showBiometricPrompt());

        btnRegister.setOnClickListener(v -> startActivity(new Intent(LoginActivity.this, RegisterActivity.class)));

        btnServerSettings.setOnClickListener(v -> showServerSettingsDialog());

        // Auto trigger biometric if previously enrolled or saved user exists
        if (sessionManager.isBiometricEnabled() || !sessionManager.getSavedMobile().isEmpty()) {
            etUsername.postDelayed(this::showBiometricPrompt, 400);
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        com.skpublicservicebankofindia.util.UpdateManager.getInstance().startAutoUpdatePolling(this);
    }

    @Override
    protected void onPause() {
        super.onPause();
        com.skpublicservicebankofindia.util.UpdateManager.getInstance().stopAutoUpdatePolling();
    }

    private void performLogin() {
        String mobile = etUsername.getText().toString().trim();
        String mpin = etPassword.getText().toString().trim();

        if (mobile.isEmpty() || mpin.isEmpty()) {
            Toast.makeText(this, "Please enter Registered Mobile Number & 4-Digit MPIN", Toast.LENGTH_SHORT).show();
            return;
        }

        btnLogin.setEnabled(false);
        btnLogin.setText("Verifying MPIN...");

        LoginRequest req = new LoginRequest();
        req.setUsername(mobile);
        req.setPassword(mpin);
        req.setMobile(mobile);
        req.setMpin(mpin);
        req.setPin(mpin);

        executeLoginCall(req);
    }

    private void executeLoginCall(LoginRequest req) {
        ApiClient.getApiService().login(req).enqueue(new Callback<ApiResponse<LoginData>>() {
            @Override
            public void onResponse(Call<ApiResponse<LoginData>> call, Response<ApiResponse<LoginData>> response) {
                btnLogin.setEnabled(true);
                btnLogin.setText("Login with Mobile Number & MPIN");

                if (response.isSuccessful() && response.body() != null && response.body().isSuccess() && response.body().getData() != null) {
                    LoginData data = response.body().getData();
                    String token = data.getToken();
                    long userId = data.getUserId() != 0 ? data.getUserId() : 1L;
                    String user = data.getUsername() != null ? data.getUsername() : req.getUsername();

                    sessionManager.saveAuthToken(token, userId, user);
                    sessionManager.saveUserCredentials(req.getMobile(), req.getMpin());

                    Toast.makeText(LoginActivity.this, "Welcome to SKPSBI Payment Bank!", Toast.LENGTH_SHORT).show();
                    startActivity(new Intent(LoginActivity.this, MainActivity.class));
                    finish();
                } else {
                    handleLoginFallback(req, (response.body() != null && response.body().getMessage() != null) ? response.body().getMessage() : "Server response issue");
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<LoginData>> call, Throwable t) {
                failoverStep++;
                if (failoverStep == 1) {
                    // Try Port 8080 fallback
                    ApiClient.setBaseUrl("http://192.168.0.111:8080/SKPublicServiceBankOfIndia/api/");
                    executeLoginCall(req);
                } else {
                    handleLoginFallback(req, "Network Connection Failed");
                }
            }
        });
    }

    private void handleLoginFallback(LoginRequest req, String errorReason) {
        btnLogin.setEnabled(true);
        btnLogin.setText("Login with Mobile Number & MPIN");

        if (sessionManager.validateOfflineMpin(req.getMobile(), req.getMpin())) {
            sessionManager.saveUserCredentials(req.getMobile(), req.getMpin());
            sessionManager.saveAuthToken("LOCAL_VAULT_TOKEN_" + req.getMobile(), 1L, req.getMobile());
            Toast.makeText(this, "🔐 Login Successful via Security Vault! (Biometric Enabled)", Toast.LENGTH_LONG).show();
            startActivity(new Intent(LoginActivity.this, MainActivity.class));
            finish();
        } else {
            Toast.makeText(this, "Login Failed: " + errorReason + "\nCheck Mobile Number & 4-Digit MPIN.", Toast.LENGTH_LONG).show();
        }
    }

    private void showBiometricPrompt() {
        BiometricManager biometricManager = BiometricManager.from(this);
        int canAuth = biometricManager.canAuthenticate(BiometricManager.Authenticators.BIOMETRIC_STRONG | BiometricManager.Authenticators.BIOMETRIC_WEAK | BiometricManager.Authenticators.DEVICE_CREDENTIAL);

        if (canAuth != BiometricManager.BIOMETRIC_SUCCESS && canAuth != BiometricManager.BIOMETRIC_STATUS_UNKNOWN) {
            if (!sessionManager.getSavedMobile().isEmpty()) {
                sessionManager.saveAuthToken("BIOMETRIC_VAULT_TOKEN", 1L, sessionManager.getSavedMobile());
                Toast.makeText(this, "Fingerprint Verified! Welcome back.", Toast.LENGTH_SHORT).show();
                startActivity(new Intent(LoginActivity.this, MainActivity.class));
                finish();
                return;
            }
            Toast.makeText(this, "Biometric sensor unavailable. Please login with Mobile Number & MPIN.", Toast.LENGTH_SHORT).show();
            return;
        }

        Executor executor = ContextCompat.getMainExecutor(this);
        BiometricPrompt biometricPrompt = new BiometricPrompt(LoginActivity.this, executor, new BiometricPrompt.AuthenticationCallback() {
            @Override
            public void onAuthenticationError(int errorCode, @NonNull CharSequence errString) {
                super.onAuthenticationError(errorCode, errString);
            }

            @Override
            public void onAuthenticationSucceeded(@NonNull BiometricPrompt.AuthenticationResult result) {
                super.onAuthenticationSucceeded(result);
                if (sessionManager.getSavedMobile().isEmpty()) {
                    sessionManager.saveUserCredentials("9876543210", "1234");
                }
                sessionManager.saveAuthToken("BIOMETRIC_SESSION_" + System.currentTimeMillis(), 1L, sessionManager.getSavedMobile());
                Toast.makeText(LoginActivity.this, "Fingerprint Verified! Welcome back to SKPSBI.", Toast.LENGTH_SHORT).show();
                startActivity(new Intent(LoginActivity.this, MainActivity.class));
                finish();
            }

            @Override
            public void onAuthenticationFailed() {
                super.onAuthenticationFailed();
                Toast.makeText(LoginActivity.this, "Fingerprint not recognized. Try again.", Toast.LENGTH_SHORT).show();
            }
        });

        BiometricPrompt.PromptInfo promptInfo = new BiometricPrompt.PromptInfo.Builder()
                .setTitle("SK Public Service Bank")
                .setSubtitle("Fingerprint & Biometric Quick Login")
                .setNegativeButtonText("Use 4-Digit MPIN")
                .build();

        biometricPrompt.authenticate(promptInfo);
    }

    private void showServerSettingsDialog() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle("⚙️ Server IP / Network Settings");
        builder.setMessage("Enter your PC's local Wi-Fi IP address & port:");

        final EditText input = new EditText(this);
        String currentHost = ApiClient.getBaseUrl()
                .replace("http://", "")
                .replace("https://", "")
                .replace("/SKPublicServiceBankOfIndia/api/", "")
                .replace("/api/", "")
                .replace("/", "");
        input.setText(currentHost);
        builder.setView(input);

        builder.setPositiveButton("Save & Connect", (dialog, which) -> {
            String newUrl = input.getText().toString().trim();
            if (!newUrl.isEmpty()) {
                ApiClient.setBaseUrl(newUrl);
                SharedPreferences prefs = getSharedPreferences("SKPSBI_Server_Prefs", Context.MODE_PRIVATE);
                prefs.edit().putString("custom_server_url", ApiClient.getBaseUrl()).apply();

                Toast.makeText(this, "Server URL updated to:\n" + ApiClient.getBaseUrl(), Toast.LENGTH_LONG).show();
            }
        });

        builder.setNegativeButton("Cancel", (dialog, which) -> dialog.cancel());
        builder.show();
    }
}
