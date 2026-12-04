package com.skpublicservicebankofindia.desktop.controller;

import com.skpublicservicebankofindia.desktop.MainApp;
import com.skpublicservicebankofindia.desktop.api.ApiClient;
import com.skpublicservicebankofindia.desktop.model.ApiResponse;

import javafx.application.Platform;
import javafx.fxml.FXML;
import javafx.scene.control.Label;

import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.Map;

import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class ServerStatusController {

    @FXML private Label lblLastChecked;

    @FXML
    private void handleRetry() {
        lblLastChecked.setText("• Last Checked: Checking now...");
        ApiClient.getApiService().getSystemStatus().enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                Platform.runLater(() -> {
                    if (response.isSuccessful()) {
                        MainApp.showLoginScreen();
                    } else {
                        updateTimestamp();
                    }
                });
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                Platform.runLater(() -> updateTimestamp());
            }
        });
    }

    private void updateTimestamp() {
        String now = LocalTime.now().format(DateTimeFormatter.ofPattern("hh:mm:ss a"));
        lblLastChecked.setText("• Last Checked: " + now + " (Server Still Unreachable)");
    }
}
