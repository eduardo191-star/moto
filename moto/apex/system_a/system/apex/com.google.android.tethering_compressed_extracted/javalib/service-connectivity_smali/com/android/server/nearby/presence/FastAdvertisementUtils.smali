.class public abstract Lcom/android/server/nearby/presence/FastAdvertisementUtils;
.super Ljava/lang/Object;
.source "FastAdvertisementUtils.java"


# direct methods
.method public static constructHeader(II)B
    .registers 2

    .line 0
    shl-int/lit8 p0, p0, 0x5

    and-int/lit16 p0, p0, 0xe0

    shl-int/lit8 p1, p1, 0x1

    and-int/lit8 p1, p1, 0xe

    or-int/2addr p0, p1

    int-to-byte p0, p0

    return p0
.end method
