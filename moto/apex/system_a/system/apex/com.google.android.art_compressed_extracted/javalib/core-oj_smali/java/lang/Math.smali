.class public final Ljava/lang/Math;
.super Ljava/lang/Object;
.source "Math.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/lang/Math$RandomNumberGeneratorHolder;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist DEGREES_TO_RADIANS:D = 0.017453292519943295

.field public static final whitelist test-api E:D = 2.718281828459045

.field private static final blacklist F_DOWN:D = 1.1125369292536007E-308

.field private static final blacklist F_UP:D = 8.98846567431158E307

.field public static final whitelist test-api PI:D = 3.141592653589793

.field private static final blacklist RADIANS_TO_DEGREES:D = 57.29577951308232

.field public static final whitelist test-api TAU:D = 6.283185307179586

.field private static final greylist-max-o negativeZeroDoubleBits:J

.field private static final greylist-max-o negativeZeroFloatBits:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 137
    nop

    .line 2190
    const/high16 v0, -0x80000000

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    sput-wide v0, Ljava/lang/Math;->negativeZeroFloatBits:J

    .line 2191
    const-wide/high16 v0, -0x8000000000000000L

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    sput-wide v0, Ljava/lang/Math;->negativeZeroDoubleBits:J

    return-void
.end method

.method private constructor greylist-max-o <init>()V
    .registers 1

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native whitelist test-api IEEEremainder(DD)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static whitelist test-api abs(D)D
    .registers 6
    .param p0, "a"    # D

    .line 2156
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    and-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public static whitelist test-api abs(F)F
    .registers 3
    .param p0, "a"    # F

    .line 2130
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public static whitelist test-api abs(I)I
    .registers 2
    .param p0, "a"    # I

    .line 2032
    if-gez p0, :cond_4

    neg-int v0, p0

    goto :goto_5

    :cond_4
    move v0, p0

    :goto_5
    return v0
.end method

.method public static whitelist test-api abs(J)J
    .registers 4
    .param p0, "a"    # J

    .line 2078
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gez v0, :cond_8

    neg-long v0, p0

    goto :goto_9

    :cond_8
    move-wide v0, p0

    :goto_9
    return-wide v0
.end method

