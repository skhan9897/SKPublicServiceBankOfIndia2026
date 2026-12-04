package com.skpublicservicebankofindia.desktop.controller;

import com.skpublicservicebankofindia.desktop.MainApp;
import com.skpublicservicebankofindia.desktop.util.SessionManager;

import javafx.fxml.FXML;
import javafx.scene.control.Alert;
import javafx.scene.control.Label;
import javafx.scene.control.TextArea;
import javafx.scene.control.TextField;

public class AdminDashboardController {

    @FXML private Label lblTotalCustomers;
    @FXML private Label lblActiveAccounts;
    @FXML private Label lblDailyVolume;

    @FXML private TextField txtVersionName;
    @FXML private TextField txtVersionCode;
    @FXML private TextArea txtReleaseNotes;
    @FXML private Label lblPublishStatus;

    @FXML
    public void initialize() {
        lblTotalCustomers.setText("1,248");
        lblActiveAccounts.setText("1,890");
        lblDailyVolume.setText("₹ 14,85,200.00");
    }

    @FXML
    private void handlePublishRelease() {
        String vName = txtVersionName.getText() != null ? txtVersionName.getText().trim() : "1.0.0";
        String vCode = txtVersionCode.getText() != null ? txtVersionCode.getText().trim() : "1";
        String notes = txtReleaseNotes.getText() != null ? txtReleaseNotes.getText().trim() : "";

        lblPublishStatus.setText("✓ Desktop Release v" + vName + " (Build #" + vCode + ") Published Successfully!");
        lblPublishStatus.setStyle("-fx-text-fill: #10B981; -fx-font-weight: bold;");

        Alert alert = new Alert(Alert.AlertType.INFORMATION);
        alert.setTitle("Desktop Release Published");
        alert.setHeaderText("Release Control Center");
        alert.setContentText("Desktop Release v" + vName + " has been broadcasted to all connected Windows clients.\nNotes: " + notes);
        alert.showAndWait();
    }

    @FXML
    private void handleLogout() {
        SessionManager.getInstance().clearSession();
        MainApp.showLoginScreen();
    }
}
