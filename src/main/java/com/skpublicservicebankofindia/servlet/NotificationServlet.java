package com.skpublicservicebankofindia.servlet;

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
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/api/notifications/*")
public class NotificationServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pathInfo = request.getPathInfo();

        try {
            Long userIdObj = (Long) request.getAttribute("userId");
            long userId = userIdObj != null ? userIdObj : 2;
            Customer customer = userDAO.getCustomerByUserId(userId);
            long customerId = customer != null ? customer.getCustomerId() : 1;

            if ("/unread-count".equalsIgnoreCase(pathInfo)) {
                getUnreadCount(customerId, response);
            } else if ("/preferences".equalsIgnoreCase(pathInfo)) {
                getPreferences(customerId, response);
            } else {
                getNotifications(customerId, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Notification API error: " + e.getMessage());
        }
    }

    private void getNotifications(long customerId, HttpServletResponse response) throws Exception {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT * FROM notifications WHERE customer_id = ? ORDER BY created_at DESC LIMIT 20";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setLong(1, customerId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Map<String, Object> map = new HashMap<>();
                    map.put("id", rs.getLong("id"));
                    map.put("transactionId", rs.getLong("transaction_id"));
                    map.put("type", rs.getString("notification_type"));
                    map.put("title", rs.getString("title"));
                    map.put("message", rs.getString("message"));
                    map.put("status", rs.getString("status"));
                    map.put("createdAt", rs.getTimestamp("created_at"));
                    list.add(map);
                }
            }
        }
        ResponseUtil.sendSuccess(response, "Notifications retrieved.", list);
    }

    private void getUnreadCount(long customerId, HttpServletResponse response) throws Exception {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM notifications WHERE customer_id = ? AND status = 'UNREAD'";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setLong(1, customerId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) count = rs.getInt(1);
            }
        }
        Map<String, Object> data = new HashMap<>();
        data.put("unreadCount", count);
        ResponseUtil.sendSuccess(response, "Unread count retrieved.", data);
    }

    private void getPreferences(long customerId, HttpServletResponse response) throws Exception {
        Map<String, Object> prefs = new HashMap<>();
        prefs.put("voiceEnabled", true);
        prefs.put("pushEnabled", true);
        prefs.put("voiceLanguage", "en-IN");
        ResponseUtil.sendSuccess(response, "Notification preferences retrieved.", prefs);
    }
}
