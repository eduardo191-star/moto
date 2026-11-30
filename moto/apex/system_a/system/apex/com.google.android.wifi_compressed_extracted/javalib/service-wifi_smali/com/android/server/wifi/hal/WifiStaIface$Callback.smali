.class public interface abstract Lcom/android/server/wifi/hal/WifiStaIface$Callback;
.super Ljava/lang/Object;
.source "WifiStaIface.java"


# virtual methods
.method public abstract onBackgroundFullScanResult(IILandroid/net/wifi/ScanResult;)V
.end method

.method public abstract onBackgroundScanFailure(I)V
.end method

.method public abstract onBackgroundScanResults(I[Landroid/net/wifi/WifiScanner$ScanData;)V
.end method

.method public abstract onRssiThresholdBreached(I[BI)V
.end method

.method public abstract onTwtFailure(II)V
.end method

.method public abstract onTwtSessionCreate(IIJII)V
.end method

.method public abstract onTwtSessionStats(IILandroid/os/Bundle;)V
.end method

.method public abstract onTwtSessionTeardown(III)V
.end method
