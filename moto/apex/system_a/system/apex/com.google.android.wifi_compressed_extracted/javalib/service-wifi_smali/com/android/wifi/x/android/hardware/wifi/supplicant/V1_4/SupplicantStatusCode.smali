.class public abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatusCode;
.super Ljava/lang/Object;
.source "SupplicantStatusCode.java"


# direct methods
.method public static final toString(I)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 48
    const-string p0, "SUCCESS"

    return-object p0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 51
    const-string p0, "FAILURE_UNKNOWN"

    return-object p0

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 54
    const-string p0, "FAILURE_ARGS_INVALID"

    return-object p0

    :cond_11
    const/4 v0, 0x3

    if-ne p0, v0, :cond_17

    .line 57
    const-string p0, "FAILURE_IFACE_INVALID"

    return-object p0

    :cond_17
    const/4 v0, 0x4

    if-ne p0, v0, :cond_1d

    .line 60
    const-string p0, "FAILURE_IFACE_UNKNOWN"

    return-object p0

    :cond_1d
    const/4 v0, 0x5

    if-ne p0, v0, :cond_23

    .line 63
    const-string p0, "FAILURE_IFACE_EXISTS"

    return-object p0

    :cond_23
    const/4 v0, 0x6

    if-ne p0, v0, :cond_29

    .line 66
    const-string p0, "FAILURE_IFACE_DISABLED"

    return-object p0

    :cond_29
    const/4 v0, 0x7

    if-ne p0, v0, :cond_2f

    .line 69
    const-string p0, "FAILURE_IFACE_NOT_DISCONNECTED"

    return-object p0

    :cond_2f
    const/16 v0, 0x8

    if-ne p0, v0, :cond_36

    .line 72
    const-string p0, "FAILURE_NETWORK_INVALID"

    return-object p0

    :cond_36
    const/16 v0, 0x9

    if-ne p0, v0, :cond_3d

    .line 75
    const-string p0, "FAILURE_NETWORK_UNKNOWN"

    return-object p0

    :cond_3d
    const/16 v0, 0xa

    if-ne p0, v0, :cond_44

    .line 78
    const-string p0, "FAILURE_UNSUPPORTED"

    return-object p0

    .line 80
    :cond_44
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
