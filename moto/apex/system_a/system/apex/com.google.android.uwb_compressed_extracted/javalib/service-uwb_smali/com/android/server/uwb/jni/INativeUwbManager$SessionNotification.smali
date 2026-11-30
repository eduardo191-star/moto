.class public interface abstract Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;
.super Ljava/lang/Object;
.source "INativeUwbManager.java"


# virtual methods
.method public abstract onControleeRoleChanged(JI)V
.end method

.method public abstract onDataReceived(JIIJ[B[B)V
.end method

.method public abstract onDataSendStatus(JIJI)V
.end method

.method public abstract onDataTransferPhaseConfigNotificationReceived(JI)V
.end method

.method public abstract onLogicalLinkClosed(JI)V
.end method

.method public abstract onLogicalLinkCreateNotification(JIII)V
.end method

.method public abstract onMulticastListUpdateNotificationReceived(Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;)V
.end method

.method public abstract onRadarDataMessageReceived(Lcom/android/server/uwb/data/UwbRadarData;)V
.end method

.method public abstract onRangeDataNotificationReceived(Lcom/android/server/uwb/data/UwbRangingData;)V
.end method

.method public abstract onRemoteLogicalLinkRequested(JJI[BII)V
.end method

.method public abstract onRfTestNotificationReceived(Lcom/android/server/uwb/rftest/RfNotificationEvent;)V
.end method

.method public abstract onSessionStatusNotificationReceived(JIII)V
.end method
