.class public Lorg/apache/commons/math/optimization/univariate/BrentOptimizer;
.super Lorg/apache/commons/math/optimization/univariate/AbstractUnivariateRealOptimizer;
.source "BrentOptimizer.java"


# static fields
.field private static final GOLDEN_SECTION:D


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 38
    const-wide/high16 v0, 0x4014000000000000L    # 5.0

    invoke-static {v0, v1}, Lorg/apache/commons/math/util/FastMath;->sqrt(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    sub-double/2addr v2, v0

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v2, v0

    sput-wide v2, Lorg/apache/commons/math/optimization/univariate/BrentOptimizer;->GOLDEN_SECTION:D

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 43
    invoke-direct {p0}, Lorg/apache/commons/math/optimization/univariate/AbstractUnivariateRealOptimizer;-><init>()V

    .line 44
    const/16 v0, 0x3e8

    invoke-virtual {p0, v0}, Lorg/apache/commons/math/optimization/univariate/AbstractUnivariateRealOptimizer;->setMaxEvaluations(I)V

    .line 45
    const/16 v0, 0x64

    invoke-virtual {p0, v0}, Lorg/apache/commons/math/ConvergingAlgorithmImpl;->setMaximalIterationCount(I)V

    .line 46
    const-wide v0, 0x3da5fd7fe1796495L    # 1.0E-11

    invoke-virtual {p0, v0, v1}, Lorg/apache/commons/math/ConvergingAlgorithmImpl;->setAbsoluteAccuracy(D)V

    .line 47
    const-wide v0, 0x3e112e0be826d695L    # 1.0E-9

    invoke-virtual {p0, v0, v1}, Lorg/apache/commons/math/ConvergingAlgorithmImpl;->setRelativeAccuracy(D)V

    .line 48
    return-void
.end method

.method private localMin(ZDDDDD)D
    .registers 59
    .param p1, "isMinim"    # Z
    .param p2, "lo"    # D
    .param p4, "mid"    # D
    .param p6, "hi"    # D
    .param p8, "eps"    # D
    .param p10, "t"    # D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/commons/math/MaxIterationsExceededException;,
            Lorg/apache/commons/math/FunctionEvaluationException;
        }
    .end annotation

    .line 86
    move-object/from16 v0, p0

    const-wide/16 v1, 0x0

    cmpg-double v3, p8, v1

    if-lez v3, :cond_18d

    .line 89
    cmpg-double v3, p10, v1

    if-lez v3, :cond_183

    .line 94
    cmpg-double v3, p2, p6

    if-gez v3, :cond_15

    .line 95
    move-wide/from16 v3, p2

    .line 96
    .local v3, "a":D
    move-wide/from16 v5, p6

    .local v5, "b":D
    goto :goto_19

    .line 98
    .end local v3    # "a":D
    .end local v5    # "b":D
    :cond_15
    move-wide/from16 v3, p6

    .line 99
    .restart local v3    # "a":D
    move-wide/from16 v5, p2

    .line 102
    .restart local v5    # "b":D
    :goto_19
    move-wide/from16 v7, p4

    .line 103
    .local v7, "x":D
    move-wide v9, v7

    .line 104
    .local v9, "v":D
    move-wide v11, v7

    .line 105
    .local v11, "w":D
    const-wide/16 v13, 0x0

    .line 106
    .local v13, "d":D
    const-wide/16 v15, 0x0

    .line 107
    .local v15, "e":D
    invoke-virtual {v0, v7, v8}, Lorg/apache/commons/math/optimization/univariate/AbstractUnivariateRealOptimizer;->computeObjectiveValue(D)D

    move-result-wide v1

    .line 108
    .local v1, "fx":D
    if-nez p1, :cond_28

    .line 109
    neg-double v1, v1

    .line 111
    :cond_28
    move-wide/from16 v19, v1

    .line 112
    .local v19, "fv":D
    move-wide/from16 v21, v1

    .line 115
    .local v21, "fw":D
    :goto_2c
    add-double v23, v3, v5

    const-wide/high16 v25, 0x3fe0000000000000L    # 0.5

    mul-double v23, v23, v25

    .line 116
    .local v23, "m":D
    invoke-static {v7, v8}, Lorg/apache/commons/math/util/FastMath;->abs(D)D

    move-result-wide v27

    mul-double v27, v27, p8

    move-wide/from16 v29, v13

    .end local v13    # "d":D
    .local v29, "d":D
    add-double v13, v27, p10

    .line 117
    .local v13, "tol1":D
    const-wide/high16 v27, 0x4000000000000000L    # 2.0

    mul-double v31, v13, v27

    .line 120
    .local v31, "tol2":D
    sub-double v33, v7, v23

    invoke-static/range {v33 .. v34}, Lorg/apache/commons/math/util/FastMath;->abs(D)D

    move-result-wide v33

    sub-double v35, v5, v3

    mul-double v35, v35, v25

    sub-double v35, v31, v35

    cmpl-double v33, v33, v35

    if-lez v33, :cond_174

    .line 121
    const-wide/16 v33, 0x0

    .line 122
    .local v33, "p":D
    const-wide/16 v35, 0x0

    .line 123
    .local v35, "q":D
    const-wide/16 v37, 0x0

    .line 124
    .local v37, "r":D
    const-wide/16 v39, 0x0

    .line 126
    .local v39, "u":D
    invoke-static/range {v15 .. v16}, Lorg/apache/commons/math/util/FastMath;->abs(D)D

    move-result-wide v41

    cmpl-double v41, v41, v13

    if-lez v41, :cond_de

    .line 127
    sub-double v41, v7, v11

    sub-double v43, v1, v19

    mul-double v41, v41, v43

    .line 128
    .end local v37    # "r":D
    .local v41, "r":D
    sub-double v37, v7, v9

    sub-double v43, v1, v21

    mul-double v37, v37, v43

    .line 129
    .end local v35    # "q":D
    .local v37, "q":D
    sub-double v35, v7, v9

    mul-double v35, v35, v37

    sub-double v43, v7, v11

    mul-double v43, v43, v41

    move-wide/from16 v45, v9

    .end local v9    # "v":D
    .local v45, "v":D
    sub-double v9, v35, v43

    .line 130
    .end local v33    # "p":D
    .local v9, "p":D
    sub-double v33, v37, v41

    move-wide/from16 v43, v11

    .end local v11    # "w":D
    .local v43, "w":D
    mul-double v11, v33, v27

    .line 132
    .end local v37    # "q":D
    .local v11, "q":D
    const-wide/16 v17, 0x0

    cmpl-double v27, v11, v17

    if-lez v27, :cond_8a

    .line 133
    neg-double v9, v9

    move-wide/from16 v33, v9

    move-wide/from16 v35, v11

    goto :goto_8f

    .line 135
    :cond_8a
    neg-double v11, v11

    move-wide/from16 v33, v9

    move-wide/from16 v35, v11

    .line 138
    .end local v9    # "p":D
    .end local v11    # "q":D
    .restart local v33    # "p":D
    .restart local v35    # "q":D
    :goto_8f
    move-wide/from16 v37, v15

    .line 139
    .end local v41    # "r":D
    .local v37, "r":D
    move-wide/from16 v9, v29

    .line 141
    .end local v15    # "e":D
    .local v9, "e":D
    sub-double v11, v3, v7

    mul-double v11, v11, v35

    cmpl-double v11, v33, v11

    if-lez v11, :cond_d0

    sub-double v11, v5, v7

    mul-double v11, v11, v35

    cmpg-double v11, v33, v11

    if-gez v11, :cond_d0

    .line 143
    invoke-static/range {v33 .. v34}, Lorg/apache/commons/math/util/FastMath;->abs(D)D

    move-result-wide v11

    mul-double v25, v25, v35

    mul-double v25, v25, v37

    invoke-static/range {v25 .. v26}, Lorg/apache/commons/math/util/FastMath;->abs(D)D

    move-result-wide v15

    cmpg-double v11, v11, v15

    if-gez v11, :cond_d0

    .line 145
    div-double v11, v33, v35

    .line 146
    .end local v29    # "d":D
    .local v11, "d":D
    add-double v39, v7, v11

    .line 149
    sub-double v15, v39, v3

    cmpg-double v15, v15, v31

    if-ltz v15, :cond_c3

    sub-double v15, v5, v39

    cmpg-double v15, v15, v31

    if-gez v15, :cond_c4

    :cond_c3
    goto :goto_c6

    :cond_c4
    move-wide v15, v9

    goto :goto_ef

    .line 150
    :goto_c6
    cmpg-double v15, v7, v23

    if-gtz v15, :cond_cd

    .line 151
    move-wide v11, v13

    move-wide v15, v9

    goto :goto_ef

    .line 153
    :cond_cd
    neg-double v11, v13

    move-wide v15, v9

    goto :goto_ef

    .line 158
    .end local v11    # "d":D
    .restart local v29    # "d":D
    :cond_d0
    cmpg-double v11, v7, v23

    if-gez v11, :cond_d7

    .line 159
    sub-double v9, v5, v7

    goto :goto_d9

    .line 161
    :cond_d7
    sub-double v9, v3, v7

    .line 163
    :goto_d9
    sget-wide v11, Lorg/apache/commons/math/optimization/univariate/BrentOptimizer;->GOLDEN_SECTION:D

    mul-double/2addr v11, v9

    move-wide v15, v9

    .end local v29    # "d":D
    .restart local v11    # "d":D
    goto :goto_ef

    .line 167
    .end local v43    # "w":D
    .end local v45    # "v":D
    .local v9, "v":D
    .local v11, "w":D
    .restart local v15    # "e":D
    .restart local v29    # "d":D
    :cond_de
    move-wide/from16 v45, v9

    move-wide/from16 v43, v11

    .end local v9    # "v":D
    .end local v11    # "w":D
    .restart local v43    # "w":D
    .restart local v45    # "v":D
    cmpg-double v9, v7, v23

    if-gez v9, :cond_e9

    .line 168
    sub-double v9, v5, v7

    .end local v15    # "e":D
    .local v9, "e":D
    goto :goto_eb

    .line 170
    .end local v9    # "e":D
    .restart local v15    # "e":D
    :cond_e9
    sub-double v9, v3, v7

    .line 172
    .end local v15    # "e":D
    .restart local v9    # "e":D
    :goto_eb
    sget-wide v11, Lorg/apache/commons/math/optimization/univariate/BrentOptimizer;->GOLDEN_SECTION:D

    mul-double/2addr v11, v9

    move-wide v15, v9

    .line 176
    .end local v9    # "e":D
    .end local v29    # "d":D
    .local v11, "d":D
    .restart local v15    # "e":D
    :goto_ef
    invoke-static {v11, v12}, Lorg/apache/commons/math/util/FastMath;->abs(D)D

    move-result-wide v9

    cmpg-double v9, v9, v13

    if-gez v9, :cond_107

    .line 177
    const-wide/16 v9, 0x0

    cmpl-double v17, v11, v9

    if-ltz v17, :cond_102

    .line 178
    add-double v17, v7, v13

    move-wide/from16 v9, v17

    .end local v39    # "u":D
    .local v17, "u":D
    goto :goto_10d

    .line 180
    .end local v17    # "u":D
    .restart local v39    # "u":D
    :cond_102
    sub-double v17, v7, v13

    move-wide/from16 v9, v17

    .end local v39    # "u":D
    .restart local v17    # "u":D
    goto :goto_10d

    .line 183
    .end local v17    # "u":D
    .restart local v39    # "u":D
    :cond_107
    const-wide/16 v9, 0x0

    add-double v17, v7, v11

    move-wide/from16 v9, v17

    .line 186
    .end local v39    # "u":D
    .local v9, "u":D
    :goto_10d
    move-wide/from16 v17, v3

    .end local v3    # "a":D
    .local v17, "a":D
    invoke-virtual {v0, v9, v10}, Lorg/apache/commons/math/optimization/univariate/AbstractUnivariateRealOptimizer;->computeObjectiveValue(D)D

    move-result-wide v3

    .line 187
    .local v3, "fu":D
    if-nez p1, :cond_116

    .line 188
    neg-double v3, v3

    .line 192
    :cond_116
    cmpg-double v27, v3, v1

    if-gtz v27, :cond_133

    .line 193
    cmpg-double v27, v9, v7

    if-gez v27, :cond_120

    .line 194
    move-wide v5, v7

    goto :goto_122

    .line 196
    :cond_120
    move-wide/from16 v17, v7

    .line 198
    :goto_122
    move-wide/from16 v27, v43

    .line 199
    .end local v45    # "v":D
    .local v27, "v":D
    move-wide/from16 v19, v21

    .line 200
    move-wide/from16 v29, v7

    .line 201
    .end local v43    # "w":D
    .local v29, "w":D
    move-wide/from16 v21, v1

    .line 202
    move-wide v7, v9

    .line 203
    move-wide v1, v3

    move-wide/from16 v3, v17

    move-wide/from16 v9, v27

    move-wide/from16 v43, v29

    goto :goto_16b

    .line 205
    .end local v27    # "v":D
    .end local v29    # "w":D
    .restart local v43    # "w":D
    .restart local v45    # "v":D
    :cond_133
    cmpg-double v27, v9, v7

    if-gez v27, :cond_13a

    .line 206
    move-wide/from16 v17, v9

    goto :goto_13b

    .line 208
    :cond_13a
    move-wide v5, v9

    .line 210
    :goto_13b
    cmpg-double v27, v3, v21

    if-lez v27, :cond_143

    cmpl-double v27, v43, v7

    if-nez v27, :cond_144

    :cond_143
    goto :goto_15d

    .line 215
    :cond_144
    cmpg-double v27, v3, v19

    if-lez v27, :cond_150

    cmpl-double v27, v45, v7

    if-eqz v27, :cond_150

    cmpl-double v27, v45, v43

    if-nez v27, :cond_151

    :cond_150
    goto :goto_156

    :cond_151
    move-wide/from16 v3, v17

    move-wide/from16 v9, v45

    goto :goto_16b

    .line 216
    :goto_156
    move-wide/from16 v27, v9

    .line 217
    .end local v45    # "v":D
    .restart local v27    # "v":D
    move-wide/from16 v19, v3

    move-wide/from16 v3, v17

    goto :goto_16b

    .line 211
    .end local v27    # "v":D
    .restart local v45    # "v":D
    :goto_15d
    move-wide/from16 v27, v43

    .line 212
    .end local v45    # "v":D
    .restart local v27    # "v":D
    move-wide/from16 v19, v21

    .line 213
    move-wide/from16 v29, v9

    .line 214
    .end local v43    # "w":D
    .restart local v29    # "w":D
    move-wide/from16 v21, v3

    move-wide/from16 v3, v17

    move-wide/from16 v9, v27

    move-wide/from16 v43, v29

    .line 220
    .end local v17    # "a":D
    .end local v27    # "v":D
    .end local v29    # "w":D
    .end local v33    # "p":D
    .end local v35    # "q":D
    .end local v37    # "r":D
    .local v3, "a":D
    .local v9, "v":D
    .restart local v43    # "w":D
    :goto_16b
    nop

    .line 224
    invoke-virtual/range {p0 .. p0}, Lorg/apache/commons/math/ConvergingAlgorithmImpl;->incrementIterationsCounter()V

    .line 225
    .end local v13    # "tol1":D
    .end local v23    # "m":D
    .end local v31    # "tol2":D
    move-wide v13, v11

    move-wide/from16 v11, v43

    goto/16 :goto_2c

    .line 221
    .end local v43    # "w":D
    .local v11, "w":D
    .restart local v13    # "tol1":D
    .restart local v23    # "m":D
    .local v29, "d":D
    .restart local v31    # "tol2":D
    :cond_174
    move-wide/from16 v17, v3

    move-wide/from16 v45, v9

    move-wide/from16 v43, v11

    .end local v3    # "a":D
    .end local v9    # "v":D
    .end local v11    # "w":D
    .restart local v17    # "a":D
    .restart local v43    # "w":D
    .restart local v45    # "v":D
    if-eqz p1, :cond_17e

    move-wide v3, v1

    goto :goto_17f

    :cond_17e
    neg-double v3, v1

    :goto_17f
    invoke-virtual {v0, v3, v4}, Lorg/apache/commons/math/optimization/univariate/AbstractUnivariateRealOptimizer;->setFunctionValue(D)V

    .line 222
    return-wide v7

    .line 90
    .end local v1    # "fx":D
    .end local v5    # "b":D
    .end local v7    # "x":D
    .end local v13    # "tol1":D
    .end local v15    # "e":D
    .end local v17    # "a":D
    .end local v19    # "fv":D
    .end local v21    # "fw":D
    .end local v23    # "m":D
    .end local v29    # "d":D
    .end local v31    # "tol2":D
    .end local v43    # "w":D
    .end local v45    # "v":D
    :cond_183
    new-instance v1, Lorg/apache/commons/math/exception/NotStrictlyPositiveException;

    invoke-static/range {p10 .. p11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/apache/commons/math/exception/NotStrictlyPositiveException;-><init>(Ljava/lang/Number;)V

    throw v1

    .line 87
    :cond_18d
    new-instance v1, Lorg/apache/commons/math/exception/NotStrictlyPositiveException;

    invoke-static/range {p8 .. p9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/apache/commons/math/exception/NotStrictlyPositiveException;-><init>(Ljava/lang/Number;)V

    throw v1
.end method


# virtual methods
.method protected doOptimize()D
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/commons/math/MaxIterationsExceededException;,
            Lorg/apache/commons/math/FunctionEvaluationException;
        }
    .end annotation

    .line 54
    invoke-virtual {p0}, Lorg/apache/commons/math/optimization/univariate/AbstractUnivariateRealOptimizer;->getGoalType()Lorg/apache/commons/math/optimization/GoalType;

    move-result-object v0

    sget-object v1, Lorg/apache/commons/math/optimization/GoalType;->MINIMIZE:Lorg/apache/commons/math/optimization/GoalType;

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    :goto_9
    move v2, v0

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_9

    .line 55
    :goto_d
    invoke-virtual {p0}, Lorg/apache/commons/math/optimization/univariate/AbstractUnivariateRealOptimizer;->getMin()D

    move-result-wide v3

    invoke-virtual {p0}, Lorg/apache/commons/math/optimization/univariate/AbstractUnivariateRealOptimizer;->getStartValue()D

    move-result-wide v5

    invoke-virtual {p0}, Lorg/apache/commons/math/optimization/univariate/AbstractUnivariateRealOptimizer;->getMax()D

    move-result-wide v7

    .line 56
    invoke-virtual {p0}, Lorg/apache/commons/math/ConvergingAlgorithmImpl;->getRelativeAccuracy()D

    move-result-wide v9

    invoke-virtual {p0}, Lorg/apache/commons/math/ConvergingAlgorithmImpl;->getAbsoluteAccuracy()D

    move-result-wide v11

    .line 54
    move-object v1, p0

    invoke-direct/range {v1 .. v12}, Lorg/apache/commons/math/optimization/univariate/BrentOptimizer;->localMin(ZDDDDD)D

    move-result-wide v0

    return-wide v0
.end method
