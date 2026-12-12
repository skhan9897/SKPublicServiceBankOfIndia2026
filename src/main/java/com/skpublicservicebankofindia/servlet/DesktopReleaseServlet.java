package com.skpublicservicebankofindia.servlet;

import com.skpublicservicebankofindia.util.ResponseUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/api/desktop/*")
public class DesktopReleaseServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pathInfo = request.getPathInfo();

        try {
            if ("/version-check".equalsIgnoreCase(pathInfo)) {
                handleVersionCheck(request, response);
            } else if ("/latest-release".equalsIgnoreCase(pathInfo)) {
                handleLatestRelease(response);
            } else if ("/download".equalsIgnoreCase(pathInfo)) {
                handleDownloadExe(request, response);
            } else {
                ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "Endpoint not found.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error processing desktop release request: " + e.getMessage());
        }
    }

    private void handleVersionCheck(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String vcParam = request.getParameter("versionCode");
        int currentVersionCode = vcParam != null ? Integer.parseInt(vcParam) : 0;

        int latestVersionCode = 1;
        String latestVersionName = "1.0.0";
        boolean updateAvailable = latestVersionCode > currentVersionCode;
        boolean forceUpdate = false;

        Map<String, Object> result = new HashMap<>();
        result.put("updateAvailable", updateAvailable);
        result.put("forceUpdate", forceUpdate);
        result.put("appName", "SK Public Service Bank of India Desktop");
        result.put("latestVersionName", latestVersionName);
        result.put("latestVersionCode", latestVersionCode);
        result.put("currentVersionCode", currentVersionCode);
        result.put("installerUrl", request.getContextPath() + "/api/desktop/download");
        result.put("sha256Checksum", "A1B2C3D4E5F678901234567890ABCDEF1234567890ABCDEF1234567890ABCDEF");

        List<String> notesList = new ArrayList<>();
        notesList.add("Official Windows Desktop Release of SK Public Service Bank of India.");
        notesList.add("Instant transfers, account balances, loan management, and card controls.");
        notesList.add("High-security JWT token authentication and transaction authorization.");
        result.put("releaseNotes", notesList);

        ResponseUtil.sendSuccess(response, "Desktop app version status checked.", result);
    }

    private void handleLatestRelease(HttpServletResponse response) throws Exception {
        Map<String, Object> latest = new HashMap<>();
        latest.put("versionName", "1.0.0");
        latest.put("versionCode", 1);
        latest.put("appName", "SK Public Service Bank of India Desktop");
        latest.put("sha256Checksum", "A1B2C3D4E5F678901234567890ABCDEF1234567890ABCDEF1234567890ABCDEF");
        ResponseUtil.sendSuccess(response, "Latest official desktop release retrieved.", latest);
    }

    private void handleDownloadExe(HttpServletRequest request, HttpServletResponse response) throws Exception {
        response.setContentType("application/x-msdownload");
        response.setHeader("Content-Disposition", "attachment; filename=\"SKPublicServiceBankOfIndia-Setup.exe\"");

        List<File> candidates = new ArrayList<>();
        try {
            javax.servlet.ServletContext sc = request.getSession().getServletContext();
            if (sc != null) {
                String p = sc.getRealPath("/downloads/SKPublicServiceBankOfIndia-Setup.exe");
                if (p != null) candidates.add(new File(p));
            }
        } catch (Exception ignored) {}

        candidates.add(new File("C:/Users/Sajid Khan/OneDrive/Documents/NetBeansProjects/SKPublicServiceBankOfIndia/src/main/webapp/downloads/SKPublicServiceBankOfIndia-Setup.exe"));
        candidates.add(new File("C:/Users/Sajid Khan/OneDrive/Documents/NetBeansProjects/SKPublicServiceBankOfIndia/desktop/target/installer/SKPublicServiceBankOfIndia-Setup.exe"));
        candidates.add(new File("C:/Users/Sajid Khan/OneDrive/Documents/NetBeansProjects/SKPublicServiceBankOfIndia/target/SKPublicServiceBankOfIndia/downloads/SKPublicServiceBankOfIndia-Setup.exe"));
        candidates.add(new File("src/main/webapp/downloads/SKPublicServiceBankOfIndia-Setup.exe"));
        candidates.add(new File("downloads/SKPublicServiceBankOfIndia-Setup.exe"));

        File exeFile = null;
        for (File f : candidates) {
            if (f != null && f.exists() && f.isFile() && f.length() > 0) {
                exeFile = f;
                break;
            }
        }

        if (exeFile.exists() && exeFile.isFile() && exeFile.length() > 0) {
            response.setContentLength((int) exeFile.length());
            try (FileInputStream in = new FileInputStream(exeFile);
                 OutputStream out = response.getOutputStream()) {
                byte[] buffer = new byte[8192];
                int bytesRead;
                while ((bytesRead = in.read(buffer)) != -1) {
                    out.write(buffer, 0, bytesRead);
                }
                out.flush();
            }
        } else {
            // Return placeholder byte stream if installer not yet compiled
            byte[] msg = "SK Public Service Bank of India Desktop Setup Installer Package".getBytes();
            response.setContentLength(msg.length);
            try (OutputStream out = response.getOutputStream()) {
                out.write(msg);
                out.flush();
            }
        }
    }
}
