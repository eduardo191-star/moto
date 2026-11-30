.class public Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;
.super Ljava/lang/Object;
.source "PolynomialFunction.java"

# interfaces
.implements Lorg/apache/commons/math/analysis/DifferentiableUnivariateRealFunction;
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = -0x6b3a15b67b0ea49fL


# instance fields
.field private final coefficients:[D


# direct methods
.method public constructor <init>([D)V
    .registers 7
    .param p1, "c"    # [D

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    array-length v0, p1

    .line 67
    .local v0, "n":I
    if-eqz v0, :cond_21

    .line 70
    :goto_6
    const/4 v1, 0x1

    if-le v0, v1, :cond_16

    add-int/lit8 v1, v0, -0x1

    aget-wide v1, p1, v1

    const-wide/16 v3, 0x0

    cmpl-double v1, v1, v3

    if-nez v1, :cond_16

    .line 71
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    .line 73
    :cond_16
    new-array v1, v0, [D

    iput-object v1, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    .line 74
    iget-object v1, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    const/4 v2, 0x0

    invoke-static {p1, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 75
    return-void

    .line 68
    :cond_21
    new-instance v1, Lorg/apache/commons/math/exception/NoDataException;

    sget-object v2, Lorg/apache/commons/math/exception/util/LocalizedFormats;->EMPTY_POLYNOMIALS_COEFFICIENTS_ARRAY:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    invoke-direct {v1, v2}, Lorg/apache/commons/math/exception/NoDataException;-><init>(Lorg/apache/commons/math/exception/util/Localizable;)V

    throw v1
.end method

.method protected static differentiate([D)[D
    .registers 10
    .param p0, "coefficients"    # [D

    .line 234
    const/4 v0, 0x1

    array-length v1, p0

    .line 235
    .local v1, "n":I
    if-eqz v1, :cond_23

    .line 238
    if-ne v1, v0, :cond_e

    .line 239
    new-array v0, v0, [D

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    aput-wide v2, v0, v4

    return-object v0

    .line 241
    :cond_e
    add-int/lit8 v2, v1, -0x1

    new-array v2, v2, [D

    .line 242
    .local v2, "result":[D
    add-int/lit8 v3, v1, -0x1

    .local v3, "i":I
    :goto_14
    if-lez v3, :cond_21

    .line 243
    add-int/lit8 v4, v3, -0x1

    int-to-double v5, v3

    aget-wide v7, p0, v3

    mul-double/2addr v5, v7

    aput-wide v5, v2, v4

    .line 242
    add-int/lit8 v3, v3, -0x1

    goto :goto_14

    :cond_21
    nop

    .line 245
    .end local v3    # "i":I
    return-object v2

    .line 236
    .end local v2    # "result":[D
    :cond_23
    new-instance v0, Lorg/apache/commons/math/exception/NoDataException;

    sget-object v2, Lorg/apache/commons/math/exception/util/LocalizedFormats;->EMPTY_POLYNOMIALS_COEFFICIENTS_ARRAY:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    invoke-direct {v0, v2}, Lorg/apache/commons/math/exception/NoDataException;-><init>(Lorg/apache/commons/math/exception/util/Localizable;)V

    throw v0
.end method

.method protected static evaluate([DD)D
    .registers 11
    .param p0, "coefficients"    # [D
    .param p1, "argument"    # D

    .line 125
    array-length v0, p0

    .line 126
    .local v0, "n":I
    if-eqz v0, :cond_16

    .line 129
    add-int/lit8 v1, v0, -0x1

    aget-wide v1, p0, v1

    .line 130
    .local v1, "result":D
    add-int/lit8 v3, v0, -0x2

    .local v3, "j":I
    :goto_9
    if-ltz v3, :cond_14

    .line 131
    mul-double v4, p1, v1

    aget-wide v6, p0, v3

    add-double v1, v4, v6

    .line 130
    add-int/lit8 v3, v3, -0x1

    goto :goto_9

    :cond_14
    nop

    .line 133
    .end local v3    # "j":I
    return-wide v1

    .line 127
    .end local v1    # "result":D
    :cond_16
    new-instance v1, Lorg/apache/commons/math/exception/NoDataException;

    sget-object v2, Lorg/apache/commons/math/exception/util/LocalizedFormats;->EMPTY_POLYNOMIALS_COEFFICIENTS_ARRAY:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    invoke-direct {v1, v2}, Lorg/apache/commons/math/exception/NoDataException;-><init>(Lorg/apache/commons/math/exception/util/Localizable;)V

    throw v1
.end method


# virtual methods
.method public add(Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;)Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;
    .registers 10
    .param p1, "p"    # Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;

    .line 144
    iget-object v0, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v0, v0

    iget-object v1, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v1, v1

    invoke-static {v0, v1}, Lorg/apache/commons/math/util/FastMath;->min(II)I

    move-result v0

    .line 145
    .local v0, "lowLength":I
    iget-object v1, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v1, v1

    iget-object v2, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v2, v2

    invoke-static {v1, v2}, Lorg/apache/commons/math/util/FastMath;->max(II)I

    move-result v1

    .line 148
    .local v1, "highLength":I
    new-array v2, v1, [D

    .line 149
    .local v2, "newCoefficients":[D
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_17
    if-ge v3, v0, :cond_27

    .line 150
    iget-object v4, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v4, v4, v3

    iget-object v6, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v6, v6, v3

    add-double/2addr v4, v6

    aput-wide v4, v2, v3

    .line 149
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :cond_27
    nop

    .line 152
    .end local v3    # "i":I
    iget-object v3, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v3, v3

    iget-object v4, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v4, v4

    if-ge v3, v4, :cond_33

    .line 153
    iget-object v3, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    goto :goto_35

    :cond_33
    iget-object v3, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    :goto_35
    sub-int v4, v1, v0

    .line 152
    invoke-static {v3, v0, v2, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 158
    new-instance v3, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;

    invoke-direct {v3, v2}, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;-><init>([D)V

    return-object v3
.end method

.method public degree()I
    .registers 2

    .line 99
    iget-object v0, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public derivative()Lorg/apache/commons/math/analysis/UnivariateRealFunction;
    .registers 2

    .line 263
    invoke-virtual {p0}, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->polynomialDerivative()Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 340
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 341
    return v0

    .line 342
    :cond_4
    instance-of v1, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 343
    return v2

    .line 344
    :cond_a
    move-object v1, p1

    check-cast v1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;

    .line 345
    .local v1, "other":Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;
    iget-object v3, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    iget-object v4, v1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([D[D)Z

    move-result v3

    if-nez v3, :cond_18

    .line 346
    return v2

    .line 347
    :cond_18
    return v0
.end method

.method public getCoefficients()[D
    .registers 2

    .line 111
    iget-object v0, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    invoke-virtual {v0}, [D->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    return-object v0
.end method

.method public hashCode()I
    .registers 5

    .line 331
    const/16 v0, 0x1f

    .line 332
    .local v0, "prime":I
    const/4 v1, 0x1

    .line 333
    .local v1, "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    invoke-static {v3}, Ljava/util/Arrays;->hashCode([D)I

    move-result v3

    add-int/2addr v2, v3

    .line 334
    .end local v1    # "result":I
    .local v2, "result":I
    return v2
.end method

.method public multiply(Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;)Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;
    .registers 11
    .param p1, "p"    # Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;

    .line 210
    iget-object v0, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v0, v0

    iget-object v1, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v1, v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    new-array v0, v0, [D

    .line 212
    .local v0, "newCoefficients":[D
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_c
    array-length v2, v0

    if-ge v1, v2, :cond_40

    .line 213
    const-wide/16 v2, 0x0

    aput-wide v2, v0, v1

    .line 214
    add-int/lit8 v2, v1, 0x1

    iget-object v3, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v3, v3

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lorg/apache/commons/math/util/FastMath;->max(II)I

    move-result v2

    .line 215
    .local v2, "j":I
    :goto_1e
    iget-object v3, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v3, v3

    add-int/lit8 v4, v1, 0x1

    invoke-static {v3, v4}, Lorg/apache/commons/math/util/FastMath;->min(II)I

    move-result v3

    if-ge v2, v3, :cond_3c

    .line 217
    aget-wide v3, v0, v1

    iget-object v5, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v5, v5, v2

    iget-object v7, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    sub-int v8, v1, v2

    aget-wide v7, v7, v8

    mul-double/2addr v5, v7

    add-double/2addr v3, v5

    aput-wide v3, v0, v1

    .line 216
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    .line 215
    :cond_3c
    nop

    .line 212
    .end local v2    # "j":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_40
    nop

    .line 221
    .end local v1    # "i":I
    new-instance v1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;

    invoke-direct {v1, v0}, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;-><init>([D)V

    return-object v1
.end method

.method public negate()Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;
    .registers 5

    .line 196
    iget-object v0, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v0, v0

    new-array v0, v0, [D

    .line 197
    .local v0, "newCoefficients":[D
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    iget-object v2, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v2, v2

    if-ge v1, v2, :cond_15

    .line 198
    iget-object v2, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v2, v2, v1

    neg-double v2, v2

    aput-wide v2, v0, v1

    .line 197
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_15
    nop

    .line 200
    .end local v1    # "i":I
    new-instance v1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;

    invoke-direct {v1, v0}, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;-><init>([D)V

    return-object v1
.end method

.method public polynomialDerivative()Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;
    .registers 3

    .line 254
    new-instance v0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;

    iget-object v1, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    invoke-static {v1}, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->differentiate([D)[D

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;-><init>([D)V

    return-object v0
.end method

.method public subtract(Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;)Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;
    .registers 10
    .param p1, "p"    # Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;

    .line 170
    iget-object v0, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v0, v0

    iget-object v1, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v1, v1

    invoke-static {v0, v1}, Lorg/apache/commons/math/util/FastMath;->min(II)I

    move-result v0

    .line 171
    .local v0, "lowLength":I
    iget-object v1, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v1, v1

    iget-object v2, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v2, v2

    invoke-static {v1, v2}, Lorg/apache/commons/math/util/FastMath;->max(II)I

    move-result v1

    .line 174
    .local v1, "highLength":I
    new-array v2, v1, [D

    .line 175
    .local v2, "newCoefficients":[D
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_17
    if-ge v3, v0, :cond_27

    .line 176
    iget-object v4, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v4, v4, v3

    iget-object v6, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v6, v6, v3

    sub-double/2addr v4, v6

    aput-wide v4, v2, v3

    .line 175
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :cond_27
    nop

    .line 178
    .end local v3    # "i":I
    iget-object v3, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v3, v3

    iget-object v4, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v4, v4

    if-ge v3, v4, :cond_3f

    .line 179
    move v3, v0

    .restart local v3    # "i":I
    :goto_31
    if-ge v3, v1, :cond_3d

    .line 180
    iget-object v4, p1, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v4, v4, v3

    neg-double v4, v4

    aput-wide v4, v2, v3

    .line 179
    add-int/lit8 v3, v3, 0x1

    goto :goto_31

    :cond_3d
    nop

    .end local v3    # "i":I
    goto :goto_46

    .line 183
    :cond_3f
    iget-object v3, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    sub-int v4, v1, v0

    invoke-static {v3, v0, v2, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 187
    :goto_46
    new-instance v3, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;

    invoke-direct {v3, v2}, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;-><init>([D)V

    return-object v3
.end method

.method public toString()Ljava/lang/String;
    .registers 12

    .line 284
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 285
    .local v0, "s":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    const/4 v2, 0x0

    aget-wide v3, v1, v2

    const-wide/16 v5, 0x0

    cmpl-double v1, v3, v5

    const/4 v3, 0x1

    if-nez v1, :cond_19

    .line 286
    iget-object v1, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v1, v1

    if-ne v1, v3, :cond_24

    .line 287
    const-string v1, "0"

    return-object v1

    .line 290
    :cond_19
    iget-object v1, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v1, v1, v2

    invoke-static {v1, v2}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    :cond_24
    const/4 v1, 0x1

    .local v1, "i":I
    :goto_25
    iget-object v2, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    array-length v2, v2

    if-ge v1, v2, :cond_8b

    .line 295
    iget-object v2, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v7, v2, v1

    cmpl-double v2, v7, v5

    if-eqz v2, :cond_88

    .line 297
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_4c

    .line 298
    iget-object v2, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v7, v2, v1

    cmpg-double v2, v7, v5

    if-gez v2, :cond_46

    .line 299
    const-string v2, " - "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_59

    .line 301
    :cond_46
    const-string v2, " + "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_59

    .line 304
    :cond_4c
    iget-object v2, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v7, v2, v1

    cmpg-double v2, v7, v5

    if-gez v2, :cond_59

    .line 305
    const-string v2, "-"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 309
    :cond_59
    :goto_59
    iget-object v2, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    aget-wide v7, v2, v1

    invoke-static {v7, v8}, Lorg/apache/commons/math/util/FastMath;->abs(D)D

    move-result-wide v7

    .line 310
    .local v7, "absAi":D
    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    sub-double v9, v7, v9

    cmpl-double v2, v9, v5

    if-eqz v2, :cond_75

    .line 311
    invoke-static {v7, v8}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 312
    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 315
    :cond_75
    const-string v2, "x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    if-le v1, v3, :cond_88

    .line 317
    const/16 v2, 0x5e

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 318
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    .end local v7    # "absAi":D
    :cond_88
    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    :cond_8b
    nop

    .line 324
    .end local v1    # "i":I
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public value(D)D
    .registers 5
    .param p1, "x"    # D

    .line 89
    iget-object v0, p0, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->coefficients:[D

    invoke-static {v0, p1, p2}, Lorg/apache/commons/math/analysis/polynomials/PolynomialFunction;->evaluate([DD)D

    move-result-wide v0

    return-wide v0
.end method
