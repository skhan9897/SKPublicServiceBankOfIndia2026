package com.skpublicservicebankofindia.api;

import com.skpublicservicebankofindia.dto.ApiResponse;
import com.skpublicservicebankofindia.dto.LoginData;
import com.skpublicservicebankofindia.dto.LoginRequest;
import com.skpublicservicebankofindia.dto.RegisterRequest;
import com.skpublicservicebankofindia.dto.TransferRequest;
import com.skpublicservicebankofindia.model.Account;
import com.skpublicservicebankofindia.model.Transaction;

import java.util.List;
import java.util.Map;

import retrofit2.Call;
import retrofit2.http.Body;
import retrofit2.http.GET;
import retrofit2.http.Header;
import retrofit2.http.POST;

public interface ApiService {

    @POST("auth/login")
    Call<ApiResponse<LoginData>> login(@Body LoginRequest request);

    @POST("auth/register")
    Call<ApiResponse<Map<String, Object>>> register(@Body RegisterRequest request);

    @GET("accounts/list")
    Call<ApiResponse<List<Account>>> getAccounts(@Header("Authorization") String token);

    @POST("transactions/transfer")
    Call<ApiResponse<Transaction>> executeTransfer(@Header("Authorization") String token, @Body TransferRequest request);

    @POST("payments/verify/mobile")
    Call<ApiResponse<Map<String, Object>>> verifyMobileNumber(@Header("Authorization") String token, @Body Map<String, String> body);

    @POST("payments/verify/upi")
    Call<ApiResponse<Map<String, Object>>> verifyUpiId(@Header("Authorization") String token, @Body Map<String, String> body);

    @POST("payments/verify/account")
    Call<ApiResponse<Map<String, Object>>> verifyBankAccount(@Header("Authorization") String token, @Body Map<String, String> body);

    @POST("customer/withdrawals/request")
    Call<ApiResponse<Map<String, Object>>> requestWithdrawal(@Header("Authorization") String token, @Body Map<String, Object> body);

    @POST("customer/deposits/request")
    Call<ApiResponse<Map<String, Object>>> requestDeposit(@Header("Authorization") String token, @Body Map<String, Object> body);

    @POST("customer/loans/calculate-emi")
    Call<ApiResponse<Map<String, Object>>> calculateEmi(@Header("Authorization") String token, @Body Map<String, Object> body);

    @POST("customer/loans/apply")
    Call<ApiResponse<Map<String, Object>>> applyLoan(@Header("Authorization") String token, @Body Map<String, Object> body);

    @POST("customer/bills/pay")
    Call<ApiResponse<Map<String, Object>>> payBill(@Header("Authorization") String token, @Body Map<String, Object> body);

    @GET("app/version-check")
    Call<ApiResponse<Map<String, Object>>> checkAppVersion(@retrofit2.http.Query("versionCode") int versionCode);
}
