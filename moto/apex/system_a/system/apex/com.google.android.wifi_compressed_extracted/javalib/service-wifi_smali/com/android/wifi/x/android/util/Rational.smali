.class public final Lcom/android/wifi/x/android/util/Rational;
.super Ljava/lang/Number;
.source "Rational.java"

# interfaces
.implements Ljava/lang/Comparable;


# static fields
.field public static final NEGATIVE_INFINITY:Lcom/android/wifi/x/android/util/Rational;

.field public static final NaN:Lcom/android/wifi/x/android/util/Rational;

.field public static final POSITIVE_INFINITY:Lcom/android/wifi/x/android/util/Rational;

.field public static final ZERO:Lcom/android/wifi/x/android/util/Rational;

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private final mDenominator:I

.field private final mNumerator:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 45
    new-instance v0, Lcom/android/wifi/x/android/util/Rational;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/android/wifi/x/android/util/Rational;-><init>(II)V

    sput-object v0, Lcom/android/wifi/x/android/util/Rational;->NaN:Lcom/android/wifi/x/android/util/Rational;

    .line 53
    new-instance v0, Lcom/android/wifi/x/android/util/Rational;

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lcom/android/wifi/x/android/util/Rational;-><init>(II)V

    sput-object v0, Lcom/android/wifi/x/android/util/Rational;->POSITIVE_INFINITY:Lcom/android/wifi/x/android/util/Rational;

    .line 61
    new-instance v0, Lcom/android/wifi/x/android/util/Rational;

    const/4 v3, -0x1

    invoke-direct {v0, v3, v1}, Lcom/android/wifi/x/android/util/Rational;-><init>(II)V

    sput-object v0, Lcom/android/wifi/x/android/util/Rational;->NEGATIVE_INFINITY:Lcom/android/wifi/x/android/util/Rational;

    .line 69
    new-instance v0, Lcom/android/wifi/x/android/util/Rational;

    invoke-direct {v0, v1, v2}, Lcom/android/wifi/x/android/util/Rational;-><init>(II)V

    sput-object v0, Lcom/android/wifi/x/android/util/Rational;->ZERO:Lcom/android/wifi/x/android/util/Rational;

    return-void
.end method

.method public constructor <init>(II)V
    .registers 5

    .line 108
    invoke-direct {p0}, Ljava/lang/Number;-><init>()V

    if-gez p2, :cond_7

    neg-int p1, p1

    neg-int p2, p2

    :cond_7
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_12

    if-lez p1, :cond_12

    .line 117
    iput v0, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    .line 118
    iput v1, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    return-void

    :cond_12
    if-nez p2, :cond_1c

    if-gez p1, :cond_1c

    const/4 p1, -0x1

    .line 120
    iput p1, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    .line 121
    iput v1, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    return-void

    :cond_1c
    if-nez p2, :cond_25

    if-nez p1, :cond_25

    .line 123
    iput v1, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    .line 124
    iput v1, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    return-void

    :cond_25
    if-nez p1, :cond_2c

    .line 126
    iput v1, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    .line 127
    iput v0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    return-void

    .line 129
    :cond_2c
    invoke-static {p1, p2}, Lcom/android/wifi/x/android/util/Rational;->gcd(II)I

    move-result v0

    .line 131
    div-int/2addr p1, v0

    iput p1, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    .line 132
    div-int/2addr p2, v0

    iput p2, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    return-void
.end method

.method private equals(Lcom/android/wifi/x/android/util/Rational;)Z
    .registers 4

    .line 251
    iget v0, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    iget v1, p1, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    if-ne v0, v1, :cond_e

    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    iget p1, p1, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    if-ne p0, p1, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static gcd(II)I
    .registers 3

    :goto_0
    move v0, p1

    move p1, p0

    move p0, v0

    if-eqz p0, :cond_7

    .line 327
    rem-int/2addr p1, p0

    goto :goto_0

    .line 331
    :cond_7
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p0

    return p0
.end method

