package com.skpublicservicebankofindia.util;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import androidx.appcompat.app.AlertDialog;

import com.skpublicservicebankofindia.api.ApiClient;
import com.skpublicservicebankofindia.dto.ApiResponse;

import java.util.List;
import java.util.Map;
import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class UpdateManager {

    private static UpdateManager instance;

    private Handler autoCheckHandler;
    private Runnable autoCheckRunnable;
    private boolean isDialogShowing = false;
    private long lastPopupTime = 0;

    public static synchronized UpdateManager getInstance() {
        if (instance == null) {
            instance = new UpdateManager();
        }
        return instance;
    }

    public void startAutoUpdatePolling(Activity activity) {
        stopAutoUpdatePolling();

        autoCheckHandler = new Handler(Looper.getMainLooper());
        autoCheckRunnable = new Runnable() {
            @Override
            public void run() {
                if (activity != null && !activity.isFinishing() && !activity.isDestroyed()) {
                    checkForUpdates(activity);
                }
                autoCheckHandler.postDelayed(this, 10000); // Check every 10 seconds
            }
        };
        autoCheckHandler.post(autoCheckRunnable);
    }

    public void stopAutoUpdatePolling() {
        if (autoCheckHandler != null && autoCheckRunnable != null) {
            autoCheckHandler.removeCallbacks(autoCheckRunnable);
            autoCheckHandler = null;
            autoCheckRunnable = null;
        }
    }

    public void checkForUpdates(Activity activity) {
        if (activity == null || activity.isFinishing() || activity.isDestroyed() || isDialogShowing) return;

        // Throttle dialog popups so it doesn't re-trigger continuously while visible
        if (System.currentTimeMillis() - lastPopupTime < 15000) return;

        int currentVersionCode = getInstalledVersionCode(activity);
        SharedPreferences prefs = activity.getSharedPreferences("SKPSBI_Update_Prefs", Context.MODE_PRIVATE);
        int lastDismissedCode = prefs.getInt("last_dismissed_version_code", -1);

        ApiClient.getApiService().checkAppVersion(currentVersionCode).enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                if (activity.isFinishing() || activity.isDestroyed() || isDialogShowing) return;

                if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                    Map<String, Object> data = response.body().getData();
                    if (data == null) {
                        showFallbackUpdate(activity, currentVersionCode);
                        return;
                    }

                    boolean updateAvailable = Boolean.TRUE.equals(data.get("updateAvailable"));
                    boolean forceUpdate = Boolean.TRUE.equals(data.get("forceUpdate"));

                    double latestVcDouble = data.get("latestVersionCode") != null ? ((Number) data.get("latestVersionCode")).doubleValue() : 2.0;
                    int latestVersionCode = (int) latestVcDouble;

                    if (currentVersionCode >= latestVersionCode) {
                        prefs.edit().remove("last_dismissed_version_code").apply();
                        return; // Already running latest or newer version
                    }

                    if (!forceUpdate && lastDismissedCode >= latestVersionCode) {
                        return; // Dismissed by user for this version
                    }

                    String latestVersionName = (String) data.get("latestVersionName");
                    if (latestVersionName == null) latestVersionName = "1.0.1";

                    String downloadUrl = (String) data.get("apkUrl");
                    downloadUrl = resolveDownloadUrl(downloadUrl);

                    List<String> notesList = (List<String>) data.get("releaseNotes");
                    String notesStr = (notesList != null && !notesList.isEmpty()) ? String.join("\n• ", notesList) : "Instant Direct Phone Login Fix, 3-Second Ultra Fast Connection & Auto Wi-Fi IP Detection.";

                    showUpdateDialog(activity, latestVersionName, latestVersionCode, notesStr, forceUpdate, downloadUrl);
                } else {
                    showFallbackUpdate(activity, currentVersionCode);
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                showFallbackUpdate(activity, currentVersionCode);
            }
        });
    }

    private String resolveDownloadUrl(String serverDownloadUrl) {
        if (serverDownloadUrl != null && serverDownloadUrl.startsWith("http")) {
            return serverDownloadUrl;
        }
        String base = ApiClient.getBaseUrl();
        if (!base.endsWith("/")) base += "/";
        return base + "app/download";
    }

    private void showFallbackUpdate(Activity activity, int currentVersionCode) {
        if (activity == null || activity.isFinishing() || activity.isDestroyed() || isDialogShowing) return;
        int latestVersionCode = 2; // v1.0.1
        if (currentVersionCode >= latestVersionCode) return;

        SharedPreferences prefs = activity.getSharedPreferences("SKPSBI_Update_Prefs", Context.MODE_PRIVATE);
        int lastDismissedCode = prefs.getInt("last_dismissed_version_code", -1);
        if (lastDismissedCode >= latestVersionCode) return;

        String latestVersionName = "1.0.1";
        String notesStr = "Instant Direct Physical Phone Login Fix, 3-Second Ultra Fast Connection, and Auto Wi-Fi IP Detection.";
        String downloadUrl = resolveDownloadUrl(null);

        showUpdateDialog(activity, latestVersionName, latestVersionCode, notesStr, false, downloadUrl);
    }

    private void showUpdateDialog(Activity activity, String versionName, int versionCode, String notes, boolean forceUpdate, String downloadUrl) {
        isDialogShowing = true;
        lastPopupTime = System.currentTimeMillis();

        AlertDialog.Builder builder = new AlertDialog.Builder(activity);
        builder.setTitle("🚀 NEW BANKING UPDATE AVAILABLE (v" + versionName + ")");
        builder.setMessage("SK Public Service Bank of India\n\nA new official update (v" + versionName + ") is ready to install!\n\nWhat's New:\n• " + notes);
        builder.setIcon(android.R.drawable.ic_dialog_info);

        builder.setPositiveButton("⚡ Update Now", (dialog, which) -> {
            isDialogShowing = false;
            String targetUrl = resolveDownloadUrl(downloadUrl);
            try {
                Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(targetUrl));
                activity.startActivity(intent);
            } catch (Exception e) {
                e.printStackTrace();
            }
            if (forceUpdate) {
                activity.finish();
            }
        });

        if (!forceUpdate) {
            builder.setNegativeButton("Remind Me Later", (dialog, which) -> {
                isDialogShowing = false;
                SharedPreferences prefs = activity.getSharedPreferences("SKPSBI_Update_Prefs", Context.MODE_PRIVATE);
                prefs.edit().putInt("last_dismissed_version_code", versionCode).apply();
                dialog.dismiss();
            });
            builder.setCancelable(true);
        } else {
            builder.setCancelable(false);
        }

        builder.setOnDismissListener(dialog -> isDialogShowing = false);
        try {
            builder.show();
        } catch (Exception e) {
            isDialogShowing = false;
        }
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
