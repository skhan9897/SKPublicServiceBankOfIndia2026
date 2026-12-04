package com.skpublicservicebankofindia.desktop.api;

import com.skpublicservicebankofindia.desktop.model.Account;
import com.skpublicservicebankofindia.desktop.model.ApiResponse;
import com.skpublicservicebankofindia.desktop.model.LoginRequest;
import com.skpublicservicebankofindia.desktop.model.Transaction;
import com.skpublicservicebankofindia.desktop.model.TransferRequest;

import java.util.List;
import java.util.Map;

import retrofit2.Call;
import retrofit2.http.Body;
import retrofit2.http.GET;
import retrofit2.http.Header;
import retrofit2.http.POST;
import retrofit2.http.Query;

public interface ApiService {

    @POST("api/auth/login")
    Call<ApiResponse<Map<String, Object>>> login(@Body LoginRequest request);

    @GET("api/accounts/list")
    Call<ApiResponse<List<Account>>> getAccounts(@Header("Authorization") String token);

    @GET("api/customer/dashboard")
    Call<ApiResponse<Map<String, Object>>> getCustomerDashboard(@Header("Authorization") String token);

    @POST("api/transfer/execute")
    Call<ApiResponse<Transaction>> executeTransfer(@Header("Authorization") String token, @Body TransferRequest request);

    @POST("api/payment/bill")
    Call<ApiResponse<Map<String, Object>>> payBill(@Header("Authorization") String token, @Body Map<String, Object> body);

    @GET("api/system/status")
    Call<ApiResponse<Map<String, Object>>> getSystemStatus();

    @GET("api/system/health")
    Call<ApiResponse<Map<String, Object>>> getSystemHealth();

    @GET("api/desktop/version-check")
    Call<ApiResponse<Map<String, Object>>> checkDesktopVersion(@Query("versionCode") int versionCode);
}
