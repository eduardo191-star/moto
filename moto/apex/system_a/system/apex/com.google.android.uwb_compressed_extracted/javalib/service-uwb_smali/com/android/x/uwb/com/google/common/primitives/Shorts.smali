.class public abstract Lcom/android/x/uwb/com/google/common/primitives/Shorts;
.super Lcom/android/x/uwb/com/google/common/primitives/ShortsMethodsForWeb;
.source "Shorts.java"


# direct methods
.method public static toByteArray(S)[B
    .registers 4

    shr-int/lit8 v0, p0, 0x8

    int-to-byte v0, v0

    int-to-byte p0, p0

    const/4 v1, 0x2

    .line 318
    new-array v1, v1, [B

    const/4 v2, 0x0

    aput-byte v0, v1, v2

    const/4 v0, 0x1

    aput-byte p0, v1, v0

    return-object v1
.end method
