.class public interface abstract Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;
.super Ljava/lang/Object;
.source "UsdNativeManager.java"


# virtual methods
.method public abstract onUsdMessageReceived(IILandroid/net/MacAddress;[B)V
.end method

.method public abstract onUsdPublishConfigFailed(II)V
.end method

.method public abstract onUsdPublishReplied(Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;)V
.end method

.method public abstract onUsdPublishStarted(II)V
.end method

.method public abstract onUsdPublishTerminated(II)V
.end method

.method public abstract onUsdServiceDiscovered(Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;)V
.end method

.method public abstract onUsdSubscribeConfigFailed(II)V
.end method

.method public abstract onUsdSubscribeStarted(II)V
.end method

.method public abstract onUsdSubscribeTerminated(II)V
.end method
