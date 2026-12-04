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
import com.skpublicservicebankofindia.dto.LoginRequest;
import com.skpublicservicebankofindia.util.SessionManager;

import java.util.Map;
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

    private void performLogin() {
        String username = etUsername.getText().toString().trim();
        String password = etPassword.getText().toString().trim();

        if (username.isEmpty() || password.isEmpty()) {
            Toast.makeText(this, "Please enter username and password", Toast.LENGTH_SHORT).show();
            return;
        }

        btnLogin.setEnabled(false);
        btnLogin.setText("Connecting...");

        LoginRequest req = new LoginRequest();
        req.setUsername(username);
        req.setPassword(password);

        executeLoginCall(req);
    }

    private void executeLoginCall(LoginRequest req) {
        ApiClient.getApiService().login(req).enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                btnLogin.setEnabled(true);
                btnLogin.setText("Login");

                if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                    Map<String, Object> data = response.body().getData();
                    String token = (String) data.get("token");
                    long userId = data.get("userId") != null ? ((Number) data.get("userId")).longValue() : 1L;
                    String user = (String) data.get("username");

                    SessionManager session = new SessionManager(LoginActivity.this);
                    session.saveAuthToken(token, userId, user);

                    Toast.makeText(LoginActivity.this, "Welcome to SKPSBI!", Toast.LENGTH_SHORT).show();
                    startActivity(new Intent(LoginActivity.this, MainActivity.class));
                    finish();
                } else {
                    String msg = (response.body() != null) ? response.body().getMessage() : "Invalid credentials. Please try again.";
                    Toast.makeText(LoginActivity.this, msg, Toast.LENGTH_LONG).show();
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                failoverStep++;
                if (failoverStep == 1) {
                    // Try Wi-Fi Port 8080
                    ApiClient.setBaseUrl("http://192.168.0.111:8080/SKPublicServiceBankOfIndia/api/");
                    executeLoginCall(req);
                } else if (failoverStep == 2) {
                    // Try Emulator Port 8081
                    ApiClient.setBaseUrl("http://10.0.2.2:8081/SKPublicServiceBankOfIndia/api/");
                    executeLoginCall(req);
                } else if (failoverStep == 3) {
                    // Try Emulator Port 8080
                    ApiClient.setBaseUrl("http://10.0.2.2:8080/SKPublicServiceBankOfIndia/api/");
                    executeLoginCall(req);
                } else {
                    btnLogin.setEnabled(true);
                    btnLogin.setText("Login");
                    Toast.makeText(LoginActivity.this, "Connection Error: Failed to reach " + ApiClient.getBaseUrl() + "\n\nTip: Use 'Server IP Settings' to enter your PC's IP address.", Toast.LENGTH_LONG).show();
                }
            }
        });
    }

    private void showServerSettingsDialog() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle("⚙️ Server IP / Network Settings");
        builder.setMessage("Enter your PC's local Wi-Fi IP address & port (e.g. 192.168.0.111:8081):");

        final EditText input = new EditText(this);
        input.setText(ApiClient.getBaseUrl().replace("http://", "").replace("/api/", ""));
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
