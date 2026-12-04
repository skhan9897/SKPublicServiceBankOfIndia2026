package com.skpublicservicebankofindia.api;

import android.content.Context;
import android.content.SharedPreferences;

import okhttp3.OkHttpClient;
import okhttp3.logging.HttpLoggingInterceptor;
import retrofit2.Retrofit;
import retrofit2.converter.gson.GsonConverterFactory;

import java.util.concurrent.TimeUnit;

public class ApiClient {
    public static final String DEFAULT_SERVER_URL = "http://192.168.0.111:8081/SKPublicServiceBankOfIndia/api/";
    private static String baseUrl = DEFAULT_SERVER_URL;
    private static Retrofit retrofit = null;

    public static void init(Context context) {
        if (context != null) {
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
        if (customUrl != null && !customUrl.isEmpty()) {
            if (!customUrl.startsWith("http://") && !customUrl.startsWith("https://")) {
                customUrl = "http://" + customUrl;
            }
            if (!customUrl.endsWith("/")) customUrl += "/";
            if (!customUrl.endsWith("api/")) customUrl += "api/";
            baseUrl = customUrl;
            retrofit = null; // Reset retrofit instance to rebind new URL
        }
    }

    public static String getBaseUrl() {
        return baseUrl;
    }

    public static synchronized ApiService getApiService() {
        if (retrofit == null) {
            HttpLoggingInterceptor logging = new HttpLoggingInterceptor();
            logging.setLevel(HttpLoggingInterceptor.Level.BODY);

            OkHttpClient client = new OkHttpClient.Builder()
                    .connectTimeout(3, TimeUnit.SECONDS)
                    .readTimeout(10, TimeUnit.SECONDS)
                    .writeTimeout(10, TimeUnit.SECONDS)
                    .addInterceptor(logging)
                    .build();

            retrofit = new Retrofit.Builder()
                    .baseUrl(baseUrl)
                    .client(client)
                    .addConverterFactory(GsonConverterFactory.create())
                    .build();
        }
        return retrofit.create(ApiService.class);
    }
}
