package com.skpublicservicebankofindia.dto;

import com.skpublicservicebankofindia.model.Customer;

public class LoginData {
    private String token;
    private long userId;
    private String username;
    private String userType;
    private Customer customer;

    public String getToken() { return token; }
    public void setToken(String token) { this.token = token; }

    public long getUserId() { return userId; }
    public void setUserId(long userId) { this.userId = userId; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getUserType() { return userType; }
    public void setUserType(String userType) { this.userType = userType; }

    public Customer getCustomer() { return customer; }
    public void setCustomer(Customer customer) { this.customer = customer; }
}
