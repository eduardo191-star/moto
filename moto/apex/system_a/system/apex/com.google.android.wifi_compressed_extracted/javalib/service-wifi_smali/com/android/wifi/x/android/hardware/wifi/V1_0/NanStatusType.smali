.class public abstract Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanStatusType;
.super Ljava/lang/Object;
.source "NanStatusType.java"


# direct methods
.method public static final toString(I)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 56
    const-string p0, "SUCCESS"

    return-object p0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 59
    const-string p0, "INTERNAL_FAILURE"

    return-object p0

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 62
    const-string p0, "PROTOCOL_FAILURE"

    return-object p0

    :cond_11
    const/4 v0, 0x3

    if-ne p0, v0, :cond_17

    .line 65
    const-string p0, "INVALID_SESSION_ID"

    return-object p0

    :cond_17
    const/4 v0, 0x4

    if-ne p0, v0, :cond_1d

    .line 68
    const-string p0, "NO_RESOURCES_AVAILABLE"

    return-object p0

    :cond_1d
    const/4 v0, 0x5

    if-ne p0, v0, :cond_23

    .line 71
    const-string p0, "INVALID_ARGS"

    return-object p0

    :cond_23
    const/4 v0, 0x6

    if-ne p0, v0, :cond_29

    .line 74
    const-string p0, "INVALID_PEER_ID"

    return-object p0

    :cond_29
    const/4 v0, 0x7

    if-ne p0, v0, :cond_2f

    .line 77
    const-string p0, "INVALID_NDP_ID"

    return-object p0

    :cond_2f
    const/16 v0, 0x8

    if-ne p0, v0, :cond_36

    .line 80
    const-string p0, "NAN_NOT_ALLOWED"

    return-object p0

    :cond_36
    const/16 v0, 0x9

    if-ne p0, v0, :cond_3d

    .line 83
    const-string p0, "NO_OTA_ACK"

    return-object p0

    :cond_3d
    const/16 v0, 0xa

    if-ne p0, v0, :cond_44

    .line 86
    const-string p0, "ALREADY_ENABLED"

    return-object p0

    :cond_44
    const/16 v0, 0xb

    if-ne p0, v0, :cond_4b

    .line 89
    const-string p0, "FOLLOWUP_TX_QUEUE_FULL"

    return-object p0

    :cond_4b
    const/16 v0, 0xc

    if-ne p0, v0, :cond_52

    .line 92
    const-string p0, "UNSUPPORTED_CONCURRENCY_NAN_DISABLED"

    return-object p0

    .line 94
    :cond_52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
