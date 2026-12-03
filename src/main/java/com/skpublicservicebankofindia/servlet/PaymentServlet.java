package com.skpublicservicebankofindia.servlet;

import com.google.gson.Gson;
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
import java.util.HashMap;
import java.util.Map;

@WebServlet("/api/payments/*")
public class PaymentServlet extends HttpServlet {

    private final ReceiverVerificationService verificationService = new ReceiverVerificationService();
    private final UserDAO userDAO = new UserDAO();
    private final Gson gson = new Gson();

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
}
