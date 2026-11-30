.class public abstract Lcom/android/server/wifi/util/GeneralUtil;
.super Ljava/lang/Object;
.source "GeneralUtil.java"


# direct methods
.method public static bitsetToLong(Ljava/util/BitSet;)J
    .registers 3

    if-eqz p0, :cond_11

    .line 73
    invoke-virtual {p0}, Ljava/util/BitSet;->cardinality()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_11

    .line 76
    :cond_9
    invoke-virtual {p0}, Ljava/util/BitSet;->toLongArray()[J

    move-result-object p0

    const/4 v0, 0x0

    aget-wide v0, p0, v0

    return-wide v0

    :cond_11
    :goto_11
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static longToBitset(J)Ljava/util/BitSet;
    .registers 4

    const/4 v0, 0x1

    .line 64
    new-array v0, v0, [J

    const/4 v1, 0x0

    aput-wide p0, v0, v1

    invoke-static {v0}, Ljava/util/BitSet;->valueOf([J)Ljava/util/BitSet;

    move-result-object p0

    return-object p0
.end method
