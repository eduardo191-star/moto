.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiNanIfaceEventCallback;
.super Ljava/lang/Object;
.source "IWifiNanIfaceEventCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiNanIfaceEventCallback;


# virtual methods
.method public abstract asBinder()Landroid/os/IHwBinder;
.end method

.method public abstract eventDataPathConfirm_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathConfirmInd;)V
.end method

.method public abstract eventDataPathScheduleUpdate_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathScheduleUpdateInd;)V
.end method

.method public abstract eventMatch_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanMatchInd;)V
.end method

.method public abstract notifyCapabilitiesResponse_1_6(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanCapabilities;)V
.end method
