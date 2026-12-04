package com.skpublicservicebankofindia.ui;

import android.os.Bundle;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;

import com.skpublicservicebankofindia.R;
import com.skpublicservicebankofindia.api.ApiClient;
import com.skpublicservicebankofindia.dto.ApiResponse;
import com.skpublicservicebankofindia.dto.TransferRequest;
import com.skpublicservicebankofindia.model.Transaction;
import com.skpublicservicebankofindia.util.SessionManager;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class SendMoneyActivity extends AppCompatActivity {

    private EditText etInput, etAmount;
    private Button btnVerify;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_transfer);

        etInput = findViewById(R.id.etToAccount);
        etAmount = findViewById(R.id.etAmount);
        btnVerify = findViewById(R.id.btnConfirm);

        etInput.setHint("Mobile / UPI ID / Account Number");
        btnVerify.setText("Verify Recipient & Send");

        btnVerify.setOnClickListener(v -> performVerification());
    }

    private void performVerification() {
        String input = etInput.getText().toString().trim();
        String amtStr = etAmount.getText().toString().trim();

        if (input.isEmpty() || amtStr.isEmpty()) {
            Toast.makeText(this, "Recipient detail and amount are required.", Toast.LENGTH_SHORT).show();
            return;
        }

        double amount = Double.parseDouble(amtStr);
        SessionManager session = new SessionManager(this);
        String token = "Bearer " + session.fetchAuthToken();

        Map<String, String> body = new HashMap<>();
        body.put("mobileNumber", input);

        ApiClient.getApiService().verifyMobileNumber(token, body).enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                    Map<String, Object> data = response.body().getData();
                    String name = (String) data.get("receiverFullName");
                    String maskedAcc = (String) data.get("maskedAccountNumber");
                    String bank = (String) data.get("bankName");
                    String realAcc = (String) data.get("accountNumber");

                    ReceiverVerificationDialog.showVerifiedDialog(SendMoneyActivity.this, name, maskedAcc, bank, amount, () -> {
                        executeConfirmedTransfer(realAcc != null ? realAcc : "1000000001", amount);
                    });
                } else {
                    Toast.makeText(SendMoneyActivity.this, "Receiver Verification Failed.", Toast.LENGTH_SHORT).show();
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                Toast.makeText(SendMoneyActivity.this, "Network Error: " + t.getMessage(), Toast.LENGTH_SHORT).show();
            }
        });
    }

    private void executeConfirmedTransfer(String targetAccount, double amount) {
        TransferRequest req = new TransferRequest();
        req.setFromAccountNumber("1000000001");
        req.setToAccountNumber(targetAccount);
        req.setAmount(new BigDecimal(amount));
        req.setPaymentMode("INTERNAL");
        req.setIdempotencyKey(UUID.randomUUID().toString());

        SessionManager session = new SessionManager(this);
        String token = "Bearer " + session.fetchAuthToken();

        ApiClient.getApiService().executeTransfer(token, req).enqueue(new Callback<ApiResponse<Transaction>>() {
            @Override
            public void onResponse(Call<ApiResponse<Transaction>> call, Response<ApiResponse<Transaction>> response) {
                if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                    com.skpublicservicebankofindia.util.PaymentVoiceAnnouncementManager.getInstance(SendMoneyActivity.this).announcePaymentSent(amount, targetAccount);
                    Toast.makeText(SendMoneyActivity.this, "Payment Executed! Ref: " + response.body().getData().getTransactionRef(), Toast.LENGTH_LONG).show();
                    finish();
                } else {
                    com.skpublicservicebankofindia.util.PaymentVoiceAnnouncementManager.getInstance(SendMoneyActivity.this).announcePaymentFailed();
                    Toast.makeText(SendMoneyActivity.this, "Transfer Failed.", Toast.LENGTH_SHORT).show();
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<Transaction>> call, Throwable t) {
                Toast.makeText(SendMoneyActivity.this, "Connection Error: " + t.getMessage(), Toast.LENGTH_SHORT).show();
            }
        });
    }
}
