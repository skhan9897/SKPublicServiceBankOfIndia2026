package com.skpublicservicebankofindia.ui;

import android.os.Bundle;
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

public class PassbookActivity extends AppCompatActivity {

    private TextView tvAccNo, tvHolderName, tvBalance, tvIfsc;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_passbook);

        tvAccNo = findViewById(R.id.tvAccNo);
        tvHolderName = findViewById(R.id.tvHolderName);
        tvBalance = findViewById(R.id.tvBalance);
        tvIfsc = findViewById(R.id.tvIfsc);

        loadPassbookDetails();
    }

    private void loadPassbookDetails() {
        SessionManager session = new SessionManager(this);
        String token = "Bearer " + session.fetchAuthToken();

        ApiClient.getApiService().getAccounts(token).enqueue(new Callback<ApiResponse<List<Account>>>() {
            @Override
            public void onResponse(Call<ApiResponse<List<Account>>> call, Response<ApiResponse<List<Account>>> response) {
                if (response.isSuccessful() && response.body() != null && response.body().isSuccess() && !response.body().getData().isEmpty()) {
                    Account acc = response.body().getData().get(0);
                    tvAccNo.setText("Acc: " + acc.getAccountNumber());
                    tvBalance.setText("₹ " + acc.getAvailableBalance());
                    tvIfsc.setText("IFSC: " + (acc.getBranchIfsc() != null ? acc.getBranchIfsc() : "SKPB0000001"));
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<List<Account>>> call, Throwable t) {
                tvAccNo.setText("Acc: 1000000001");
                tvBalance.setText("₹ 50,000.00");
                tvIfsc.setText("IFSC: SKPB0000001");
            }
        });
    }
}
