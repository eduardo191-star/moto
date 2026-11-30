.class public final synthetic Ljava/lang/Math$$ExternalSyntheticBackport1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(JJ)J
    .registers 17

    .line 0
    const/16 v0, 0x20

    shr-long v1, p0, v0

    const-wide v3, 0xffffffffL

    and-long v5, p0, v3

    shr-long v7, p2, v0

    and-long v9, p2, v3

    mul-long v11, v5, v9

    mul-long/2addr v9, v1

    ushr-long/2addr v11, v0

    add-long/2addr v9, v11

    and-long/2addr v3, v9

    shr-long/2addr v9, v0

    mul-long/2addr v5, v7

    add-long/2addr v3, v5

    mul-long/2addr v1, v7

    add-long/2addr v1, v9

    shr-long/2addr v3, v0

    add-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v0, p0, v3

    if-gez v0, :cond_23

    add-long/2addr v1, p2

    :cond_23
    cmp-long v0, p2, v3

    if-gez v0, :cond_28

    add-long/2addr v1, p0

    :cond_28
    return-wide v1
.end method
