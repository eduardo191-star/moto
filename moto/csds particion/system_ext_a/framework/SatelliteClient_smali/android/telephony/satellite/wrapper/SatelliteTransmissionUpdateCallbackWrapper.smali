.class public interface abstract Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;
.super Ljava/lang/Object;
.source "SatelliteTransmissionUpdateCallbackWrapper.java"


# virtual methods
.method public abstract onReceiveDatagramStateChanged(III)V
.end method

.method public abstract onSatellitePositionChanged(Landroid/telephony/satellite/wrapper/PointingInfoWrapper;)V
.end method

.method public abstract onSendDatagramStateChanged(III)V
.end method

.method public onSendDatagramStateChanged(IIII)V
    .registers 5
    .param p1, "datagramType"    # I
    .param p2, "state"    # I
    .param p3, "sendPendingCount"    # I
    .param p4, "errorCode"    # I

    .line 57
    return-void
.end method
