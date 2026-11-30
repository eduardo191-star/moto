.class public abstract Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiBand;
.super Ljava/lang/Object;
.source "WifiBand.java"


# direct methods
.method public static final toString(I)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 32
    const-string p0, "BAND_UNSPECIFIED"

    return-object p0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 35
    const-string p0, "BAND_24GHZ"

    return-object p0

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 38
    const-string p0, "BAND_5GHZ"

    return-object p0

    :cond_11
    const/4 v0, 0x4

    if-ne p0, v0, :cond_17

    .line 41
    const-string p0, "BAND_5GHZ_DFS"

    return-object p0

    :cond_17
    const/4 v0, 0x6

    if-ne p0, v0, :cond_1d

    .line 44
    const-string p0, "BAND_5GHZ_WITH_DFS"

    return-object p0

    :cond_1d
    const/4 v0, 0x3

    if-ne p0, v0, :cond_23

    .line 47
    const-string p0, "BAND_24GHZ_5GHZ"

    return-object p0

    :cond_23
    const/4 v0, 0x7

    if-ne p0, v0, :cond_29

    .line 50
    const-string p0, "BAND_24GHZ_5GHZ_WITH_DFS"

    return-object p0

    .line 52
    :cond_29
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
