.class public final synthetic Ljava/lang/StrictMath$$ExternalSyntheticBackport10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(JI)I
    .registers 9

    .line 0
    int-to-long v0, p2

    rem-long v2, p0, v0

    xor-long/2addr p0, v0

    const-wide/16 v4, 0x0

    cmp-long p0, p0, v4

    if-ltz p0, :cond_f

    cmp-long p0, v2, v4

    if-eqz p0, :cond_f

    sub-long/2addr v2, v0

    :cond_f
    long-to-int p0, v2

    return p0
.end method
