.class public final synthetic Ljava/lang/StrictMath$$ExternalSyntheticBackport12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(II)I
    .registers 3

    .line 0
    const/high16 v0, -0x80000000

    if-ne p0, v0, :cond_10

    const/4 v0, -0x1

    if-eq p1, v0, :cond_8

    goto :goto_10

    :cond_8
    new-instance p0, Ljava/lang/ArithmeticException;

    const-string p1, "integer overflow"

    invoke-direct {p0, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_10
    :goto_10
    div-int/2addr p0, p1

    return p0
.end method
