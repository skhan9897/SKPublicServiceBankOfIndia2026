package com.skpublicservicebankofindia.util;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.net.Uri;
import androidx.appcompat.app.AlertDialog;

import com.skpublicservicebankofindia.api.ApiClient;
import com.skpublicservicebankofindia.dto.ApiResponse;

import java.util.List;
import java.util.Map;
import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class UpdateManager {

    private static final String PREF_UPDATE = "SKPSBI_Update_Prefs";
    private static final String KEY_LAST_DISMISSED_VC = "last_dismissed_version_code";
    private static UpdateManager instance;

    public static synchronized UpdateManager getInstance() {
        if (instance == null) {
            instance = new UpdateManager();
        }
        return instance;
    }

    public void checkForUpdates(Activity activity) {
        if (activity == null || activity.isFinishing() || activity.isDestroyed()) return;

        int currentVersionCode = getInstalledVersionCode(activity);
        SharedPreferences prefs = activity.getSharedPreferences(PREF_UPDATE, Context.MODE_PRIVATE);
        int lastDismissedCode = prefs.getInt(KEY_LAST_DISMISSED_VC, -1);

        ApiClient.getApiService().checkAppVersion(currentVersionCode).enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                if (activity.isFinishing() || activity.isDestroyed()) return;

                if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                    Map<String, Object> data = response.body().getData();
                    if (data == null) return;

                    boolean updateAvailable = Boolean.TRUE.equals(data.get("updateAvailable"));
                    boolean forceUpdate = Boolean.TRUE.equals(data.get("forceUpdate"));
                    
                    double latestVcDouble = data.get("latestVersionCode") != null ? ((Number) data.get("latestVersionCode")).doubleValue() : currentVersionCode;
                    int latestVersionCode = (int) latestVcDouble;
                    String latestVersionName = (String) data.get("latestVersionName");
                    String downloadUrl = (String) data.get("apkUrl");

                    List<String> notesList = (List<String>) data.get("releaseNotes");
                    String notesStr = (notesList != null && !notesList.isEmpty()) ? String.join("\n• ", notesList) : "Performance & security enhancements.";

                    // Check update eligibility
                    if (updateAvailable && latestVersionCode > currentVersionCode) {
                        // Suppress repeat popups if user dismissed this exact version and update is not mandatory
                        if (!forceUpdate && lastDismissedCode == latestVersionCode) {
                            return;
                        }

                        showUpdateDialog(activity, latestVersionName, latestVersionCode, notesStr, forceUpdate, downloadUrl);
                    } else if (currentVersionCode >= latestVersionCode) {
                        // Clear dismissal history once updated
                        prefs.edit().remove(KEY_LAST_DISMISSED_VC).apply();
                    }
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                // Ignore update check on network error
            }
        });
    }

    private void showUpdateDialog(Activity activity, String versionName, int versionCode, String notes, boolean forceUpdate, String downloadUrl) {
        AlertDialog.Builder builder = new AlertDialog.Builder(activity);
        builder.setTitle("New Update Available (v" + versionName + ")");
        builder.setMessage("SK Public Service Bank of India\n\nWhat's New:\n• " + notes);
        builder.setIcon(android.R.drawable.ic_dialog_info);

        builder.setPositiveButton("Update Now", (dialog, which) -> {
            String targetUrl = (downloadUrl != null && !downloadUrl.isEmpty()) ? downloadUrl : "http://10.0.2.2:8081/SKPublicServiceBankOfIndia/download.jsp";
            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(targetUrl));
            activity.startActivity(intent);
            if (forceUpdate) {
                activity.finish();
            }
        });

        if (!forceUpdate) {
            builder.setNegativeButton("Later", (dialog, which) -> {
                SharedPreferences prefs = activity.getSharedPreferences(PREF_UPDATE, Context.MODE_PRIVATE);
                prefs.edit().putInt(KEY_LAST_DISMISSED_VC, versionCode).apply();
                dialog.dismiss();
            });
            builder.setCancelable(true);
        } else {
            builder.setCancelable(false);
        }

        builder.show();
    }

    public int getInstalledVersionCode(Context context) {
        try {
            PackageInfo pInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            return pInfo.versionCode;
        } catch (Exception e) {
            return 1;
        }
    }
}
