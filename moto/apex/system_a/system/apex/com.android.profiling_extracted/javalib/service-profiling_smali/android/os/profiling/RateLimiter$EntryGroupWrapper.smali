.class public final Landroid/os/profiling/RateLimiter$EntryGroupWrapper;
.super Ljava/lang/Object;
.source "RateLimiter.java"


# instance fields
.field final mEntries:Ljava/util/Queue;

.field private final mLock:Ljava/lang/Object;

.field mMaxCost:I

.field mMaxCostPerUid:I

.field final mPerUidCost:Landroid/util/SparseIntArray;

.field final mTimeRangeMs:J

.field mTotalCost:I


# direct methods
.method constructor <init>(IIJ)V
    .registers 6

    .line 573
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 561
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mLock:Ljava/lang/Object;

    .line 574
    monitor-enter v0

    .line 575
    :try_start_b
    iput p1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mMaxCost:I

    .line 576
    iput p2, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mMaxCostPerUid:I

    .line 577
    iput-wide p3, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTimeRangeMs:J

    .line 578
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mEntries:Ljava/util/Queue;

    .line 579
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mPerUidCost:Landroid/util/SparseIntArray;

    .line 580
    monitor-exit v0

    return-void

    :catchall_21
    move-exception p0

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_b .. :try_end_23} :catchall_21

    throw p0
.end method


# virtual methods
.method public add(IIJ)V
    .registers 8

    .line 597
    iget-object v0, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 598
    :try_start_3
    iget v1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTotalCost:I

    add-int/2addr v1, p2

    iput v1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTotalCost:I

    .line 599
    iget-object v1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mPerUidCost:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v1

    if-gez v1, :cond_18

    .line 601
    iget-object v1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mPerUidCost:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1, p2}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_22

    :catchall_16
    move-exception p0

    goto :goto_32

    .line 603
    :cond_18
    iget-object v2, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mPerUidCost:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    add-int/2addr v1, p2

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 605
    :goto_22
    iget-object p0, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mEntries:Ljava/util/Queue;

    new-instance v1, Landroid/os/profiling/RateLimiter$CollectionEntry;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-direct {v1, p1, p2, p3}, Landroid/os/profiling/RateLimiter$CollectionEntry;-><init>(IILjava/lang/Long;)V

    invoke-interface {p0, v1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 606
    monitor-exit v0

    return-void

    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_16

    throw p0
.end method

.method public cleanUpOldRecords()V
    .registers 5

    .line 613
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTimeRangeMs:J

    sub-long/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->removeOlderThan(J)V

    return-void
.end method

.method isProfilingAllowed(IIJ)I
    .registers 8

    .line 654
    iget-object v0, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 655
    :try_start_3
    iget-wide v1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTimeRangeMs:J

    sub-long/2addr p3, v1

    invoke-virtual {p0, p3, p4}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->removeOlderThan(J)V

    .line 656
    iget p3, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTotalCost:I

    add-int/2addr p3, p2

    iget p4, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mMaxCost:I

    if-le p3, p4, :cond_15

    .line 657
    monitor-exit v0

    const/4 p0, 0x2

    return p0

    :catchall_13
    move-exception p0

    goto :goto_26

    .line 659
    :cond_15
    iget-object p3, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mPerUidCost:Landroid/util/SparseIntArray;

    const/4 p4, 0x0

    invoke-virtual {p3, p1, p4}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1

    add-int/2addr p1, p2

    iget p0, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mMaxCostPerUid:I

    if-le p1, p0, :cond_24

    .line 660
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 662
    :cond_24
    monitor-exit v0

    return p4

    .line 663
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_13

    throw p0
.end method

.method public maybeUpdateMaxCosts(II)V
    .registers 4

    .line 585
    iget-object v0, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-ltz p1, :cond_a

    .line 587
    :try_start_5
    iput p1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mMaxCost:I

    goto :goto_a

    :catchall_8
    move-exception p0

    goto :goto_10

    :cond_a
    :goto_a
    if-ltz p2, :cond_e

    .line 590
    iput p2, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mMaxCostPerUid:I

    .line 592
    :cond_e
    monitor-exit v0

    return-void

    :goto_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_8

    throw p0
.end method

.method public removeOlderThan(J)V
    .registers 9

    .line 622
    iget-object v0, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 623
    :cond_3
    :goto_3
    :try_start_3
    iget-object v1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mEntries:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_52

    iget-object v1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mEntries:Ljava/util/Queue;

    .line 624
    invoke-interface {v1}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/profiling/RateLimiter$CollectionEntry;

    iget-object v1, v1, Landroid/os/profiling/RateLimiter$CollectionEntry;->mTimestamp:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-gtz v1, :cond_52

    .line 625
    iget-object v1, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mEntries:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/profiling/RateLimiter$CollectionEntry;

    if-nez v1, :cond_2b

    .line 627
    monitor-exit v0

    return-void

    :catchall_29
    move-exception p0

    goto :goto_54

    .line 629
    :cond_2b
    iget v2, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTotalCost:I

    iget v3, v1, Landroid/os/profiling/RateLimiter$CollectionEntry;->mCost:I

    sub-int/2addr v2, v3

    iput v2, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTotalCost:I

    const/4 v3, 0x0

    if-gez v2, :cond_37

    .line 631
    iput v3, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTotalCost:I

    .line 633
    :cond_37
    iget-object v2, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mPerUidCost:Landroid/util/SparseIntArray;

    iget v4, v1, Landroid/os/profiling/RateLimiter$CollectionEntry;->mUid:I

    invoke-virtual {v2, v4}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v2

    if-ltz v2, :cond_3

    .line 635
    iget-object v4, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mPerUidCost:Landroid/util/SparseIntArray;

    .line 636
    invoke-virtual {v4, v2}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    iget v1, v1, Landroid/os/profiling/RateLimiter$CollectionEntry;->mCost:I

    sub-int/2addr v5, v1

    .line 635
    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v4, v2, v1}, Landroid/util/SparseIntArray;->setValueAt(II)V

    goto :goto_3

    .line 639
    :cond_52
    monitor-exit v0

    return-void

    :goto_54
    monitor-exit v0
    :try_end_55
    .catchall {:try_start_3 .. :try_end_55} :catchall_29

    throw p0
.end method

.method toProto()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;
    .registers 5

    .line 667
    iget-object v0, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 669
    :try_start_3
    invoke-static {}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->newBuilder()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder;

    move-result-object v1

    .line 671
    iget-object p0, p0, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mEntries:Ljava/util/Queue;

    invoke-interface {p0}, Ljava/util/Queue;->size()I

    move-result v2

    new-array v2, v2, [Landroid/os/profiling/RateLimiter$CollectionEntry;

    invoke-interface {p0, v2}, Ljava/util/Queue;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/os/profiling/RateLimiter$CollectionEntry;

    const/4 v2, 0x0

    .line 672
    :goto_16
    array-length v3, p0

    if-ge v2, v3, :cond_27

    .line 673
    aget-object v3, p0, v2

    invoke-virtual {v3}, Landroid/os/profiling/RateLimiter$CollectionEntry;->toProto()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder;->addEntries(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;)Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Builder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :catchall_25
    move-exception p0

    goto :goto_2f

    .line 676
    :cond_27
    invoke-virtual {v1}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    check-cast p0, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    monitor-exit v0

    return-object p0

    .line 677
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_25

    throw p0
.end method
