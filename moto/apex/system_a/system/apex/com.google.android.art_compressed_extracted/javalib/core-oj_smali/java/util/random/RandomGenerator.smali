.class public interface abstract Ljava/util/random/RandomGenerator;
.super Ljava/lang/Object;
.source "RandomGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/util/random/RandomGenerator$ArbitrarilyJumpableGenerator;,
        Ljava/util/random/RandomGenerator$LeapableGenerator;,
        Ljava/util/random/RandomGenerator$JumpableGenerator;,
        Ljava/util/random/RandomGenerator$SplittableGenerator;,
        Ljava/util/random/RandomGenerator$StreamableGenerator;
    }
.end annotation


# direct methods
.method public static synthetic blacklist $r8$lambda$ZAs5yE5bvn60cGYhhFXsLpEilM8(Ljava/util/random/RandomGenerator;II)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Ljava/util/random/RandomGenerator;->lambda$ints$2(II)I

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$ZhU5sBO3b66tRebKIG2ucM4u70g(Ljava/util/random/RandomGenerator;DD)D
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Ljava/util/random/RandomGenerator;->lambda$doubles$0(DD)D

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic blacklist $r8$lambda$nJRVtbFAlMmZsoMjGCxsEi7qaUk(Ljava/util/random/RandomGenerator;JJ)J
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Ljava/util/random/RandomGenerator;->lambda$longs$3(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method public static synthetic blacklist $r8$lambda$uCo_3M-Toa-8Skfn3MsPb7W3TVM(Ljava/util/random/RandomGenerator;JJD)D
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Ljava/util/random/RandomGenerator;->lambda$equiDoubles$1(JJD)D

    move-result-wide p0

    return-wide p0
.end method

.method public static whitelist test-api getDefault()Ljava/util/random/RandomGenerator;
    .registers 1

    .line 140
    const-string v0, "L32X64MixRandom"

    invoke-static {v0}, Ljava/util/random/RandomGenerator;->of(Ljava/lang/String;)Ljava/util/random/RandomGenerator;

    move-result-object v0

    return-object v0
.end method

.method private synthetic blacklist lambda$doubles$0(DD)D
    .registers 7
    .param p1, "randomNumberOrigin"    # D
    .param p3, "randomNumberBound"    # D

    .line 204
    invoke-interface {p0, p1, p2, p3, p4}, Ljava/util/random/RandomGenerator;->nextDouble(DD)D

    move-result-wide v0

    return-wide v0
.end method

.method private synthetic blacklist lambda$equiDoubles$1(JJD)D
    .registers 9
    .param p1, "kl"    # J
    .param p3, "n"    # J
    .param p5, "delta"    # D

    .line 421
    invoke-interface {p0, p3, p4}, Ljava/util/random/RandomGenerator;->nextLong(J)J

    move-result-wide v0

    add-long/2addr v0, p1

    long-to-double v0, v0

    mul-double/2addr v0, p5

    return-wide v0
.end method

.method private synthetic blacklist lambda$ints$2(II)I
    .registers 4
    .param p1, "randomNumberOrigin"    # I
    .param p2, "randomNumberBound"    # I

    .line 465
    invoke-interface {p0, p1, p2}, Ljava/util/random/RandomGenerator;->nextInt(II)I

    move-result v0

    return v0
.end method

.method private synthetic blacklist lambda$longs$3(JJ)J
    .registers 7
    .param p1, "randomNumberOrigin"    # J
    .param p3, "randomNumberBound"    # J

    .line 556
    invoke-interface {p0, p1, p2, p3, p4}, Ljava/util/random/RandomGenerator;->nextLong(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public static whitelist test-api of(Ljava/lang/String;)Ljava/util/random/RandomGenerator;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 123
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    const-class v0, Ljava/util/random/RandomGenerator;

    invoke-static {p0, v0}, Ljava/util/random/RandomGeneratorFactory;->of(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/random/RandomGenerator;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public whitelist test-api doubles()Ljava/util/stream/DoubleStream;
    .registers 2

    .line 176
    new-instance v0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda4;-><init>(Ljava/util/random/RandomGenerator;)V

    invoke-static {v0}, Ljava/util/stream/DoubleStream;->generate(Ljava/util/function/DoubleSupplier;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->sequential()Ljava/util/stream/DoubleStream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api doubles(DD)Ljava/util/stream/DoubleStream;
    .registers 11
    .param p1, "randomNumberOrigin"    # D
    .param p3, "randomNumberBound"    # D

    .line 202
    invoke-static {p1, p2, p3, p4}, Ljdk/internal/util/random/RandomSupport;->checkRange(DD)V

    .line 204
    new-instance v0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda2;

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    .end local p1    # "randomNumberOrigin":D
    .end local p3    # "randomNumberBound":D
    .local v2, "randomNumberOrigin":D
    .local v4, "randomNumberBound":D
    invoke-direct/range {v0 .. v5}, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda2;-><init>(Ljava/util/random/RandomGenerator;DD)V

    invoke-static {v0}, Ljava/util/stream/DoubleStream;->generate(Ljava/util/function/DoubleSupplier;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/DoubleStream;->sequential()Ljava/util/stream/DoubleStream;

    move-result-object p1

    return-object p1
.end method

.method public whitelist test-api doubles(J)Ljava/util/stream/DoubleStream;
    .registers 4
    .param p1, "streamSize"    # J

    .line 222
    invoke-static {p1, p2}, Ljdk/internal/util/random/RandomSupport;->checkStreamSize(J)V

    .line 224
    invoke-interface {p0}, Ljava/util/random/RandomGenerator;->doubles()Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/stream/DoubleStream;->limit(J)Ljava/util/stream/DoubleStream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api doubles(JDD)Ljava/util/stream/DoubleStream;
    .registers 8
    .param p1, "streamSize"    # J
    .param p3, "randomNumberOrigin"    # D
    .param p5, "randomNumberBound"    # D

    .line 250
    invoke-static {p1, p2}, Ljdk/internal/util/random/RandomSupport;->checkStreamSize(J)V

    .line 251
    invoke-static {p3, p4, p5, p6}, Ljdk/internal/util/random/RandomSupport;->checkRange(DD)V

    .line 253
    invoke-interface {p0, p3, p4, p5, p6}, Ljava/util/random/RandomGenerator;->doubles(DD)Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/stream/DoubleStream;->limit(J)Ljava/util/stream/DoubleStream;

    move-result-object v0

    return-object v0
.end method

.method public blacklist equiDoubles(DDZZ)Ljava/util/stream/DoubleStream;
    .registers 29
    .param p1, "left"    # D
    .param p3, "right"    # D
    .param p5, "isLeftIncluded"    # Z
    .param p6, "isRightIncluded"    # Z

    .line 300
    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    move/from16 v4, p6

    const-wide/high16 v5, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    cmpg-double v5, v5, v0

    if-gez v5, :cond_a2

    const-wide/high16 v5, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpg-double v5, v2, v5

    if-gez v5, :cond_a2

    .line 302
    if-eqz p5, :cond_16

    move-wide v5, v0

    goto :goto_1a

    :cond_16
    invoke-static {v0, v1}, Ljava/lang/Math;->nextUp(D)D

    move-result-wide v5

    .line 303
    :goto_1a
    if-eqz v4, :cond_1e

    move-wide v7, v2

    goto :goto_22

    :cond_1e
    invoke-static {v2, v3}, Ljava/lang/Math;->nextDown(D)D

    move-result-wide v7

    :goto_22
    cmpg-double v5, v5, v7

    if-gtz v5, :cond_a2

    .line 332
    neg-double v5, v2

    cmpg-double v5, v0, v5

    const-wide/16 v6, 0x1

    const-wide/16 v8, 0x1

    const-wide/16 v10, 0x0

    if-gtz v5, :cond_61

    .line 403
    invoke-static {v0, v1}, Ljava/lang/Math;->nextUp(D)D

    move-result-wide v12

    sub-double/2addr v12, v0

    .line 404
    .local v12, "delta":D
    div-double v14, v2, v12

    .line 405
    .local v14, "rd":D
    cmpl-double v5, v14, v10

    if-nez v5, :cond_40

    cmpl-double v5, v2, v10

    if-nez v5, :cond_41

    :cond_40
    goto :goto_46

    :cond_41
    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->copySign(DD)D

    move-result-wide v8

    goto :goto_47

    :goto_46
    move-wide v8, v14

    .line 406
    .local v8, "crd":D
    :goto_47
    if-eqz v4, :cond_50

    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-long v10, v10

    add-long/2addr v10, v6

    goto :goto_55

    :cond_50
    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-long v10, v5

    .line 407
    .local v10, "kr":J
    :goto_55
    div-double v5, v0, v12

    double-to-long v5, v5

    xor-int/lit8 v7, p5, 0x1

    int-to-long v2, v7

    add-long/2addr v5, v2

    .line 408
    .end local v8    # "crd":D
    .end local v14    # "rd":D
    .local v5, "kl":J
    move-wide/from16 v16, v5

    move-wide/from16 v20, v12

    goto :goto_90

    .line 414
    .end local v5    # "kl":J
    .end local v10    # "kr":J
    .end local v12    # "delta":D
    :cond_61
    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->nextDown(D)D

    move-result-wide v2

    sub-double v12, p3, v2

    .line 415
    .restart local v12    # "delta":D
    div-double v2, v0, v12

    .line 416
    .local v2, "ld":D
    cmpl-double v5, v2, v10

    if-nez v5, :cond_71

    cmpl-double v5, v0, v10

    if-nez v5, :cond_72

    :cond_71
    goto :goto_77

    :cond_72
    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->copySign(DD)D

    move-result-wide v8

    goto :goto_78

    :goto_77
    move-wide v8, v2

    .line 417
    .local v8, "cld":D
    :goto_78
    if-eqz p5, :cond_80

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-long v5, v5

    goto :goto_87

    :cond_80
    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    move-result-wide v10

    double-to-long v10, v10

    add-long v5, v10, v6

    .line 418
    .restart local v5    # "kl":J
    :goto_87
    div-double v10, p3, v12

    double-to-long v10, v10

    int-to-long v14, v4

    add-long/2addr v10, v14

    move-wide/from16 v16, v5

    move-wide/from16 v20, v12

    .line 420
    .end local v2    # "ld":D
    .end local v5    # "kl":J
    .end local v8    # "cld":D
    .end local v12    # "delta":D
    .restart local v10    # "kr":J
    .local v16, "kl":J
    .local v20, "delta":D
    :goto_90
    sub-long v18, v10, v16

    .line 421
    .local v18, "n":J
    new-instance v14, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda0;

    move-object/from16 v15, p0

    invoke-direct/range {v14 .. v21}, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda0;-><init>(Ljava/util/random/RandomGenerator;JJD)V

    invoke-static {v14}, Ljava/util/stream/DoubleStream;->generate(Ljava/util/function/DoubleSupplier;)Ljava/util/stream/DoubleStream;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/stream/DoubleStream;->sequential()Ljava/util/stream/DoubleStream;

    move-result-object v2

    return-object v2

    .line 304
    .end local v10    # "kr":J
    .end local v16    # "kl":J
    .end local v18    # "n":J
    .end local v20    # "delta":D
    :cond_a2
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "the boundaries must be finite and the interval must not be empty"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public whitelist test-api ints()Ljava/util/stream/IntStream;
    .registers 2

    .line 438
    new-instance v0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda6;-><init>(Ljava/util/random/RandomGenerator;)V

    invoke-static {v0}, Ljava/util/stream/IntStream;->generate(Ljava/util/function/IntSupplier;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->sequential()Ljava/util/stream/IntStream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api ints(II)Ljava/util/stream/IntStream;
    .registers 4
    .param p1, "randomNumberOrigin"    # I
    .param p2, "randomNumberBound"    # I

    .line 463
    invoke-static {p1, p2}, Ljdk/internal/util/random/RandomSupport;->checkRange(II)V

    .line 465
    new-instance v0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p2}, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda3;-><init>(Ljava/util/random/RandomGenerator;II)V

    invoke-static {v0}, Ljava/util/stream/IntStream;->generate(Ljava/util/function/IntSupplier;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->sequential()Ljava/util/stream/IntStream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api ints(J)Ljava/util/stream/IntStream;
    .registers 4
    .param p1, "streamSize"    # J

    .line 483
    invoke-static {p1, p2}, Ljdk/internal/util/random/RandomSupport;->checkStreamSize(J)V

    .line 485
    invoke-interface {p0}, Ljava/util/random/RandomGenerator;->ints()Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/stream/IntStream;->limit(J)Ljava/util/stream/IntStream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api ints(JII)Ljava/util/stream/IntStream;
    .registers 6
    .param p1, "streamSize"    # J
    .param p3, "randomNumberOrigin"    # I
    .param p4, "randomNumberBound"    # I

    .line 509
    invoke-static {p1, p2}, Ljdk/internal/util/random/RandomSupport;->checkStreamSize(J)V

    .line 510
    invoke-static {p3, p4}, Ljdk/internal/util/random/RandomSupport;->checkRange(II)V

    .line 512
    invoke-interface {p0, p3, p4}, Ljava/util/random/RandomGenerator;->ints(II)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/stream/IntStream;->limit(J)Ljava/util/stream/IntStream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api isDeprecated()Z
    .registers 3

    .line 159
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Deprecated;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api longs()Ljava/util/stream/LongStream;
    .registers 2

    .line 529
    new-instance v0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda1;-><init>(Ljava/util/random/RandomGenerator;)V

    invoke-static {v0}, Ljava/util/stream/LongStream;->generate(Ljava/util/function/LongSupplier;)Ljava/util/stream/LongStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/LongStream;->sequential()Ljava/util/stream/LongStream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api longs(J)Ljava/util/stream/LongStream;
    .registers 4
    .param p1, "streamSize"    # J

    .line 574
    invoke-static {p1, p2}, Ljdk/internal/util/random/RandomSupport;->checkStreamSize(J)V

    .line 576
    invoke-interface {p0}, Ljava/util/random/RandomGenerator;->longs()Ljava/util/stream/LongStream;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/stream/LongStream;->limit(J)Ljava/util/stream/LongStream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api longs(JJ)Ljava/util/stream/LongStream;
    .registers 11
    .param p1, "randomNumberOrigin"    # J
    .param p3, "randomNumberBound"    # J

    .line 554
    invoke-static {p1, p2, p3, p4}, Ljdk/internal/util/random/RandomSupport;->checkRange(JJ)V

    .line 556
    new-instance v0, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda5;

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    .end local p1    # "randomNumberOrigin":J
    .end local p3    # "randomNumberBound":J
    .local v2, "randomNumberOrigin":J
    .local v4, "randomNumberBound":J
    invoke-direct/range {v0 .. v5}, Ljava/util/random/RandomGenerator$$ExternalSyntheticLambda5;-><init>(Ljava/util/random/RandomGenerator;JJ)V

    invoke-static {v0}, Ljava/util/stream/LongStream;->generate(Ljava/util/function/LongSupplier;)Ljava/util/stream/LongStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/LongStream;->sequential()Ljava/util/stream/LongStream;

    move-result-object p1

    return-object p1
.end method

.method public whitelist test-api longs(JJJ)Ljava/util/stream/LongStream;
    .registers 8
    .param p1, "streamSize"    # J
    .param p3, "randomNumberOrigin"    # J
    .param p5, "randomNumberBound"    # J

    .line 600
    invoke-static {p1, p2}, Ljdk/internal/util/random/RandomSupport;->checkStreamSize(J)V

    .line 601
    invoke-static {p3, p4, p5, p6}, Ljdk/internal/util/random/RandomSupport;->checkRange(JJ)V

    .line 603
    invoke-interface {p0, p3, p4, p5, p6}, Ljava/util/random/RandomGenerator;->longs(JJ)Ljava/util/stream/LongStream;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/stream/LongStream;->limit(J)Ljava/util/stream/LongStream;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api nextBoolean()Z
    .registers 2

    .line 621
    invoke-interface {p0}, Ljava/util/random/RandomGenerator;->nextInt()I

    move-result v0

    if-gez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public whitelist test-api nextBytes([B)V
    .registers 11
    .param p1, "bytes"    # [B

    .line 651
    const/4 v0, 0x0

    .line 652
    .local v0, "i":I
    array-length v1, p1

    .line 653
    .local v1, "len":I
    shr-int/lit8 v2, v1, 0x3

    .local v2, "words":I
    :goto_4
    add-int/lit8 v3, v2, -0x1

    .end local v2    # "words":I
    .local v3, "words":I
    const/16 v4, 0x8

    if-lez v2, :cond_21

    .line 654
    invoke-interface {p0}, Ljava/util/random/RandomGenerator;->nextLong()J

    move-result-wide v5

    .line 655
    .local v5, "rnd":J
    const/16 v2, 0x8

    .local v2, "n":I
    :goto_10
    add-int/lit8 v7, v2, -0x1

    .end local v2    # "n":I
    .local v7, "n":I
    if-lez v2, :cond_1e

    .line 656
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "i":I
    .local v2, "i":I
    long-to-int v8, v5

    int-to-byte v8, v8

    aput-byte v8, p1, v0

    .line 655
    ushr-long/2addr v5, v4

    move v0, v2

    move v2, v7

    goto :goto_10

    .end local v2    # "i":I
    .restart local v0    # "i":I
    :cond_1e
    nop

    .line 657
    .end local v5    # "rnd":J
    .end local v7    # "n":I
    move v2, v3

    goto :goto_4

    .line 653
    :cond_21
    nop

    .line 658
    .end local v3    # "words":I
    if-ge v0, v1, :cond_33

    .line 659
    invoke-interface {p0}, Ljava/util/random/RandomGenerator;->nextLong()J

    move-result-wide v2

    .local v2, "rnd":J
    :goto_28
    if-ge v0, v1, :cond_33

    .line 660
    add-int/lit8 v5, v0, 0x1

    .end local v0    # "i":I
    .local v5, "i":I
    long-to-int v6, v2

    int-to-byte v6, v6

    aput-byte v6, p1, v0

    .line 659
    ushr-long/2addr v2, v4

    move v0, v5

    goto :goto_28

    .line 661
    .end local v2    # "rnd":J
    .end local v5    # "i":I
    .restart local v0    # "i":I
    :cond_33
    return-void
.end method

.method public whitelist test-api nextDouble()D
    .registers 5

    .line 736
    invoke-interface {p0}, Ljava/util/random/RandomGenerator;->nextLong()J

    move-result-wide v0

    const/16 v2, 0xb

    ushr-long/2addr v0, v2

    long-to-double v0, v0

    const-wide/high16 v2, 0x3ca0000000000000L

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method public whitelist test-api nextDouble(D)D
    .registers 5
    .param p1, "bound"    # D

    .line 758
    invoke-static {p1, p2}, Ljdk/internal/util/random/RandomSupport;->checkBound(D)V

    .line 760
    invoke-static {p0, p1, p2}, Ljdk/internal/util/random/RandomSupport;->boundedNextDouble(Ljava/util/random/RandomGenerator;D)D

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist test-api nextDouble(DD)D
    .registers 7
    .param p1, "origin"    # D
    .param p3, "bound"    # D

    .line 783
    invoke-static {p1, p2, p3, p4}, Ljdk/internal/util/random/RandomSupport;->checkRange(DD)V

    .line 785
    invoke-static {p0, p1, p2, p3, p4}, Ljdk/internal/util/random/RandomSupport;->boundedNextDouble(Ljava/util/random/RandomGenerator;DD)D

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist test-api nextExponential()D
    .registers 3

    .line 962
    invoke-static {p0}, Ljdk/internal/util/random/RandomSupport;->computeNextExponential(Ljava/util/random/RandomGenerator;)D

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist test-api nextFloat()F
    .registers 3

    .line 673
    invoke-interface {p0}, Ljava/util/random/RandomGenerator;->nextInt()I

    move-result v0

    ushr-int/lit8 v0, v0, 0x8

    int-to-float v0, v0

    const/high16 v1, 0x33800000

    mul-float/2addr v0, v1

    return v0
.end method

.method public whitelist test-api nextFloat(F)F
    .registers 3
    .param p1, "bound"    # F

    .line 695
    invoke-static {p1}, Ljdk/internal/util/random/RandomSupport;->checkBound(F)V

    .line 697
    invoke-static {p0, p1}, Ljdk/internal/util/random/RandomSupport;->boundedNextFloat(Ljava/util/random/RandomGenerator;F)F

    move-result v0

    return v0
.end method

.method public whitelist test-api nextFloat(FF)F
    .registers 4
    .param p1, "origin"    # F
    .param p2, "bound"    # F

    .line 720
    invoke-static {p1, p2}, Ljdk/internal/util/random/RandomSupport;->checkRange(FF)V

    .line 722
    invoke-static {p0, p1, p2}, Ljdk/internal/util/random/RandomSupport;->boundedNextFloat(Ljava/util/random/RandomGenerator;FF)F

    move-result v0

    return v0
.end method

.method public whitelist test-api nextGaussian()D
    .registers 3

    .line 921
    invoke-static {p0}, Ljdk/internal/util/random/RandomSupport;->computeNextGaussian(Ljava/util/random/RandomGenerator;)D

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist test-api nextGaussian(DD)D
    .registers 7
    .param p1, "mean"    # D
    .param p3, "stddev"    # D

    .line 944
    const-wide/16 v0, 0x0

    cmpg-double v0, p3, v0

    if-ltz v0, :cond_d

    .line 946
    invoke-static {p0}, Ljdk/internal/util/random/RandomSupport;->computeNextGaussian(Ljava/util/random/RandomGenerator;)D

    move-result-wide v0

    mul-double/2addr v0, p3

    add-double/2addr v0, p1

    return-wide v0

    .line 944
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "standard deviation must be non-negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api nextInt()I
    .registers 4

    .line 797
    invoke-interface {p0}, Ljava/util/random/RandomGenerator;->nextLong()J

    move-result-wide v0

    const/16 v2, 0x20

    ushr-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public whitelist test-api nextInt(I)I
    .registers 3
    .param p1, "bound"    # I

    .line 819
    invoke-static {p1}, Ljdk/internal/util/random/RandomSupport;->checkBound(I)V

    .line 821
    invoke-static {p0, p1}, Ljdk/internal/util/random/RandomSupport;->boundedNextInt(Ljava/util/random/RandomGenerator;I)I

    move-result v0

    return v0
.end method

.method public whitelist test-api nextInt(II)I
    .registers 4
    .param p1, "origin"    # I
    .param p2, "bound"    # I

    .line 845
    invoke-static {p1, p2}, Ljdk/internal/util/random/RandomSupport;->checkRange(II)V

    .line 847
    invoke-static {p0, p1, p2}, Ljdk/internal/util/random/RandomSupport;->boundedNextInt(Ljava/util/random/RandomGenerator;II)I

    move-result v0

    return v0
.end method

.method public abstract whitelist test-api nextLong()J
.end method

.method public whitelist test-api nextLong(J)J
    .registers 5
    .param p1, "bound"    # J

    .line 876
    invoke-static {p1, p2}, Ljdk/internal/util/random/RandomSupport;->checkBound(J)V

    .line 878
    invoke-static {p0, p1, p2}, Ljdk/internal/util/random/RandomSupport;->boundedNextLong(Ljava/util/random/RandomGenerator;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist test-api nextLong(JJ)J
    .registers 7
    .param p1, "origin"    # J
    .param p3, "bound"    # J

    .line 902
    invoke-static {p1, p2, p3, p4}, Ljdk/internal/util/random/RandomSupport;->checkRange(JJ)V

    .line 904
    invoke-static {p0, p1, p2, p3, p4}, Ljdk/internal/util/random/RandomSupport;->boundedNextLong(Ljava/util/random/RandomGenerator;JJ)J

    move-result-wide v0

    return-wide v0
.end method
