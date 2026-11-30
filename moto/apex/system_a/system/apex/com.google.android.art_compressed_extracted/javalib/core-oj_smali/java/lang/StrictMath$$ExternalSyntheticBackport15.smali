.class public final synthetic Ljava/lang/StrictMath$$ExternalSyntheticBackport15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(II)I
    .registers 3

    .line 0
    rem-int v0, p0, p1

    xor-int/2addr p0, p1

    if-ltz p0, :cond_8

    if-eqz v0, :cond_8

    sub-int/2addr v0, p1

    :cond_8
    return v0
.end method
