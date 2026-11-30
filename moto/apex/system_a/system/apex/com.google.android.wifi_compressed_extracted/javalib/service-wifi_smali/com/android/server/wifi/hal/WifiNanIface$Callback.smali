.class public interface abstract Lcom/android/server/wifi/hal/WifiNanIface$Callback;
.super Ljava/lang/Object;
.source "WifiNanIface.java"


# virtual methods
.method public abstract eventBootstrappingConfirm(IIII[B)V
.end method

.method public abstract eventBootstrappingRequest(II[BII[B)V
.end method

.method public abstract eventClusterEvent(I[B)V
.end method

.method public abstract eventDataPathConfirm(IIZ[B[BLjava/util/List;)V
.end method

.method public abstract eventDataPathRequest(B[BI[B)V
.end method

.method public abstract eventDataPathScheduleUpdate([BLjava/util/ArrayList;Ljava/util/List;)V
.end method

.method public abstract eventDataPathTerminated(I)V
.end method

.method public abstract eventDisabled(I)V
.end method

.method public abstract eventFollowupReceived(BI[B[B)V
.end method

.method public abstract eventMatch(BI[B[B[BII[BI[B[BLandroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)V
.end method

.method public abstract eventMatchExpired(BI)V
.end method

.method public abstract eventPairingConfirm(IZIIZLcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)V
.end method

.method public abstract eventPairingRequest(II[BIIZ[B[B)V
.end method

.method public abstract eventPublishTerminated(BI)V
.end method

.method public abstract eventSubscribeTerminated(BI)V
.end method

.method public abstract eventSuspensionModeChanged(Z)V
.end method

.method public abstract eventTransmitFollowup(SI)V
.end method

.method public abstract notifyCapabilitiesResponse(SLcom/android/server/wifi/aware/Capabilities;)V
.end method

.method public abstract notifyConfigResponse(SI)V
.end method

.method public abstract notifyCreateDataInterfaceResponse(SI)V
.end method

.method public abstract notifyDeleteDataInterfaceResponse(SI)V
.end method

.method public abstract notifyDisableResponse(SI)V
.end method

.method public abstract notifyEnableResponse(SI)V
.end method

.method public abstract notifyInitiateBootstrappingResponse(SII)V
.end method

.method public abstract notifyInitiateDataPathResponse(SII)V
.end method

.method public abstract notifyInitiatePairingResponse(SII)V
.end method

.method public abstract notifyRangingResults(Ljava/util/ArrayList;B)V
.end method

.method public abstract notifyRespondToBootstrappingIndicationResponse(SI)V
.end method

.method public abstract notifyRespondToDataPathIndicationResponse(SI)V
.end method

.method public abstract notifyRespondToPairingIndicationResponse(SI)V
.end method

.method public abstract notifyResumeResponse(SI)V
.end method

.method public abstract notifyStartPublishResponse(SIB)V
.end method

.method public abstract notifyStartSubscribeResponse(SIB)V
.end method

.method public abstract notifySuspendResponse(SI)V
.end method

.method public abstract notifyTerminateDataPathResponse(SI)V
.end method

.method public abstract notifyTerminatePairingResponse(SI)V
.end method

.method public abstract notifyTransmitFollowupResponse(SI)V
.end method
