package com.skpublicservicebankofindia.util;

import java.math.BigDecimal;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

public class QrCodeUtil {

    public static String generateSkPaymentQr(String accountNumber, String customerName, BigDecimal amount) {
        try {
            String encodedName = URLEncoder.encode(customerName, StandardCharsets.UTF_8);
            String token = UUID.randomUUID().toString();
            String amtStr = amount != null ? amount.toString() : "";
            return "skpsbi://pay?acc=" + accountNumber + "&name=" + encodedName + "&amt=" + amtStr + "&token=" + token + "&ifsc=SKPB0000001";
        } catch (Exception e) {
            return "skpsbi://pay?acc=" + accountNumber + "&ifsc=SKPB0000001";
        }
    }

    public static Map<String, String> parseQrPayload(String qrText) {
        Map<String, String> params = new HashMap<>();
        if (qrText == null || qrText.trim().isEmpty()) return params;

        String raw = qrText.trim();
        params.put("rawPayload", raw);

        if (raw.startsWith("skpsbi://pay?") || raw.startsWith("upi://pay?")) {
            String query = raw.contains("?") ? raw.substring(raw.indexOf("?") + 1) : "";
            String[] pairs = query.split("&");
            for (String pair : pairs) {
                int idx = pair.indexOf("=");
                if (idx > 0) {
                    try {
                        String key = URLDecoder.decode(pair.substring(0, idx), StandardCharsets.UTF_8);
                        String val = URLDecoder.decode(pair.substring(idx + 1), StandardCharsets.UTF_8);
                        params.put(key, val);
                    } catch (Exception ignored) {}
                }
            }
        } else {
            // Raw Account or Mobile Number entered in QR reader
            params.put("acc", raw);
        }
        return params;
    }
}
