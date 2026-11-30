.class public Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;
.super Ljava/lang/Object;
.source "PearsonsCorrelation.java"


# instance fields
.field private final correlationMatrix:Lorg/apache/commons/math/linear/RealMatrix;

.field private final nObs:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->correlationMatrix:Lorg/apache/commons/math/linear/RealMatrix;

    .line 60
    const/4 v0, 0x0

    iput v0, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->nObs:I

    .line 61
    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/math/linear/RealMatrix;)V
    .registers 3
    .param p1, "matrix"    # Lorg/apache/commons/math/linear/RealMatrix;

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    invoke-direct {p0, p1}, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->checkSufficientData(Lorg/apache/commons/math/linear/RealMatrix;)V

    .line 83
    invoke-interface {p1}, Lorg/apache/commons/math/linear/AnyMatrix;->getRowDimension()I

    move-result v0

    iput v0, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->nObs:I

    .line 84
    invoke-virtual {p0, p1}, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->computeCorrelationMatrix(Lorg/apache/commons/math/linear/RealMatrix;)Lorg/apache/commons/math/linear/RealMatrix;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->correlationMatrix:Lorg/apache/commons/math/linear/RealMatrix;

    .line 85
    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/math/linear/RealMatrix;I)V
    .registers 4
    .param p1, "covarianceMatrix"    # Lorg/apache/commons/math/linear/RealMatrix;
    .param p2, "numberOfObservations"    # I

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    iput p2, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->nObs:I

    .line 114
    invoke-virtual {p0, p1}, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->covarianceToCorrelation(Lorg/apache/commons/math/linear/RealMatrix;)Lorg/apache/commons/math/linear/RealMatrix;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->correlationMatrix:Lorg/apache/commons/math/linear/RealMatrix;

    .line 116
    return-void
.end method

.method public constructor <init>(Lorg/apache/commons/math/stat/correlation/Covariance;)V
    .registers 5
    .param p1, "covariance"    # Lorg/apache/commons/math/stat/correlation/Covariance;

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    invoke-virtual {p1}, Lorg/apache/commons/math/stat/correlation/Covariance;->getCovarianceMatrix()Lorg/apache/commons/math/linear/RealMatrix;

    move-result-object v0

    .line 97
    .local v0, "covarianceMatrix":Lorg/apache/commons/math/linear/RealMatrix;
    if-eqz v0, :cond_16

    .line 100
    invoke-virtual {p1}, Lorg/apache/commons/math/stat/correlation/Covariance;->getN()I

    move-result v1

    iput v1, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->nObs:I

    .line 101
    invoke-virtual {p0, v0}, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->covarianceToCorrelation(Lorg/apache/commons/math/linear/RealMatrix;)Lorg/apache/commons/math/linear/RealMatrix;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->correlationMatrix:Lorg/apache/commons/math/linear/RealMatrix;

    .line 102
    return-void

    .line 98
    :cond_16
    new-instance v1, Lorg/apache/commons/math/exception/NullArgumentException;

    sget-object v2, Lorg/apache/commons/math/exception/util/LocalizedFormats;->COVARIANCE_MATRIX:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    invoke-direct {v1, v2}, Lorg/apache/commons/math/exception/NullArgumentException;-><init>(Lorg/apache/commons/math/exception/util/Localizable;)V

    throw v1
.end method

