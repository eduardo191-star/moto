.class public Lcom/android/server/wifi/util/IntHistogram;
.super Ljava/lang/Object;
.source "IntHistogram.java"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field private final mBucketBoundaries:[I

.field private mBuckets:Landroid/util/SparseIntArray;


# direct methods
.method public static synthetic $r8$lambda$V3zbi51Zxk7lhlkgGaPvftwP4PQ(III)Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;
    .registers 4

    .line 293
    new-instance v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    invoke-direct {v0}, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;-><init>()V

    .line 294
    iput p0, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->start:I

    .line 295
    iput p1, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->end:I

    .line 296
    iput p2, v0, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;->count:I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetmBuckets(Lcom/android/server/wifi/util/IntHistogram;)Landroid/util/SparseIntArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    return-object p0
.end method

.method public constructor <init>([I)V
    .registers 6

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_48

    .line 76
    array-length v0, p1

    if-eqz v0, :cond_48

    const/4 v0, 0x0

    .line 79
    :goto_9
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_38

    .line 80
    aget v1, p1, v0

    add-int/lit8 v2, v0, 0x1

    .line 81
    aget v3, p1, v2

    if-ge v1, v3, :cond_18

    move v0, v2

    goto :goto_9

    .line 83
    :cond_18
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 87
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p1, v0, v1, v2}, [Ljava/lang/Object;

    move-result-object p1

    .line 83
    const-string v0, "bucketBoundaries values must be strictly monotonically increasing, but value %d at index %d is greater or equal to value %d at index %d!"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 90
    :cond_38
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lcom/android/server/wifi/util/IntHistogram;->mBucketBoundaries:[I

    .line 91
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    return-void

    .line 77
    :cond_48
    const-string p0, "bucketBoundaries must be non-null and non-empty!"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private getBucketKey(I)I
    .registers 2

    .line 191
    iget-object p0, p0, Lcom/android/server/wifi/util/IntHistogram;->mBucketBoundaries:[I

    invoke-static {p0, p1}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    .line 192
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public add(II)V
    .registers 4

    .line 140
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/IntHistogram;->getBucketKey(I)I

    move-result p1

    .line 141
    iget-object v0, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    .line 142
    iget-object p0, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    add-int/2addr v0, p2

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public clear()V
    .registers 1

    .line 98
    iget-object p0, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    return-void
.end method

.method public getBucketByIndex(I)Lcom/android/server/wifi/util/IntHistogram$Bucket;
    .registers 6

    .line 120
    iget-object v0, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v0

    if-nez v0, :cond_b

    const/high16 v1, -0x80000000

    goto :goto_11

    .line 122
    :cond_b
    iget-object v1, p0, Lcom/android/server/wifi/util/IntHistogram;->mBucketBoundaries:[I

    add-int/lit8 v2, v0, -0x1

    aget v1, v1, v2

    .line 123
    :goto_11
    iget-object v2, p0, Lcom/android/server/wifi/util/IntHistogram;->mBucketBoundaries:[I

    array-length v3, v2

    if-ne v0, v3, :cond_1a

    const v0, 0x7fffffff

    goto :goto_1c

    .line 124
    :cond_1a
    aget v0, v2, v0

    .line 125
    :goto_1c
    iget-object p0, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result p0

    .line 126
    new-instance p1, Lcom/android/server/wifi/util/IntHistogram$Bucket;

    invoke-direct {p1, v1, v0, p0}, Lcom/android/server/wifi/util/IntHistogram$Bucket;-><init>(III)V

    return-object p1
.end method

.method public increment(I)V
    .registers 3

    const/4 v0, 0x1

    .line 133
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/util/IntHistogram;->add(II)V

    return-void
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2

    .line 235
    new-instance v0, Lcom/android/server/wifi/util/IntHistogram$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/util/IntHistogram$1;-><init>(Lcom/android/server/wifi/util/IntHistogram;)V

    return-object v0
.end method

.method public numNonEmptyBuckets()I
    .registers 1

    .line 106
    iget-object p0, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result p0

    return p0
.end method

.method public toProto()[Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;
    .registers 3

    .line 292
    new-instance v0, Lcom/android/server/wifi/util/IntHistogram$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/wifi/util/IntHistogram$$ExternalSyntheticLambda0;-><init>()V

    const-class v1, Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/util/IntHistogram;->toProto(Ljava/lang/Class;Lcom/android/server/wifi/util/IntHistogram$ProtobufConverter;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/server/wifi/proto/nano/WifiMetricsProto$HistogramBucketInt32;

    return-object p0
.end method

.method public toProto(Ljava/lang/Class;Lcom/android/server/wifi/util/IntHistogram$ProtobufConverter;)[Ljava/lang/Object;
    .registers 7

    .line 279
    iget-object v0, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    .line 281
    invoke-virtual {p0}, Lcom/android/server/wifi/util/IntHistogram;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/util/IntHistogram$Bucket;

    .line 282
    iget v2, v1, Lcom/android/server/wifi/util/IntHistogram$Bucket;->start:I

    iget v3, v1, Lcom/android/server/wifi/util/IntHistogram$Bucket;->end:I

    iget v1, v1, Lcom/android/server/wifi/util/IntHistogram$Bucket;->count:I

    invoke-interface {p2, v2, v3, v1}, Lcom/android/server/wifi/util/IntHistogram$ProtobufConverter;->convert(III)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_2c
    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 201
    iget-object v0, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-gtz v0, :cond_b

    .line 202
    const-string p0, "{}"

    return-object p0

    .line 205
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 207
    :goto_13
    iget-object v2, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_69

    if-lez v1, :cond_22

    .line 209
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    :cond_22
    iget-object v2, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    const/16 v3, 0x5b

    .line 212
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-nez v2, :cond_35

    .line 214
    const-string v3, "Integer.MIN_VALUE"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3e

    .line 216
    :cond_35
    iget-object v3, p0, Lcom/android/server/wifi/util/IntHistogram;->mBucketBoundaries:[I

    add-int/lit8 v4, v2, -0x1

    aget v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_3e
    const/16 v3, 0x2c

    .line 218
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 219
    iget-object v3, p0, Lcom/android/server/wifi/util/IntHistogram;->mBucketBoundaries:[I

    array-length v4, v3

    if-ne v2, v4, :cond_4e

    .line 220
    const-string v2, "Integer.MAX_VALUE]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_58

    .line 222
    :cond_4e
    aget v2, v3, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x29

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_58
    const/16 v2, 0x3d

    .line 224
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/util/IntHistogram;->mBuckets:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_69
    const/16 p0, 0x7d

    .line 226
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 227
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
