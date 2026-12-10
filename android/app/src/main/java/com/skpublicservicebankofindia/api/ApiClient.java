package com.skpublicservicebankofindia.api;

import android.content.Context;
import android.content.SharedPreferences;

import okhttp3.Cache;
import okhttp3.ConnectionPool;
import okhttp3.OkHttpClient;
import okhttp3.logging.HttpLoggingInterceptor;
import retrofit2.Retrofit;
import retrofit2.converter.gson.GsonConverterFactory;

import java.io.File;
import java.util.concurrent.TimeUnit;

public class ApiClient {
    public static final String DEFAULT_SERVER_URL = "http://192.168.0.111:8081/SKPublicServiceBankOfIndia/api/";
    private static String baseUrl = DEFAULT_SERVER_URL;
    private static Retrofit retrofit = null;
    private static ApiService apiServiceInstance = null;
    private static File cacheDir = null;

    public static void init(Context context) {
        if (context != null) {
            cacheDir = new File(context.getCacheDir(), "http_cache");
            SharedPreferences prefs = context.getSharedPreferences("SKPSBI_Server_Prefs", Context.MODE_PRIVATE);
            String savedUrl = prefs.getString("custom_server_url", DEFAULT_SERVER_URL);
            if (savedUrl.contains("10.0.2.2")) {
                savedUrl = DEFAULT_SERVER_URL;
                prefs.edit().putString("custom_server_url", DEFAULT_SERVER_URL).apply();
            }
            setBaseUrl(savedUrl);
        }
    }

    public static synchronized void setBaseUrl(String customUrl) {
        if (customUrl != null && !customUrl.trim().isEmpty()) {
            customUrl = customUrl.trim();
            if (!customUrl.startsWith("http://") && !customUrl.startsWith("https://")) {
                customUrl = "http://" + customUrl;
            }
            while (customUrl.endsWith("/")) {
                customUrl = customUrl.substring(0, customUrl.length() - 1);
            }
            if (!customUrl.contains("SKPublicServiceBankOfIndia")) {
                customUrl = customUrl + "/SKPublicServiceBankOfIndia";
            }
            if (!customUrl.endsWith("/api")) {
                customUrl = customUrl + "/api";
            }
            customUrl += "/";

            baseUrl = customUrl;
            retrofit = null;
            apiServiceInstance = null;
        }
    }

    public static String getBaseUrl() {
        return baseUrl;
    }

    public static synchronized ApiService getApiService() {
        if (retrofit == null || apiServiceInstance == null) {
            HttpLoggingInterceptor logging = new HttpLoggingInterceptor();
            logging.setLevel(HttpLoggingInterceptor.Level.NONE); // High performance minimal logging

            OkHttpClient.Builder clientBuilder = new OkHttpClient.Builder()
                    .connectTimeout(2, TimeUnit.SECONDS)   // Fast 2s connection timeout
                    .readTimeout(5, TimeUnit.SECONDS)      // Fast 5s read timeout
                    .writeTimeout(5, TimeUnit.SECONDS)     // Fast 5s write timeout
                    .connectionPool(new ConnectionPool(10, 5, TimeUnit.MINUTES)) // Reuses connections for 0ms latency
                    .addInterceptor(logging);

            if (cacheDir != null) {
                clientBuilder.cache(new Cache(cacheDir, 10 * 1024 * 1024)); // 10MB HTTP Cache
            }

            retrofit = new Retrofit.Builder()
                    .baseUrl(baseUrl)
                    .client(clientBuilder.build())
                    .addConverterFactory(GsonConverterFactory.create())
                    .build();

            apiServiceInstance = retrofit.create(ApiService.class);
        }
        return apiServiceInstance;
    }
}