.method public constructor <init>([[D)V
    .registers 3
    .param p1, "data"    # [[D

    .line 72
    new-instance v0, Lorg/apache/commons/math/linear/BlockRealMatrix;

    invoke-direct {v0, p1}, Lorg/apache/commons/math/linear/BlockRealMatrix;-><init>([[D)V

    invoke-direct {p0, v0}, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;-><init>(Lorg/apache/commons/math/linear/RealMatrix;)V

    .line 73
    return-void
.end method

.method private checkSufficientData(Lorg/apache/commons/math/linear/RealMatrix;)V
    .registers 7
    .param p1, "matrix"    # Lorg/apache/commons/math/linear/RealMatrix;

    .line 277
    invoke-interface {p1}, Lorg/apache/commons/math/linear/AnyMatrix;->getRowDimension()I

    move-result v0

    .line 278
    .local v0, "nRows":I
    invoke-interface {p1}, Lorg/apache/commons/math/linear/AnyMatrix;->getColumnDimension()I

    move-result v1

    .line 279
    .local v1, "nCols":I
    const/4 v2, 0x2

    if-lt v0, v2, :cond_e

    if-lt v1, v2, :cond_e

    .line 284
    return-void

    .line 280
    :cond_e
    sget-object v2, Lorg/apache/commons/math/exception/util/LocalizedFormats;->INSUFFICIENT_ROWS_AND_COLUMNS:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    .line 282
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 280
    invoke-static {v2, v3}, Lorg/apache/commons/math/MathRuntimeException;->createIllegalArgumentException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;

    move-result-object v2

    throw v2
.end method


# virtual methods
.method public computeCorrelationMatrix(Lorg/apache/commons/math/linear/RealMatrix;)Lorg/apache/commons/math/linear/RealMatrix;
    .registers 8
    .param p1, "matrix"    # Lorg/apache/commons/math/linear/RealMatrix;

    .line 191
    invoke-interface {p1}, Lorg/apache/commons/math/linear/AnyMatrix;->getColumnDimension()I

    move-result v0

    .line 192
    .local v0, "nVars":I
    new-instance v1, Lorg/apache/commons/math/linear/BlockRealMatrix;

    invoke-direct {v1, v0, v0}, Lorg/apache/commons/math/linear/BlockRealMatrix;-><init>(II)V

    .line 193
    .local v1, "outMatrix":Lorg/apache/commons/math/linear/RealMatrix;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v0, :cond_2d

    .line 194
    const/4 v3, 0x0

    .local v3, "j":I
    :goto_d
    if-ge v3, v2, :cond_24

    .line 195
    invoke-interface {p1, v2}, Lorg/apache/commons/math/linear/RealMatrix;->getColumn(I)[D

    move-result-object v4

    invoke-interface {p1, v3}, Lorg/apache/commons/math/linear/RealMatrix;->getColumn(I)[D

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->correlation([D[D)D

    move-result-wide v4

    .line 196
    .local v4, "corr":D
    invoke-interface {v1, v2, v3, v4, v5}, Lorg/apache/commons/math/linear/RealMatrix;->setEntry(IID)V

    .line 197
    invoke-interface {v1, v3, v2, v4, v5}, Lorg/apache/commons/math/linear/RealMatrix;->setEntry(IID)V

    .line 194
    .end local v4    # "corr":D
    add-int/lit8 v3, v3, 0x1

    goto :goto_d

    :cond_24
    nop

    .line 199
    .end local v3    # "j":I
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    invoke-interface {v1, v2, v2, v3, v4}, Lorg/apache/commons/math/linear/RealMatrix;->setEntry(IID)V

    .line 193
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_2d
    nop

    .line 201
    .end local v2    # "i":I
    return-object v1
.end method

.method public computeCorrelationMatrix([[D)Lorg/apache/commons/math/linear/RealMatrix;
    .registers 3
    .param p1, "data"    # [[D

    .line 213
    new-instance v0, Lorg/apache/commons/math/linear/BlockRealMatrix;

    invoke-direct {v0, p1}, Lorg/apache/commons/math/linear/BlockRealMatrix;-><init>([[D)V

    invoke-virtual {p0, v0}, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->computeCorrelationMatrix(Lorg/apache/commons/math/linear/RealMatrix;)Lorg/apache/commons/math/linear/RealMatrix;

    move-result-object v0

    return-object v0
.end method

.method public correlation([D[D)D
    .registers 9
    .param p1, "xArray"    # [D
    .param p2, "yArray"    # [D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 229
    new-instance v0, Lorg/apache/commons/math/stat/regression/SimpleRegression;

    invoke-direct {v0}, Lorg/apache/commons/math/stat/regression/SimpleRegression;-><init>()V

    .line 230
    .local v0, "regression":Lorg/apache/commons/math/stat/regression/SimpleRegression;
    array-length v1, p1

    array-length v2, p2

    if-ne v1, v2, :cond_35

    .line 232
    array-length v1, p1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_21

    .line 236
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_e
    array-length v2, p1

    if-ge v1, v2, :cond_1b

    .line 237
    aget-wide v2, p1, v1

    aget-wide v4, p2, v1

    invoke-virtual {v0, v2, v3, v4, v5}, Lorg/apache/commons/math/stat/regression/SimpleRegression;->addData(DD)V

    .line 236
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_1b
    nop

    .line 239
    .end local v1    # "i":I
    invoke-virtual {v0}, Lorg/apache/commons/math/stat/regression/SimpleRegression;->getR()D

    move-result-wide v1

    return-wide v1

    .line 233
    :cond_21
    sget-object v1, Lorg/apache/commons/math/exception/util/LocalizedFormats;->INSUFFICIENT_DIMENSION:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    array-length v3, p1

    .line 234
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 233
    invoke-static {v1, v2}, Lorg/apache/commons/math/MathRuntimeException;->createIllegalArgumentException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/lang/IllegalArgumentException;

    move-result-object v1

    throw v1

    .line 231
    :cond_35
    new-instance v1, Lorg/apache/commons/math/exception/DimensionMismatchException;

    array-length v2, p1

    array-length v3, p2

    invoke-direct {v1, v2, v3}, Lorg/apache/commons/math/exception/DimensionMismatchException;-><init>(II)V

    throw v1
.end method

.method public covarianceToCorrelation(Lorg/apache/commons/math/linear/RealMatrix;)Lorg/apache/commons/math/linear/RealMatrix;
    .registers 12
    .param p1, "covarianceMatrix"    # Lorg/apache/commons/math/linear/RealMatrix;

    .line 255
    invoke-interface {p1}, Lorg/apache/commons/math/linear/AnyMatrix;->getColumnDimension()I

    move-result v0

    .line 256
    .local v0, "nVars":I
    new-instance v1, Lorg/apache/commons/math/linear/BlockRealMatrix;

    invoke-direct {v1, v0, v0}, Lorg/apache/commons/math/linear/BlockRealMatrix;-><init>(II)V

    .line 257
    .local v1, "outMatrix":Lorg/apache/commons/math/linear/RealMatrix;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v0, :cond_37

    .line 258
    invoke-interface {p1, v2, v2}, Lorg/apache/commons/math/linear/RealMatrix;->getEntry(II)D

    move-result-wide v3

    invoke-static {v3, v4}, Lorg/apache/commons/math/util/FastMath;->sqrt(D)D

    move-result-wide v3

    .line 259
    .local v3, "sigma":D
    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    invoke-interface {v1, v2, v2, v5, v6}, Lorg/apache/commons/math/linear/RealMatrix;->setEntry(IID)V

    .line 260
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_1a
    if-ge v5, v2, :cond_33

    .line 261
    invoke-interface {p1, v2, v5}, Lorg/apache/commons/math/linear/RealMatrix;->getEntry(II)D

    move-result-wide v6

    .line 262
    invoke-interface {p1, v5, v5}, Lorg/apache/commons/math/linear/RealMatrix;->getEntry(II)D

    move-result-wide v8

    invoke-static {v8, v9}, Lorg/apache/commons/math/util/FastMath;->sqrt(D)D

    move-result-wide v8

    mul-double/2addr v8, v3

    div-double/2addr v6, v8

    .line 263
    .local v6, "entry":D
    invoke-interface {v1, v2, v5, v6, v7}, Lorg/apache/commons/math/linear/RealMatrix;->setEntry(IID)V

    .line 264
    invoke-interface {v1, v5, v2, v6, v7}, Lorg/apache/commons/math/linear/RealMatrix;->setEntry(IID)V

    .line 260
    .end local v6    # "entry":D
    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    :cond_33
    nop

    .line 257
    .end local v3    # "sigma":D
    .end local v5    # "j":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_37
    nop

    .line 267
    .end local v2    # "i":I
    return-object v1
.end method

.method public getCorrelationMatrix()Lorg/apache/commons/math/linear/RealMatrix;
    .registers 2

    .line 124
    iget-object v0, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->correlationMatrix:Lorg/apache/commons/math/linear/RealMatrix;

    return-object v0
.end method

.method public getCorrelationPValues()Lorg/apache/commons/math/linear/RealMatrix;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/commons/math/MathException;
        }
    .end annotation

    .line 165
    new-instance v0, Lorg/apache/commons/math/distribution/TDistributionImpl;

    iget v1, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->nObs:I

    const/4 v2, 0x2

    sub-int/2addr v1, v2

    int-to-double v3, v1

    invoke-direct {v0, v3, v4}, Lorg/apache/commons/math/distribution/TDistributionImpl;-><init>(D)V

    .line 166
    .local v0, "tDistribution":Lorg/apache/commons/math/distribution/TDistribution;
    iget-object v1, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->correlationMatrix:Lorg/apache/commons/math/linear/RealMatrix;

    invoke-interface {v1}, Lorg/apache/commons/math/linear/AnyMatrix;->getColumnDimension()I

    move-result v1

    .line 167
    .local v1, "nVars":I
    new-array v3, v2, [I

    const/4 v4, 0x1

    aput v1, v3, v4

    const/4 v4, 0x0

    aput v1, v3, v4

    sget-object v4, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[D

    .line 168
    .local v3, "out":[[D
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_21
    if-ge v4, v1, :cond_5b

    .line 169
    const/4 v5, 0x0

    .local v5, "j":I
    :goto_24
    if-ge v5, v1, :cond_57

    .line 170
    if-ne v4, v5, :cond_2f

    .line 171
    aget-object v6, v3, v4

    const-wide/16 v7, 0x0

    aput-wide v7, v6, v5

    goto :goto_54

    .line 173
    :cond_2f
    iget-object v6, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->correlationMatrix:Lorg/apache/commons/math/linear/RealMatrix;

    invoke-interface {v6, v4, v5}, Lorg/apache/commons/math/linear/RealMatrix;->getEntry(II)D

    move-result-wide v6

    .line 174
    .local v6, "r":D
    iget v8, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->nObs:I

    sub-int/2addr v8, v2

    int-to-double v8, v8

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    mul-double v12, v6, v6

    sub-double/2addr v10, v12

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Lorg/apache/commons/math/util/FastMath;->sqrt(D)D

    move-result-wide v8

    mul-double/2addr v8, v6

    invoke-static {v8, v9}, Lorg/apache/commons/math/util/FastMath;->abs(D)D

    move-result-wide v8

    .line 175
    .local v8, "t":D
    aget-object v10, v3, v4

    neg-double v11, v8

    invoke-interface {v0, v11, v12}, Lorg/apache/commons/math/distribution/Distribution;->cumulativeProbability(D)D

    move-result-wide v11

    const-wide/high16 v13, 0x4000000000000000L    # 2.0

    mul-double/2addr v11, v13

    aput-wide v11, v10, v5

    .line 169
    .end local v6    # "r":D
    .end local v8    # "t":D
    :goto_54
    add-int/lit8 v5, v5, 0x1

    goto :goto_24

    :cond_57
    nop

    .line 168
    .end local v5    # "j":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_21

    :cond_5b
    nop

    .line 179
    .end local v4    # "i":I
    new-instance v2, Lorg/apache/commons/math/linear/BlockRealMatrix;

    invoke-direct {v2, v3}, Lorg/apache/commons/math/linear/BlockRealMatrix;-><init>([[D)V

    return-object v2
.end method

.method public getCorrelationStandardErrors()Lorg/apache/commons/math/linear/RealMatrix;
    .registers 13

    .line 140
    iget-object v0, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->correlationMatrix:Lorg/apache/commons/math/linear/RealMatrix;

    invoke-interface {v0}, Lorg/apache/commons/math/linear/AnyMatrix;->getColumnDimension()I

    move-result v0

    .line 141
    .local v0, "nVars":I
    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    aput v0, v2, v3

    const/4 v3, 0x0

    aput v0, v2, v3

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[D

    .line 142
    .local v2, "out":[[D
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_18
    if-ge v3, v0, :cond_3c

    .line 143
    const/4 v4, 0x0

    .local v4, "j":I
    :goto_1b
    if-ge v4, v0, :cond_38

    .line 144
    iget-object v5, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->correlationMatrix:Lorg/apache/commons/math/linear/RealMatrix;

    invoke-interface {v5, v3, v4}, Lorg/apache/commons/math/linear/RealMatrix;->getEntry(II)D

    move-result-wide v5

    .line 145
    .local v5, "r":D
    aget-object v7, v2, v3

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    mul-double v10, v5, v5

    sub-double/2addr v8, v10

    iget v10, p0, Lorg/apache/commons/math/stat/correlation/PearsonsCorrelation;->nObs:I

    sub-int/2addr v10, v1

    int-to-double v10, v10

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Lorg/apache/commons/math/util/FastMath;->sqrt(D)D

    move-result-wide v8

    aput-wide v8, v7, v4

    .line 143
    .end local v5    # "r":D
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :cond_38
    nop

    .line 142
    .end local v4    # "j":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_3c
    nop

    .line 148
    .end local v3    # "i":I
    new-instance v1, Lorg/apache/commons/math/linear/BlockRealMatrix;

    invoke-direct {v1, v2}, Lorg/apache/commons/math/linear/BlockRealMatrix;-><init>([[D)V

    return-object v1
.end method
