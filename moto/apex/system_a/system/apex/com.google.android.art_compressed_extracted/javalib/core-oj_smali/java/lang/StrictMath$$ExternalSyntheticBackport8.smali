.class public final synthetic Ljava/lang/StrictMath$$ExternalSyntheticBackport8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(JJ)J
    .registers 8

    .line 0
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v0, p0, v0

    if-nez v0, :cond_15

    const-wide/16 v0, -0x1

    cmp-long v0, p2, v0

    if-eqz v0, :cond_d

    goto :goto_15

    :cond_d
    new-instance p0, Ljava/lang/ArithmeticException;

    const-string p1, "long overflow"

    invoke-direct {p0, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_15
    :goto_15
    div-long v0, p0, p2

    rem-long v2, p0, p2

    xor-long/2addr p0, p2

    const-wide/16 p2, 0x0

    cmp-long p0, p0, p2

    if-ltz p0, :cond_27

    cmp-long p0, v2, p2

    if-eqz p0, :cond_27

    const-wide/16 p0, 0x1

    add-long/2addr v0, p0

    :cond_27
    return-wide v0
.end method
