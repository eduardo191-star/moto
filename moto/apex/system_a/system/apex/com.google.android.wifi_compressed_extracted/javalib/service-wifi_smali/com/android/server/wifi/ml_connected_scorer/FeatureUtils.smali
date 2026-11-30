.class abstract Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;
.super Ljava/lang/Object;
.source "FeatureUtils.java"


# static fields
.field private static final FEATURE_NORM_MEANS:[D

.field private static final FEATURE_NORM_STDS:[D


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x2d

    .line 26
    new-array v1, v0, [D

    sput-object v1, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->FEATURE_NORM_MEANS:[D

    .line 27
    new-array v0, v0, [D

    sput-object v0, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->FEATURE_NORM_STDS:[D

    return-void
.end method

.method private static computeMeans([[D)[D
    .registers 14

    .line 77
    invoke-static {}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->getNormMeans()[D

    move-result-object v0

    .line 78
    invoke-static {}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->getNumFeaturesPerArray()I

    move-result v1

    .line 80
    new-array v2, v1, [D

    const/4 v3, 0x0

    move v4, v3

    :goto_c
    if-ge v4, v1, :cond_39

    .line 83
    array-length v5, p0

    move v6, v3

    move v7, v6

    :goto_11
    if-ge v6, v5, :cond_29

    aget-object v8, p0, v6

    .line 84
    aget-wide v9, v8, v4

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    move-result v9

    if-nez v9, :cond_26

    .line 85
    aget-wide v9, v2, v4

    aget-wide v11, v8, v4

    add-double/2addr v9, v11

    aput-wide v9, v2, v4

    add-int/lit8 v7, v7, 0x1

    :cond_26
    add-int/lit8 v6, v6, 0x1

    goto :goto_11

    :cond_29
    if-lez v7, :cond_32

    .line 90
    aget-wide v5, v2, v4

    int-to-double v7, v7

    div-double/2addr v5, v7

    aput-wide v5, v2, v4

    goto :goto_36

    .line 92
    :cond_32
    aget-wide v5, v0, v4

    aput-wide v5, v2, v4

    :goto_36
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_39
    return-object v2
.end method

.method private static computeStds([[D[D)[D
    .registers 12

    .line 100
    invoke-static {}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->getNumFeaturesPerArray()I

    move-result v0

    .line 101
    new-array v1, v0, [D

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v0, :cond_2e

    .line 103
    array-length v4, p0

    move v5, v2

    :goto_c
    if-ge v5, v4, :cond_1e

    aget-object v6, p0, v5

    .line 104
    aget-wide v6, v6, v3

    aget-wide v8, p1, v3

    sub-double/2addr v6, v8

    .line 105
    aget-wide v8, v1, v3

    mul-double/2addr v6, v6

    add-double/2addr v8, v6

    aput-wide v8, v1, v3

    add-int/lit8 v5, v5, 0x1

    goto :goto_c

    .line 107
    :cond_1e
    aget-wide v4, v1, v3

    array-length v6, p0

    int-to-double v6, v6

    div-double/2addr v4, v6

    aput-wide v4, v1, v3

    .line 108
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    aput-wide v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_2e
    return-object v1
.end method

.method public static extractFeatures(Ljava/util/Deque;)[D
    .registers 11

    .line 31
    invoke-interface {p0}, Ljava/util/Deque;->size()I

    move-result v0

    .line 32
    invoke-static {}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->getNumFeaturesPerArray()I

    move-result v1

    const/4 v2, 0x2

    .line 34
    new-array v2, v2, [I

    const/4 v3, 0x1

    aput v1, v2, v3

    const/4 v4, 0x0

    aput v0, v2, v4

    sget-object v5, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[D

    .line 37
    invoke-interface {p0}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v5, v4

    :goto_1e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_32

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;

    .line 38
    invoke-virtual {v6}, Lcom/android/server/wifi/ml_connected_scorer/WifiUsabilityStatsEntryWrapper;->getFeaturesAsArray()[D

    move-result-object v6

    aput-object v6, v2, v5

    add-int/2addr v5, v3

    goto :goto_1e

    .line 43
    :cond_32
    invoke-static {v2}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->computeMeans([[D)[D

    move-result-object p0

    .line 44
    invoke-static {v2, p0}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->replaceNaNs([[D[D)V

    .line 45
    invoke-static {v2, p0}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->computeStds([[D[D)[D

    move-result-object v5

    mul-int/lit8 v6, v1, 0x3

    .line 48
    new-array v6, v6, [D

    :goto_41
    if-ge v4, v1, :cond_5b

    add-int/lit8 v7, v0, -0x1

    .line 52
    aget-object v7, v2, v7

    aget-wide v7, v7, v4

    aput-wide v7, v6, v4

    add-int v7, v4, v1

    .line 53
    aget-wide v8, p0, v4

    aput-wide v8, v6, v7

    mul-int/lit8 v7, v1, 0x2

    add-int/2addr v7, v4

    .line 54
    aget-wide v8, v5, v4

    aput-wide v8, v6, v7

    add-int/lit8 v4, v4, 0x1

    goto :goto_41

    .line 57
    :cond_5b
    invoke-static {v6}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->normalize([D)[D

    move-result-object p0

    return-object p0
.end method

.method public static getMeanCcaBusyRatio()D
    .registers 2

    .line 142
    sget-object v0, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->FEATURE_NORM_MEANS:[D

    const/4 v1, 0x3

    aget-wide v0, v0, v1

    return-wide v0
.end method

.method public static getNormMeans()[D
    .registers 1

    .line 132
    sget-object v0, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->FEATURE_NORM_MEANS:[D

    return-object v0
.end method

.method public static getNormStds()[D
    .registers 1

    .line 137
    sget-object v0, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->FEATURE_NORM_STDS:[D

    return-object v0
.end method

.method public static getNumFeaturesPerArray()I
    .registers 1

    .line 0
    const/16 v0, 0xf

    return v0
.end method

.method private static normalize([D)[D
    .registers 9

    .line 62
    invoke-static {}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->getNormMeans()[D

    move-result-object v0

    .line 63
    invoke-static {}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->getNormStds()[D

    move-result-object v1

    .line 65
    array-length v2, p0

    new-array v2, v2, [D

    const/4 v3, 0x0

    .line 66
    :goto_c
    array-length v4, p0

    if-ge v3, v4, :cond_1c

    .line 67
    aget-wide v4, p0, v3

    aget-wide v6, v0, v3

    sub-double/2addr v4, v6

    aget-wide v6, v1, v3

    div-double/2addr v4, v6

    aput-wide v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_1c
    return-object v2
.end method

.method private static replaceNaNs([[D[D)V
    .registers 10

    .line 115
    invoke-static {}, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->getNumFeaturesPerArray()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-ge v2, v0, :cond_20

    .line 117
    array-length v3, p0

    move v4, v1

    :goto_a
    if-ge v4, v3, :cond_1d

    aget-object v5, p0, v4

    .line 118
    aget-wide v6, v5, v2

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v6

    if-eqz v6, :cond_1a

    .line 119
    aget-wide v6, p1, v2

    aput-wide v6, v5, v2

    :cond_1a
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_20
    return-void
.end method

.method public static setNormMeans(Ljava/util/List;)V
    .registers 5

    const/4 v0, 0x0

    .line 147
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_18

    .line 148
    sget-object v1, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->FEATURE_NORM_MEANS:[D

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_18
    return-void
.end method

.method public static setNormStds(Ljava/util/List;)V
    .registers 5

    const/4 v0, 0x0

    .line 154
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_18

    .line 155
    sget-object v1, Lcom/android/server/wifi/ml_connected_scorer/FeatureUtils;->FEATURE_NORM_STDS:[D

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_18
    return-void
.end method
