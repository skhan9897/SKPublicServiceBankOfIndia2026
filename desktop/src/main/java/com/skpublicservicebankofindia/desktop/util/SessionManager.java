package com.skpublicservicebankofindia.desktop.util;

import java.util.Map;

public class SessionManager {
    private static SessionManager instance;
    private String token;
    private String username;
    private String role;
    private String customerId;
    private String fullName;

    private SessionManager() {}

    public static synchronized SessionManager getInstance() {
        if (instance == null) {
            instance = new SessionManager();
        }
        return instance;
    }

    public void saveSession(String token, Map<String, Object> userData) {
        this.token = token;
        if (userData != null) {
            this.username = (String) userData.get("username");
            this.role = (String) userData.get("role");
            this.customerId = userData.get("customerId") != null ? String.valueOf(userData.get("customerId")) : null;
            this.fullName = (String) userData.get("fullName");
        }
    }

    public void clearSession() {
        this.token = null;
        this.username = null;
        this.role = null;
        this.customerId = null;
        this.fullName = null;
    }

    public String getToken() { return token != null ? "Bearer " + token : ""; }
    public String getRawToken() { return token; }
    public boolean isLoggedIn() { return token != null && !token.isEmpty(); }
    public String getUsername() { return username != null ? username : "User"; }
    public String getRole() { return role != null ? role : "CUSTOMER"; }
    public boolean isAdmin() { return "ADMIN".equalsIgnoreCase(role); }
    public String getCustomerId() { return customerId; }
    public String getFullName() { return fullName != null ? fullName : getUsername(); }
}
