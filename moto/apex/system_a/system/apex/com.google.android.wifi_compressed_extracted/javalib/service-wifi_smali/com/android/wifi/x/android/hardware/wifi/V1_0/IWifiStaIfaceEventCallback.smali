.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIfaceEventCallback;
.super Ljava/lang/Object;
.source "IWifiStaIfaceEventCallback.java"

# interfaces
.implements Landroid/os/IHwInterface;


# virtual methods
.method public abstract asBinder()Landroid/os/IHwBinder;
.end method

.method public abstract onBackgroundFullScanResult(IILcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;)V
.end method

.method public abstract onBackgroundScanFailure(I)V
.end method

.method public abstract onBackgroundScanResults(ILjava/util/ArrayList;)V
.end method

.method public abstract onRssiThresholdBreached(I[BI)V
.end method
