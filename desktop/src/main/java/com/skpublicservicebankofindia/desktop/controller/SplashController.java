package com.skpublicservicebankofindia.desktop.controller;

import com.skpublicservicebankofindia.desktop.MainApp;

import javafx.application.Platform;
import javafx.concurrent.Task;
import javafx.fxml.FXML;
import javafx.scene.control.Label;
import javafx.scene.control.ProgressBar;

public class SplashController {

    @FXML private ProgressBar progressBar;
    @FXML private Label lblStatus;

    @FXML
    public void initialize() {
        Task<Void> splashTask = new Task<>() {
            @Override
            protected Void call() throws Exception {
                String[] steps = {
                    "Initializing SKPSBI Core Engine...",
                    "Connecting to Banking Server...",
                    "Loading 256-bit Encryption Keys...",
                    "Verifying Double-Entry Ledger System...",
                    "Ready to Launch!"
                };

                for (int i = 0; i <= 100; i++) {
                    final double progress = i / 100.0;
                    final String stepText = steps[Math.min((i / 25), steps.length - 1)];

                    Platform.runLater(() -> {
                        progressBar.setProgress(progress);
                        lblStatus.setText(stepText);
                    });

                    Thread.sleep(25); // Total ~2.5 seconds duration
                }
                return null;
            }
        };

        splashTask.setOnSucceeded(e -> Platform.runLater(MainApp::showLoginScreen));
        new Thread(splashTask).start();
    }
}
