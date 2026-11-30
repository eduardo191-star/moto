.class public abstract Lcom/android/server/nearby/metrics/NearbyMetrics;
.super Ljava/lang/Object;
.source "NearbyMetrics.java"


# direct methods
.method private static getUid(Landroid/nearby/ScanRequest;)I
    .registers 2

    .line 82
    invoke-virtual {p0}, Landroid/nearby/ScanRequest;->getWorkSource()Landroid/os/WorkSource;

    move-result-object p0

    .line 83
    invoke-virtual {p0}, Landroid/os/WorkSource;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p0, -0x1

    return p0

    :cond_c
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/WorkSource;->getUid(I)I

    move-result p0

    return p0
.end method

.method public static logScanDeviceDiscovered(ILandroid/nearby/ScanRequest;Landroid/nearby/NearbyDeviceParcelable;)V
    .registers 13

    .line 70
    invoke-static {p1}, Lcom/android/server/nearby/metrics/NearbyMetrics;->getUid(Landroid/nearby/ScanRequest;)I

    move-result v1

    int-to-long v2, p0

    .line 74
    invoke-virtual {p1}, Landroid/nearby/ScanRequest;->getScanType()I

    move-result v5

    .line 75
    invoke-virtual {p2}, Landroid/nearby/NearbyDeviceParcelable;->getMedium()I

    move-result v6

    .line 76
    invoke-virtual {p2}, Landroid/nearby/NearbyDeviceParcelable;->getRssi()I

    move-result v7

    .line 77
    invoke-virtual {p2}, Landroid/nearby/NearbyDeviceParcelable;->getFastPairModelId()Ljava/lang/String;

    move-result-object v8

    const-string v9, ""

    const/16 v0, 0x19a

    const/4 v4, 0x2

    .line 68
    invoke-static/range {v0 .. v9}, Lcom/android/server/nearby/proto/NearbyStatsLog;->write(IIJIIIILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static logScanStarted(ILandroid/nearby/ScanRequest;)V
    .registers 12

    .line 35
    invoke-static {p1}, Lcom/android/server/nearby/metrics/NearbyMetrics;->getUid(Landroid/nearby/ScanRequest;)I

    move-result v1

    int-to-long v2, p0

    .line 39
    invoke-virtual {p1}, Landroid/nearby/ScanRequest;->getScanType()I

    move-result v5

    const-string v8, ""

    const-string v9, ""

    const/16 v0, 0x19a

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 33
    invoke-static/range {v0 .. v9}, Lcom/android/server/nearby/proto/NearbyStatsLog;->write(IIJIIIILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static logScanStopped(ILandroid/nearby/ScanRequest;)V
    .registers 12

    .line 52
    invoke-static {p1}, Lcom/android/server/nearby/metrics/NearbyMetrics;->getUid(Landroid/nearby/ScanRequest;)I

    move-result v1

    int-to-long v2, p0

    .line 56
    invoke-virtual {p1}, Landroid/nearby/ScanRequest;->getScanType()I

    move-result v5

    const-string v8, ""

    const-string v9, ""

    const/16 v0, 0x19a

    const/4 v4, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 50
    invoke-static/range {v0 .. v9}, Lcom/android/server/nearby/proto/NearbyStatsLog;->write(IIJIIIILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
