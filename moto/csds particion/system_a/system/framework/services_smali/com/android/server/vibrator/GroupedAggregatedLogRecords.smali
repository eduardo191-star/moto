.class abstract Lcom/android/server/vibrator/GroupedAggregatedLogRecords;
.super Ljava/lang/Object;
.source "GroupedAggregatedLogRecords.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;,
        Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final mAggregationTimeLimitMs:I

.field private final mGroupedRecords:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/ArrayDeque<",
            "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<",
            "TT;>;>;>;"
        }
    .end annotation
.end field

.field private final mSizeLimit:I


# direct methods
.method constructor <init>(II)V
    .registers 4
    .param p1, "sizeLimit"    # I
    .param p2, "aggregationTimeLimitMs"    # I

    .line 39
    .local p0, "this":Lcom/android/server/vibrator/GroupedAggregatedLogRecords;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mGroupedRecords:Landroid/util/SparseArray;

    .line 41
    iput p1, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mSizeLimit:I

    .line 42
    iput p2, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mAggregationTimeLimitMs:I

    .line 43
    return-void
.end method


# virtual methods
.method final declared-synchronized add(Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;)Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)",
            "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<",
            "TT;>;"
        }
    .end annotation

    .local p0, "this":Lcom/android/server/vibrator/GroupedAggregatedLogRecords;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords<TT;>;"
    .local p1, "record":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;, "TT;"
    monitor-enter p0

    .line 60
    :try_start_1
    invoke-interface {p1}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;->getGroupKey()I

    move-result v0

    .line 61
    .local v0, "groupKey":I
    iget-object v1, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mGroupedRecords:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v1

    if-nez v1, :cond_1c

    .line 62
    iget-object v1, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mGroupedRecords:Landroid/util/SparseArray;

    new-instance v2, Ljava/util/ArrayDeque;

    iget v3, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mSizeLimit:I

    invoke-direct {v2, v3}, Ljava/util/ArrayDeque;-><init>(I)V

    invoke-virtual {v1, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_1c

    .line 59
    .end local v0    # "groupKey":I
    .end local p0    # "this":Lcom/android/server/vibrator/GroupedAggregatedLogRecords;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords<TT;>;"
    .end local p1    # "record":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;, "TT;"
    :catchall_1a
    move-exception p1

    goto :goto_5d

    .line 64
    .restart local v0    # "groupKey":I
    .restart local p1    # "record":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;, "TT;"
    :cond_1c
    :goto_1c
    iget-object v1, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mGroupedRecords:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayDeque;

    .line 65
    .local v1, "records":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<TT;>;>;"
    iget v2, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mAggregationTimeLimitMs:I

    if-lez v2, :cond_43

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_43

    .line 66
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->getLast()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;

    .line 67
    .local v2, "lastAggregatedRecord":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<TT;>;"
    iget v3, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mAggregationTimeLimitMs:I

    int-to-long v3, v3

    invoke-virtual {v2, p1, v3, v4}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;->mayAggregate(Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;J)Z

    move-result v3

    if-eqz v3, :cond_43

    .line 68
    invoke-virtual {v2, p1}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;->record(Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;)V
    :try_end_40
    .catchall {:try_start_1 .. :try_end_40} :catchall_1a

    .line 69
    monitor-exit p0

    const/4 v3, 0x0

    return-object v3

    .line 72
    .end local v2    # "lastAggregatedRecord":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<TT;>;"
    :cond_43
    const/4 v2, 0x0

    .line 73
    .local v2, "removedRecord":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<TT;>;"
    :try_start_44
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->size()I

    move-result v3

    iget v4, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mSizeLimit:I

    if-lt v3, v4, :cond_53

    .line 74
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;

    move-object v2, v3

    .line 76
    :cond_53
    new-instance v3, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;

    invoke-direct {v3, p1}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;-><init>(Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V
    :try_end_5b
    .catchall {:try_start_44 .. :try_end_5b} :catchall_1a

    .line 77
    monitor-exit p0

    return-object v2

    .line 59
    .end local v0    # "groupKey":I
    .end local v1    # "records":Ljava/util/ArrayDeque;, "Ljava/util/ArrayDeque<Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<TT;>;>;"
    .end local v2    # "removedRecord":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<TT;>;"
    .end local p1    # "record":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$SingleLogRecord;, "TT;"
    :goto_5d
    monitor-exit p0

    throw p1
.end method

.method final declared-synchronized dump(Landroid/util/IndentingPrintWriter;)V
    .registers 5
    .param p1, "pw"    # Landroid/util/IndentingPrintWriter;

    .local p0, "this":Lcom/android/server/vibrator/GroupedAggregatedLogRecords;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords<TT;>;"
    monitor-enter p0

    .line 81
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2
    :try_start_2
    iget-object v1, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mGroupedRecords:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_3d

    .line 82
    iget-object v1, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mGroupedRecords:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-virtual {p0, p1, v1}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->dumpGroupHeader(Landroid/util/IndentingPrintWriter;I)V

    .line 83
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 84
    iget-object v1, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mGroupedRecords:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_22
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;

    .line 85
    .local v2, "records":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<TT;>;"
    invoke-virtual {v2, p1}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;->dump(Landroid/util/IndentingPrintWriter;)V

    .line 86
    .end local v2    # "records":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<TT;>;"
    goto :goto_22

    .line 80
    .end local v0    # "i":I
    .end local p0    # "this":Lcom/android/server/vibrator/GroupedAggregatedLogRecords;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords<TT;>;"
    .end local p1    # "pw":Landroid/util/IndentingPrintWriter;
    :catchall_32
    move-exception p1

    goto :goto_40

    .line 87
    .restart local v0    # "i":I
    .restart local p1    # "pw":Landroid/util/IndentingPrintWriter;
    :cond_34
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    .line 88
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->println()V
    :try_end_3a
    .catchall {:try_start_2 .. :try_end_3a} :catchall_32

    .line 81
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_3d
    nop

    .line 90
    .end local v0    # "i":I
    monitor-exit p0

    return-void

    .line 80
    .end local p1    # "pw":Landroid/util/IndentingPrintWriter;
    :goto_40
    monitor-exit p0

    throw p1
.end method

.method final declared-synchronized dump(Landroid/util/proto/ProtoOutputStream;)V
    .registers 7
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;

    .local p0, "this":Lcom/android/server/vibrator/GroupedAggregatedLogRecords;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords<TT;>;"
    monitor-enter p0

    .line 93
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2
    :try_start_2
    iget-object v1, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mGroupedRecords:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_36

    .line 94
    iget-object v1, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mGroupedRecords:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->findGroupKeyProtoFieldId(I)J

    move-result-wide v1

    .line 95
    .local v1, "fieldId":J
    iget-object v3, p0, Lcom/android/server/vibrator/GroupedAggregatedLogRecords;->mGroupedRecords:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_20
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_32

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;

    .line 96
    .local v4, "records":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<TT;>;"
    invoke-virtual {v4, p1, v1, v2}, Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;->dump(Landroid/util/proto/ProtoOutputStream;J)V
    :try_end_2f
    .catchall {:try_start_2 .. :try_end_2f} :catchall_30

    .line 97
    .end local v4    # "records":Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords$AggregatedLogRecord<TT;>;"
    goto :goto_20

    .line 92
    .end local v0    # "i":I
    .end local v1    # "fieldId":J
    .end local p0    # "this":Lcom/android/server/vibrator/GroupedAggregatedLogRecords;, "Lcom/android/server/vibrator/GroupedAggregatedLogRecords<TT;>;"
    .end local p1    # "proto":Landroid/util/proto/ProtoOutputStream;
    :catchall_30
    move-exception p1

    goto :goto_39

    .line 95
    .restart local v0    # "i":I
    .restart local v1    # "fieldId":J
    .restart local p1    # "proto":Landroid/util/proto/ProtoOutputStream;
    :cond_32
    nop

    .line 93
    .end local v1    # "fieldId":J
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_36
    nop

    .line 99
    .end local v0    # "i":I
    monitor-exit p0

    return-void

    .line 92
    .end local p1    # "proto":Landroid/util/proto/ProtoOutputStream;
    :goto_39
    monitor-exit p0

    throw p1
.end method

.method abstract dumpGroupHeader(Landroid/util/IndentingPrintWriter;I)V
.end method

.method abstract findGroupKeyProtoFieldId(I)J
.end method
