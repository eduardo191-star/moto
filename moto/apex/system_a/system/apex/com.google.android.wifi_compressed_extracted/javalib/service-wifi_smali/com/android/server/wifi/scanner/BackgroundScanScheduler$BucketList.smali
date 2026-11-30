.class Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;
.super Ljava/lang/Object;
.source "BackgroundScanScheduler.java"


# instance fields
.field private mActiveBucketCount:I

.field private final mBuckets:[Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

.field private final mTimePeriodSortComparator:Ljava/util/Comparator;

.field final synthetic this$0:Lcom/android/server/wifi/scanner/BackgroundScanScheduler;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/scanner/BackgroundScanScheduler;)V
    .registers 2

    .line 259
    iput-object p1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->this$0:Lcom/android/server/wifi/scanner/BackgroundScanScheduler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 250
    new-instance p1, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList$1;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList$1;-><init>(Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;)V

    iput-object p1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mTimePeriodSortComparator:Ljava/util/Comparator;

    const/4 p1, 0x0

    .line 257
    iput p1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mActiveBucketCount:I

    .line 260
    invoke-static {}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->-$$Nest$sfgetPREDEFINED_BUCKET_PERIODS()[I

    move-result-object p1

    array-length p1, p1

    new-array p1, p1, [Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    iput-object p1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mBuckets:[Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    return-void
.end method


# virtual methods
.method public clear(I)V
    .registers 4

    .line 269
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mBuckets:[Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    aget-object v1, v0, p1

    if-eqz v1, :cond_f

    .line 270
    iget v1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mActiveBucketCount:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mActiveBucketCount:I

    const/4 p0, 0x0

    .line 271
    aput-object p0, v0, p1

    :cond_f
    return-void
.end method

.method public clearAll()V
    .registers 3

    .line 264
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mBuckets:[Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 265
    iput v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mActiveBucketCount:I

    return-void
.end method

.method public get(I)Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;
    .registers 2

    .line 289
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mBuckets:[Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    aget-object p0, p0, p1

    return-object p0
.end method

.method public getActiveRegularBucketCount()I
    .registers 2

    .line 301
    invoke-static {}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->-$$Nest$sfgetEXPONENTIAL_BACK_OFF_BUCKET_IDX()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->isActive(I)Z

    move-result v0

    .line 304
    iget p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mActiveBucketCount:I

    if-eqz v0, :cond_e

    add-int/lit8 p0, p0, -0x1

    :cond_e
    return p0
.end method

.method public getOrCreate(I)Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;
    .registers 5

    .line 276
    iget-object v0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mBuckets:[Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    aget-object v1, v0, p1

    if-nez v1, :cond_1b

    .line 278
    iget v1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mActiveBucketCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mActiveBucketCount:I

    .line 279
    new-instance v1, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->this$0:Lcom/android/server/wifi/scanner/BackgroundScanScheduler;

    invoke-static {}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->-$$Nest$sfgetPREDEFINED_BUCKET_PERIODS()[I

    move-result-object v2

    aget v2, v2, p1

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;-><init>(Lcom/android/server/wifi/scanner/BackgroundScanScheduler;I)V

    aput-object v1, v0, p1

    :cond_1b
    return-object v1
.end method

.method public getSortedActiveRegularBucketList()Ljava/util/List;
    .registers 5

    .line 312
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 313
    :goto_6
    iget-object v2, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mBuckets:[Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    array-length v3, v2

    if-ge v1, v3, :cond_1f

    .line 314
    aget-object v2, v2, v1

    if-eqz v2, :cond_1c

    invoke-static {}, Lcom/android/server/wifi/scanner/BackgroundScanScheduler;->-$$Nest$sfgetEXPONENTIAL_BACK_OFF_BUCKET_IDX()I

    move-result v2

    if-eq v1, v2, :cond_1c

    .line 315
    iget-object v2, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mBuckets:[Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 318
    :cond_1f
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mTimePeriodSortComparator:Ljava/util/Comparator;

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method public isActive(I)Z
    .registers 2

    .line 285
    iget-object p0, p0, Lcom/android/server/wifi/scanner/BackgroundScanScheduler$BucketList;->mBuckets:[Lcom/android/server/wifi/scanner/BackgroundScanScheduler$Bucket;

    aget-object p0, p0, p1

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
