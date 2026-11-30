.class public abstract Lcom/android/server/deviceconfig/internal/common/primitives/Ints;
.super Lcom/android/server/deviceconfig/internal/common/primitives/IntsMethodsForWeb;
.source "Ints.java"


# direct methods
.method public static saturatedCast(J)I
    .registers 4

    .line 0
    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p0, v0

    if-lez v0, :cond_b

    const p0, 0x7fffffff

    return p0

    :cond_b
    const-wide/32 v0, -0x80000000

    cmp-long v0, p0, v0

    if-gez v0, :cond_15

    const/high16 p0, -0x80000000

    return p0

    :cond_15
    long-to-int p0, p0

    return p0
.end method
