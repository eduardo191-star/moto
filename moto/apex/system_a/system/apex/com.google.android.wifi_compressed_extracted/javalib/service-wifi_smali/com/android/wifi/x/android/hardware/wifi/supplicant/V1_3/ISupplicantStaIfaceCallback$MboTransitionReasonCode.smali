.class public abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$MboTransitionReasonCode;
.super Ljava/lang/Object;
.source "ISupplicantStaIfaceCallback.java"


# direct methods
.method public static final toString(B)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 308
    const-string p0, "UNSPECIFIED"

    return-object p0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 311
    const-string p0, "EXCESSIVE_FRAME_LOSS"

    return-object p0

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 314
    const-string p0, "EXCESSIVE_TRAFFIC_DELAY"

    return-object p0

    :cond_11
    const/4 v0, 0x3

    if-ne p0, v0, :cond_17

    .line 317
    const-string p0, "INSUFFICIENT_BANDWIDTH"

    return-object p0

    :cond_17
    const/4 v0, 0x4

    if-ne p0, v0, :cond_1d

    .line 320
    const-string p0, "LOAD_BALANCING"

    return-object p0

    :cond_1d
    const/4 v0, 0x5

    if-ne p0, v0, :cond_23

    .line 323
    const-string p0, "LOW_RSSI"

    return-object p0

    :cond_23
    const/4 v0, 0x6

    if-ne p0, v0, :cond_29

    .line 326
    const-string p0, "RX_EXCESSIVE_RETRIES"

    return-object p0

    :cond_29
    const/4 v0, 0x7

    if-ne p0, v0, :cond_2f

    .line 329
    const-string p0, "HIGH_INTERFERENCE"

    return-object p0

    :cond_2f
    const/16 v0, 0x8

    if-ne p0, v0, :cond_36

    .line 332
    const-string p0, "GRAY_ZONE"

    return-object p0

    :cond_36
    const/16 v0, 0x9

    if-ne p0, v0, :cond_3d

    .line 335
    const-string p0, "TRANSITION_TO_PREMIUM_AP"

    return-object p0

    .line 337
    :cond_3d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
