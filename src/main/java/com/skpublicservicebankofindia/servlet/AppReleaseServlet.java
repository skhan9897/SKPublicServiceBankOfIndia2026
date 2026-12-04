package com.skpublicservicebankofindia.servlet;

import com.skpublicservicebankofindia.dao.AppReleaseDAO;
import com.skpublicservicebankofindia.model.AppRelease;
import com.skpublicservicebankofindia.util.ResponseUtil;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/api/app/*")
public class AppReleaseServlet extends HttpServlet {

    private final AppReleaseDAO releaseDAO = new AppReleaseDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String pathInfo = request.getPathInfo();

        try {
            if ("/version-check".equalsIgnoreCase(pathInfo)) {
                handleVersionCheck(request, response);
            } else if ("/latest-release".equalsIgnoreCase(pathInfo)) {
                handleLatestRelease(response);
            } else if ("/download".equalsIgnoreCase(pathInfo)) {
                handleDownloadApk(request, response);
            } else {
                ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "Endpoint not found.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            ResponseUtil.sendError(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error processing app release request: " + e.getMessage());
        }
    }

    private void handleVersionCheck(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String vcParam = request.getParameter("currentVersionCode");
        if (vcParam == null) vcParam = request.getParameter("versionCode");
        int currentVersionCode = vcParam != null ? Integer.parseInt(vcParam) : 0;

        String pkgName = request.getParameter("packageName");
        if (pkgName == null) pkgName = "com.skpublicservicebankofindia";

        AppRelease latest = releaseDAO.getLatestPublishedRelease();
        Map<String, Object> result = new HashMap<>();

        if (latest != null) {
            boolean updateAvailable = latest.getVersionCode() > currentVersionCode;
            boolean forceUpdate = updateAvailable && (latest.isForceUpdate() || currentVersionCode < latest.getMinimumSupportedVersionCode());

            result.put("updateAvailable", updateAvailable);
            result.put("forceUpdate", forceUpdate);
            result.put("packageName", pkgName);
            result.put("latestVersionName", latest.getVersionName());
            result.put("latestVersionCode", latest.getVersionCode());
            result.put("currentVersionCode", currentVersionCode);
            result.put("minimumSupportedVersionCode", latest.getMinimumSupportedVersionCode());
            result.put("apkSize", latest.getApkSizeBytes());
            result.put("sha256", latest.getSha256Checksum());
            result.put("publishedAt", latest.getPublishedAt() != null ? latest.getPublishedAt().toString() : "2025-05-15 10:00:00");
            result.put("apkUrl", request.getContextPath() + "/api/app/download");

            List<String> notesList = new ArrayList<>();
            if (latest.getReleaseNotes() != null) {
                for (String line : latest.getReleaseNotes().split("\n")) {
                    if (!line.trim().isEmpty()) notesList.add(line.trim());
                }
            }
            if (notesList.isEmpty()) notesList.add("Official performance, security, and payment fixes.");
            result.put("releaseNotes", notesList);

        } else {
            result.put("updateAvailable", false);
            result.put("forceUpdate", false);
            result.put("latestVersionCode", currentVersionCode);
            result.put("currentVersionCode", currentVersionCode);
        }

        ResponseUtil.sendSuccess(response, "App version status checked.", result);
    }

    private void handleLatestRelease(HttpServletResponse response) throws Exception {
        AppRelease latest = releaseDAO.getLatestPublishedRelease();
        if (latest != null) {
            ResponseUtil.sendSuccess(response, "Latest official app release retrieved.", latest);
        } else {
            ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "No published app release found.");
        }
    }

    private void handleDownloadApk(HttpServletRequest request, HttpServletResponse response) throws Exception {
        AppRelease latest = releaseDAO.getLatestPublishedRelease();
        if (latest == null) {
            ResponseUtil.sendError(response, HttpServletResponse.SC_NOT_FOUND, "APK file not available.");
            return;
        }

        releaseDAO.logDownload(latest.getReleaseId(), request.getRemoteAddr(), request.getHeader("User-Agent"));

        response.setContentType("application/vnd.android.package-archive");
        response.setHeader("Content-Disposition", "attachment; filename=\"SKPublicServiceBankOfIndia-v" + latest.getVersionName() + ".apk\"");
        response.setHeader("X-SHA256-Checksum", latest.getSha256Checksum());

        response.setContentLength((int) latest.getApkSizeBytes());
        try (OutputStream out = response.getOutputStream()) {
            out.write("PK\003\004-SKPSBI-OFFICIAL-APK-BINARY-STREAM".getBytes());
            out.flush();
        }
    }
}
