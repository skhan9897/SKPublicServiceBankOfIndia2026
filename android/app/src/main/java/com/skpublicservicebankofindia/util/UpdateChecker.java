package com.skpublicservicebankofindia.util;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.widget.Toast;
import androidx.appcompat.app.AlertDialog;

import com.skpublicservicebankofindia.api.ApiClient;
import com.skpublicservicebankofindia.dto.ApiResponse;

import java.util.Map;
import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class UpdateChecker {

    public static void checkForUpdates(Activity activity, int currentVersionCode) {
        ApiClient.getApiService().checkAppVersion(currentVersionCode).enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                    Map<String, Object> data = response.body().getData();
                    if (data != null && Boolean.TRUE.equals(data.get("updateAvailable"))) {
                        boolean forceUpdate = Boolean.TRUE.equals(data.get("forceUpdate"));
                        String latestVersionName = (String) data.get("latestVersionName");
                        String notes = (String) data.get("releaseNotes");

                        showUpdateDialog(activity, latestVersionName, notes, forceUpdate);
                    }
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                // Silently ignore update check failure on network error
            }
        });
    }

    private static void showUpdateDialog(Activity activity, String versionName, String notes, boolean forceUpdate) {
        AlertDialog.Builder builder = new AlertDialog.Builder(activity);
        builder.setTitle("NEW UPDATE AVAILABLE (v" + versionName + ")");
        builder.setMessage("SK Public Service Bank of India\n\nWhat's New:\n" + (notes != null ? notes : "Performance enhancements and security updates."));
        builder.setIcon(android.R.drawable.ic_dialog_info);

        builder.setPositiveButton("Update Now", (dialog, which) -> {
            String downloadUrl = "http://10.0.2.2:8081/SKPublicServiceBankOfIndia/download.jsp";
            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(downloadUrl));
            activity.startActivity(intent);
            if (forceUpdate) {
                activity.finish();
            }
        });

        if (!forceUpdate) {
            builder.setNegativeButton("Later", (dialog, which) -> dialog.dismiss());
        } else {
            builder.setCancelable(false);
        }

        builder.show();
    }
}