.method private isNegInf()Z
    .registers 2

    .line 213
    iget v0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    if-nez v0, :cond_a

    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    if-gez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private isPosInf()Z
    .registers 2

    .line 209
    iget v0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    if-nez v0, :cond_a

    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    if-lez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 521
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 531
    iget p1, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    .line 537
    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    const/4 v0, 0x1

    if-nez p1, :cond_17

    if-eq p0, v0, :cond_2d

    if-nez p0, :cond_f

    goto :goto_2d

    .line 535
    :cond_f
    new-instance p0, Ljava/io/InvalidObjectException;

    const-string p1, "Rational must be deserialized from a reduced form for zero values"

    invoke-direct {p0, p1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_17
    if-nez p0, :cond_27

    if-eq p1, v0, :cond_2d

    const/4 p0, -0x1

    if-ne p1, p0, :cond_1f

    goto :goto_2d

    .line 541
    :cond_1f
    new-instance p0, Ljava/io/InvalidObjectException;

    const-string p1, "Rational must be deserialized from a reduced form for infinity values"

    invoke-direct {p0, p1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 544
    :cond_27
    invoke-static {p1, p0}, Lcom/android/wifi/x/android/util/Rational;->gcd(II)I

    move-result p0

    if-gt p0, v0, :cond_2e

    :cond_2d
    :goto_2d
    return-void

    .line 545
    :cond_2e
    new-instance p0, Ljava/io/InvalidObjectException;

    const-string p1, "Rational must be deserialized from a reduced form for finite values"

    invoke-direct {p0, p1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public compareTo(Lcom/android/wifi/x/android/util/Rational;)I
    .registers 10

    .line 474
    const-string v0, "another must not be null"

    invoke-static {p1, v0}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 476
    invoke-direct {p0, p1}, Lcom/android/wifi/x/android/util/Rational;->equals(Lcom/android/wifi/x/android/util/Rational;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    return v1

    .line 478
    :cond_d
    invoke-virtual {p0}, Lcom/android/wifi/x/android/util/Rational;->isNaN()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_15

    return v2

    .line 480
    :cond_15
    invoke-virtual {p1}, Lcom/android/wifi/x/android/util/Rational;->isNaN()Z

    move-result v0

    const/4 v3, -0x1

    if-eqz v0, :cond_1d

    return v3

    .line 482
    :cond_1d
    invoke-direct {p0}, Lcom/android/wifi/x/android/util/Rational;->isPosInf()Z

    move-result v0

    if-nez v0, :cond_4f

    invoke-direct {p1}, Lcom/android/wifi/x/android/util/Rational;->isNegInf()Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_4f

    .line 484
    :cond_2a
    invoke-direct {p0}, Lcom/android/wifi/x/android/util/Rational;->isNegInf()Z

    move-result v0

    if-nez v0, :cond_4e

    invoke-direct {p1}, Lcom/android/wifi/x/android/util/Rational;->isPosInf()Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_4e

    .line 491
    :cond_37
    iget v0, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    int-to-long v4, v0

    iget v0, p1, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    int-to-long v6, v0

    mul-long/2addr v4, v6

    .line 492
    iget p1, p1, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    int-to-long v6, p1

    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    int-to-long p0, p0

    mul-long/2addr v6, p0

    cmp-long p0, v4, v6

    if-gez p0, :cond_4a

    return v3

    :cond_4a
    if-lez p0, :cond_4d

    return v2

    :cond_4d
    return v1

    :cond_4e
    :goto_4e
    return v3

    :cond_4f
    :goto_4f
    return v2
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 33
    check-cast p1, Lcom/android/wifi/x/android/util/Rational;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/util/Rational;->compareTo(Lcom/android/wifi/x/android/util/Rational;)I

    move-result p0

    return p0
.end method

.method public doubleValue()D
    .registers 5

    .line 345
    iget v0, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    int-to-double v0, v0

    .line 346
    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    int-to-double v2, p0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 247
    instance-of v0, p1, Lcom/android/wifi/x/android/util/Rational;

    if-eqz v0, :cond_e

    check-cast p1, Lcom/android/wifi/x/android/util/Rational;

    invoke-direct {p0, p1}, Lcom/android/wifi/x/android/util/Rational;->equals(Lcom/android/wifi/x/android/util/Rational;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public floatValue()F
    .registers 2

    .line 362
    iget v0, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    int-to-float v0, v0

    .line 363
    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    int-to-float p0, p0

    div-float/2addr v0, p0

    return v0
.end method

.method public hashCode()I
    .registers 3

    .line 297
    iget v0, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    shl-int/lit8 v1, v0, 0x10

    ushr-int/lit8 v0, v0, 0x10

    or-int/2addr v0, v1

    .line 299
    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    xor-int/2addr p0, v0

    return p0
.end method

.method public intValue()I
    .registers 2

    .line 391
    invoke-direct {p0}, Lcom/android/wifi/x/android/util/Rational;->isPosInf()Z

    move-result v0

    if-eqz v0, :cond_a

    const p0, 0x7fffffff

    return p0

    .line 393
    :cond_a
    invoke-direct {p0}, Lcom/android/wifi/x/android/util/Rational;->isNegInf()Z

    move-result v0

    if-eqz v0, :cond_13

    const/high16 p0, -0x80000000

    return p0

    .line 395
    :cond_13
    invoke-virtual {p0}, Lcom/android/wifi/x/android/util/Rational;->isNaN()Z

    move-result v0

    if-eqz v0, :cond_1b

    const/4 p0, 0x0

    return p0

    .line 398
    :cond_1b
    iget v0, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    div-int/2addr v0, p0

    return v0
.end method

.method public isNaN()Z
    .registers 2

    .line 168
    iget v0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    if-nez v0, :cond_a

    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public longValue()J
    .registers 3

    .line 425
    invoke-direct {p0}, Lcom/android/wifi/x/android/util/Rational;->isPosInf()Z

    move-result v0

    if-eqz v0, :cond_c

    const-wide v0, 0x7fffffffffffffffL

    return-wide v0

    .line 427
    :cond_c
    invoke-direct {p0}, Lcom/android/wifi/x/android/util/Rational;->isNegInf()Z

    move-result v0

    if-eqz v0, :cond_15

    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    .line 429
    :cond_15
    invoke-virtual {p0}, Lcom/android/wifi/x/android/util/Rational;->isNaN()Z

    move-result v0

    if-eqz v0, :cond_1e

    const-wide/16 v0, 0x0

    return-wide v0

    .line 432
    :cond_1e
    iget v0, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    div-int/2addr v0, p0

    int-to-long v0, v0

    return-wide v0
.end method

.method public shortValue()S
    .registers 1

    .line 447
    invoke-virtual {p0}, Lcom/android/wifi/x/android/util/Rational;->intValue()I

    move-result p0

    int-to-short p0, p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 269
    invoke-virtual {p0}, Lcom/android/wifi/x/android/util/Rational;->isNaN()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 270
    const-string p0, "NaN"

    return-object p0

    .line 271
    :cond_9
    invoke-direct {p0}, Lcom/android/wifi/x/android/util/Rational;->isPosInf()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 272
    const-string p0, "Infinity"

    return-object p0

    .line 273
    :cond_12
    invoke-direct {p0}, Lcom/android/wifi/x/android/util/Rational;->isNegInf()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 274
    const-string p0, "-Infinity"

    return-object p0

    .line 276
    :cond_1b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/android/wifi/x/android/util/Rational;->mNumerator:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/wifi/x/android/util/Rational;->mDenominator:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
