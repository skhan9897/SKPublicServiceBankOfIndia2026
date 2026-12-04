package com.skpublicservicebankofindia.servlet;

import com.skpublicservicebankofindia.util.ResponseUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/api/system/health")
public class SystemHealthServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Map<String, Object> health = new HashMap<>();
        health.put("status", "UP");
        health.put("active", true);
        health.put("systemName", "SK Public Service Bank of India");
        health.put("timestamp", System.currentTimeMillis());

        ResponseUtil.sendSuccess(response, "System is healthy and active 24/7.", health);
    }
}
