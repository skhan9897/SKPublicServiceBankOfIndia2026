package com.skpublicservicebankofindia.model;

import java.sql.Timestamp;

public class AppRelease {
    private int releaseId;
    private String packageName = "com.skpublicservicebankofindia";
    private String versionName;
    private int versionCode;
    private int minSdkVersion;
    private int minimumSupportedVersionCode = 1;
    private String apkFilePath;
    private long apkSizeBytes;
    private String sha256Checksum;
    private String releaseNotes;
    private boolean isPublished;
    private boolean forceUpdate;
    private Timestamp publishedAt;
    private Timestamp createdAt;

    public int getReleaseId() { return releaseId; }
    public void setReleaseId(int releaseId) { this.releaseId = releaseId; }

    public String getPackageName() { return packageName; }
    public void setPackageName(String packageName) { this.packageName = packageName; }

    public String getVersionName() { return versionName; }
    public void setVersionName(String versionName) { this.versionName = versionName; }

    public int getVersionCode() { return versionCode; }
    public void setVersionCode(int versionCode) { this.versionCode = versionCode; }

    public int getMinSdkVersion() { return minSdkVersion; }
    public void setMinSdkVersion(int minSdkVersion) { this.minSdkVersion = minSdkVersion; }

    public int getMinimumSupportedVersionCode() { return minimumSupportedVersionCode; }
    public void setMinimumSupportedVersionCode(int minimumSupportedVersionCode) { this.minimumSupportedVersionCode = minimumSupportedVersionCode; }

    public String getApkFilePath() { return apkFilePath; }
    public void setApkFilePath(String apkFilePath) { this.apkFilePath = apkFilePath; }

    public long getApkSizeBytes() { return apkSizeBytes; }
    public void setApkSizeBytes(long apkSizeBytes) { this.apkSizeBytes = apkSizeBytes; }

    public String getSha256Checksum() { return sha256Checksum; }
    public void setSha256Checksum(String sha256Checksum) { this.sha256Checksum = sha256Checksum; }

    public String getReleaseNotes() { return releaseNotes; }
    public void setReleaseNotes(String releaseNotes) { this.releaseNotes = releaseNotes; }

    public boolean isPublished() { return isPublished; }
    public void setPublished(boolean published) { isPublished = published; }

    public boolean isForceUpdate() { return forceUpdate; }
    public void setForceUpdate(boolean forceUpdate) { this.forceUpdate = forceUpdate; }

    public Timestamp getPublishedAt() { return publishedAt; }
    public void setPublishedAt(Timestamp publishedAt) { this.publishedAt = publishedAt; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}
