.class public final Ljdk/internal/foreign/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist alignUp(JJ)J
    .registers 8
    .param p0, "n"    # J
    .param p2, "alignment"    # J

    .line 73
    add-long v0, p0, p2

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    neg-long v2, p2

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public static blacklist checkAlign(J)V
    .registers 6
    .param p0, "byteAlignment"    # J

    .line 234
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-lez v2, :cond_10

    const-wide/16 v2, 0x1

    sub-long v2, p0, v2

    and-long/2addr v2, p0

    cmp-long v0, v2, v0

    if-nez v0, :cond_10

    .line 238
    return-void

    .line 236
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid alignment constraint : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist checkAllocationSizeAndAlign(JJ)V
    .registers 5
    .param p0, "byteSize"    # J
    .param p2, "byteAlignment"    # J

    .line 228
    const-string v0, "allocation size"

    invoke-static {p0, p1, v0}, Ljdk/internal/foreign/Utils;->checkNonNegativeArgument(JLjava/lang/String;)V

    .line 229
    invoke-static {p2, p3}, Ljdk/internal/foreign/Utils;->checkAlign(J)V

    .line 230
    return-void
.end method

.method public static blacklist checkNonNegativeArgument(JLjava/lang/String;)V
    .registers 6
    .param p0, "value"    # J
    .param p2, "name"    # Ljava/lang/String;

    .line 242
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_7

    .line 245
    return-void

    .line 243
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "The provided "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is negative: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist toHexString(J)Ljava/lang/String;
    .registers 4
    .param p0, "value"    # J

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
