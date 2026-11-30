.class public final synthetic Ljava/lang/Math$$ExternalSyntheticBackport0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(JJ)J
    .registers 8

    .line 0
    rem-long v0, p0, p2

    xor-long/2addr p0, p2

    const-wide/16 v2, 0x0

    cmp-long p0, p0, v2

    if-ltz p0, :cond_e

    cmp-long p0, v0, v2

    if-eqz p0, :cond_e

    sub-long/2addr v0, p2

    :cond_e
    return-wide v0
.end method
