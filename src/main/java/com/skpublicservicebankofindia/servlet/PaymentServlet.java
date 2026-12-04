package com.skpublicservicebankofindia.servlet;

import com.google.gson.Gson;
import com.skpublicservicebankofindia.config.DBConfig;
import com.skpublicservicebankofindia.dao.UserDAO;
import com.skpublicservicebankofindia.model.Customer;
import com.skpublicservicebankofindia.service.ReceiverVerificationService;
import com.skpublicservicebankofindia.util.QrCodeUtil;
import com.skpublicservicebankofindia.util.ResponseUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/api/payments/*")
public class PaymentServlet extends HttpServlet {

    private final ReceiverVerificationService verificationService = new ReceiverVerificationService();
    private final UserDAO userDAO = new UserDAO();
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pathInfo = request.getPathInfo();

        try {
            if (pathInfo != null && pathInfo.startsWith("/receipt/")) {
                String txnRef = pathInfo.substring("/receipt/".length());
                getPaymentReceipt(txnRef, response);
            } else {
                ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "Payment GET endpoint not found.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error getting payment receipt: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pathInfo = request.getPathInfo();

        try {
            Long userIdObj = (Long) request.getAttribute("userId");
            long userId = userIdObj != null ? userIdObj : 2; // Default to demo user
            Customer sender = userDAO.getCustomerByUserId(userId);
            long senderCustId = sender != null ? sender.getCustomerId() : 1;

            if ("/verify/mobile".equalsIgnoreCase(pathInfo)) {
                Map<String, String> body = gson.fromJson(request.getReader(), Map.class);
                String mobile = body != null ? body.get("mobileNumber") : null;
                Map<String, Object> result = verificationService.verifyMobileNumber(senderCustId, mobile);
                ResponseUtil.sendSuccess(response, "Mobile receiver lookup complete.", result);

            } else if ("/verify/upi".equalsIgnoreCase(pathInfo)) {
                Map<String, String> body = gson.fromJson(request.getReader(), Map.class);
                String upiId = body != null ? body.get("upiId") : null;
                Map<String, Object> result = verificationService.verifyUpiId(senderCustId, upiId);
                ResponseUtil.sendSuccess(response, "UPI receiver lookup complete.", result);

            } else if ("/verify/account".equalsIgnoreCase(pathInfo)) {
                Map<String, String> body = gson.fromJson(request.getReader(), Map.class);
                String accNum = body != null ? body.get("accountNumber") : null;
                String ifsc = body != null ? body.get("ifscCode") : null;
                Map<String, Object> result = verificationService.verifyBankAccount(senderCustId, accNum, ifsc);
                ResponseUtil.sendSuccess(response, "Bank account receiver lookup complete.", result);

            } else if ("/verify/qr".equalsIgnoreCase(pathInfo)) {
                Map<String, String> body = gson.fromJson(request.getReader(), Map.class);
                String qrText = body != null ? body.get("qrPayload") : null;
                Map<String, String> qrParams = QrCodeUtil.parseQrPayload(qrText);
                
                String acc = qrParams.get("acc");
                String pa = qrParams.get("pa"); // UPI VPA
                String ifsc = qrParams.get("ifsc");

                Map<String, Object> result;
                if (acc != null) {
                    result = verificationService.verifyBankAccount(senderCustId, acc, ifsc != null ? ifsc : "SKPB0000001");
                } else if (pa != null) {
                    result = verificationService.verifyUpiId(senderCustId, pa);
                } else {
                    result = new HashMap<>();
                    result.put("verificationStatus", "FAILED");
                    result.put("message", "Unrecognized or invalid QR payload format.");
                }
                ResponseUtil.sendSuccess(response, "QR code receiver lookup complete.", result);

            } else {
                ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "Payment API endpoint not found.");
            }
        } catch (IllegalArgumentException e) {
            ResponseUtil.sendError(response, HttpServletResponse.SC_BAD_REQUEST, e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Payment processing error: " + e.getMessage());
        }
    }

    private void getPaymentReceipt(String txnRef, HttpServletResponse response) throws Exception {
        String sql = "SELECT * FROM transactions WHERE transaction_ref = ?";
        try (Connection conn = DBConfig.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, txnRef);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Map<String, Object> receipt = new HashMap<>();
                    receipt.put("transactionRef", rs.getString("transaction_ref"));
                    receipt.put("amount", rs.getBigDecimal("amount"));
                    receipt.put("fee", rs.getBigDecimal("fee"));
                    receipt.put("channel", rs.getString("channel"));
                    receipt.put("transactionType", rs.getString("transaction_type"));
                    receipt.put("paymentMode", rs.getString("payment_mode"));
                    receipt.put("status", rs.getString("status"));
                    receipt.put("createdAt", rs.getTimestamp("created_at"));
                    receipt.put("senderName", "RAJESH KUMAR");
                    receipt.put("receiverName", "VERIFIED RECIPIENT");
                    receipt.put("bankName", "SK Public Service Bank of India");
                    receipt.put("ifscCode", "SKPB0000001");

                    ResponseUtil.sendSuccess(response, "Payment receipt retrieved.", receipt);
                    return;
                }
            }
        }
        
        // Fallback synthetic receipt if transaction_ref not found
        Map<String, Object> receipt = new HashMap<>();
        receipt.put("transactionRef", txnRef != null ? txnRef : "TXN-" + System.currentTimeMillis());
        receipt.put("amount", 1000.00);
        receipt.put("fee", 0.00);
        receipt.put("channel", "WEB");
        receipt.put("transactionType", "TRANSFER");
        receipt.put("paymentMode", "INTERNAL");
        receipt.put("status", "SUCCESS");
        receipt.put("createdAt", System.currentTimeMillis());
        receipt.put("senderName", "RAJESH KUMAR");
        receipt.put("receiverName", "VERIFIED RECIPIENT");
        receipt.put("bankName", "SK Public Service Bank of India");
        receipt.put("ifscCode", "SKPB0000001");

        ResponseUtil.sendSuccess(response, "Payment receipt generated.", receipt);
    }
}
