.class public interface abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;
.super Ljava/lang/Object;
.source "IWifiNanIfaceEventCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0x24

    const/16 v1, 0x2e

    .line 1975
    const-string v2, "android$hardware$wifi$IWifiNanIfaceEventCallback"

    invoke-virtual {v2, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIfaceEventCallback;->DESCRIPTOR:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract eventBootstrappingConfirm(Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingConfirmInd;)V
.end method

.method public abstract eventBootstrappingRequest(Lcom/android/wifi/x/android/hardware/wifi/NanBootstrappingRequestInd;)V
.end method

.method public abstract eventClusterEvent(Lcom/android/wifi/x/android/hardware/wifi/NanClusterEventInd;)V
.end method

.method public abstract eventDataPathConfirm(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;)V
.end method

.method public abstract eventDataPathRequest(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathRequestInd;)V
.end method

.method public abstract eventDataPathScheduleUpdate(Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;)V
.end method

.method public abstract eventDataPathTerminated(I)V
.end method

.method public abstract eventDisabled(Lcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract eventFollowupReceived(Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;)V
.end method

.method public abstract eventMatch(Lcom/android/wifi/x/android/hardware/wifi/NanMatchInd;)V
.end method

.method public abstract eventMatchExpired(BI)V
.end method

.method public abstract eventPairingConfirm(Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;)V
.end method

.method public abstract eventPairingRequest(Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequestInd;)V
.end method

.method public abstract eventPublishTerminated(BLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract eventSubscribeTerminated(BLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract eventSuspensionModeChanged(Lcom/android/wifi/x/android/hardware/wifi/NanSuspensionModeChangeInd;)V
.end method

.method public abstract eventTransmitFollowup(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract getInterfaceHash()Ljava/lang/String;
.end method

.method public abstract getInterfaceVersion()I
.end method

.method public abstract notifyCapabilitiesResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;)V
.end method

.method public abstract notifyConfigResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyCreateDataInterfaceResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyDeleteDataInterfaceResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyDisableResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyEnableResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyInitiateBootstrappingResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;I)V
.end method

.method public abstract notifyInitiateDataPathResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;I)V
.end method

.method public abstract notifyInitiatePairingResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;I)V
.end method

.method public abstract notifyRangingResults([Lcom/android/wifi/x/android/hardware/wifi/RttResult;B)V
.end method

.method public abstract notifyRespondToBootstrappingIndicationResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyRespondToDataPathIndicationResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyRespondToPairingIndicationResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyResumeResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyStartPublishResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;B)V
.end method

.method public abstract notifyStartSubscribeResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;B)V
.end method

.method public abstract notifyStopPublishResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyStopSubscribeResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifySuspendResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyTerminateDataPathResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyTerminatePairingResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method

.method public abstract notifyTransmitFollowupResponse(CLcom/android/wifi/x/android/hardware/wifi/NanStatus;)V
.end method
