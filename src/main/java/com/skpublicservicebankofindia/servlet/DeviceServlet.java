package com.skpublicservicebankofindia.servlet;

import com.google.gson.Gson;
import com.skpublicservicebankofindia.config.DBConfig;
import com.skpublicservicebankofindia.dao.UserDAO;
import com.skpublicservicebankofindia.model.Customer;
import com.skpublicservicebankofindia.util.ResponseUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/api/devices/*")
public class DeviceServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final Gson gson = new Gson();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pathInfo = request.getPathInfo();

        try {
            Long userIdObj = (Long) request.getAttribute("userId");
            long userId = userIdObj != null ? userIdObj : 2;
            Customer customer = userDAO.getCustomerByUserId(userId);
            long customerId = customer != null ? customer.getCustomerId() : 1;

            if ("/register".equalsIgnoreCase(pathInfo)) {
                Map<String, String> body = gson.fromJson(request.getReader(), Map.class);
                String deviceId = body != null ? body.get("deviceId") : "DEV-" + System.currentTimeMillis();
                String token = body != null ? body.get("fcmToken") : null;

                registerDevice(customerId, deviceId, token);
                
                Map<String, Object> res = new HashMap<>();
                res.put("deviceId", deviceId);
                res.put("registered", true);
                ResponseUtil.sendSuccess(response, "Device FCM token registered.", res);
            } else {
                ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "Device endpoint not found.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Device error: " + e.getMessage());
        }
    }

    private void registerDevice(long customerId, String deviceId, String token) throws Exception {
        String sql = "INSERT INTO customer_devices (customer_id, device_id, fcm_token) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE fcm_token = VALUES(fcm_token)";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setLong(1, customerId);
            stmt.setString(2, deviceId);
            stmt.setString(3, token);
            stmt.executeUpdate();
        }
    }
}
