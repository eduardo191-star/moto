.class public abstract Lcom/android/server/wifi/util/InformationElementUtil$WifiMode;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# direct methods
.method public static determineMode(IIZZZZZ)I
    .registers 7

    if-eqz p2, :cond_4

    const/4 p0, 0x7

    return p0

    :cond_4
    if-eqz p3, :cond_8

    const/4 p0, 0x6

    return p0

    .line 2729
    :cond_8
    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result p2

    if-nez p2, :cond_12

    if-eqz p4, :cond_12

    const/4 p0, 0x5

    return p0

    :cond_12
    if-eqz p5, :cond_16

    const/4 p0, 0x4

    return p0

    :cond_16
    const/4 p2, 0x3

    if-eqz p6, :cond_1a

    return p2

    .line 2737
    :cond_1a
    invoke-static {p0}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result p0

    if-eqz p0, :cond_28

    const p0, 0x16e3600

    if-ge p1, p0, :cond_27

    const/4 p0, 0x2

    return p0

    :cond_27
    return p2

    :cond_28
    const/4 p0, 0x1

    return p0
.end method
