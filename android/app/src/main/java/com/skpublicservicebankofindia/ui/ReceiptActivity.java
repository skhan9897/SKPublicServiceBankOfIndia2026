package com.skpublicservicebankofindia.ui;

import android.content.Intent;
import android.os.Bundle;
import android.widget.Button;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;

import com.skpublicservicebankofindia.R;

public class ReceiptActivity extends AppCompatActivity {

    private TextView tvRef, tvAmount, tvReceiver, tvTime;
    private Button btnShare, btnDone;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_receipt);

        tvRef = findViewById(R.id.tvRef);
        tvAmount = findViewById(R.id.tvAmount);
        tvReceiver = findViewById(R.id.tvReceiver);
        tvTime = findViewById(R.id.tvTime);

        btnShare = findViewById(R.id.btnShare);
        btnDone = findViewById(R.id.btnDone);

        String ref = getIntent().getStringExtra("txnRef");
        if (ref == null) ref = "TXN-" + System.currentTimeMillis();
        double amount = getIntent().getDoubleExtra("amount", 1000.00);
        String receiver = getIntent().getStringExtra("receiverName");
        if (receiver == null) receiver = "VERIFIED RECIPIENT";

        tvRef.setText("Ref ID: " + ref);
        tvAmount.setText("₹ " + String.format("%.2f", amount));
        tvReceiver.setText("Sent To: " + receiver);
        tvTime.setText("Status: PAYMENT SUCCESSFUL");

        String finalRef = ref;
        String finalReceiver = receiver;

        btnShare.setOnClickListener(v -> {
            Intent shareIntent = new Intent(Intent.ACTION_SEND);
            shareIntent.setType("text/plain");
            String shareText = "SK Public Service Bank of India\nOfficial Payment Receipt\nRef ID: " + finalRef + "\nAmount: ₹ " + String.format("%.2f", amount) + "\nSent To: " + finalReceiver + "\nStatus: SUCCESS";
            shareIntent.putExtra(Intent.EXTRA_TEXT, shareText);
            startActivity(Intent.createChooser(shareIntent, "Share Receipt Via"));
        });

        btnDone.setOnClickListener(v -> finish());
    }
}
