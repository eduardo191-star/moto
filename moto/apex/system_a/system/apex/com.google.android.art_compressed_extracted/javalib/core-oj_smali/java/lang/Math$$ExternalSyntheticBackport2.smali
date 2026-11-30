.class public final synthetic Ljava/lang/Math$$ExternalSyntheticBackport2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(JJ)J
    .registers 8

    .line 0
    div-long v0, p0, p2

    rem-long v2, p0, p2

    xor-long/2addr p0, p2

    const-wide/16 p2, 0x0

    cmp-long p0, p0, p2

    if-ltz p0, :cond_12

    cmp-long p0, v2, p2

    if-eqz p0, :cond_12

    const-wide/16 p0, 0x1

    add-long/2addr v0, p0

    :cond_12
    return-wide v0
.end method
