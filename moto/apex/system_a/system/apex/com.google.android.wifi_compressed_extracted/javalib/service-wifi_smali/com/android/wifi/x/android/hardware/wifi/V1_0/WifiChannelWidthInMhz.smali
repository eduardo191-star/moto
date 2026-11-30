.class public abstract Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelWidthInMhz;
.super Ljava/lang/Object;
.source "WifiChannelWidthInMhz.java"


# direct methods
.method public static final toString(I)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 15
    const-string p0, "WIDTH_20"

    return-object p0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 18
    const-string p0, "WIDTH_40"

    return-object p0

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 21
    const-string p0, "WIDTH_80"

    return-object p0

    :cond_11
    const/4 v0, 0x3

    if-ne p0, v0, :cond_17

    .line 24
    const-string p0, "WIDTH_160"

    return-object p0

    :cond_17
    const/4 v0, 0x4

    if-ne p0, v0, :cond_1d

    .line 27
    const-string p0, "WIDTH_80P80"

    return-object p0

    :cond_1d
    const/4 v0, 0x5

    if-ne p0, v0, :cond_23

    .line 30
    const-string p0, "WIDTH_5"

    return-object p0

    :cond_23
    const/4 v0, 0x6

    if-ne p0, v0, :cond_29

    .line 33
    const-string p0, "WIDTH_10"

    return-object p0

    :cond_29
    const/4 v0, -0x1

    if-ne p0, v0, :cond_2f

    .line 36
    const-string p0, "WIDTH_INVALID"

    return-object p0

    .line 38
    :cond_2f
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
