package com.skpublicservicebankofindia.ui;

import android.content.Context;
import android.content.DialogInterface;
import androidx.appcompat.app.AlertDialog;

public class ReceiverVerificationDialog {

    public interface OnPaymentConfirmedListener {
        void onConfirmed();
    }

    public static void showVerifiedDialog(Context context, String fullName, String maskedAccount, String bankName, double amount, OnPaymentConfirmedListener listener) {
        AlertDialog.Builder builder = new AlertDialog.Builder(context);
        builder.setTitle("RECEIVER VERIFIED");
        
        String message = "Recipient Name:\n" + fullName + "\n\n" +
                         "Masked Account:\n" + maskedAccount + "\n" +
                         "Bank Name:\n" + bankName + "\n\n" +
                         "Amount to Transfer:\n₹ " + String.format("%.2f", amount) + "\n\n" +
                         "Please verify the recipient's name and payment details carefully before proceeding.";

        builder.setMessage(message);
        builder.setIcon(android.R.drawable.ic_dialog_info);

        builder.setPositiveButton("Confirm & Send Funds", (dialog, which) -> {
            if (listener != null) listener.onConfirmed();
        });

        builder.setNegativeButton("Cancel Payment", (dialog, which) -> dialog.dismiss());
        builder.show();
    }
}
