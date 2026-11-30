.class public final synthetic Ljava/lang/StrictMath$$ExternalSyntheticBackport0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static synthetic blacklist m(II)I
    .registers 4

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
    div-int v0, p0, p1

    rem-int v1, p0, p1

    xor-int/2addr p0, p1

    if-ltz p0, :cond_1b

    if-eqz v1, :cond_1b

    add-int/lit8 v0, v0, 0x1

    :cond_1b
    return v0
.end method
