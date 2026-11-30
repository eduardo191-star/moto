.class public abstract Lcom/android/server/wifi/util/RssiUtil;
.super Ljava/lang/Object;
.source "RssiUtil.java"


# direct methods
.method public static calculateAdjustedRssi(I)I
    .registers 3

    .line 0
    const/16 v0, -0x7f

    if-le p0, v0, :cond_f

    const/16 v1, 0xc8

    if-ge p0, v1, :cond_f

    const/16 v0, 0x81

    if-le p0, v0, :cond_e

    add-int/lit16 p0, p0, -0x100

    :cond_e
    return p0

    :cond_f
    return v0
.end method

.method public static calculateSignalLevel(Landroid/content/Context;I)I
    .registers 4

    .line 50
    invoke-static {p0}, Lcom/android/server/wifi/util/RssiUtil;->getRssiLevelThresholds(Landroid/content/Context;)[I

    move-result-object p0

    const/4 v0, 0x0

    .line 52
    :goto_5
    array-length v1, p0

    if-ge v0, v1, :cond_10

    .line 53
    aget v1, p0, v0

    if-ge p1, v1, :cond_d

    return v0

    :cond_d
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 57
    :cond_10
    array-length p0, p0

    return p0
.end method

.method private static getRssiLevelThresholds(Landroid/content/Context;)[I
    .registers 2

    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f010017

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p0

    return-object p0
.end method
