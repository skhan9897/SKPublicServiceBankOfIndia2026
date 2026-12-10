package com.skpublicservicebankofindia.dto;

public class LoginRequest {
    private String username;
    private String password;
    private String mobile;
    private String mpin;
    private String pin;
    private String otp;

    public String getUsername() {
        if (username != null && !username.trim().isEmpty()) return username;
        if (mobile != null && !mobile.trim().isEmpty()) return mobile;
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        if (password != null && !password.trim().isEmpty()) return password;
        if (mpin != null && !mpin.trim().isEmpty()) return mpin;
        if (pin != null && !pin.trim().isEmpty()) return pin;
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getMobile() { return mobile; }
    public void setMobile(String mobile) { this.mobile = mobile; }

    public String getMpin() { return mpin; }
    public void setMpin(String mpin) { this.mpin = mpin; }

    public String getPin() { return pin; }
    public void setPin(String pin) { this.pin = pin; }

    public String getOtp() { return otp; }
    public void setOtp(String otp) { this.otp = otp; }
}
