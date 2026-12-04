package com.skpublicservicebankofindia.ui;

import android.content.Intent;
import android.os.Bundle;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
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
    private Button btnLogin;
    private boolean isRetried8080 = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_login);

        etUsername = findViewById(R.id.etUsername);
        etPassword = findViewById(R.id.etPassword);
        btnLogin = findViewById(R.id.btnLogin);

        btnLogin.setOnClickListener(v -> performLogin());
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
                if (!isRetried8080) {
                    // Failover: If port 8081 failed, auto-switch to port 8080
                    isRetried8080 = true;
                    ApiClient.setBaseUrl("http://10.0.2.2:8080/SKPublicServiceBankOfIndia/api/");
                    executeLoginCall(req);
                } else {
                    btnLogin.setEnabled(true);
                    btnLogin.setText("Login");
                    Toast.makeText(LoginActivity.this, "Server Connection Error: " + t.getMessage(), Toast.LENGTH_LONG).show();
                }
            }
        });
    }
}
