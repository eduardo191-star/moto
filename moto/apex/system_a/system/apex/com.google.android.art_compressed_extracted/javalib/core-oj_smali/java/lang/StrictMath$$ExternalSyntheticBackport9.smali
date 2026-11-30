.class public final synthetic Ljava/lang/StrictMath$$ExternalSyntheticBackport9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(JI)J
    .registers 9

    .line 0
    int-to-long v0, p2

    div-long v2, p0, v0

    rem-long v4, p0, v0

    xor-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-ltz p0, :cond_13

    cmp-long p0, v4, v0

    if-eqz p0, :cond_13

    const-wide/16 p0, 0x1

    add-long/2addr v2, p0

    :cond_13
    return-wide v2
.end method
