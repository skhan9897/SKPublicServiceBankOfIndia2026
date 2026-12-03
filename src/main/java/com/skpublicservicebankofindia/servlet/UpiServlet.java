package com.skpublicservicebankofindia.servlet;

import com.skpublicservicebankofindia.dao.UserDAO;
import com.skpublicservicebankofindia.model.Customer;
import com.skpublicservicebankofindia.util.QrCodeUtil;
import com.skpublicservicebankofindia.util.ResponseUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/api/upi/*")
public class UpiServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pathInfo = request.getPathInfo();

        try {
            Long userIdObj = (Long) request.getAttribute("userId");
            long userId = userIdObj != null ? userIdObj : 2;
            Customer customer = userDAO.getCustomerByUserId(userId);
            String username = customer != null ? customer.getFirstName().toLowerCase() : "demo_customer";

            if ("/profile".equalsIgnoreCase(pathInfo) || pathInfo == null || "/".equals(pathInfo)) {
                Map<String, Object> profile = new HashMap<>();
                profile.put("primaryVpa", username + "@skpsbi");
                profile.put("secondaryVpa", customer != null ? customer.getCustomerNumber().toLowerCase() + "@skpsbi" : "cust@skpsbi");
                profile.put("customerName", customer != null ? (customer.getFirstName() + " " + customer.getLastName()).toUpperCase() : "RAJESH KUMAR");
                profile.put("qrCodePayload", QrCodeUtil.generateSkPaymentQr("1000000001", (String) profile.get("customerName"), null));

                ResponseUtil.sendSuccess(response, "UPI Profile retrieved.", profile);
            } else {
                ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "UPI Endpoint not found.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error retrieving UPI profile: " + e.getMessage());
        }
    }
}
