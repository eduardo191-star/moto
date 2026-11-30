.class public abstract Lcom/android/server/wifi/util/MetricsUtils;
.super Ljava/lang/Object;
.source "MetricsUtils.java"


# direct methods
.method public static addValueToLinearHistogram(ILandroid/util/SparseIntArray;[I)I
    .registers 7

    .line 154
    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v1, v0, :cond_e

    aget v3, p2, v1

    if-lt p0, v3, :cond_e

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 163
    :cond_e
    invoke-virtual {p1, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    .line 164
    invoke-virtual {p1, v2, p0}, Landroid/util/SparseIntArray;->put(II)V

    return p0
.end method

.method public static addValueToLogHistogram(JLandroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)I
    .registers 12

    .line 90
    iget v0, p3, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->b:I

    int-to-long v0, v0

    sub-long v0, p0, v0

    long-to-double v0, v0

    iget v2, p3, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->p:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    const-wide/16 v2, 0x0

    cmpl-double v2, v0, v2

    if-lez v2, :cond_19

    .line 93
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    iget-wide v2, p3, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->mLog:D

    div-double/2addr v0, v2

    double-to-int v0, v0

    goto :goto_1a

    :cond_19
    const/4 v0, -0x1

    :goto_1a
    if-gez v0, :cond_1f

    const/4 v0, 0x0

    move p0, v0

    goto :goto_4d

    .line 99
    :cond_1f
    iget v1, p3, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->n:I

    if-lt v0, v1, :cond_2a

    add-int/lit8 v0, v1, -0x1

    .line 101
    iget p0, p3, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->s:I

    add-int/lit8 p0, p0, -0x1

    goto :goto_4d

    :cond_2a
    long-to-double p0, p0

    .line 103
    iget-object v2, p3, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->bb:[D

    aget-wide v3, v2, v0

    sub-double v3, p0, v3

    iget-object v5, p3, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->sbw:[D

    aget-wide v6, v5, v0

    div-double/2addr v3, v6

    double-to-int v3, v3

    .line 104
    iget v4, p3, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->s:I

    if-lt v3, v4, :cond_4c

    add-int/lit8 v0, v0, 0x1

    if-lt v0, v1, :cond_44

    add-int/lit8 v0, v1, -0x1

    add-int/lit8 p0, v4, -0x1

    goto :goto_4d

    .line 110
    :cond_44
    aget-wide v1, v2, v0

    sub-double/2addr p0, v1

    aget-wide v1, v5, v0

    div-double/2addr p0, v1

    double-to-int p0, p0

    goto :goto_4d

    :cond_4c
    move p0, v3

    .line 114
    :goto_4d
    iget p1, p3, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->s:I

    mul-int/2addr v0, p1

    add-int/2addr v0, p0

    .line 117
    invoke-virtual {p2, v0}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    .line 118
    invoke-virtual {p2, v0, p0}, Landroid/util/SparseIntArray;->put(II)V

    return p0
.end method

.method public static convertBssidBlocklistReasonToWifiProtoEnum(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_22

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/16 p0, 0xc

    return p0

    :pswitch_8
    const/16 p0, 0xb

    return p0

    :pswitch_b
    const/16 p0, 0xa

    return p0

    :pswitch_e
    const/16 p0, 0x9

    return p0

    :pswitch_11
    const/16 p0, 0x8

    return p0

    :pswitch_14
    const/4 p0, 0x7

    return p0

    :pswitch_16
    const/4 p0, 0x6

    return p0

    :pswitch_18
    const/4 p0, 0x5

    return p0

    :pswitch_1a
    const/4 p0, 0x4

    return p0

    :pswitch_1c
    const/4 p0, 0x3

    return p0

    :pswitch_1e
    const/4 p0, 0x2

    return p0

    :pswitch_20
    const/4 p0, 0x1

    return p0

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static convertNetworkSelectionDisableReasonToWifiProtoEnum(I)I
    .registers 1

    .line 0
    packed-switch p0, :pswitch_data_16

    :pswitch_3
    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/16 p0, 0xe

    return p0

    :pswitch_8
    const/4 p0, 0x3

    return p0

    :pswitch_a
    const/16 p0, 0xd

    return p0

    :pswitch_d
    const/4 p0, 0x2

    return p0

    :pswitch_f
    const/16 p0, 0x8

    return p0

    :pswitch_12
    const/4 p0, 0x7

    return p0

    :pswitch_14
    const/4 p0, 0x5

    return p0

    :pswitch_data_16
    .packed-switch 0x1
        :pswitch_14
        :pswitch_12
        :pswitch_f
        :pswitch_d
        :pswitch_a
        :pswitch_d
        :pswitch_3
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public static linearHistogramToGenericBuckets(Landroid/util/SparseIntArray;[I)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;
    .registers 9

    .line 175
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    new-array v0, v0, [Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    const/4 v1, 0x0

    move v2, v1

    .line 176
    :goto_8
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_4c

    .line 177
    invoke-virtual {p0, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    .line 179
    new-instance v4, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    invoke-direct {v4}, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;-><init>()V

    aput-object v4, v0, v2

    if-nez v3, :cond_26

    const-wide/32 v5, -0x80000000

    .line 181
    iput-wide v5, v4, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->start:J

    .line 182
    aget v3, p1, v1

    int-to-long v5, v3

    iput-wide v5, v4, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->end:J

    goto :goto_43

    .line 183
    :cond_26
    array-length v5, p1

    if-eq v3, v5, :cond_36

    add-int/lit8 v5, v3, -0x1

    .line 184
    aget v5, p1, v5

    int-to-long v5, v5

    iput-wide v5, v4, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->start:J

    .line 185
    aget v3, p1, v3

    int-to-long v5, v3

    iput-wide v5, v4, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->end:J

    goto :goto_43

    .line 187
    :cond_36
    array-length v3, p1

    add-int/lit8 v3, v3, -0x1

    aget v3, p1, v3

    int-to-long v5, v3

    iput-wide v5, v4, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->start:J

    const-wide/32 v5, 0x7fffffff

    .line 188
    iput-wide v5, v4, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->end:J

    .line 190
    :goto_43
    invoke-virtual {p0, v2}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    iput v3, v4, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->count:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_4c
    return-object v0
.end method

.method public static logHistogramToGenericBuckets(Landroid/util/SparseIntArray;Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;)[Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;
    .registers 14

    .line 129
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    new-array v0, v0, [Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    const/4 v1, 0x0

    .line 130
    :goto_7
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_3f

    .line 131
    invoke-virtual {p0, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    .line 133
    new-instance v3, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;

    invoke-direct {v3}, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;-><init>()V

    aput-object v3, v0, v1

    .line 134
    iget-object v4, p1, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->bb:[D

    iget v5, p1, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->s:I

    div-int v6, v2, v5

    aget-wide v6, v4, v6

    iget-object v4, p1, Lcom/android/server/wifi/util/MetricsUtils$LogHistParms;->sbw:[D

    div-int v8, v2, v5

    aget-wide v8, v4, v8

    rem-int v10, v2, v5

    int-to-double v10, v10

    mul-double/2addr v8, v10

    add-double/2addr v6, v8

    double-to-long v6, v6

    iput-wide v6, v3, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->start:J

    long-to-double v6, v6

    .line 135
    div-int/2addr v2, v5

    aget-wide v4, v4, v2

    add-double/2addr v6, v4

    double-to-long v4, v6

    iput-wide v4, v3, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->end:J

    .line 136
    invoke-virtual {p0, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    iput v2, v3, Lcom/android/server/wifi/util/MetricsUtils$GenericBucket;->count:I

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_3f
    return-object v0
.end method
