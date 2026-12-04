package com.skpublicservicebankofindia.servlet;

import com.skpublicservicebankofindia.config.DBConfig;
import com.skpublicservicebankofindia.util.ResponseUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/api/system/status")
public class SystemStatusServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Map<String, Object> statusMap = new HashMap<>();

        String sql = "SELECT * FROM system_service_status WHERE service_name = 'SYSTEM_CORE' LIMIT 1";
        try (Connection conn = DBConfig.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            if (rs.next()) {
                statusMap.put("serviceName", rs.getString("service_name"));
                statusMap.put("serviceStatus", rs.getString("service_status"));
                statusMap.put("maintenanceMode", rs.getBoolean("maintenance_mode"));
                statusMap.put("maintenanceTitle", rs.getString("maintenance_title"));
                statusMap.put("maintenanceMessage", rs.getString("maintenance_message"));
                statusMap.put("allowLogin", rs.getBoolean("allow_login"));
            } else {
                statusMap.put("serviceName", "SYSTEM_CORE");
                statusMap.put("serviceStatus", "OPERATIONAL");
                statusMap.put("maintenanceMode", false);
            }
            ResponseUtil.sendSuccess(response, "System status retrieved.", statusMap);

        } catch (Exception e) {
            statusMap.put("serviceName", "SYSTEM_CORE");
            statusMap.put("serviceStatus", "OPERATIONAL");
            statusMap.put("maintenanceMode", false);
            ResponseUtil.sendSuccess(response, "System status retrieved (default).", statusMap);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String modeParam = request.getParameter("mode");
        boolean enable = Boolean.parseBoolean(modeParam);

        String title = request.getParameter("title");
        if (title == null || title.trim().isEmpty()) {
            title = "We Are Performing System Maintenance";
        }

        String message = request.getParameter("message");
        if (message == null || message.trim().isEmpty()) {
            message = "Our banking system is currently undergoing scheduled maintenance or technical updates. Some services may be temporarily unavailable. Please try again shortly.";
        }

        String sql = "UPDATE system_service_status SET maintenance_mode = ?, service_status = ?, maintenance_title = ?, maintenance_message = ? WHERE service_name = 'SYSTEM_CORE'";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setBoolean(1, enable);
            stmt.setString(2, enable ? "MAINTENANCE" : "OPERATIONAL");
            stmt.setString(3, title);
            stmt.setString(4, message);
            stmt.executeUpdate();

            Map<String, Object> data = new HashMap<>();
            data.put("maintenanceMode", enable);
            data.put("status", enable ? "MAINTENANCE" : "OPERATIONAL");

            ResponseUtil.sendSuccess(response, "System maintenance status updated.", data);
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error updating system status: " + e.getMessage());
        }
    }
}
