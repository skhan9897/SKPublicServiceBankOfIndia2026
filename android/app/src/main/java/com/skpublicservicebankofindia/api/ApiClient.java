package com.skpublicservicebankofindia.api;

import okhttp3.OkHttpClient;
import okhttp3.logging.HttpLoggingInterceptor;
import retrofit2.Retrofit;
import retrofit2.converter.gson.GsonConverterFactory;

import java.util.concurrent.TimeUnit;

public class ApiClient {
    private static String baseUrl = "http://10.0.2.2:8081/SKPublicServiceBankOfIndia/api/";
    private static Retrofit retrofit = null;

    public static synchronized void setBaseUrl(String customUrl) {
        if (customUrl != null && !customUrl.isEmpty()) {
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
                    .connectTimeout(30, TimeUnit.SECONDS)
                    .readTimeout(30, TimeUnit.SECONDS)
                    .writeTimeout(30, TimeUnit.SECONDS)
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
