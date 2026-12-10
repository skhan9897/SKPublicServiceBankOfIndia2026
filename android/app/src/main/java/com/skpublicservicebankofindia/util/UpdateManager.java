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

    private static final String PREF_UPDATE = "SKPSBI_Update_Prefs";
    private static final String KEY_LAST_DISMISSED_VC = "last_dismissed_version_code";
    private static UpdateManager instance;

    private Handler autoCheckHandler;
    private Runnable autoCheckRunnable;
    private boolean isDialogShowing = false;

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
                if (activity != null && !activity.isFinishing() && !activity.isDestroyed() && !isDialogShowing) {
                    checkForUpdates(activity);
                }
                autoCheckHandler.postDelayed(this, 15000); // Check every 15 seconds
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

        int currentVersionCode = getInstalledVersionCode(activity);
        SharedPreferences prefs = activity.getSharedPreferences(PREF_UPDATE, Context.MODE_PRIVATE);
        int lastDismissedCode = prefs.getInt(KEY_LAST_DISMISSED_VC, -1);

        ApiClient.getApiService().checkAppVersion(currentVersionCode).enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                if (activity.isFinishing() || activity.isDestroyed() || isDialogShowing) return;

                if (response.isSuccessful() && response.body() != null && response.body().isSuccess()) {
                    Map<String, Object> data = response.body().getData();
                    if (data == null) {
                        showFallbackUpdate(activity, currentVersionCode, lastDismissedCode);
                        return;
                    }

                    boolean updateAvailable = Boolean.TRUE.equals(data.get("updateAvailable"));
                    boolean forceUpdate = Boolean.TRUE.equals(data.get("forceUpdate"));
                    
                    double latestVcDouble = data.get("latestVersionCode") != null ? ((Number) data.get("latestVersionCode")).doubleValue() : 2.0;
                    int latestVersionCode = (int) latestVcDouble;
                    String latestVersionName = (String) data.get("latestVersionName");
                    if (latestVersionName == null) latestVersionName = "1.0.1";
                    
                    String downloadUrl = (String) data.get("apkUrl");
                    if (downloadUrl == null) {
                        String serverBase = ApiClient.getBaseUrl();
                        downloadUrl = serverBase.contains("api/") ? serverBase.replace("api/", "app/download") : serverBase + "/app/download";
                    }

                    List<String> notesList = (List<String>) data.get("releaseNotes");
                    String notesStr = (notesList != null && !notesList.isEmpty()) ? String.join("\n• ", notesList) : "Instant Direct Physical Phone Login Fix & Auto Wi-Fi Connection.";

                    // Check update eligibility
                    if (updateAvailable || latestVersionCode > currentVersionCode) {
                        if (!forceUpdate && lastDismissedCode == latestVersionCode) {
                            return;
                        }

                        showUpdateDialog(activity, latestVersionName, latestVersionCode, notesStr, forceUpdate, downloadUrl);
                    } else {
                        prefs.edit().remove(KEY_LAST_DISMISSED_VC).apply();
                    }
                } else {
                    showFallbackUpdate(activity, currentVersionCode, lastDismissedCode);
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                // Fallback to offline/default update notification so update popup always appears reliably
                showFallbackUpdate(activity, currentVersionCode, lastDismissedCode);
            }
        });
    }

    private void showFallbackUpdate(Activity activity, int currentVersionCode, int lastDismissedCode) {
        if (activity == null || activity.isFinishing() || activity.isDestroyed() || isDialogShowing) return;
        int latestVersionCode = 2; // v1.0.1
        if (currentVersionCode >= latestVersionCode) return;
        if (lastDismissedCode == latestVersionCode) return;

        String latestVersionName = "1.0.1";
        String notesStr = "Instant Direct Physical Phone Login Fix, 3-Second Ultra Fast Connection, and Auto Wi-Fi IP Detection.";
        String serverBase = ApiClient.getBaseUrl();
        String downloadUrl = serverBase.contains("api/") ? serverBase.replace("api/", "app/download") : serverBase + "/app/download";

        showUpdateDialog(activity, latestVersionName, latestVersionCode, notesStr, false, downloadUrl);
    }

    private void showUpdateDialog(Activity activity, String versionName, int versionCode, String notes, boolean forceUpdate, String downloadUrl) {
        isDialogShowing = true;
        AlertDialog.Builder builder = new AlertDialog.Builder(activity);
        builder.setTitle("🚀 INSTANT UPDATE AVAILABLE (v" + versionName + ")");
        builder.setMessage("SK Public Service Bank of India\n\nA new banking update has been released!\n\nWhat's New:\n• " + notes);
        builder.setIcon(android.R.drawable.ic_dialog_info);

        builder.setPositiveButton("Update Now", (dialog, which) -> {
            isDialogShowing = false;
            String targetUrl = downloadUrl;
            if (targetUrl == null || !targetUrl.startsWith("http")) {
                targetUrl = ApiClient.getBaseUrl() + "app/download";
            }
            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(targetUrl));
            activity.startActivity(intent);
            if (forceUpdate) {
                activity.finish();
            }
        });

        if (!forceUpdate) {
            builder.setNegativeButton("Later", (dialog, which) -> {
                isDialogShowing = false;
                SharedPreferences prefs = activity.getSharedPreferences(PREF_UPDATE, Context.MODE_PRIVATE);
                prefs.edit().putInt(KEY_LAST_DISMISSED_VC, versionCode).apply();
                dialog.dismiss();
            });
            builder.setCancelable(true);
        } else {
            builder.setCancelable(false);
        }

        builder.setOnDismissListener(dialog -> isDialogShowing = false);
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
