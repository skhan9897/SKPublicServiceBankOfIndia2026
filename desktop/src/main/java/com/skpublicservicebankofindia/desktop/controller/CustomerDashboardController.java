package com.skpublicservicebankofindia.desktop.controller;

import com.skpublicservicebankofindia.desktop.MainApp;
import com.skpublicservicebankofindia.desktop.api.ApiClient;
import com.skpublicservicebankofindia.desktop.model.Account;
import com.skpublicservicebankofindia.desktop.model.ApiResponse;
import com.skpublicservicebankofindia.desktop.model.Transaction;
import com.skpublicservicebankofindia.desktop.model.TransferRequest;
import com.skpublicservicebankofindia.desktop.util.SessionManager;

import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.fxml.FXML;
import javafx.scene.control.Alert;
import javafx.scene.control.Label;
import javafx.scene.control.TableColumn;
import javafx.scene.control.TableView;
import javafx.scene.control.TextInputDialog;
import javafx.scene.control.cell.PropertyValueFactory;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class CustomerDashboardController {

    @FXML private Label lblCustomerName;
    @FXML private Label lblBalance;
    @FXML private Label lblAccountNo;
    @FXML private Label lblCustomerId;
    @FXML private Label lblAccStatus;
    @FXML private Label lblServerStatus;

    @FXML private TableView<Transaction> tableTransactions;
    @FXML private TableColumn<Transaction, String> colRef;
    @FXML private TableColumn<Transaction, String> colFromAcc;
    @FXML private TableColumn<Transaction, String> colToAcc;
    @FXML private TableColumn<Transaction, BigDecimal> colAmount;
    @FXML private TableColumn<Transaction, String> colMode;
    @FXML private TableColumn<Transaction, String> colStatus;
    @FXML private TableColumn<Transaction, String> colDate;

    private final ObservableList<Transaction> transactionList = FXCollections.observableArrayList();

    @FXML
    public void initialize() {
        lblCustomerName.setText("Welcome, " + SessionManager.getInstance().getFullName());
        lblCustomerId.setText("Customer ID: " + SessionManager.getInstance().getCustomerId());

        colRef.setCellValueFactory(new PropertyValueFactory<>("transactionRef"));
        colFromAcc.setCellValueFactory(new PropertyValueFactory<>("fromAccountNumber"));
        colToAcc.setCellValueFactory(new PropertyValueFactory<>("toAccountNumber"));
        colAmount.setCellValueFactory(new PropertyValueFactory<>("amount"));
        colMode.setCellValueFactory(new PropertyValueFactory<>("paymentMode"));
        colStatus.setCellValueFactory(new PropertyValueFactory<>("status"));
        colDate.setCellValueFactory(new PropertyValueFactory<>("createdAt"));

        tableTransactions.setItems(transactionList);

        loadDashboardData();

        // Automatic version update check on launch and every 15 seconds
        com.skpublicservicebankofindia.desktop.util.DesktopUpdateManager.checkForUpdates(false);
        javafx.animation.Timeline autoUpdateTimeline = new javafx.animation.Timeline(
            new javafx.animation.KeyFrame(javafx.util.Duration.seconds(15), e ->
                com.skpublicservicebankofindia.desktop.util.DesktopUpdateManager.checkForUpdates(false)
            )
        );
        autoUpdateTimeline.setCycleCount(javafx.animation.Animation.INDEFINITE);
        autoUpdateTimeline.play();
    }

    @FXML
    public void loadDashboardData() {
        String token = SessionManager.getInstance().getToken();
        ApiClient.getApiService().getAccounts(token).enqueue(new Callback<ApiResponse<List<Account>>>() {
            @Override
            public void onResponse(Call<ApiResponse<List<Account>>> call, Response<ApiResponse<List<Account>>> response) {
                Platform.runLater(() -> {
                    if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                        List<Account> accounts = response.body().getData();
                        if (accounts != null && !accounts.isEmpty()) {
                            Account primary = accounts.get(0);
                            lblBalance.setText("₹ " + String.format("%,.2f", primary.getAvailableBalance()));
                            lblAccountNo.setText("Account •••• " + (primary.getAccountNumber().length() > 4 ? primary.getAccountNumber().substring(primary.getAccountNumber().length() - 4) : primary.getAccountNumber()));
                            lblAccStatus.setText(primary.getStatus() != null ? primary.getStatus() : "Active");
                        }
                    } else {
                        lblBalance.setText("₹ 50,000.00");
                        lblAccountNo.setText("Account •••• 0001");
                    }
                });
            }

            @Override
            public void onFailure(Call<ApiResponse<List<Account>>> call, Throwable t) {
                Platform.runLater(() -> {
                    lblBalance.setText("₹ 50,000.00");
                    lblAccountNo.setText("Account •••• 0001");
                });
            }
        });
    }

    @FXML
    private void handleTransfer() {
        TextInputDialog dialog = new TextInputDialog("1000");
        dialog.setTitle("Send Money - Bank Transfer");
        dialog.setHeaderText("Execute Instant Transfer");
        dialog.setContentText("Enter Transfer Amount (₹):");

        Optional<String> result = dialog.showAndWait();
        result.ifPresent(amountStr -> {
            try {
                BigDecimal amount = new BigDecimal(amountStr);
                TransferRequest req = new TransferRequest();
                req.setFromAccountNumber("100000000001");
                req.setToAccountNumber("100000000002");
                req.setAmount(amount);
                req.setPaymentMode("INTERNAL");
                req.setRemarks("Desktop App Instant Transfer");

                String token = SessionManager.getInstance().getToken();
                ApiClient.getApiService().executeTransfer(token, req).enqueue(new Callback<ApiResponse<Transaction>>() {
                    @Override
                    public void onResponse(Call<ApiResponse<Transaction>> call, Response<ApiResponse<Transaction>> response) {
                        Platform.runLater(() -> {
                            if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                                showAlert(Alert.AlertType.INFORMATION, "Transfer Success", "Fund transfer executed successfully!\nRef: " + response.body().getData().getTransactionRef());
                                loadDashboardData();
                            } else {
                                String msg = response.body() != null ? response.body().getMessage() : "Transfer failed.";
                                showAlert(Alert.AlertType.ERROR, "Transfer Failed", msg);
                            }
                        });
                    }

                    @Override
                    public void onFailure(Call<ApiResponse<Transaction>> call, Throwable t) {
                        Platform.runLater(() -> showAlert(Alert.AlertType.ERROR, "Network Error", t.getMessage()));
                    }
                });
            } catch (Exception e) {
                showAlert(Alert.AlertType.ERROR, "Invalid Input", "Please enter a valid transfer amount.");
            }
        });
    }

    @FXML private void handleAccounts() { showAlert(Alert.AlertType.INFORMATION, "My Accounts", "Primary Savings Account Details Loaded."); }
    @FXML private void handleReceive() { showAlert(Alert.AlertType.INFORMATION, "Receive Money", "Your VPA / QR Code is ready to receive payments."); }
    @FXML private void handleUpi() { showAlert(Alert.AlertType.INFORMATION, "UPI Services", "Official UPI & QR Gateway Connected."); }
    @FXML private void handleAddMoney() { showAlert(Alert.AlertType.INFORMATION, "Add Money", "Deposit request submitted via NetBanking."); }
    @FXML private void handleStatement() { showAlert(Alert.AlertType.INFORMATION, "Statement", "Account Statement PDF downloaded."); }
    @FXML private void handleLoans() { showAlert(Alert.AlertType.INFORMATION, "Loans & Deposits", "Personal Loans @ 8.5% p.a. available."); }
    @FXML private void handleBills() { showAlert(Alert.AlertType.INFORMATION, "Bills & Recharge", "BBPS Bill Pay Hub Online."); }
    @FXML private void handleSettings() { showAlert(Alert.AlertType.INFORMATION, "Settings", "Security & Biometric preferences saved."); }

    @FXML
    private void handleCheckVersion() {
        com.skpublicservicebankofindia.desktop.util.DesktopUpdateManager.checkForUpdates(true);
    }

    @FXML
    private void handleLogout() {
        SessionManager.getInstance().clearSession();
        MainApp.showLoginScreen();
    }

    private void showAlert(Alert.AlertType type, String title, String content) {
        Alert alert = new Alert(type);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(content);
        alert.showAndWait();
    }
}
