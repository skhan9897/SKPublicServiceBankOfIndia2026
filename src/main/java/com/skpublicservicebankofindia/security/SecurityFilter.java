package com.skpublicservicebankofindia.security;

import com.skpublicservicebankofindia.util.JwtUtil;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebFilter("/api/*")
public class SecurityFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        httpResponse.setHeader("Access-Control-Allow-Origin", "*");
        httpResponse.setHeader("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS");
        httpResponse.setHeader("Access-Control-Allow-Headers", "Content-Type, Authorization, X-Requested-With, X-Idempotency-Key");
        httpResponse.setHeader("X-Content-Type-Options", "nosniff");
        httpResponse.setHeader("X-Frame-Options", "DENY");
        httpResponse.setHeader("X-XSS-Protection", "1; mode=block");

        if ("OPTIONS".equalsIgnoreCase(httpRequest.getMethod())) {
            httpResponse.setStatus(HttpServletResponse.SC_OK);
            return;
        }

        String path = httpRequest.getRequestURI();
        
        // Unprotected Public / Auth / App Release / Desktop Release / System Status routes
        if (path.contains("/api/auth/login") || path.contains("/api/auth/register") || path.contains("/api/auth/verify-otp") || path.contains("/api/system/") || path.contains("/api/app/") || path.contains("/api/desktop/")) {
            chain.doFilter(request, response);
            return;
        }

        // Validate Bearer Token / Session
        String authHeader = httpRequest.getHeader("Authorization");
        if (authHeader != null && authHeader.startsWith("Bearer ")) {
            String token = authHeader.substring(7);
            if (JwtUtil.validateToken(token)) {
                httpRequest.setAttribute("userId", JwtUtil.getUserIdFromToken(token));
                httpRequest.setAttribute("username", JwtUtil.getUsernameFromToken(token));
                httpRequest.setAttribute("role", JwtUtil.getRoleFromToken(token));
                chain.doFilter(request, response);
                return;
            }
        }

        // Also support HTTP Session for JSP Web Users
        if (httpRequest.getSession(false) != null && httpRequest.getSession().getAttribute("user") != null) {
            chain.doFilter(request, response);
            return;
        }

        httpResponse.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        httpResponse.setContentType("application/json");
        httpResponse.getWriter().write("{\"success\":false,\"message\":\"Unauthorized access. Valid authentication token or session required.\"}");
    }

    @Override
    public void destroy() {}
}
