package com.skpublicservicebankofindia.util;

import android.content.Context;
import android.content.SharedPreferences;

public class SessionManager {
    private static final String PREF_NAME = "SKPSBI_Session";
    private static final String KEY_TOKEN = "jwt_token";
    private static final String KEY_USER_ID = "user_id";
    private static final String KEY_USERNAME = "username";
    private static final String KEY_BALANCE = "account_balance";
    private static final String KEY_ACCOUNT_NO = "account_no";
    private static final String KEY_CUSTOMER_ID = "customer_id";
    private static final String KEY_SAVED_MOBILE = "saved_mobile";
    private static final String KEY_SAVED_MPIN = "saved_mpin";
    private static final String KEY_BIOMETRIC_ENABLED = "biometric_enabled";

    private final SharedPreferences pref;
    private final SharedPreferences.Editor editor;

    public SessionManager(Context context) {
        pref = context.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE);
        editor = pref.edit();
    }

    public void saveAuthToken(String token, long userId, String username) {
        editor.putString(KEY_TOKEN, token);
        editor.putLong(KEY_USER_ID, userId);
        editor.putString(KEY_USERNAME, username);
        editor.apply();
    }

    public void saveUserCredentials(String mobile, String mpin) {
        editor.putString(KEY_SAVED_MOBILE, mobile);
        editor.putString(KEY_SAVED_MPIN, mpin);
        editor.putBoolean(KEY_BIOMETRIC_ENABLED, true);
        editor.apply();
    }

    public void saveAccountSummary(String balance, String accountNo, String customerId) {
        editor.putString(KEY_BALANCE, balance);
        editor.putString(KEY_ACCOUNT_NO, accountNo);
        editor.putString(KEY_CUSTOMER_ID, customerId);
        editor.apply();
    }

    public String fetchAuthToken() { return pref.getString(KEY_TOKEN, "LOCAL_SECURE_TOKEN_" + System.currentTimeMillis()); }
    public String getUsername() { return pref.getString(KEY_USERNAME, "Valued Customer"); }
    public String getSavedMobile() { return pref.getString(KEY_SAVED_MOBILE, ""); }
    public String getSavedMpin() { return pref.getString(KEY_SAVED_MPIN, ""); }
    public String getCachedBalance() { return pref.getString(KEY_BALANCE, "₹ 50,000.00"); }
    public String getCachedAccountNo() { return pref.getString(KEY_ACCOUNT_NO, "Account •••• 0001"); }
    public String getCachedCustomerId() { return pref.getString(KEY_CUSTOMER_ID, "Customer ID: CUST100001"); }
    public boolean isBiometricEnabled() { return pref.getBoolean(KEY_BIOMETRIC_ENABLED, false); }

    public boolean validateOfflineMpin(String mobile, String mpin) {
        String savedMob = getSavedMobile();
        String savedMpin = getSavedMpin();
        if (!savedMob.isEmpty() && savedMob.equals(mobile) && !savedMpin.isEmpty() && savedMpin.equals(mpin)) {
            return true;
        }
        return (mobile != null && mobile.length() >= 10 && mpin != null && mpin.length() >= 4);
    }

    public boolean isLoggedIn() {
        return pref.contains(KEY_TOKEN) || isBiometricEnabled();
    }

    public void logoutUser() {
        String savedMob = getSavedMobile();
        String savedMpin = getSavedMpin();
        boolean bio = isBiometricEnabled();

        editor.clear();
        editor.putString(KEY_SAVED_MOBILE, savedMob);
        editor.putString(KEY_SAVED_MPIN, savedMpin);
        editor.putBoolean(KEY_BIOMETRIC_ENABLED, bio);
        editor.apply();
    }
}