.method public static whitelist test-api absExact(I)I
    .registers 3
    .param p0, "a"    # I

    .line 2054
    const/high16 v0, -0x80000000

    if-eq p0, v0, :cond_9

    .line 2058
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    return v0

    .line 2055
    :cond_9
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Overflow to represent absolute value of Integer.MIN_VALUE"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api absExact(J)J
    .registers 4
    .param p0, "a"    # J

    .line 2100
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v0, p0, v0

    if-eqz v0, :cond_b

    .line 2104
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    return-wide v0

    .line 2101
    :cond_b
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Overflow to represent absolute value of Long.MIN_VALUE"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static native whitelist test-api acos(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static whitelist test-api addExact(II)I
    .registers 5
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 1060
    add-int v0, p0, p1

    .line 1062
    .local v0, "r":I
    xor-int v1, p0, v0

    xor-int v2, p1, v0

    and-int/2addr v1, v2

    if-ltz v1, :cond_a

    .line 1065
    return v0

    .line 1063
    :cond_a
    new-instance v1, Ljava/lang/ArithmeticException;

    const-string v2, "integer overflow"

    invoke-direct {v1, v2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static whitelist test-api addExact(JJ)J
    .registers 10
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 1080
    add-long v0, p0, p2

    .line 1082
    .local v0, "r":J
    xor-long v2, p0, v0

    xor-long v4, p2, v0

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_e

    .line 1085
    return-wide v0

    .line 1083
    :cond_e
    new-instance v2, Ljava/lang/ArithmeticException;

    const-string v3, "long overflow"

    invoke-direct {v2, v3}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static native whitelist test-api asin(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api atan(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api atan2(DD)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api cbrt(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api ceil(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static whitelist test-api ceilDiv(II)I
    .registers 4
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 1838
    div-int v0, p0, p1

    .line 1840
    .local v0, "q":I
    xor-int v1, p0, p1

    if-ltz v1, :cond_d

    mul-int v1, v0, p1

    if-eq v1, p0, :cond_d

    .line 1841
    add-int/lit8 v1, v0, 0x1

    return v1

    .line 1843
    :cond_d
    return v0
.end method

.method public static whitelist test-api ceilDiv(JI)J
    .registers 5
    .param p0, "x"    # J
    .param p2, "y"    # I

    .line 1872
    int-to-long v0, p2

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math$$ExternalSyntheticBackport2;->m(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static whitelist test-api ceilDiv(JJ)J
    .registers 10
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 1901
    div-long v0, p0, p2

    .line 1903
    .local v0, "q":J
    xor-long v2, p0, p2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_14

    mul-long v2, v0, p2

    cmp-long v2, v2, p0

    if-eqz v2, :cond_14

    .line 1904
    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    return-wide v2

    .line 1906
    :cond_14
    return-wide v0
.end method

.method public static whitelist test-api ceilDivExact(II)I
    .registers 5
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 1350
    div-int v0, p0, p1

    .line 1351
    .local v0, "q":I
    and-int v1, p0, p1

    and-int/2addr v1, v0

    if-ltz v1, :cond_13

    .line 1353
    xor-int v1, p0, p1

    if-ltz v1, :cond_12

    mul-int v1, v0, p1

    if-eq v1, p0, :cond_12

    .line 1354
    add-int/lit8 v1, v0, 0x1

    return v1

    .line 1356
    :cond_12
    return v0

    .line 1358
    :cond_13
    new-instance v1, Ljava/lang/ArithmeticException;

    const-string v2, "integer overflow"

    invoke-direct {v1, v2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static whitelist test-api ceilDivExact(JJ)J
    .registers 10
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 1387
    div-long v0, p0, p2

    .line 1388
    .local v0, "q":J
    and-long v2, p0, p2

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1c

    .line 1390
    xor-long v2, p0, p2

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1b

    mul-long v2, v0, p2

    cmp-long v2, v2, p0

    if-eqz v2, :cond_1b

    .line 1391
    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    return-wide v2

    .line 1393
    :cond_1b
    return-wide v0

    .line 1395
    :cond_1c
    new-instance v2, Ljava/lang/ArithmeticException;

    const-string v3, "long overflow"

    invoke-direct {v2, v3}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static whitelist test-api ceilMod(II)I
    .registers 4
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 1949
    rem-int v0, p0, p1

    .line 1951
    .local v0, "r":I
    xor-int v1, p0, p1

    if-ltz v1, :cond_b

    if-eqz v0, :cond_b

    .line 1952
    sub-int v1, v0, p1

    return v1

    .line 1954
    :cond_b
    return v0
.end method

.method public static whitelist test-api ceilMod(JI)I
    .registers 5
    .param p0, "x"    # J
    .param p2, "y"    # I

    .line 1981
    int-to-long v0, p2

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math$$ExternalSyntheticBackport0;->m(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public static whitelist test-api ceilMod(JJ)J
    .registers 10
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 2007
    rem-long v0, p0, p2

    .line 2009
    .local v0, "r":J
    xor-long v2, p0, p2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_11

    cmp-long v2, v0, v4

    if-eqz v2, :cond_11

    .line 2010
    sub-long v2, v0, p2

    return-wide v2

    .line 2012
    :cond_11
    return-wide v0
.end method

.method public static whitelist test-api clamp(DDD)D
    .registers 9
    .param p0, "value"    # D
    .param p2, "min"    # D
    .param p4, "max"    # D

    .line 2419
    cmpg-double v0, p2, p4

    if-ltz v0, :cond_41

    .line 2420
    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_39

    .line 2423
    invoke-static {p4, p5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_31

    .line 2426
    invoke-static {p2, p3, p4, p5}, Ljava/lang/Double;->compare(DD)I

    move-result v0

    if-gtz v0, :cond_17

    goto :goto_41

    .line 2427
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, " > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4, p5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2424
    :cond_31
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "max is NaN"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2421
    :cond_39
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "min is NaN"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2432
    :cond_41
    :goto_41
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {p4, p5, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method public static whitelist test-api clamp(FFF)F
    .registers 6
    .param p0, "value"    # F
    .param p1, "min"    # F
    .param p2, "max"    # F

    .line 2460
    cmpg-float v0, p1, p2

    if-ltz v0, :cond_41

    .line 2461
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_39

    .line 2464
    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_31

    .line 2467
    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-gtz v0, :cond_17

    goto :goto_41

    .line 2468
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2465
    :cond_31
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "max is NaN"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2462
    :cond_39
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "min is NaN"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2473
    :cond_41
    :goto_41
    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method public static whitelist test-api clamp(JII)I
    .registers 8
    .param p0, "value"    # J
    .param p2, "min"    # I
    .param p3, "max"    # I

    .line 2367
    if-gt p2, p3, :cond_e

    .line 2370
    int-to-long v0, p3

    int-to-long v2, p2

    invoke-static {p0, p1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    return v0

    .line 2368
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api clamp(JJJ)J
    .registers 9
    .param p0, "value"    # J
    .param p2, "min"    # J
    .param p4, "max"    # J

    .line 2388
    cmp-long v0, p2, p4

    if-gtz v0, :cond_d

    .line 2391
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {p4, p5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    return-wide v0

    .line 2389
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api copySign(DD)D
    .registers 10
    .param p0, "magnitude"    # D
    .param p2, "sign"    # D

    .line 3074
    invoke-static {p2, p3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    and-long/2addr v0, v2

    .line 3076
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v2

    const-wide v4, 0x7fffffffffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    .line 3074
    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public static whitelist test-api copySign(FF)F
    .registers 5
    .param p0, "magnitude"    # F
    .param p1, "sign"    # F

    .line 3102
    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    const/high16 v1, -0x80000000

    and-int/2addr v0, v1

    .line 3104
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    const v2, 0x7fffffff

    and-int/2addr v1, v2

    or-int/2addr v0, v1

    .line 3102
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public static native whitelist test-api cos(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api cosh(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static whitelist test-api decrementExact(I)I
    .registers 3
    .param p0, "a"    # I

    .line 1448
    const/high16 v0, -0x80000000

    if-eq p0, v0, :cond_7

    .line 1452
    add-int/lit8 v0, p0, -0x1

    return v0

    .line 1449
    :cond_7
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "integer overflow"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api decrementExact(J)J
    .registers 4
    .param p0, "a"    # J

    .line 1467
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v0, p0, v0

    if-eqz v0, :cond_b

    .line 1471
    const-wide/16 v0, 0x1

    sub-long v0, p0, v0

    return-wide v0

    .line 1468
    :cond_b
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "long overflow"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api divideExact(II)I
    .registers 5
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 1213
    div-int v0, p0, p1

    .line 1214
    .local v0, "q":I
    and-int v1, p0, p1

    and-int/2addr v1, v0

    if-ltz v1, :cond_8

    .line 1215
    return v0

    .line 1217
    :cond_8
    new-instance v1, Ljava/lang/ArithmeticException;

    const-string v2, "integer overflow"

    invoke-direct {v1, v2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static whitelist test-api divideExact(JJ)J
    .registers 10
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 1243
    div-long v0, p0, p2

    .line 1244
    .local v0, "q":J
    and-long v2, p0, p2

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_c

    .line 1245
    return-wide v0

    .line 1247
    :cond_c
    new-instance v2, Ljava/lang/ArithmeticException;

    const-string v3, "long overflow"

    invoke-direct {v2, v3}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static native whitelist test-api exp(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api expm1(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api floor(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static whitelist test-api floorDiv(II)I
    .registers 4
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 1624
    div-int v0, p0, p1

    .line 1626
    .local v0, "q":I
    xor-int v1, p0, p1

    if-gez v1, :cond_d

    mul-int v1, v0, p1

    if-eq v1, p0, :cond_d

    .line 1627
    add-int/lit8 v1, v0, -0x1

    return v1

    .line 1629
    :cond_d
    return v0
.end method

.method public static whitelist test-api floorDiv(JI)J
    .registers 5
    .param p0, "x"    # J
    .param p2, "y"    # I

    .line 1658
    int-to-long v0, p2

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->floorDiv(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static whitelist test-api floorDiv(JJ)J
    .registers 10
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 1687
    div-long v0, p0, p2

    .line 1689
    .local v0, "q":J
    xor-long v2, p0, p2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-gez v2, :cond_15

    mul-long v2, v0, p2

    cmp-long v2, v2, p0

    if-eqz v2, :cond_15

    .line 1690
    const-wide/16 v2, 0x1

    sub-long v2, v0, v2

    return-wide v2

    .line 1692
    :cond_15
    return-wide v0
.end method

.method public static whitelist test-api floorDivExact(II)I
    .registers 5
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 1276
    div-int v0, p0, p1

    .line 1277
    .local v0, "q":I
    and-int v1, p0, p1

    and-int/2addr v1, v0

    if-ltz v1, :cond_13

    .line 1279
    xor-int v1, p0, p1

    if-gez v1, :cond_12

    mul-int v1, v0, p1

    if-eq v1, p0, :cond_12

    .line 1280
    add-int/lit8 v1, v0, -0x1

    return v1

    .line 1282
    :cond_12
    return v0

    .line 1284
    :cond_13
    new-instance v1, Ljava/lang/ArithmeticException;

    const-string v2, "integer overflow"

    invoke-direct {v1, v2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static whitelist test-api floorDivExact(JJ)J
    .registers 10
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 1313
    div-long v0, p0, p2

    .line 1314
    .local v0, "q":J
    and-long v2, p0, p2

    and-long/2addr v2, v0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1d

    .line 1316
    xor-long v2, p0, p2

    cmp-long v2, v2, v4

    if-gez v2, :cond_1c

    mul-long v2, v0, p2

    cmp-long v2, v2, p0

    if-eqz v2, :cond_1c

    .line 1317
    const-wide/16 v2, 0x1

    sub-long v2, v0, v2

    return-wide v2

    .line 1319
    :cond_1c
    return-wide v0

    .line 1321
    :cond_1d
    new-instance v2, Ljava/lang/ArithmeticException;

    const-string v3, "long overflow"

    invoke-direct {v2, v3}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static whitelist test-api floorMod(II)I
    .registers 4
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 1735
    rem-int v0, p0, p1

    .line 1737
    .local v0, "r":I
    xor-int v1, p0, p1

    if-gez v1, :cond_b

    if-eqz v0, :cond_b

    .line 1738
    add-int v1, v0, p1

    return v1

    .line 1740
    :cond_b
    return v0
.end method

.method public static whitelist test-api floorMod(JI)I
    .registers 5
    .param p0, "x"    # J
    .param p2, "y"    # I

    .line 1767
    int-to-long v0, p2

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->floorMod(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public static whitelist test-api floorMod(JJ)J
    .registers 10
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 1793
    rem-long v0, p0, p2

    .line 1795
    .local v0, "r":J
    xor-long v2, p0, p2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-gez v2, :cond_11

    cmp-long v2, v0, v4

    if-eqz v2, :cond_11

    .line 1796
    add-long v2, v0, p2

    return-wide v2

    .line 1798
    :cond_11
    return-wide v0
.end method

.method public static whitelist test-api fma(DDD)D
    .registers 14
    .param p0, "a"    # D
    .param p2, "b"    # D
    .param p4, "c"    # D

    .line 2540
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    if-nez v0, :cond_14

    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-static {p4, p5}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_15

    :cond_14
    goto :goto_7b

    .line 2543
    :cond_15
    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    .line 2544
    .local v0, "infiniteA":Z
    invoke-static {p2, p3}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v3

    .line 2545
    .local v3, "infiniteB":Z
    invoke-static {p4, p5}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v4

    .line 2548
    .local v4, "infiniteC":Z
    const-wide/16 v5, 0x0

    if-nez v0, :cond_29

    if-nez v3, :cond_29

    if-eqz v4, :cond_2a

    :cond_29
    goto :goto_5c

    .line 2568
    :cond_2a
    new-instance v1, Ljava/math/BigDecimal;

    invoke-direct {v1, p0, p1}, Ljava/math/BigDecimal;-><init>(D)V

    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, p2, p3}, Ljava/math/BigDecimal;-><init>(D)V

    invoke-virtual {v1, v2}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v1

    .line 2569
    .local v1, "product":Ljava/math/BigDecimal;
    cmpl-double v2, p4, v5

    if-nez v2, :cond_4e

    .line 2575
    cmpl-double v2, p0, v5

    if-eqz v2, :cond_44

    cmpl-double v2, p2, v5

    if-nez v2, :cond_45

    :cond_44
    goto :goto_4a

    .line 2584
    :cond_45
    invoke-virtual {v1}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v5

    return-wide v5

    .line 2576
    :goto_4a
    mul-double v5, p0, p2

    add-double/2addr v5, p4

    return-wide v5

    .line 2587
    :cond_4e
    new-instance v2, Ljava/math/BigDecimal;

    invoke-direct {v2, p4, p5}, Ljava/math/BigDecimal;-><init>(D)V

    invoke-virtual {v1, v2}, Ljava/math/BigDecimal;->add(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v5

    return-wide v5

    .line 2549
    .end local v1    # "product":Ljava/math/BigDecimal;
    :goto_5c
    if-eqz v0, :cond_62

    cmpl-double v7, p2, v5

    if-eqz v7, :cond_68

    :cond_62
    if-eqz v3, :cond_69

    cmpl-double v5, p0, v5

    if-nez v5, :cond_69

    .line 2551
    :cond_68
    return-wide v1

    .line 2556
    :cond_69
    mul-double v1, p0, p2

    .line 2557
    .local v1, "product":D
    invoke-static {v1, v2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v5

    if-eqz v5, :cond_77

    if-nez v0, :cond_77

    if-nez v3, :cond_77

    .line 2560
    nop

    .line 2561
    return-wide p4

    .line 2563
    :cond_77
    add-double v5, v1, p4

    .line 2564
    .local v5, "result":D
    nop

    .line 2565
    return-wide v5

    .line 2541
    .end local v0    # "infiniteA":Z
    .end local v1    # "product":D
    .end local v3    # "infiniteB":Z
    .end local v4    # "infiniteC":Z
    .end local v5    # "result":D
    :goto_7b
    return-wide v1
.end method

.method public static whitelist test-api fma(FFF)F
    .registers 10
    .param p0, "a"    # F
    .param p1, "b"    # F
    .param p2, "c"    # F

    .line 2645
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-static {p2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 2646
    float-to-double v0, p0

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_1e

    float-to-double v0, p1

    cmpl-double v0, v0, v2

    if-nez v0, :cond_1f

    :cond_1e
    goto :goto_36

    .line 2649
    :cond_1f
    new-instance v0, Ljava/math/BigDecimal;

    float-to-double v1, p0

    float-to-double v3, p1

    mul-double/2addr v1, v3

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(D)V

    new-instance v1, Ljava/math/BigDecimal;

    float-to-double v2, p2

    invoke-direct {v1, v2, v3}, Ljava/math/BigDecimal;-><init>(D)V

    .line 2650
    invoke-virtual {v0, v1}, Ljava/math/BigDecimal;->add(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v0

    .line 2651
    invoke-virtual {v0}, Ljava/math/BigDecimal;->floatValue()F

    move-result v0

    .line 2649
    return v0

    .line 2647
    :goto_36
    mul-float v0, p0, p1

    add-float/2addr v0, p2

    return v0

    .line 2658
    :cond_3a
    float-to-double v1, p0

    float-to-double v3, p1

    float-to-double v5, p2

    invoke-static/range {v1 .. v6}, Ljava/lang/Math;->fma(DDD)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public static whitelist test-api getExponent(D)I
    .registers 6
    .param p0, "d"    # D

    .line 3161
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    const-wide/high16 v2, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    and-long/2addr v0, v2

    const/16 v2, 0x34

    shr-long/2addr v0, v2

    const-wide/16 v2, 0x3ff

    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public static whitelist test-api getExponent(F)I
    .registers 3
    .param p0, "f"    # F

    .line 3133
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    const/high16 v1, 0x7f800000    # Float.POSITIVE_INFINITY

    and-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x17

    add-int/lit8 v0, v0, -0x7f

    return v0
.end method

.method public static native whitelist test-api hypot(DD)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static whitelist test-api incrementExact(I)I
    .registers 3
    .param p0, "a"    # I

    .line 1410
    const v0, 0x7fffffff

    if-eq p0, v0, :cond_8

    .line 1414
    add-int/lit8 v0, p0, 0x1

    return v0

    .line 1411
    :cond_8
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "integer overflow"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api incrementExact(J)J
    .registers 4
    .param p0, "a"    # J

    .line 1429
    const-wide v0, 0x7fffffffffffffffL

    cmp-long v0, p0, v0

    if-eqz v0, :cond_d

    .line 1433
    const-wide/16 v0, 0x1

    add-long/2addr v0, p0

    return-wide v0

    .line 1430
    :cond_d
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "long overflow"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static native whitelist test-api log(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api log10(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api log1p(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static whitelist test-api max(DD)D
    .registers 8
    .param p0, "a"    # D
    .param p2, "b"    # D

    .line 2244
    cmpl-double v0, p0, p0

    if-eqz v0, :cond_5

    .line 2245
    return-wide p0

    .line 2246
    :cond_5
    const-wide/16 v0, 0x0

    cmpl-double v2, p0, v0

    if-nez v2, :cond_1a

    cmpl-double v0, p2, v0

    if-nez v0, :cond_1a

    .line 2248
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    sget-wide v2, Ljava/lang/Math;->negativeZeroDoubleBits:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1a

    .line 2250
    return-wide p2

    .line 2252
    :cond_1a
    cmpl-double v0, p0, p2

    if-ltz v0, :cond_20

    move-wide v0, p0

    goto :goto_21

    :cond_20
    move-wide v0, p2

    :goto_21
    return-wide v0
.end method

.method public static whitelist test-api max(FF)F
    .registers 6
    .param p0, "a"    # F
    .param p1, "b"    # F

    .line 2213
    cmpl-float v0, p0, p0

    if-eqz v0, :cond_5

    .line 2214
    return p0

    .line 2215
    :cond_5
    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-nez v1, :cond_1a

    cmpl-float v0, p1, v0

    if-nez v0, :cond_1a

    .line 2217
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    sget-wide v2, Ljava/lang/Math;->negativeZeroFloatBits:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1a

    .line 2219
    return p1

    .line 2221
    :cond_1a
    cmpl-float v0, p0, p1

    if-ltz v0, :cond_20

    move v0, p0

    goto :goto_21

    :cond_20
    move v0, p1

    :goto_21
    return v0
.end method

.method public static whitelist test-api max(II)I
    .registers 3
    .param p0, "a"    # I
    .param p1, "b"    # I

    .line 2171
    if-lt p0, p1, :cond_4

    move v0, p0

    goto :goto_5

    :cond_4
    move v0, p1

    :goto_5
    return v0
.end method

.method public static whitelist test-api max(JJ)J
    .registers 6
    .param p0, "a"    # J
    .param p2, "b"    # J

    .line 2186
    cmp-long v0, p0, p2

    if-ltz v0, :cond_6

    move-wide v0, p0

    goto :goto_7

    :cond_6
    move-wide v0, p2

    :goto_7
    return-wide v0
.end method

.method public static whitelist test-api min(DD)D
    .registers 8
    .param p0, "a"    # D
    .param p2, "b"    # D

    .line 2336
    cmpl-double v0, p0, p0

    if-eqz v0, :cond_5

    .line 2337
    return-wide p0

    .line 2338
    :cond_5
    const-wide/16 v0, 0x0

    cmpl-double v2, p0, v0

    if-nez v2, :cond_1a

    cmpl-double v0, p2, v0

    if-nez v0, :cond_1a

    .line 2340
    invoke-static {p2, p3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    sget-wide v2, Ljava/lang/Math;->negativeZeroDoubleBits:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1a

    .line 2342
    return-wide p2

    .line 2344
    :cond_1a
    cmpg-double v0, p0, p2

    if-gtz v0, :cond_20

    move-wide v0, p0

    goto :goto_21

    :cond_20
    move-wide v0, p2

    :goto_21
    return-wide v0
.end method

.method public static whitelist test-api min(FF)F
    .registers 6
    .param p0, "a"    # F
    .param p1, "b"    # F

    .line 2305
    cmpl-float v0, p0, p0

    if-eqz v0, :cond_5

    .line 2306
    return p0

    .line 2307
    :cond_5
    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-nez v1, :cond_1a

    cmpl-float v0, p1, v0

    if-nez v0, :cond_1a

    .line 2309
    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    sget-wide v2, Ljava/lang/Math;->negativeZeroFloatBits:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1a

    .line 2311
    return p1

    .line 2313
    :cond_1a
    cmpg-float v0, p0, p1

    if-gtz v0, :cond_20

    move v0, p0

    goto :goto_21

    :cond_20
    move v0, p1

    :goto_21
    return v0
.end method

.method public static whitelist test-api min(II)I
    .registers 3
    .param p0, "a"    # I
    .param p1, "b"    # I

    .line 2267
    if-gt p0, p1, :cond_4

    move v0, p0

    goto :goto_5

    :cond_4
    move v0, p1

    :goto_5
    return v0
.end method

.method public static whitelist test-api min(JJ)J
    .registers 6
    .param p0, "a"    # J
    .param p2, "b"    # J

    .line 2282
    cmp-long v0, p0, p2

    if-gtz v0, :cond_6

    move-wide v0, p0

    goto :goto_7

    :cond_6
    move-wide v0, p2

    :goto_7
    return-wide v0
.end method

.method public static whitelist test-api multiplyExact(II)I
    .registers 6
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 1142
    int-to-long v0, p0

    int-to-long v2, p1

    mul-long/2addr v0, v2

    .line 1143
    .local v0, "r":J
    long-to-int v2, v0

    int-to-long v2, v2

    cmp-long v2, v2, v0

    if-nez v2, :cond_b

    .line 1146
    long-to-int v2, v0

    return v2

    .line 1144
    :cond_b
    new-instance v2, Ljava/lang/ArithmeticException;

    const-string v3, "integer overflow"

    invoke-direct {v2, v3}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static whitelist test-api multiplyExact(JI)J
    .registers 5
    .param p0, "x"    # J
    .param p2, "y"    # I

    .line 1160
    int-to-long v0, p2

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->multiplyExact(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static whitelist test-api multiplyExact(JJ)J
    .registers 14
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 1175
    mul-long v0, p0, p2

    .line 1176
    .local v0, "r":J
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    .line 1177
    .local v2, "ax":J
    invoke-static {p2, p3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    .line 1178
    .local v4, "ay":J
    or-long v6, v2, v4

    const/16 v8, 0x1f

    ushr-long/2addr v6, v8

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-eqz v6, :cond_34

    .line 1182
    cmp-long v6, p2, v8

    if-eqz v6, :cond_1f

    div-long v6, v0, p2

    cmp-long v6, v6, p0

    if-nez v6, :cond_2c

    :cond_1f
    const-wide/high16 v6, -0x8000000000000000L

    cmp-long v6, p0, v6

    if-nez v6, :cond_2b

    const-wide/16 v6, -0x1

    cmp-long v6, p2, v6

    if-eqz v6, :cond_2c

    :cond_2b
    goto :goto_34

    .line 1184
    :cond_2c
    new-instance v6, Ljava/lang/ArithmeticException;

    const-string v7, "long overflow"

    invoke-direct {v6, v7}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 1187
    :cond_34
    :goto_34
    return-wide v0
.end method

.method public static whitelist test-api multiplyFull(II)J
    .registers 6
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 1537
    int-to-long v0, p0

    int-to-long v2, p1

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method public static whitelist test-api multiplyHigh(JJ)J
    .registers 25
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 1554
    const/16 v0, 0x20

    shr-long v1, p0, v0

    .line 1555
    .local v1, "x1":J
    const-wide v3, 0xffffffffL

    and-long v5, p0, v3

    .line 1556
    .local v5, "x2":J
    shr-long v7, p2, v0

    .line 1557
    .local v7, "y1":J
    and-long v9, p2, v3

    .line 1559
    .local v9, "y2":J
    mul-long v11, v5, v9

    .line 1560
    .local v11, "z2":J
    mul-long v13, v1, v9

    ushr-long v15, v11, v0

    add-long/2addr v13, v15

    .line 1561
    .local v13, "t":J
    and-long/2addr v3, v13

    .line 1562
    .local v3, "z1":J
    shr-long v15, v13, v0

    .line 1563
    .local v15, "z0":J
    mul-long v17, v5, v7

    add-long v3, v3, v17

    .line 1565
    mul-long v17, v1, v7

    add-long v17, v17, v15

    shr-long v19, v3, v0

    add-long v17, v17, v19

    return-wide v17
.end method

.method public static whitelist test-api negateExact(I)I
    .registers 3
    .param p0, "a"    # I

    .line 1486
    const/high16 v0, -0x80000000

    if-eq p0, v0, :cond_6

    .line 1490
    neg-int v0, p0

    return v0

    .line 1487
    :cond_6
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "integer overflow"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api negateExact(J)J
    .registers 4
    .param p0, "a"    # J

    .line 1505
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v0, p0, v0

    if-eqz v0, :cond_8

    .line 1509
    neg-long v0, p0

    return-wide v0

    .line 1506
    :cond_8
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "long overflow"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api nextAfter(DD)D
    .registers 13
    .param p0, "start"    # D
    .param p2, "direction"    # D

    .line 3231
    cmpl-double v0, p0, p2

    const-wide/16 v1, 0x1

    const-wide/16 v3, -0x1

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    if-lez v0, :cond_25

    .line 3232
    cmpl-double v0, p0, v7

    if-eqz v0, :cond_1f

    .line 3233
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v7

    .line 3234
    .local v7, "transducer":J
    cmp-long v0, v7, v5

    if-lez v0, :cond_19

    move-wide v1, v3

    :cond_19
    add-long/2addr v1, v7

    invoke-static {v1, v2}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0

    .line 3236
    .end local v7    # "transducer":J
    :cond_1f
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0

    .line 3238
    :cond_25
    cmpg-double v0, p0, p2

    if-gez v0, :cond_3a

    .line 3241
    add-double/2addr v7, p0

    invoke-static {v7, v8}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v7

    .line 3242
    .restart local v7    # "transducer":J
    cmp-long v0, v7, v5

    if-ltz v0, :cond_33

    goto :goto_34

    :cond_33
    move-wide v1, v3

    :goto_34
    add-long/2addr v1, v7

    invoke-static {v1, v2}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0

    .line 3243
    .end local v7    # "transducer":J
    :cond_3a
    cmpl-double v0, p0, p2

    if-nez v0, :cond_3f

    .line 3244
    return-wide p2

    .line 3246
    :cond_3f
    add-double v0, p0, p2

    return-wide v0
.end method

.method public static whitelist test-api nextAfter(FD)F
    .registers 9
    .param p0, "start"    # F
    .param p1, "direction"    # D

    .line 3315
    float-to-double v0, p0

    cmpl-double v0, v0, p1

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-lez v0, :cond_1d

    .line 3316
    cmpl-float v0, p0, v3

    if-eqz v0, :cond_19

    .line 3317
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    .line 3318
    .local v0, "transducer":I
    if-lez v0, :cond_13

    move v1, v2

    :cond_13
    add-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    return v1

    .line 3320
    .end local v0    # "transducer":I
    :cond_19
    const v0, -0x7fffffff

    return v0

    .line 3322
    :cond_1d
    float-to-double v4, p0

    cmpg-double v0, v4, p1

    if-gez v0, :cond_31

    .line 3325
    add-float/2addr v3, p0

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    .line 3326
    .restart local v0    # "transducer":I
    if-ltz v0, :cond_2a

    goto :goto_2b

    :cond_2a
    move v1, v2

    :goto_2b
    add-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    return v1

    .line 3327
    .end local v0    # "transducer":I
    :cond_31
    float-to-double v0, p0

    cmpl-double v0, v0, p1

    if-nez v0, :cond_38

    .line 3328
    double-to-float v0, p1

    return v0

    .line 3330
    :cond_38
    double-to-float v0, p1

    add-float/2addr v0, p0

    return v0
.end method

.method public static whitelist test-api nextDown(D)D
    .registers 6
    .param p0, "d"    # D

    .line 3441
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_c

    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    cmpl-double v0, p0, v0

    if-nez v0, :cond_d

    :cond_c
    goto :goto_2c

    .line 3444
    :cond_d
    const-wide/16 v0, 0x0

    cmpl-double v2, p0, v0

    if-nez v2, :cond_19

    .line 3445
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0

    .line 3447
    :cond_19
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v2

    .line 3448
    cmpl-double v0, p0, v0

    if-lez v0, :cond_24

    const-wide/16 v0, -0x1

    goto :goto_26

    :cond_24
    const-wide/16 v0, 0x1

    :goto_26
    add-long/2addr v2, v0

    .line 3447
    invoke-static {v2, v3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0

    .line 3442
    :goto_2c
    return-wide p0
.end method

.method public static whitelist test-api nextDown(F)F
    .registers 3
    .param p0, "f"    # F

    .line 3481
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_c

    const/high16 v0, -0x800000    # Float.NEGATIVE_INFINITY

    cmpl-float v0, p0, v0

    if-nez v0, :cond_d

    :cond_c
    goto :goto_27

    .line 3484
    :cond_d
    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    if-nez v1, :cond_16

    .line 3485
    const v0, -0x7fffffff

    return v0

    .line 3487
    :cond_16
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    .line 3488
    cmpl-float v0, p0, v0

    if-lez v0, :cond_20

    const/4 v0, -0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x1

    :goto_21
    add-int/2addr v1, v0

    .line 3487
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0

    .line 3482
    :goto_27
    return p0
.end method

.method public static whitelist test-api nextUp(D)D
    .registers 6
    .param p0, "d"    # D

    .line 3364
    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpg-double v0, p0, v0

    if-gez v0, :cond_1e

    .line 3366
    const-wide/16 v0, 0x0

    add-double/2addr v0, p0

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    .line 3367
    .local v0, "transducer":J
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_16

    const-wide/16 v2, 0x1

    goto :goto_18

    :cond_16
    const-wide/16 v2, -0x1

    :goto_18
    add-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    return-wide v2

    .line 3369
    .end local v0    # "transducer":J
    :cond_1e
    return-wide p0
.end method

.method public static whitelist test-api nextUp(F)F
    .registers 3
    .param p0, "f"    # F

    .line 3403
    const/high16 v0, 0x7f800000    # Float.POSITIVE_INFINITY

    cmpg-float v0, p0, v0

    if-gez v0, :cond_17

    .line 3405
    const/4 v0, 0x0

    add-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    .line 3406
    .local v0, "transducer":I
    if-ltz v0, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, -0x1

    :goto_11
    add-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    return v1

    .line 3408
    .end local v0    # "transducer":I
    :cond_17
    return p0
.end method

.method public static native whitelist test-api pow(DD)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static blacklist powExact(II)I
    .registers 5
    .param p0, "x"    # I
    .param p1, "n"    # I

    .line 3689
    if-ltz p1, :cond_2a

    .line 3692
    const/4 v0, 0x1

    if-nez p1, :cond_6

    .line 3693
    return v0

    .line 3695
    :cond_6
    if-eqz p0, :cond_a

    if-ne p0, v0, :cond_b

    :cond_a
    goto :goto_29

    .line 3698
    :cond_b
    const/4 v1, -0x1

    if-ne p0, v1, :cond_15

    .line 3699
    and-int/lit8 v2, p1, 0x1

    if-nez v2, :cond_13

    goto :goto_14

    :cond_13
    move v0, v1

    :goto_14
    return v0

    .line 3702
    :cond_15
    const/4 v1, 0x1

    .line 3703
    .local v1, "p":I
    :goto_16
    if-le p1, v0, :cond_24

    .line 3704
    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_1d

    .line 3705
    mul-int/2addr v1, p0

    .line 3707
    :cond_1d
    invoke-static {p0, p0}, Ljava/lang/Math;->multiplyExact(II)I

    move-result p0

    .line 3708
    ushr-int/lit8 p1, p1, 0x1

    goto :goto_16

    .line 3710
    :cond_24
    invoke-static {v1, p0}, Ljava/lang/Math;->multiplyExact(II)I

    move-result v0

    return v0

    .line 3696
    .end local v1    # "p":I
    :goto_29
    return p0

    .line 3690
    :cond_2a
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "negative exponent"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist powExact(JI)J
    .registers 8
    .param p0, "x"    # J
    .param p2, "n"    # I

    .line 3762
    if-ltz p2, :cond_35

    .line 3765
    const-wide/16 v0, 0x1

    if-nez p2, :cond_7

    .line 3766
    return-wide v0

    .line 3768
    :cond_7
    const-wide/16 v2, 0x0

    cmp-long v2, p0, v2

    if-eqz v2, :cond_11

    cmp-long v2, p0, v0

    if-nez v2, :cond_12

    :cond_11
    goto :goto_34

    .line 3771
    :cond_12
    const-wide/16 v2, -0x1

    cmp-long v4, p0, v2

    if-nez v4, :cond_1e

    .line 3772
    and-int/lit8 v4, p2, 0x1

    if-eqz v4, :cond_1d

    move-wide v0, v2

    :cond_1d
    return-wide v0

    .line 3775
    :cond_1e
    const-wide/16 v0, 0x1

    .line 3776
    .local v0, "p":J
    :goto_20
    const/4 v2, 0x1

    if-le p2, v2, :cond_2f

    .line 3777
    and-int/lit8 v2, p2, 0x1

    if-eqz v2, :cond_28

    .line 3778
    mul-long/2addr v0, p0

    .line 3780
    :cond_28
    invoke-static {p0, p1, p0, p1}, Ljava/lang/Math;->multiplyExact(JJ)J

    move-result-wide p0

    .line 3781
    ushr-int/lit8 p2, p2, 0x1

    goto :goto_20

    .line 3783
    :cond_2f
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->multiplyExact(JJ)J

    move-result-wide v2

    return-wide v2

    .line 3769
    .end local v0    # "p":J
    :goto_34
    return-wide p0

    .line 3763
    :cond_35
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "negative exponent"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static greylist-max-o powerOfTwoD(I)D
    .registers 3
    .param p0, "n"    # I

    .line 3602
    nop

    .line 3603
    invoke-static {p0}, Ljava/lang/Math;->primPowerOfTwoD(I)D

    move-result-wide v0

    return-wide v0
.end method

.method static greylist-max-o powerOfTwoF(I)F
    .registers 3
    .param p0, "n"    # I

    .line 3618
    nop

    .line 3619
    add-int/lit8 v0, p0, 0x7f

    shl-int/lit8 v0, v0, 0x17

    const/high16 v1, 0x7f800000    # Float.POSITIVE_INFINITY

    and-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method private static blacklist primPowerOfTwoD(I)D
    .registers 4
    .param p0, "n"    # I

    .line 3611
    add-int/lit16 v0, p0, 0x3ff

    int-to-long v0, v0

    const/16 v2, 0x34

    shl-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public static whitelist test-api random()D
    .registers 2

    .line 1017
    sget-object v0, Ljava/lang/Math$RandomNumberGeneratorHolder;->randomNumberGenerator:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public static greylist-max-o randomIntInternal()I
    .registers 1

    .line 1037
    sget-object v0, Ljava/lang/Math$RandomNumberGeneratorHolder;->randomNumberGenerator:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    return v0
.end method

.method public static greylist-max-o randomLongInternal()J
    .registers 2

    .line 1045
    sget-object v0, Ljava/lang/Math$RandomNumberGeneratorHolder;->randomNumberGenerator:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public static native whitelist test-api rint(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static whitelist test-api round(F)I
    .registers 6
    .param p0, "a"    # F

    .line 900
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    .line 901
    .local v0, "intBits":I
    const/high16 v1, 0x7f800000    # Float.POSITIVE_INFINITY

    and-int/2addr v1, v0

    shr-int/lit8 v1, v1, 0x17

    .line 903
    .local v1, "biasedExp":I
    rsub-int v2, v1, 0x95

    .line 905
    .local v2, "shift":I
    and-int/lit8 v3, v2, -0x20

    if-nez v3, :cond_20

    .line 907
    const v3, 0x7fffff

    and-int/2addr v3, v0

    const/high16 v4, 0x800000

    or-int/2addr v3, v4

    .line 909
    .local v3, "r":I
    if-gez v0, :cond_19

    .line 910
    neg-int v3, v3

    .line 918
    :cond_19
    shr-int v4, v3, v2

    add-int/lit8 v4, v4, 0x1

    shr-int/lit8 v4, v4, 0x1

    return v4

    .line 924
    .end local v3    # "r":I
    :cond_20
    float-to-int v3, p0

    return v3
.end method

.method public static whitelist test-api round(D)J
    .registers 14
    .param p0, "a"    # D

    .line 950
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    .line 951
    .local v0, "longBits":J
    const-wide/high16 v2, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    and-long/2addr v2, v0

    const/16 v4, 0x34

    shr-long/2addr v2, v4

    .line 953
    .local v2, "biasedExp":J
    const-wide/16 v4, 0x432

    sub-long/2addr v4, v2

    .line 955
    .local v4, "shift":J
    const-wide/16 v6, -0x40

    and-long/2addr v6, v4

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-nez v6, :cond_2d

    .line 957
    const-wide v6, 0xfffffffffffffL

    and-long/2addr v6, v0

    const-wide/high16 v10, 0x10000000000000L

    or-long/2addr v6, v10

    .line 959
    .local v6, "r":J
    cmp-long v8, v0, v8

    if-gez v8, :cond_24

    .line 960
    neg-long v6, v6

    .line 968
    :cond_24
    long-to-int v8, v4

    shr-long v8, v6, v8

    const-wide/16 v10, 0x1

    add-long/2addr v8, v10

    const/4 v10, 0x1

    shr-long/2addr v8, v10

    return-wide v8

    .line 974
    .end local v6    # "r":J
    :cond_2d
    double-to-long v6, p0

    return-wide v6
.end method

.method public static whitelist test-api scalb(DI)D
    .registers 8
    .param p0, "d"    # D
    .param p2, "scaleFactor"    # I

    .line 3526
    const/16 v0, -0x3ff

    if-le p2, v0, :cond_30

    .line 3527
    const/16 v0, 0x3ff

    if-gt p2, v0, :cond_e

    .line 3528
    invoke-static {p2}, Ljava/lang/Math;->primPowerOfTwoD(I)D

    move-result-wide v0

    mul-double/2addr v0, p0

    return-wide v0

    .line 3530
    :cond_e
    const/16 v0, 0x7fe

    const-wide/high16 v1, 0x7fe0000000000000L    # 8.98846567431158E307

    if-gt p2, v0, :cond_1d

    .line 3531
    add-int/lit16 v0, p2, -0x3ff

    invoke-static {v0}, Ljava/lang/Math;->primPowerOfTwoD(I)D

    move-result-wide v3

    mul-double/2addr v3, p0

    mul-double/2addr v3, v1

    return-wide v3

    .line 3533
    :cond_1d
    const/16 v0, 0x832

    if-ge p2, v0, :cond_2b

    .line 3534
    add-int/lit16 v0, p2, -0x7fe

    invoke-static {v0}, Ljava/lang/Math;->primPowerOfTwoD(I)D

    move-result-wide v3

    mul-double/2addr v3, p0

    mul-double/2addr v3, v1

    mul-double/2addr v3, v1

    return-wide v3

    .line 3536
    :cond_2b
    mul-double v3, p0, v1

    mul-double/2addr v3, v1

    mul-double/2addr v3, v1

    return-wide v3

    .line 3538
    :cond_30
    const/16 v0, -0x7fe

    const-wide/high16 v1, 0x8000000000000L

    if-le p2, v0, :cond_3f

    .line 3539
    add-int/lit16 v0, p2, 0x3ff

    invoke-static {v0}, Ljava/lang/Math;->primPowerOfTwoD(I)D

    move-result-wide v3

    mul-double/2addr v3, p0

    mul-double/2addr v3, v1

    return-wide v3

    .line 3541
    :cond_3f
    const/16 v0, -0x833

    if-le p2, v0, :cond_4d

    .line 3542
    add-int/lit16 v0, p2, 0x7fe

    invoke-static {v0}, Ljava/lang/Math;->primPowerOfTwoD(I)D

    move-result-wide v3

    mul-double/2addr v3, p0

    mul-double/2addr v3, v1

    mul-double/2addr v3, v1

    return-wide v3

    .line 3544
    :cond_4d
    const-wide/16 v0, 0x1

    mul-double v2, p0, v0

    mul-double/2addr v2, v0

    return-wide v2
.end method

.method public static whitelist test-api scalb(FI)F
    .registers 7
    .param p0, "f"    # F
    .param p1, "scaleFactor"    # I

    .line 3582
    const/16 v0, 0x116

    .line 3586
    .local v0, "MAX_SCALE":I
    const/16 v1, 0x116

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v2, -0x116

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 3595
    float-to-double v1, p0

    invoke-static {p1}, Ljava/lang/Math;->powerOfTwoD(I)D

    move-result-wide v3

    mul-double/2addr v1, v3

    double-to-float v1, v1

    return v1
.end method

.method public static greylist-max-o setRandomSeedInternal(J)V
    .registers 3
    .param p0, "seed"    # J

    .line 1029
    sget-object v0, Ljava/lang/Math$RandomNumberGeneratorHolder;->randomNumberGenerator:Ljava/util/Random;

    invoke-virtual {v0, p0, p1}, Ljava/util/Random;->setSeed(J)V

    .line 1030
    return-void
.end method

.method public static whitelist test-api signum(D)D
    .registers 6
    .param p0, "d"    # D

    .line 2777
    const-wide/16 v0, 0x0

    cmpl-double v0, p0, v0

    if-eqz v0, :cond_c

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_1c

    .line 2780
    :cond_d
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    and-long/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    or-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0

    .line 2778
    :goto_1c
    return-wide p0
.end method

.method public static whitelist test-api signum(F)F
    .registers 3
    .param p0, "f"    # F

    .line 2807
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-eqz v0, :cond_b

    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_c

    :cond_b
    goto :goto_1b

    .line 2810
    :cond_c
    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    const/high16 v1, -0x80000000

    and-int/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    or-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0

    .line 2808
    :goto_1b
    return p0
.end method

.method public static native whitelist test-api sin(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api sinh(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api sqrt(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static whitelist test-api subtractExact(II)I
    .registers 5
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 1100
    sub-int v0, p0, p1

    .line 1103
    .local v0, "r":I
    xor-int v1, p0, p1

    xor-int v2, p0, v0

    and-int/2addr v1, v2

    if-ltz v1, :cond_a

    .line 1106
    return v0

    .line 1104
    :cond_a
    new-instance v1, Ljava/lang/ArithmeticException;

    const-string v2, "integer overflow"

    invoke-direct {v1, v2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static whitelist test-api subtractExact(JJ)J
    .registers 10
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 1121
    sub-long v0, p0, p2

    .line 1124
    .local v0, "r":J
    xor-long v2, p0, p2

    xor-long v4, p0, v0

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_e

    .line 1127
    return-wide v0

    .line 1125
    :cond_e
    new-instance v2, Ljava/lang/ArithmeticException;

    const-string v3, "long overflow"

    invoke-direct {v2, v3}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static native whitelist test-api tan(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native whitelist test-api tanh(D)D
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static whitelist test-api toDegrees(D)D
    .registers 4
    .param p0, "angrad"    # D

    .line 359
    const-wide v0, 0x404ca5dc1a63c1f8L    # 57.29577951308232

    mul-double/2addr v0, p0

    return-wide v0
.end method

.method public static whitelist test-api toIntExact(J)I
    .registers 4
    .param p0, "value"    # J

    .line 1522
    long-to-int v0, p0

    int-to-long v0, v0

    cmp-long v0, v0, p0

    if-nez v0, :cond_8

    .line 1525
    long-to-int v0, p0

    return v0

    .line 1523
    :cond_8
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "integer overflow"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api toRadians(D)D
    .registers 4
    .param p0, "angdeg"    # D

    .line 343
    const-wide v0, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double/2addr v0, p0

    return-wide v0
.end method

.method public static whitelist test-api ulp(D)D
    .registers 6
    .param p0, "d"    # D

    .line 2686
    invoke-static {p0, p1}, Ljava/lang/Math;->getExponent(D)I

    move-result v0

    .line 2688
    .local v0, "exp":I
    sparse-switch v0, :sswitch_data_26

    .line 2692
    nop

    .line 2695
    add-int/lit8 v0, v0, -0x34

    .line 2696
    const/16 v1, -0x3fe

    if-lt v0, v1, :cond_13

    .line 2697
    invoke-static {v0}, Ljava/lang/Math;->powerOfTwoD(I)D

    move-result-wide v1

    goto :goto_25

    .line 2702
    :cond_13
    add-int/lit16 v1, v0, 0x432

    const-wide/16 v2, 0x1

    shl-long v1, v2, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v1

    goto :goto_25

    .line 2689
    :sswitch_1e
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    goto :goto_25

    .line 2690
    :sswitch_23
    const-wide/16 v1, 0x1

    .line 2688
    :goto_25
    return-wide v1

    :sswitch_data_26
    .sparse-switch
        -0x3ff -> :sswitch_23
        0x400 -> :sswitch_1e
    .end sparse-switch
.end method

.method public static whitelist test-api ulp(F)F
    .registers 4
    .param p0, "f"    # F

    .line 2733
    invoke-static {p0}, Ljava/lang/Math;->getExponent(F)I

    move-result v0

    .line 2735
    .local v0, "exp":I
    sparse-switch v0, :sswitch_data_24

    .line 2739
    nop

    .line 2742
    add-int/lit8 v0, v0, -0x17

    .line 2743
    const/16 v1, -0x7e

    if-lt v0, v1, :cond_13

    .line 2744
    invoke-static {v0}, Ljava/lang/Math;->powerOfTwoF(I)F

    move-result v1

    goto :goto_23

    .line 2749
    :cond_13
    add-int/lit16 v1, v0, 0x95

    const/4 v2, 0x1

    shl-int v1, v2, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    goto :goto_23

    .line 2736
    :sswitch_1d
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    goto :goto_23

    .line 2737
    :sswitch_22
    const/4 v1, 0x1

    .line 2735
    :goto_23
    return v1

    :sswitch_data_24
    .sparse-switch
        -0x7f -> :sswitch_22
        0x80 -> :sswitch_1d
    .end sparse-switch
.end method

.method public static blacklist unsignedMultiplyExact(II)I
    .registers 8
    .param p0, "x"    # I
    .param p1, "y"    # I

    .line 3635
    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    int-to-long v4, p1

    and-long/2addr v2, v4

    mul-long/2addr v0, v2

    .line 3636
    .local v0, "r":J
    const/16 v2, 0x20

    ushr-long v2, v0, v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_16

    .line 3639
    long-to-int v2, v0

    return v2

    .line 3637
    :cond_16
    new-instance v2, Ljava/lang/ArithmeticException;

    const-string v3, "unsigned integer overflow"

    invoke-direct {v2, v3}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static blacklist unsignedMultiplyExact(JI)J
    .registers 7
    .param p0, "x"    # J
    .param p2, "y"    # I

    .line 3653
    int-to-long v0, p2

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->unsignedMultiplyExact(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static blacklist unsignedMultiplyExact(JJ)J
    .registers 10
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 3667
    mul-long v0, p0, p2

    .line 3668
    .local v0, "l":J
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math$$ExternalSyntheticBackport1;->m(JJ)J

    move-result-wide v2

    .line 3669
    .local v2, "h":J
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-nez v4, :cond_d

    .line 3670
    return-wide v0

    .line 3672
    :cond_d
    new-instance v4, Ljava/lang/ArithmeticException;

    const-string v5, "unsigned long overflow"

    invoke-direct {v4, v5}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v4
.end method

.method public static whitelist test-api unsignedMultiplyHigh(JJ)J
    .registers 9
    .param p0, "x"    # J
    .param p2, "y"    # J

    .line 1581
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->multiplyHigh(JJ)J

    move-result-wide v0

    .line 1582
    .local v0, "result":J
    const/16 v2, 0x3f

    shr-long v3, p0, v2

    and-long/2addr v3, p2

    add-long/2addr v0, v3

    .line 1583
    shr-long v2, p2, v2

    and-long/2addr v2, p0

    add-long/2addr v0, v2

    .line 1584
    return-wide v0
.end method

.method public static blacklist unsignedPowExact(II)I
    .registers 5
    .param p0, "x"    # I
    .param p1, "n"    # I

    .line 3727
    if-ltz p1, :cond_20

    .line 3730
    const/4 v0, 0x1

    if-nez p1, :cond_6

    .line 3731
    return v0

    .line 3733
    :cond_6
    if-eqz p0, :cond_a

    if-ne p0, v0, :cond_b

    :cond_a
    goto :goto_1f

    .line 3737
    :cond_b
    const/4 v1, 0x1

    .line 3738
    .local v1, "p":I
    :goto_c
    if-le p1, v0, :cond_1a

    .line 3739
    and-int/lit8 v2, p1, 0x1

    if-eqz v2, :cond_13

    .line 3740
    mul-int/2addr v1, p0

    .line 3742
    :cond_13
    invoke-static {p0, p0}, Ljava/lang/Math;->unsignedMultiplyExact(II)I

    move-result p0

    .line 3743
    ushr-int/lit8 p1, p1, 0x1

    goto :goto_c

    .line 3745
    :cond_1a
    invoke-static {v1, p0}, Ljava/lang/Math;->unsignedMultiplyExact(II)I

    move-result v0

    return v0

    .line 3734
    .end local v1    # "p":I
    :goto_1f
    return p0

    .line 3728
    :cond_20
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "negative exponent"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist unsignedPowExact(JI)J
    .registers 7
    .param p0, "x"    # J
    .param p2, "n"    # I

    .line 3799
    if-ltz p2, :cond_29

    .line 3802
    const-wide/16 v0, 0x1

    if-nez p2, :cond_7

    .line 3803
    return-wide v0

    .line 3811
    :cond_7
    const-wide/16 v2, 0x0

    cmp-long v2, p0, v2

    if-eqz v2, :cond_11

    cmp-long v0, p0, v0

    if-nez v0, :cond_12

    :cond_11
    goto :goto_28

    .line 3830
    :cond_12
    const-wide/16 v0, 0x1

    .line 3831
    .local v0, "p":J
    :goto_14
    const/4 v2, 0x1

    if-le p2, v2, :cond_23

    .line 3832
    and-int/lit8 v2, p2, 0x1

    if-eqz v2, :cond_1c

    .line 3840
    mul-long/2addr v0, p0

    .line 3842
    :cond_1c
    invoke-static {p0, p1, p0, p1}, Ljava/lang/Math;->unsignedMultiplyExact(JJ)J

    move-result-wide p0

    .line 3843
    ushr-int/lit8 p2, p2, 0x1

    goto :goto_14

    .line 3845
    :cond_23
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->unsignedMultiplyExact(JJ)J

    move-result-wide v2

    return-wide v2

    .line 3812
    .end local v0    # "p":J
    :goto_28
    return-wide p0

    .line 3800
    :cond_29
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "negative exponent"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
