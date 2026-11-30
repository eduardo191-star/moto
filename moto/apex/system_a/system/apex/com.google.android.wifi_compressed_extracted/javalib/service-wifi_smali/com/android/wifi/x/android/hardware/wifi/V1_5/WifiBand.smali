.class public abstract Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiBand;
.super Ljava/lang/Object;
.source "WifiBand.java"


# direct methods
.method public static final toString(I)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 60
    const-string p0, "BAND_UNSPECIFIED"

    return-object p0

    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 63
    const-string p0, "BAND_24GHZ"

    return-object p0

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_11

    .line 66
    const-string p0, "BAND_5GHZ"

    return-object p0

    :cond_11
    const/4 v0, 0x4

    if-ne p0, v0, :cond_17

    .line 69
    const-string p0, "BAND_5GHZ_DFS"

    return-object p0

    :cond_17
    const/4 v0, 0x6

    if-ne p0, v0, :cond_1d

    .line 72
    const-string p0, "BAND_5GHZ_WITH_DFS"

    return-object p0

    :cond_1d
    const/4 v0, 0x3

    if-ne p0, v0, :cond_23

    .line 75
    const-string p0, "BAND_24GHZ_5GHZ"

    return-object p0

    :cond_23
    const/4 v0, 0x7

    if-ne p0, v0, :cond_29

    .line 78
    const-string p0, "BAND_24GHZ_5GHZ_WITH_DFS"

    return-object p0

    :cond_29
    const/16 v0, 0x8

    if-ne p0, v0, :cond_30

    .line 81
    const-string p0, "BAND_6GHZ"

    return-object p0

    :cond_30
    const/16 v0, 0xa

    if-ne p0, v0, :cond_37

    .line 84
    const-string p0, "BAND_5GHZ_6GHZ"

    return-object p0

    :cond_37
    const/16 v0, 0xb

    if-ne p0, v0, :cond_3e

    .line 87
    const-string p0, "BAND_24GHZ_5GHZ_6GHZ"

    return-object p0

    :cond_3e
    const/16 v0, 0xf

    if-ne p0, v0, :cond_45

    .line 90
    const-string p0, "BAND_24GHZ_5GHZ_WITH_DFS_6GHZ"

    return-object p0

    :cond_45
    const/16 v0, 0x10

    if-ne p0, v0, :cond_4c

    .line 93
    const-string p0, "BAND_60GHZ"

    return-object p0

    :cond_4c
    const/16 v0, 0x1b

    if-ne p0, v0, :cond_53

    .line 96
    const-string p0, "BAND_24GHZ_5GHZ_6GHZ_60GHZ"

    return-object p0

    :cond_53
    const/16 v0, 0x1f

    if-ne p0, v0, :cond_5a

    .line 99
    const-string p0, "BAND_24GHZ_5GHZ_WITH_DFS_6GHZ_60GHZ"

    return-object p0

    .line 101
    :cond_5a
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
