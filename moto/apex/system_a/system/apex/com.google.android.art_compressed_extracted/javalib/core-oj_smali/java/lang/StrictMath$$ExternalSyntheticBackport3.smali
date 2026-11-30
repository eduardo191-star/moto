.class public final synthetic Ljava/lang/StrictMath$$ExternalSyntheticBackport3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(I)I
    .registers 2

    .line 0
    const/high16 v0, -0x80000000

    if-eq p0, v0, :cond_9

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    return p0

    :cond_9
    new-instance p0, Ljava/lang/ArithmeticException;

    invoke-direct {p0}, Ljava/lang/ArithmeticException;-><init>()V

    throw p0
.end method
