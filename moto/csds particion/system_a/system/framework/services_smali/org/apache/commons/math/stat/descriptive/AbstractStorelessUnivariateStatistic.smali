.class public abstract Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;
.super Lorg/apache/commons/math/stat/descriptive/AbstractUnivariateStatistic;
.source "AbstractStorelessUnivariateStatistic.java"

# interfaces
.implements Lorg/apache/commons/math/stat/descriptive/StorelessUnivariateStatistic;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Lorg/apache/commons/math/stat/descriptive/AbstractUnivariateStatistic;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract clear()V
.end method

.method public abstract copy()Lorg/apache/commons/math/stat/descriptive/StorelessUnivariateStatistic;
.end method

.method public bridge synthetic copy()Lorg/apache/commons/math/stat/descriptive/UnivariateStatistic;
    .registers 2

    .line 34
    invoke-virtual {p0}, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;->copy()Lorg/apache/commons/math/stat/descriptive/StorelessUnivariateStatistic;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "object"    # Ljava/lang/Object;

    .line 162
    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    .line 163
    return v0

    .line 165
    :cond_4
    instance-of v1, p1, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 166
    return v2

    .line 168
    :cond_a
    move-object v1, p1

    check-cast v1, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;

    .line 169
    .local v1, "stat":Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;
    invoke-virtual {v1}, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;->getResult()D

    move-result-wide v3

    invoke-virtual {p0}, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;->getResult()D

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Lorg/apache/commons/math/util/MathUtils;->equalsIncludingNaN(DD)Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 170
    invoke-interface {v1}, Lorg/apache/commons/math/stat/descriptive/StorelessUnivariateStatistic;->getN()J

    move-result-wide v3

    long-to-float v3, v3

    invoke-interface {p0}, Lorg/apache/commons/math/stat/descriptive/StorelessUnivariateStatistic;->getN()J

    move-result-wide v4

    long-to-float v4, v4

    invoke-static {v3, v4}, Lorg/apache/commons/math/util/MathUtils;->equalsIncludingNaN(FF)Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_2d

    :cond_2c
    move v0, v2

    .line 169
    :goto_2d
    return v0
.end method

.method public evaluate([D)D
    .registers 4
    .param p1, "values"    # [D

    .line 58
    if-eqz p1, :cond_9

    .line 61
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;->evaluate([DII)D

    move-result-wide v0

    return-wide v0

    .line 59
    :cond_9
    new-instance v0, Lorg/apache/commons/math/exception/NullArgumentException;

    sget-object v1, Lorg/apache/commons/math/exception/util/LocalizedFormats;->INPUT_ARRAY:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    invoke-direct {v0, v1}, Lorg/apache/commons/math/exception/NullArgumentException;-><init>(Lorg/apache/commons/math/exception/util/Localizable;)V

    throw v0
.end method

.method public evaluate([DII)D
    .registers 6
    .param p1, "values"    # [D
    .param p2, "begin"    # I
    .param p3, "length"    # I

    .line 87
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/math/stat/descriptive/AbstractUnivariateStatistic;->test([DII)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 88
    invoke-virtual {p0}, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;->clear()V

    .line 89
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;->incrementAll([DII)V

    .line 91
    :cond_c
    invoke-virtual {p0}, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;->getResult()D

    move-result-wide v0

    return-wide v0
.end method

.method public abstract getResult()D
.end method

.method public hashCode()I
    .registers 4

    .line 180
    invoke-virtual {p0}, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;->getResult()D

    move-result-wide v0

    invoke-static {v0, v1}, Lorg/apache/commons/math/util/MathUtils;->hash(D)I

    move-result v0

    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    invoke-interface {p0}, Lorg/apache/commons/math/stat/descriptive/StorelessUnivariateStatistic;->getN()J

    move-result-wide v1

    long-to-double v1, v1

    invoke-static {v1, v2}, Lorg/apache/commons/math/util/MathUtils;->hash(D)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public abstract increment(D)V
.end method

.method public incrementAll([D)V
    .registers 4
    .param p1, "values"    # [D

    .line 126
    if-eqz p1, :cond_8

    .line 129
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;->incrementAll([DII)V

    .line 130
    return-void

    .line 127
    :cond_8
    new-instance v0, Lorg/apache/commons/math/exception/NullArgumentException;

    sget-object v1, Lorg/apache/commons/math/exception/util/LocalizedFormats;->INPUT_ARRAY:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    invoke-direct {v0, v1}, Lorg/apache/commons/math/exception/NullArgumentException;-><init>(Lorg/apache/commons/math/exception/util/Localizable;)V

    throw v0
.end method

.method public incrementAll([DII)V
    .registers 8
    .param p1, "values"    # [D
    .param p2, "begin"    # I
    .param p3, "length"    # I

    .line 145
    invoke-virtual {p0, p1, p2, p3}, Lorg/apache/commons/math/stat/descriptive/AbstractUnivariateStatistic;->test([DII)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 146
    add-int v0, p2, p3

    .line 147
    .local v0, "k":I
    move v1, p2

    .local v1, "i":I
    :goto_9
    if-ge v1, v0, :cond_13

    .line 148
    aget-wide v2, p1, v1

    invoke-virtual {p0, v2, v3}, Lorg/apache/commons/math/stat/descriptive/AbstractStorelessUnivariateStatistic;->increment(D)V

    .line 147
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 151
    .end local v0    # "k":I
    .end local v1    # "i":I
    :cond_13
    return-void
.end method
