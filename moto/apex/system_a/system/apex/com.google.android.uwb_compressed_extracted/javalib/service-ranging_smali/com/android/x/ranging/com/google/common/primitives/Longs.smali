.class public abstract Lcom/android/x/ranging/com/google/common/primitives/Longs;
.super Ljava/lang/Object;
.source "Longs.java"


# direct methods
.method public static toByteArray(J)[B
    .registers 7

    const/16 v0, 0x8

    .line 287
    new-array v1, v0, [B

    const/4 v2, 0x7

    :goto_5
    if-ltz v2, :cond_12

    const-wide/16 v3, 0xff

    and-long/2addr v3, p0

    long-to-int v3, v3

    int-to-byte v3, v3

    .line 289
    aput-byte v3, v1, v2

    shr-long/2addr p0, v0

    add-int/lit8 v2, v2, -0x1

    goto :goto_5

    :cond_12
    return-object v1
.end method
