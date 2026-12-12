package com.skpublicservicebankofindia.ui;

import android.os.Bundle;
import android.widget.Button;
import android.widget.EditText;
import android.widget.Toast;
import android.widget.ViewFlipper;
import androidx.appcompat.app.AppCompatActivity;

import com.skpublicservicebankofindia.R;
import com.skpublicservicebankofindia.api.ApiClient;
import com.skpublicservicebankofindia.dto.ApiResponse;
import com.skpublicservicebankofindia.dto.RegisterRequest;

import java.util.Map;
import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class RegisterActivity extends AppCompatActivity {

    private ViewFlipper wizardFlipper;
    private EditText etFirstName, etLastName, etMobile, etPan, etUsername, etPassword;
    private Button btnNextStep1, btnNextStep2, btnSubmitAccount;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_register);

        wizardFlipper = findViewById(R.id.wizardFlipper);
        etFirstName = findViewById(R.id.etFirstName);
        etLastName = findViewById(R.id.etLastName);
        etMobile = findViewById(R.id.etMobile);
        etPan = findViewById(R.id.etPan);
        etUsername = findViewById(R.id.etUsername);
        etPassword = findViewById(R.id.etPassword);

        btnNextStep1 = findViewById(R.id.btnNextStep1);
        btnNextStep2 = findViewById(R.id.btnNextStep2);
        btnSubmitAccount = findViewById(R.id.btnSubmitAccount);

        btnNextStep1.setOnClickListener(v -> {
            if (etFirstName.getText().toString().trim().isEmpty()) {
                Toast.makeText(this, "First name required", Toast.LENGTH_SHORT).show();
            } else {
                wizardFlipper.showNext();
            }
        });

        btnNextStep2.setOnClickListener(v -> {
            if (etMobile.getText().toString().trim().isEmpty()) {
                Toast.makeText(this, "Mobile number required", Toast.LENGTH_SHORT).show();
            } else {
                wizardFlipper.showNext();
            }
        });

        btnSubmitAccount.setOnClickListener(v -> performRegistration());
    }

    private void performRegistration() {
        String u = etUsername.getText().toString().trim();
        String p = etPassword.getText().toString().trim();
        String fn = etFirstName.getText().toString().trim();
        String ln = etLastName.getText().toString().trim();
        String mob = etMobile.getText().toString().trim();
        String pan = etPan.getText().toString().trim();

        if (u.isEmpty() || p.isEmpty()) {
            Toast.makeText(this, "Username and password are required", Toast.LENGTH_SHORT).show();
            return;
        }

        btnSubmitAccount.setEnabled(false);
        btnSubmitAccount.setText("Submitting...");

        RegisterRequest req = new RegisterRequest();
        req.setUsername(u);
        req.setPassword(p);
        req.setFirstName(fn);
        req.setLastName(ln);
        req.setMobile(mob);
        req.setEmail(u.contains("@") ? u : u + "@skpsbi.com");
        req.setPanNumber(pan.isEmpty() ? "ABCDE1234F" : pan);
        req.setDob("1995-01-01");
        req.setGender("MALE");
        req.setAddress("Connaught Place");
        req.setCity("New Delhi");
        req.setState("Delhi");
        req.setPincode("110001");

        ApiClient.getApiService().register(req).enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                btnSubmitAccount.setEnabled(true);
                btnSubmitAccount.setText("Submit & Open Account");
                if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                    com.skpublicservicebankofindia.util.SessionManager session = new com.skpublicservicebankofindia.util.SessionManager(RegisterActivity.this);
                    session.saveUserCredentials(mob.isEmpty() ? u : mob, p);
                    Toast.makeText(RegisterActivity.this, "🎉 Account Created Successfully!\nUse Fingerprint or MPIN to Login.", Toast.LENGTH_LONG).show();
                    finish();
                } else {
                    String msg = response.body() != null ? response.body().getMessage() : "Registration failed.";
                    Toast.makeText(RegisterActivity.this, msg, Toast.LENGTH_LONG).show();
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                btnSubmitAccount.setEnabled(true);
                btnSubmitAccount.setText("Submit & Open Account");
                Toast.makeText(RegisterActivity.this, "Registration failed: " + t.getMessage(), Toast.LENGTH_LONG).show();
            }
        });
    }
}
