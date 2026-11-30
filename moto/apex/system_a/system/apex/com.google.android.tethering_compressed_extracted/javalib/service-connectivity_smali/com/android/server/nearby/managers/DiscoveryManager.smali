.class public interface abstract Lcom/android/server/nearby/managers/DiscoveryManager;
.super Ljava/lang/Object;
.source "DiscoveryManager.java"


# virtual methods
.method public abstract init()V
.end method

.method public abstract queryOffloadCapability(Landroid/nearby/aidl/IOffloadCallback;)V
.end method

.method public abstract registerScanListener(Landroid/nearby/ScanRequest;Landroid/nearby/IScanListener;Lcom/android/server/nearby/util/identity/CallerIdentity;)I
.end method

.method public abstract unregisterScanListener(Landroid/nearby/IScanListener;)V
.end method
