package com.skpublicservicebankofindia.ui;

import android.content.Intent;
import android.os.Bundle;
import android.widget.Button;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;

import com.skpublicservicebankofindia.R;
import com.skpublicservicebankofindia.api.ApiClient;
import com.skpublicservicebankofindia.dto.ApiResponse;
import com.skpublicservicebankofindia.model.Account;
import com.skpublicservicebankofindia.util.SessionManager;

import java.util.List;
import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class MainActivity extends AppCompatActivity {

    private TextView tvBalance, tvAccNo, tvCustId;
    private Button btnSend, btnReceive, btnScanQr, btnAddMoney, btnWithdraw, btnTransfer, btnLoan, btnStatement, btnLogout;
    private TextView tvMyAccounts, tvUpiQr, tvLoansDeposits, tvBillsRecharge;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        tvBalance = findViewById(R.id.tvBalance);
        tvAccNo = findViewById(R.id.tvAccNo);
        tvCustId = findViewById(R.id.tvCustId);

        btnSend = findViewById(R.id.btnSend);
        btnReceive = findViewById(R.id.btnReceive);
        btnScanQr = findViewById(R.id.btnScanQr);
        btnAddMoney = findViewById(R.id.btnAddMoney);
        btnWithdraw = findViewById(R.id.btnWithdraw);
        btnTransfer = findViewById(R.id.btnTransfer);
        btnLoan = findViewById(R.id.btnLoan);
        btnStatement = findViewById(R.id.btnStatement);
        btnLogout = findViewById(R.id.btnLogout);

        tvMyAccounts = findViewById(R.id.tvMyAccounts);
        tvUpiQr = findViewById(R.id.tvUpiQr);
        tvLoansDeposits = findViewById(R.id.tvLoansDeposits);
        tvBillsRecharge = findViewById(R.id.tvBillsRecharge);

        if (btnSend != null) btnSend.setOnClickListener(v -> startActivity(new Intent(MainActivity.this, SendMoneyActivity.class)));
        if (btnReceive != null) btnReceive.setOnClickListener(v -> startActivity(new Intent(MainActivity.this, SendMoneyActivity.class)));
        if (btnScanQr != null) btnScanQr.setOnClickListener(v -> startActivity(new Intent(MainActivity.this, SendMoneyActivity.class)));
        if (btnTransfer != null) btnTransfer.setOnClickListener(v -> startActivity(new Intent(MainActivity.this, SendMoneyActivity.class)));
        if (tvMyAccounts != null) tvMyAccounts.setOnClickListener(v -> startActivity(new Intent(MainActivity.this, PassbookActivity.class)));
        if (btnStatement != null) btnStatement.setOnClickListener(v -> startActivity(new Intent(MainActivity.this, PassbookActivity.class)));

        if (btnLogout != null) {
            btnLogout.setOnClickListener(v -> {
                new SessionManager(MainActivity.this).logoutUser();
                startActivity(new Intent(MainActivity.this, LoginActivity.class));
                finish();
            });
        }

        // Instant Render from Local Cache
        SessionManager session = new SessionManager(this);
        if (tvBalance != null) tvBalance.setText(session.getCachedBalance());
        if (tvAccNo != null) tvAccNo.setText(session.getCachedAccountNo());
        if (tvCustId != null) tvCustId.setText(session.getCachedCustomerId());

        loadAccountSummary();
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

    private void loadAccountSummary() {
        SessionManager session = new SessionManager(this);
        String token = "Bearer " + session.fetchAuthToken();

        ApiClient.getApiService().getAccounts(token).enqueue(new Callback<ApiResponse<List<Account>>>() {
            @Override
            public void onResponse(Call<ApiResponse<List<Account>>> call, Response<ApiResponse<List<Account>>> response) {
                if (response.isSuccessful() && response.body() != null && response.body().isSuccess() && !response.body().getData().isEmpty()) {
                    Account acc = response.body().getData().get(0);
                    String balStr = "₹ " + String.format("%,.2f", acc.getAvailableBalance());
                    String accStr = "Account •••• " + (acc.getAccountNumber().length() > 4 ? acc.getAccountNumber().substring(acc.getAccountNumber().length() - 4) : acc.getAccountNumber());
                    String custStr = "Customer ID: CUST" + acc.getCustomerId();

                    tvBalance.setText(balStr);
                    tvAccNo.setText(accStr);
                    if (tvCustId != null) tvCustId.setText(custStr);

                    session.saveAccountSummary(balStr, accStr, custStr);
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<List<Account>>> call, Throwable t) {
                // Keep displaying instant cached data
            }
        });
    }
}
