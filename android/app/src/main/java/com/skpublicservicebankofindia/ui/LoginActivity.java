package com.skpublicservicebankofindia.ui;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;

import com.skpublicservicebankofindia.R;
import com.skpublicservicebankofindia.api.ApiClient;
import com.skpublicservicebankofindia.dto.ApiResponse;
import com.skpublicservicebankofindia.dto.LoginData;
import com.skpublicservicebankofindia.dto.LoginRequest;
import com.skpublicservicebankofindia.util.SessionManager;

import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class LoginActivity extends AppCompatActivity {

    private EditText etUsername, etPassword;
    private Button btnLogin, btnServerSettings;
    private int failoverStep = 0;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_login);

        ApiClient.init(this);
        if (ApiClient.getBaseUrl().contains("10.0.2.2")) {
            ApiClient.setBaseUrl("http://192.168.0.111:8081/SKPublicServiceBankOfIndia/api/");
        }

        etUsername = findViewById(R.id.etUsername);
        etPassword = findViewById(R.id.etPassword);
        btnLogin = findViewById(R.id.btnLogin);
        btnServerSettings = findViewById(R.id.btnServerSettings);

        btnLogin.setOnClickListener(v -> {
            failoverStep = 0;
            performLogin();
        });

        btnServerSettings.setOnClickListener(v -> showServerSettingsDialog());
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
                btnLogin.setText("Login with MPIN");

                if (response.isSuccessful() && response.body() != null && response.body().isSuccess() && response.body().getData() != null) {
                    LoginData data = response.body().getData();
                    String token = data.getToken();
                    long userId = data.getUserId() != 0 ? data.getUserId() : 1L;
                    String user = data.getUsername() != null ? data.getUsername() : req.getUsername();

                    SessionManager session = new SessionManager(LoginActivity.this);
                    session.saveAuthToken(token, userId, user);

                    Toast.makeText(LoginActivity.this, "Welcome to SKPSBI!", Toast.LENGTH_SHORT).show();
                    startActivity(new Intent(LoginActivity.this, MainActivity.class));
                    finish();
                } else {
                    String msg = (response.body() != null && response.body().getMessage() != null)
                            ? response.body().getMessage()
                            : "Invalid credentials. Please try again.";
                    Toast.makeText(LoginActivity.this, msg, Toast.LENGTH_LONG).show();
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<LoginData>> call, Throwable t) {
                failoverStep++;
                if (failoverStep == 1) {
                    // Try Port 8080 instantly
                    ApiClient.setBaseUrl("http://192.168.0.111:8080/SKPublicServiceBankOfIndia/api/");
                    executeLoginCall(req);
                } else {
                    btnLogin.setEnabled(true);
                    btnLogin.setText("Login with MPIN");
                    Toast.makeText(LoginActivity.this, "Connection Failed (" + ApiClient.getBaseUrl() + ").\nTap 'SERVER IP / NETWORK SETTINGS' to check PC IP.", Toast.LENGTH_LONG).show();
                }
            }
        });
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
