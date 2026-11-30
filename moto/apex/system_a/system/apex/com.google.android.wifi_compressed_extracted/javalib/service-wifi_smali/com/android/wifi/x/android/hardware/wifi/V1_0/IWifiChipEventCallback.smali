.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;
.super Ljava/lang/Object;
.source "IWifiChipEventCallback.java"

# interfaces
.implements Landroid/os/IHwInterface;


# virtual methods
.method public abstract asBinder()Landroid/os/IHwBinder;
.end method

.method public abstract onChipReconfigureFailure(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;)V
.end method

.method public abstract onChipReconfigured(I)V
.end method

.method public abstract onDebugErrorAlert(ILjava/util/ArrayList;)V
.end method

.method public abstract onDebugRingBufferDataAvailable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;Ljava/util/ArrayList;)V
.end method

.method public abstract onIfaceAdded(ILjava/lang/String;)V
.end method

.method public abstract onIfaceRemoved(ILjava/lang/String;)V
.end method
