package com.skpublicservicebankofindia.desktop.util;

import com.skpublicservicebankofindia.desktop.api.ApiClient;
import com.skpublicservicebankofindia.desktop.model.ApiResponse;

import java.util.Map;
import retrofit2.Call;
import retrofit2.Callback;
import retrofit2.Response;

public class SystemHealthChecker {

    public interface SystemHealthCallback {
        void onStatusResult(String status, String message);
    }

    public static void checkHealth(SystemHealthCallback callback) {
        ApiClient.getApiService().getSystemHealth().enqueue(new Callback<ApiResponse<Map<String, Object>>>() {
            @Override
            public void onResponse(Call<ApiResponse<Map<String, Object>>> call, Response<ApiResponse<Map<String, Object>>> response) {
                if (response.isSuccessful() && response.body() != null && response.body().getData() != null) {
                    Map<String, Object> data = response.body().getData();
                    String status = (String) data.getOrDefault("status", "OPERATIONAL");
                    String msg = (String) data.getOrDefault("message", "System operating normally.");
                    callback.onStatusResult(status, msg);
                } else {
                    callback.onStatusResult("DEGRADED", "System responding with non-200 status.");
                }
            }

            @Override
            public void onFailure(Call<ApiResponse<Map<String, Object>>> call, Throwable t) {
                callback.onStatusResult("UNAVAILABLE", "Cannot connect to server: " + t.getMessage());
            }
        });
    }
}
