.class public final Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public lazyOverflowIterator:Ljava/util/Iterator;

.field public nextCalledBeforeRemove:Z

.field public pos:I

.field public synthetic this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;


# virtual methods
.method public final getOverflowIterator()Ljava/util/Iterator;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->lazyOverflowIterator:Ljava/util/Iterator;

    .line 2
    .line 3
    if-nez v0, :cond_12

    .line 4
    .line 5
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 8
    .line 9
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iput-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->lazyOverflowIterator:Ljava/util/Iterator;

    .line 18
    .line 19
    :cond_12
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->lazyOverflowIterator:Ljava/util/Iterator;

    .line 20
    .line 21
    return-object p0
.end method

.method public final hasNext()Z
    .registers 5

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->pos:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    add-int/2addr v0, v1

    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 6
    .line 7
    iget v3, v2, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 8
    .line 9
    if-lt v0, v3, :cond_1f

    .line 10
    .line 11
    iget-object v0, v2, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->overflowEntries:Ljava/util/Map;

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_1d

    .line 18
    .line 19
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->getOverflowIterator()Ljava/util/Iterator;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    if-eqz p0, :cond_1d

    .line 28
    .line 29
    goto :goto_1f

    .line 30
    :cond_1d
    const/4 p0, 0x0

    .line 31
    return p0

    .line 32
    :cond_1f
    :goto_1f
    return v1
.end method

.method public final next()Ljava/lang/Object;
    .registers 4

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->nextCalledBeforeRemove:Z

    .line 3
    .line 4
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->pos:I

    .line 5
    .line 6
    add-int/2addr v1, v0

    .line 7
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->pos:I

    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 10
    .line 11
    iget v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 12
    .line 13
    if-ge v1, v2, :cond_15

    .line 14
    .line 15
    iget-object p0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entries:[Ljava/lang/Object;

    .line 16
    .line 17
    aget-object p0, p0, v1

    .line 18
    .line 19
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 20
    .line 21
    return-object p0

    .line 22
    :cond_15
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->getOverflowIterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    check-cast p0, Ljava/util/Map$Entry;

    .line 31
    .line 32
    return-object p0
.end method

.method public final remove()V
    .registers 4

    .line 1
    iget-boolean v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->nextCalledBeforeRemove:Z

    .line 2
    .line 3
    if-eqz v0, :cond_26

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->nextCalledBeforeRemove:Z

    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 9
    .line 10
    sget v1, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->$r8$clinit:I

    .line 11
    .line 12
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->checkMutable()V

    .line 13
    .line 14
    .line 15
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->pos:I

    .line 16
    .line 17
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 18
    .line 19
    iget v2, v1, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->entriesSize:I

    .line 20
    .line 21
    if-ge v0, v2, :cond_1e

    .line 22
    .line 23
    add-int/lit8 v2, v0, -0x1

    .line 24
    .line 25
    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->pos:I

    .line 26
    .line 27
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->removeArrayEntryAt(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1e
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->getOverflowIterator()Ljava/util/Iterator;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :cond_26
    const-string p0, "remove() was called before next()"

    .line 40
    .line 41
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    return-void
.end method
