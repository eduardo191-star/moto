.class Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$6;
.super Ljava/lang/Object;
.source "SatelliteManagerWrapper.java"

# interfaces
.implements Landroid/telephony/satellite/SatelliteTransmissionUpdateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;->startTransmissionUpdates(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

.field final synthetic val$callback:Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;


# direct methods
.method constructor <init>(Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;)V
    .registers 3
    .param p1, "this$0"    # Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 624
    iput-object p1, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$6;->this$0:Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper;

    iput-object p2, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$6;->val$callback:Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceiveDatagramStateChanged(III)V
    .registers 5
    .param p1, "state"    # I
    .param p2, "receivePendingCount"    # I
    .param p3, "errorCode"    # I

    .line 648
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$6;->val$callback:Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;

    invoke-interface {v0, p1, p2, p3}, Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;->onReceiveDatagramStateChanged(III)V

    .line 649
    return-void
.end method

.method public onSatellitePositionChanged(Landroid/telephony/satellite/PointingInfo;)V
    .registers 6
    .param p1, "pointingInfo"    # Landroid/telephony/satellite/PointingInfo;

    .line 653
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$6;->val$callback:Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;

    new-instance v1, Landroid/telephony/satellite/wrapper/PointingInfoWrapper;

    .line 655
    invoke-virtual {p1}, Landroid/telephony/satellite/PointingInfo;->getSatelliteAzimuthDegrees()F

    move-result v2

    .line 656
    invoke-virtual {p1}, Landroid/telephony/satellite/PointingInfo;->getSatelliteElevationDegrees()F

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/telephony/satellite/wrapper/PointingInfoWrapper;-><init>(FF)V

    .line 653
    invoke-interface {v0, v1}, Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;->onSatellitePositionChanged(Landroid/telephony/satellite/wrapper/PointingInfoWrapper;)V

    .line 657
    return-void
.end method

.method public onSendDatagramStateChanged(III)V
    .registers 5
    .param p1, "state"    # I
    .param p2, "sendPendingCount"    # I
    .param p3, "errorCode"    # I

    .line 631
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$6;->val$callback:Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;

    invoke-interface {v0, p1, p2, p3}, Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;->onSendDatagramStateChanged(III)V

    .line 632
    return-void
.end method

.method public onSendDatagramStateChanged(IIII)V
    .registers 6
    .param p1, "datagramType"    # I
    .param p2, "state"    # I
    .param p3, "sendPendingCount"    # I
    .param p4, "errorCode"    # I

    .line 640
    iget-object v0, p0, Landroid/telephony/satellite/wrapper/SatelliteManagerWrapper$6;->val$callback:Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/telephony/satellite/wrapper/SatelliteTransmissionUpdateCallbackWrapper;->onSendDatagramStateChanged(IIII)V

    .line 641
    return-void
.end method
