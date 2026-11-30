.class public abstract Landroid/ranging/ble/rssi/BleRssiConstants;
.super Ljava/lang/Object;
.source "BleRssiConstants.java"


# direct methods
.method public static getIntervalInMs(I)I
    .registers 2

    .line 0
    const/4 v0, 0x2

    if-eq p0, v0, :cond_c

    const/4 v0, 0x3

    if-eq p0, v0, :cond_9

    const/16 p0, 0x3e8

    return p0

    :cond_9
    const/16 p0, 0x1f4

    return p0

    :cond_c
    const/16 p0, 0xbb8

    return p0
.end method
