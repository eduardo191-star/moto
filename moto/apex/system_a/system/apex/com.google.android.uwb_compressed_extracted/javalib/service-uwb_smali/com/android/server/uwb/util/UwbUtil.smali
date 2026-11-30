.class public abstract Lcom/android/server/uwb/util/UwbUtil;
.super Ljava/lang/Object;
.source "UwbUtil.java"


# static fields
.field private static final HEXCHARS:[C


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x10

    .line 20
    new-array v0, v0, [C

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/server/uwb/util/UwbUtil;->HEXCHARS:[C

    return-void

    :array_a
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method public static convertFloatToQFormat(FII)I
    .registers 7

    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    const/4 v1, 0x1

    if-ltz v0, :cond_11

    float-to-int p1, p0

    int-to-float v0, p1

    sub-float/2addr p0, v0

    shl-int v0, v1, p2

    int-to-float v0, v0

    mul-float/2addr p0, v0

    float-to-int p0, p0

    :goto_e
    shl-int/2addr p1, p2

    add-int/2addr p1, p0

    return p1

    :cond_11
    float-to-double v2, p0

    .line 154
    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v0, v2

    int-to-float v2, v0

    sub-float/2addr p0, v2

    shl-int v2, v1, p2

    int-to-float v2, v2

    mul-float/2addr p0, v2

    float-to-int p0, p0

    add-int/2addr p1, v1

    shl-int p1, v1, p1

    add-int/2addr p1, v0

    goto :goto_e
.end method

.method public static convertQFormatToFloat(III)F
    .registers 9

    shr-int p1, p0, p2

    const/4 v0, 0x1

    shl-int v1, v0, p2

    sub-int/2addr v1, v0

    and-int/2addr p0, v1

    int-to-double v0, p0

    neg-int p0, p2

    int-to-double v2, p0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    .line 109
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    mul-double/2addr v2, v0

    int-to-float p0, p1

    float-to-double p0, p0

    add-double/2addr p0, v2

    double-to-float p0, p0

    return p0
.end method

.method public static degreeToRadian(F)F
    .registers 5

    .line 0
    float-to-double v0, p0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    const-wide v2, 0x4066800000000000L    # 180.0

    div-double/2addr v0, v2

    double-to-float p0, v0

    return p0
.end method

.method public static isBitSet(II)Z
    .registers 2

    .line 0
    and-int/2addr p0, p1

    if-eqz p0, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method public static radianTodegree(D)F
    .registers 4

    .line 0
    const-wide v0, 0x4066800000000000L    # 180.0

    mul-double/2addr p0, v0

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    div-double/2addr p0, v0

    double-to-float p0, p0

    return p0
.end method

.method public static toHexString(B)Ljava/lang/String;
    .registers 4

    .line 24
    new-instance v0, Ljava/lang/StringBuffer;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 25
    sget-object v1, Lcom/android/server/uwb/util/UwbUtil;->HEXCHARS:[C

    shr-int/lit8 v2, p0, 0x4

    and-int/lit8 v2, v2, 0xf

    aget-char v2, v1, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    and-int/lit8 p0, p0, 0xf

    .line 26
    aget-char p0, v1, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 27
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexString(I)Ljava/lang/String;
    .registers 7

    and-int/lit16 v0, p0, 0xff

    int-to-byte v0, v0

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 v3, 0x4

    .line 49
    new-array v4, v3, [B

    const/4 v5, 0x0

    aput-byte v0, v4, v5

    const/4 v0, 0x1

    aput-byte v1, v4, v0

    const/4 v0, 0x2

    aput-byte v2, v4, v0

    const/4 v0, 0x3

    aput-byte p0, v4, v0

    .line 50
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_26
    if-ge v5, v3, :cond_3f

    .line 51
    aget-byte v0, v4, v5

    .line 52
    sget-object v1, Lcom/android/server/uwb/util/UwbUtil;->HEXCHARS:[C

    shr-int/lit8 v2, v0, 0x4

    and-int/lit8 v2, v2, 0xf

    aget-char v2, v1, v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v0, v0, 0xf

    .line 53
    aget-char v0, v1, v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_26

    .line 55
    :cond_3f
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexString(J)Ljava/lang/String;
    .registers 13

    const-wide/16 v0, 0xff

    and-long v2, p0, v0

    long-to-int v2, v2

    int-to-byte v2, v2

    const/16 v3, 0x8

    shr-long v4, p0, v3

    and-long/2addr v4, v0

    long-to-int v4, v4

    int-to-byte v4, v4

    const/16 v5, 0x10

    shr-long v5, p0, v5

    and-long/2addr v5, v0

    long-to-int v5, v5

    int-to-byte v5, v5

    const/16 v6, 0x18

    shr-long v6, p0, v6

    and-long/2addr v6, v0

    long-to-int v6, v6

    int-to-byte v6, v6

    const/16 v7, 0x20

    shr-long v7, p0, v7

    and-long/2addr v7, v0

    long-to-int v7, v7

    int-to-byte v7, v7

    const/16 v8, 0x28

    shr-long v8, p0, v8

    and-long/2addr v8, v0

    long-to-int v8, v8

    int-to-byte v8, v8

    const/16 v9, 0x30

    shr-long v9, p0, v9

    and-long/2addr v9, v0

    long-to-int v9, v9

    int-to-byte v9, v9

    const/16 v10, 0x38

    shr-long/2addr p0, v10

    and-long/2addr p0, v0

    long-to-int p0, p0

    int-to-byte p0, p0

    .line 68
    new-array p1, v3, [B

    const/4 v0, 0x0

    aput-byte v2, p1, v0

    const/4 v1, 0x1

    aput-byte v4, p1, v1

    const/4 v1, 0x2

    aput-byte v5, p1, v1

    const/4 v1, 0x3

    aput-byte v6, p1, v1

    const/4 v1, 0x4

    aput-byte v7, p1, v1

    const/4 v1, 0x5

    aput-byte v8, p1, v1

    const/4 v1, 0x6

    aput-byte v9, p1, v1

    const/4 v1, 0x7

    aput-byte p0, p1, v1

    .line 70
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_55
    if-ge v0, v3, :cond_6e

    .line 71
    aget-byte v1, p1, v0

    .line 72
    sget-object v2, Lcom/android/server/uwb/util/UwbUtil;->HEXCHARS:[C

    shr-int/lit8 v4, v1, 0x4

    and-int/lit8 v4, v4, 0xf

    aget-char v4, v2, v4

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v1, v1, 0xf

    .line 73
    aget-char v1, v2, v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_55

    .line 75
    :cond_6e
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toHexString([B)Ljava/lang/String;
    .registers 6

    .line 31
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    if-nez p0, :cond_9

    const/4 p0, 0x0

    return-object p0

    :cond_9
    const/4 v1, 0x0

    .line 35
    :goto_a
    array-length v2, p0

    if-eq v1, v2, :cond_26

    .line 36
    aget-byte v2, p0, v1

    and-int/lit16 v3, v2, 0xff

    .line 37
    sget-object v4, Lcom/android/server/uwb/util/UwbUtil;->HEXCHARS:[C

    shr-int/lit8 v3, v3, 0x4

    and-int/lit8 v3, v3, 0xf

    aget-char v3, v4, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    and-int/lit8 v2, v2, 0xf

    .line 38
    aget-char v2, v4, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 40
    :cond_26
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static twos_compliment(II)I
    .registers 4

    .line 0
    add-int/lit8 v0, p1, -0x1

    const/4 v1, 0x1

    shl-int v0, v1, v0

    and-int/2addr v0, p0

    if-eqz v0, :cond_b

    shl-int p1, v1, p1

    sub-int/2addr p0, p1

    :cond_b
    return p0
.end method
