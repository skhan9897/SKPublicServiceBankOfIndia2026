package com.skpublicservicebankofindia.desktop.controller;

import com.skpublicservicebankofindia.desktop.MainApp;
import com.skpublicservicebankofindia.desktop.api.ApiClient;
import com.skpublicservicebankofindia.desktop.model.ApiResponse;
import com.skpublicservicebankofindia.desktop.model.LoginRequest;
import com.skpublicservicebankofindia.desktop.util.SessionManager;

import javafx.application.Platform;
import javafx.fxml.FXML;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.control.PasswordField;
import javafx.scene.control.RadioButton;
import javafx.scene.control.TextField;

import java.util.Map;
import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class LoginController {

    @FXML private TextField txtUsername;
    @FXML private PasswordField txtPassword;
    @FXML private RadioButton rbCustomer;
    @FXML private RadioButton rbAdmin;
    @FXML private Button btnLogin;
    @FXML private Label lblError;

    @FXML
    private void handleLogin() {
        String username = txtUsername.getText() != null ? txtUsername.getText().trim() : "";
        String password = txtPassword.getText() != null ? txtPassword.getText().trim() : "";

        if (username.isEmpty() || password.isEmpty()) {
            showError("Please enter both username and password.");
            return;
        }

        lblError.setVisible(false);
        btnLogin.setDisable(true);
        btnLogin.setText("Authenticating...");

        LoginRequest request = new LoginRequest(username, password);
        ApiClient.getApiService().login(request).enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                Platform.runLater(() -> {
                    btnLogin.setDisable(false);
                    btnLogin.setText("Login Securely");

                    if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                        Map<String, Object> data = response.body().getData();
                        String token = (String) data.get("token");
                        SessionManager.getInstance().saveSession(token, data);

                        if (rbAdmin.isSelected() || SessionManager.getInstance().isAdmin()) {
                            MainApp.showAdminDashboard();
                        } else {
                            MainApp.showCustomerDashboard();
                        }
                    } else {
                        String msg = (response.body() != null) ? response.body().getMessage() : "Invalid credentials or login error.";
                        showError(msg);
                    }
                });
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                Platform.runLater(() -> {
                    btnLogin.setDisable(false);
                    btnLogin.setText("Login Securely");
                    showError("Server Connection Failed: " + t.getMessage());
                });
            }
        });
    }

    @FXML
    private void handleCheckStatus() {
        ApiClient.getApiService().getSystemStatus().enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                Platform.runLater(() -> {
                    if (response.isSuccessful() && response.body() != null) {
                        lblError.setText("Server Status: " + response.body().getMessage());
                        lblError.setStyle("-fx-text-fill: #10B981;");
                        lblError.setVisible(true);
                    } else {
                        showError("Server status check failed.");
                    }
                });
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                Platform.runLater(() -> showError("Cannot reach server: " + t.getMessage()));
            }
        });
    }

    private void showError(String msg) {
        lblError.setText(msg);
        lblError.setStyle("-fx-text-fill: #EF4444;");
        lblError.setVisible(true);
    }
}
