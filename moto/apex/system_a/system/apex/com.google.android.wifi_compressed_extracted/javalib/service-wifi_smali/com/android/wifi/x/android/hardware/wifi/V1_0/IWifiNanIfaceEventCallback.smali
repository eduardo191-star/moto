.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIfaceEventCallback;
.super Ljava/lang/Object;
.source "IWifiNanIfaceEventCallback.java"

# interfaces
.implements Landroid/os/IHwInterface;


# virtual methods
.method public abstract asBinder()Landroid/os/IHwBinder;
.end method

.method public abstract eventClusterEvent(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanClusterEventInd;)V
.end method

.method public abstract eventDataPathConfirm(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;)V
.end method

.method public abstract eventDataPathRequest(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;)V
.end method

.method public abstract eventDataPathTerminated(I)V
.end method

.method public abstract eventDisabled(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract eventFollowupReceived(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanFollowupReceivedInd;)V
.end method

.method public abstract eventMatch(Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchInd;)V
.end method

.method public abstract eventMatchExpired(BI)V
.end method

.method public abstract eventPublishTerminated(BLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract eventSubscribeTerminated(BLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract eventTransmitFollowup(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract notifyCapabilitiesResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanCapabilities;)V
.end method

.method public abstract notifyConfigResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract notifyCreateDataInterfaceResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract notifyDeleteDataInterfaceResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract notifyDisableResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract notifyEnableResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract notifyInitiateDataPathResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;I)V
.end method

.method public abstract notifyRespondToDataPathIndicationResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract notifyStartPublishResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;B)V
.end method

.method public abstract notifyStartSubscribeResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;B)V
.end method

.method public abstract notifyStopPublishResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract notifyStopSubscribeResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract notifyTerminateDataPathResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method

.method public abstract notifyTransmitFollowupResponse(SLcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;)V
.end method
