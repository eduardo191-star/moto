.class public interface abstract Lcom/android/server/wifi/ClientMode$LinkProbeCallback;
.super Ljava/lang/Object;
.source "ClientMode.java"

# interfaces
.implements Landroid/net/wifi/nl80211/WifiNl80211Manager$SendMgmtFrameCallback;


# direct methods
.method public static failureReasonToString(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_25

    const/4 v0, 0x2

    if-eq p0, v0, :cond_22

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1f

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1c

    const/4 v0, 0x5

    if-eq p0, v0, :cond_19

    const/16 v0, 0x3e8

    if-eq p0, v0, :cond_16

    .line 282
    const-string p0, "Unrecognized error"

    return-object p0

    .line 280
    :cond_16
    const-string p0, "LINK_PROBE_ERROR_NOT_CONNECTED"

    return-object p0

    .line 278
    :cond_19
    const-string p0, "SEND_MGMT_FRAME_ERROR_ALREADY_STARTED"

    return-object p0

    .line 276
    :cond_1c
    const-string p0, "SEND_MGMT_FRAME_ERROR_TIMEOUT"

    return-object p0

    .line 274
    :cond_1f
    const-string p0, "SEND_MGMT_FRAME_ERROR_NO_ACK"

    return-object p0

    .line 272
    :cond_22
    const-string p0, "SEND_MGMT_FRAME_ERROR_MCS_UNSUPPORTED"

    return-object p0

    .line 270
    :cond_25
    const-string p0, "SEND_MGMT_FRAME_ERROR_UNKNOWN"

    return-object p0
.end method


# virtual methods
.method public abstract onFailure(I)V
.end method
