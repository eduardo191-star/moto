.class public abstract Landroid/ranging/wifi/pd/WifiPdConstants;
.super Ljava/lang/Object;
.source "WifiPdConstants.java"


# direct methods
.method public static getIntervalInMs(I)I
    .registers 2

    .line 0
    const/4 v0, 0x2

    if-eq p0, v0, :cond_c

    const/4 v0, 0x3

    if-eq p0, v0, :cond_9

    const/16 p0, 0xf0

    return p0

    :cond_9
    const/16 p0, 0x78

    return p0

    :cond_c
    const/16 p0, 0x258

    return p0
.end method

.method public static getUpdateRateFromMs(I)I
    .registers 2

    .line 0
    const/16 v0, 0x78

    if-eq p0, v0, :cond_c

    const/16 v0, 0x258

    if-eq p0, v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x2

    return p0

    :cond_c
    const/4 p0, 0x3

    return p0
.end method
