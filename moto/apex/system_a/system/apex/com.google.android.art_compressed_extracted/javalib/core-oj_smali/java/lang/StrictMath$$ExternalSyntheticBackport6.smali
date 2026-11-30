.class public final synthetic Ljava/lang/StrictMath$$ExternalSyntheticBackport6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(II)I
    .registers 4

    .line 0
    div-int v0, p0, p1

    rem-int v1, p0, p1

    xor-int/2addr p0, p1

    if-ltz p0, :cond_b

    if-eqz v1, :cond_b

    add-int/lit8 v0, v0, 0x1

    :cond_b
    return v0
.end method
