.class public abstract Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiAntennaMode;
.super Ljava/lang/Object;
.source "WifiAntennaMode.java"


# direct methods
.method public static final toString(I)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 12
    const-string p0, "WIFI_ANTENNA_MODE_UNSPECIFIED"

    return-object p0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 15
    const-string p0, "WIFI_ANTENNA_MODE_1X1"

    return-object p0

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 18
    const-string p0, "WIFI_ANTENNA_MODE_2X2"

    return-object p0

    :cond_11
    const/4 v0, 0x3

    if-ne p0, v0, :cond_17

    .line 21
    const-string p0, "WIFI_ANTENNA_MODE_3X3"

    return-object p0

    :cond_17
    const/4 v0, 0x4

    if-ne p0, v0, :cond_1d

    .line 24
    const-string p0, "WIFI_ANTENNA_MODE_4X4"

    return-object p0

    .line 26
    :cond_1d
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
