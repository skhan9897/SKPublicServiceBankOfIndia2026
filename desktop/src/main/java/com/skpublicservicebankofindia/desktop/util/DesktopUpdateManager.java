package com.skpublicservicebankofindia.desktop.util;

import com.skpublicservicebankofindia.desktop.api.ApiClient;
import com.skpublicservicebankofindia.desktop.model.ApiResponse;

import javafx.application.Platform;
import javafx.scene.control.Alert;
import javafx.scene.control.ButtonType;

import java.util.List;
import java.util.Map;
import java.util.Optional;

import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class DesktopUpdateManager {

    private static final int CURRENT_VERSION_CODE = 1;
    private static final String CURRENT_VERSION_NAME = "1.0.0";

    public static void checkForUpdates(boolean userInitiated) {
        ApiClient.getApiService().checkDesktopVersion(CURRENT_VERSION_CODE).enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                Platform.runLater(() -> {
                    if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                        Map<String, Object> data = response.body().getData();
                        if (data == null) return;

                        boolean updateAvailable = Boolean.TRUE.equals(data.get("updateAvailable"));
                        String latestVersionName = (String) data.getOrDefault("latestVersionName", "1.0.0");
                        List<String> notesList = (List<String>) data.get("releaseNotes");
                        String notes = (notesList != null && !notesList.isEmpty()) ? String.join("\n• ", notesList) : "Performance and security updates.";

                        if (updateAvailable) {
                            showUpdateDialog(latestVersionName, notes);
                        } else if (userInitiated) {
                            Alert alert = new Alert(Alert.AlertType.INFORMATION);
                            alert.setTitle("Version Status");
                            alert.setHeaderText("Desktop App Up-To-Date");
                            alert.setContentText("You are running the latest version v" + CURRENT_VERSION_NAME + ".\nNo new updates available.");
                            alert.showAndWait();
                        }
                    } else if (userInitiated) {
                        showError("Unable to check version update status from server.");
                    }
                });
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                Platform.runLater(() -> {
                    if (userInitiated) {
                        showError("Network Error checking version: " + t.getMessage());
                    }
                });
            }
        });
    }

    private static void showUpdateDialog(String versionName, String notes) {
        Alert alert = new Alert(Alert.AlertType.CONFIRMATION);
        alert.setTitle("New Desktop Update Available");
        alert.setHeaderText("Update to SK Public Service Bank v" + versionName);
        alert.setContentText("A new version of the desktop application is available!\n\nWhat's New:\n• " + notes + "\n\nWould you like to download the latest Windows installer (.EXE) now?");

        ButtonType btnUpdate = new ButtonType("Update Now");
        ButtonType btnLater = new ButtonType("Later");
        alert.getButtonTypes().setAll(btnUpdate, btnLater);

        Optional<ButtonType> result = alert.showAndWait();
        if (result.isPresent() && result.get() == btnUpdate) {
            try {
                java.awt.Desktop.getDesktop().browse(new java.net.URI("http://localhost:8080/SKPublicServiceBankOfIndia/api/desktop/download"));
            } catch (Exception e) {
                showError("Cannot open browser download link: " + e.getMessage());
            }
        }
    }

    private static void showError(String msg) {
        Alert alert = new Alert(Alert.AlertType.ERROR);
        alert.setTitle("Update Check Error");
        alert.setHeaderText(null);
        alert.setContentText(msg);
        alert.showAndWait();
    }
}
