.class final Ljava/util/concurrent/ForkJoinPool$WorkQueue;
.super Ljava/lang/Object;
.source "ForkJoinPool.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/concurrent/ForkJoinPool;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "WorkQueue"
.end annotation


# static fields
.field private static final blacklist ABASE:J

.field private static final blacklist ACCESS:J

.field private static final greylist-max-o ASHIFT:I

.field private static final blacklist PHASE:J

.field private static final blacklist U:Ljdk/internal/misc/Unsafe;


# instance fields
.field volatile blacklist access:I

.field greylist-max-o array:[Ljava/util/concurrent/ForkJoinTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;"
        }
    .end annotation
.end field

.field greylist-max-o base:I

.field greylist-max-o config:I

.field greylist-max-o nsteals:I

.field final greylist-max-o owner:Ljava/util/concurrent/ForkJoinWorkerThread;

.field volatile blacklist phase:I

.field volatile blacklist source:I

.field greylist-max-o stackPred:I

.field greylist-max-o top:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 5

    .line 1475
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    .line 1476
    const-class v0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;

    .line 1477
    .local v0, "klass":Ljava/lang/Class;, "Ljava/lang/Class<Ljava/util/concurrent/ForkJoinPool$WorkQueue;>;"
    sget-object v1, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    const-string v2, "access"

    invoke-virtual {v1, v0, v2}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v1

    sput-wide v1, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->ACCESS:J

    .line 1478
    sget-object v1, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    const-string v2, "phase"

    invoke-virtual {v1, v0, v2}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v1

    sput-wide v1, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->PHASE:J

    .line 1479
    const-class v1, [Ljava/util/concurrent/ForkJoinTask;

    .line 1480
    .local v1, "aklass":Ljava/lang/Class;, "Ljava/lang/Class<[Ljava/util/concurrent/ForkJoinTask;>;"
    sget-object v2, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v2, v1}, Ljdk/internal/misc/Unsafe;->arrayBaseOffset(Ljava/lang/Class;)I

    move-result v2

    int-to-long v2, v2

    sput-wide v2, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->ABASE:J

    .line 1481
    sget-object v2, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v2, v1}, Ljdk/internal/misc/Unsafe;->arrayIndexScale(Ljava/lang/Class;)I

    move-result v2

    .line 1482
    .local v2, "scale":I
    invoke-static {v2}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v3

    rsub-int/lit8 v3, v3, 0x1f

    sput v3, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->ASHIFT:I

    .line 1483
    add-int/lit8 v3, v2, -0x1

    and-int/2addr v3, v2

    if-nez v3, :cond_3b

    .line 1485
    .end local v0    # "klass":Ljava/lang/Class;, "Ljava/lang/Class<Ljava/util/concurrent/ForkJoinPool$WorkQueue;>;"
    .end local v1    # "aklass":Ljava/lang/Class;, "Ljava/lang/Class<[Ljava/util/concurrent/ForkJoinTask;>;"
    .end local v2    # "scale":I
    return-void

    .line 1484
    .restart local v0    # "klass":Ljava/lang/Class;, "Ljava/lang/Class<Ljava/util/concurrent/ForkJoinPool$WorkQueue;>;"
    .restart local v1    # "aklass":Ljava/lang/Class;, "Ljava/lang/Class<[Ljava/util/concurrent/ForkJoinTask;>;"
    .restart local v2    # "scale":I
    :cond_3b
    new-instance v3, Ljava/lang/Error;

    const-string v4, "array index scale not a power of two"

    invoke-direct {v3, v4}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method constructor blacklist <init>(Ljava/util/concurrent/ForkJoinWorkerThread;I)V
    .registers 4
    .param p1, "owner"    # Ljava/util/concurrent/ForkJoinWorkerThread;
    .param p2, "config"    # I

    .line 1110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1111
    iput-object p1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->owner:Ljava/util/concurrent/ForkJoinWorkerThread;

    .line 1112
    iput p2, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->config:I

    .line 1113
    const/4 v0, 0x1

    iput v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    iput v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    .line 1114
    return-void
.end method

.method static blacklist casSlotToNull([Ljava/util/concurrent/ForkJoinTask;ILjava/util/concurrent/ForkJoinTask;)Z
    .registers 9
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;I",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;)Z"
        }
    .end annotation

    .line 1093
    .local p0, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    .local p2, "c":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    sget-object v0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    int-to-long v1, p1

    sget v3, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->ASHIFT:I

    shl-long/2addr v1, v3

    sget-wide v3, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->ABASE:J

    add-long v2, v1, v3

    const/4 v5, 0x0

    move-object v1, p0

    move-object v4, p2

    .end local p0    # "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    .end local p2    # "c":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    .local v1, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    .local v4, "c":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    invoke-virtual/range {v0 .. v5}, Ljdk/internal/misc/Unsafe;->compareAndSetReference(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static blacklist getAndClearSlot([Ljava/util/concurrent/ForkJoinTask;I)Ljava/util/concurrent/ForkJoinTask;
    .registers 7
    .param p1, "i"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;I)",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;"
        }
    .end annotation

    .line 1088
    .local p0, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    sget-object v0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    int-to-long v1, p1

    sget v3, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->ASHIFT:I

    shl-long/2addr v1, v3

    sget-wide v3, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->ABASE:J

    add-long/2addr v1, v3

    .line 1089
    const/4 v3, 0x0

    invoke-virtual {v0, p0, v1, v2, v3}, Ljdk/internal/misc/Unsafe;->getAndSetReference(Ljava/lang/Object;JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ForkJoinTask;

    .line 1088
    return-object v0
.end method


# virtual methods
.method final blacklist forcePhaseActive()V
    .registers 5

    .line 1097
    sget-object v0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    sget-wide v1, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->PHASE:J

    const v3, 0x7fffffff

    invoke-virtual {v0, p0, v1, v2, v3}, Ljdk/internal/misc/Unsafe;->getAndBitwiseAndInt(Ljava/lang/Object;JI)I

    .line 1098
    return-void
.end method

.method final blacklist getAndSetAccess(I)I
    .registers 5
    .param p1, "v"    # I

    .line 1100
    sget-object v0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    sget-wide v1, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->ACCESS:J

    invoke-virtual {v0, p0, v1, v2, p1}, Ljdk/internal/misc/Unsafe;->getAndSetInt(Ljava/lang/Object;JI)I

    move-result v0

    return v0
.end method

.method final greylist-max-o getPoolIndex()I
    .registers 3

    .line 1120
    iget v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->config:I

    const v1, 0xffff

    and-int/2addr v0, v1

    ushr-int/lit8 v0, v0, 0x1

    return v0
.end method

.method final blacklist helpAsyncBlocker(Ljava/util/concurrent/ForkJoinPool$ManagedBlocker;)V
    .registers 10
    .param p1, "blocker"    # Ljava/util/concurrent/ForkJoinPool$ManagedBlocker;

    .line 1424
    nop

    nop

    if-eqz p1, :cond_54

    .line 1426
    :goto_4
    iget v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    .line 1427
    .local v0, "b":I
    iget-object v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->array:[Ljava/util/concurrent/ForkJoinTask;

    move-object v2, v1

    .local v2, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    nop

    if-eqz v1, :cond_54

    array-length v1, v2

    move v3, v1

    .local v3, "cap":I
    nop

    if-lez v1, :cond_54

    iget v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    if-ne v0, v1, :cond_16

    .line 1428
    goto :goto_54

    .line 1429
    :cond_16
    add-int/lit8 v1, v3, -0x1

    and-int/2addr v1, v0

    .local v1, "k":I
    add-int/lit8 v4, v0, 0x1

    .local v4, "nb":I
    add-int/lit8 v5, v3, -0x1

    and-int/2addr v5, v4

    .line 1430
    .local v5, "nk":I
    aget-object v6, v2, v1

    .line 1431
    .local v6, "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    sget-object v7, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v7}, Ljdk/internal/misc/Unsafe;->loadFence()V

    .line 1432
    iget v7, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    if-eq v7, v0, :cond_2a

    .line 1433
    goto :goto_53

    .line 1434
    :cond_2a
    invoke-interface {p1}, Ljava/util/concurrent/ForkJoinPool$ManagedBlocker;->isReleasable()Z

    move-result v7

    if-eqz v7, :cond_31

    .line 1435
    goto :goto_54

    .line 1436
    :cond_31
    aget-object v7, v2, v1

    if-eq v7, v6, :cond_36

    .line 1437
    goto :goto_53

    .line 1438
    :cond_36
    if-eqz v6, :cond_4e

    .line 1439
    instance-of v7, v6, Ljava/util/concurrent/CompletableFuture$AsynchronousCompletionTask;

    if-nez v7, :cond_3d

    .line 1441
    goto :goto_54

    .line 1442
    :cond_3d
    invoke-static {v2, v1, v6}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->casSlotToNull([Ljava/util/concurrent/ForkJoinTask;ILjava/util/concurrent/ForkJoinTask;)Z

    move-result v7

    if-eqz v7, :cond_53

    .line 1443
    iput v4, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    .line 1444
    sget-object v7, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v7}, Ljdk/internal/misc/Unsafe;->storeStoreFence()V

    .line 1445
    invoke-virtual {v6}, Ljava/util/concurrent/ForkJoinTask;->doExec()I

    goto :goto_53

    .line 1448
    :cond_4e
    aget-object v7, v2, v5

    if-nez v7, :cond_53

    .line 1449
    goto :goto_54

    .line 1450
    .end local v0    # "b":I
    .end local v1    # "k":I
    .end local v2    # "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    .end local v3    # "cap":I
    .end local v4    # "nb":I
    .end local v5    # "nk":I
    .end local v6    # "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    :cond_53
    :goto_53
    goto :goto_4

    .line 1452
    :cond_54
    :goto_54
    return-void
.end method

.method final blacklist helpComplete(Ljava/util/concurrent/ForkJoinTask;ZI)I
    .registers 14
    .param p2, "owned"    # Z
    .param p3, "limit"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;ZI)I"
        }
    .end annotation

    .line 1383
    .local p1, "task":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    const/4 v0, 0x0

    .line 1384
    .local v0, "status":I
    nop

    nop

    if-eqz p1, :cond_65

    .line 1388
    :goto_5
    iget v1, p1, Ljava/util/concurrent/ForkJoinTask;->status:I

    move v0, v1

    if-gez v1, :cond_b

    .line 1389
    return v0

    .line 1390
    :cond_b
    iget-object v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->array:[Ljava/util/concurrent/ForkJoinTask;

    move-object v2, v1

    .local v2, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    nop

    if-eqz v1, :cond_63

    array-length v1, v2

    move v3, v1

    .local v3, "cap":I
    nop

    if-lez v1, :cond_63

    add-int/lit8 v1, v3, -0x1

    iget v4, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    move v5, v4

    .local v5, "p":I
    const/4 v6, 0x1

    sub-int/2addr v4, v6

    move v7, v4

    .local v7, "s":I
    and-int/2addr v1, v4

    move v4, v1

    .local v4, "k":I
    aget-object v1, v2, v1

    move-object v8, v1

    .local v8, "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    nop

    if-eqz v1, :cond_63

    instance-of v1, v8, Ljava/util/concurrent/CountedCompleter;

    if-nez v1, :cond_2b

    .line 1393
    goto :goto_63

    .line 1394
    :cond_2b
    move-object v1, v8

    check-cast v1, Ljava/util/concurrent/CountedCompleter;

    .line 1395
    .local v1, "f":Ljava/util/concurrent/CountedCompleter;, "Ljava/util/concurrent/CountedCompleter<*>;"
    :cond_2e
    if-ne v1, p1, :cond_5d

    .line 1396
    nop

    .line 1400
    .end local v1    # "f":Ljava/util/concurrent/CountedCompleter;, "Ljava/util/concurrent/CountedCompleter<*>;"
    if-nez p2, :cond_3a

    invoke-virtual {p0, v6}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->getAndSetAccess(I)I

    move-result v1

    if-eqz v1, :cond_3a

    .line 1401
    goto :goto_63

    .line 1402
    :cond_3a
    iget v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    if-ne v1, v5, :cond_48

    aget-object v1, v2, v4

    if-ne v1, v8, :cond_48

    invoke-static {v2, v4}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->getAndClearSlot([Ljava/util/concurrent/ForkJoinTask;I)Ljava/util/concurrent/ForkJoinTask;

    move-result-object v1

    if-nez v1, :cond_49

    :cond_48
    goto :goto_59

    .line 1406
    :cond_49
    iput v7, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    .line 1407
    invoke-virtual {p0}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->releaseAccess()V

    .line 1408
    invoke-virtual {v8}, Ljava/util/concurrent/ForkJoinTask;->doExec()I

    .line 1409
    if-eqz p3, :cond_58

    add-int/lit8 p3, p3, -0x1

    if-nez p3, :cond_58

    .line 1410
    goto :goto_63

    .line 1411
    .end local v2    # "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    .end local v3    # "cap":I
    .end local v4    # "k":I
    .end local v5    # "p":I
    .end local v7    # "s":I
    .end local v8    # "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    :cond_58
    goto :goto_5

    .line 1403
    .restart local v2    # "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    .restart local v3    # "cap":I
    .restart local v4    # "k":I
    .restart local v5    # "p":I
    .restart local v7    # "s":I
    .restart local v8    # "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    :goto_59
    const/4 v1, 0x0

    iput v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->access:I

    .line 1404
    goto :goto_63

    .line 1397
    .restart local v1    # "f":Ljava/util/concurrent/CountedCompleter;, "Ljava/util/concurrent/CountedCompleter<*>;"
    :cond_5d
    iget-object v9, v1, Ljava/util/concurrent/CountedCompleter;->completer:Ljava/util/concurrent/CountedCompleter;

    move-object v1, v9

    if-nez v9, :cond_2e

    .line 1398
    nop

    .line 1412
    .end local v1    # "f":Ljava/util/concurrent/CountedCompleter;, "Ljava/util/concurrent/CountedCompleter<*>;"
    .end local v2    # "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    .end local v3    # "cap":I
    .end local v4    # "k":I
    .end local v5    # "p":I
    .end local v7    # "s":I
    .end local v8    # "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    :cond_63
    :goto_63
    iget v0, p1, Ljava/util/concurrent/ForkJoinTask;->status:I

    .line 1414
    :cond_65
    return v0
.end method

.method final greylist-max-o isApparentlyUnblocked()Z
    .registers 5

    .line 1461
    iget v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->access:I

    const/high16 v1, -0x80000000

    nop

    if-eq v0, v1, :cond_1f

    iget-object v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->owner:Ljava/util/concurrent/ForkJoinWorkerThread;

    move-object v1, v0

    .local v1, "wt":Ljava/lang/Thread;
    if-eqz v0, :cond_1f

    .line 1462
    invoke-virtual {v1}, Ljava/lang/Thread;->getState()Ljava/lang/Thread$State;

    move-result-object v0

    move-object v2, v0

    .local v2, "s":Ljava/lang/Thread$State;
    sget-object v3, Ljava/lang/Thread$State;->BLOCKED:Ljava/lang/Thread$State;

    if-eq v0, v3, :cond_1f

    sget-object v0, Ljava/lang/Thread$State;->WAITING:Ljava/lang/Thread$State;

    if-eq v2, v0, :cond_1f

    sget-object v0, Ljava/lang/Thread$State;->TIMED_WAITING:Ljava/lang/Thread$State;

    if-eq v2, v0, :cond_1f

    const/4 v0, 0x1

    goto :goto_20

    .end local v1    # "wt":Ljava/lang/Thread;
    .end local v2    # "s":Ljava/lang/Thread$State;
    :cond_1f
    const/4 v0, 0x0

    .line 1461
    :goto_20
    return v0
.end method

.method final greylist-max-o nextLocalTask()Ljava/util/concurrent/ForkJoinTask;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;"
        }
    .end annotation

    .line 1210
    iget v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->config:I

    const/high16 v1, 0x10000

    and-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->nextLocalTask(I)Ljava/util/concurrent/ForkJoinTask;

    move-result-object v0

    return-object v0
.end method

.method final blacklist nextLocalTask(I)Ljava/util/concurrent/ForkJoinTask;
    .registers 11
    .param p1, "fifo"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;"
        }
    .end annotation

    .line 1179
    const/4 v0, 0x0

    .line 1180
    .local v0, "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    iget-object v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->array:[Ljava/util/concurrent/ForkJoinTask;

    .line 1181
    .local v1, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    iget v2, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    .local v2, "p":I
    add-int/lit8 v3, v2, -0x1

    .local v3, "s":I
    iget v4, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    .line 1182
    .local v4, "b":I
    sub-int v5, v2, v4

    if-lez v5, :cond_53

    if-eqz v1, :cond_53

    array-length v5, v1

    move v6, v5

    .local v6, "cap":I
    nop

    if-lez v5, :cond_53

    .line 1184
    :goto_14
    nop

    nop

    if-eqz p1, :cond_42

    add-int/lit8 v5, v4, 0x1

    move v7, v5

    .local v7, "nb":I
    if-ne v5, v2, :cond_1e

    goto :goto_42

    .line 1189
    :cond_1e
    add-int/lit8 v5, v6, -0x1

    and-int/2addr v5, v4

    invoke-static {v1, v5}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->getAndClearSlot([Ljava/util/concurrent/ForkJoinTask;I)Ljava/util/concurrent/ForkJoinTask;

    move-result-object v5

    move-object v0, v5

    if-eqz v5, :cond_2b

    .line 1190
    iput v7, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    .line 1191
    goto :goto_4e

    .line 1194
    :cond_2b
    :goto_2b
    iget v5, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    move v8, v5

    .end local v4    # "b":I
    .local v8, "b":I
    if-ne v4, v5, :cond_3a

    .line 1195
    sget-object v4, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v4}, Ljdk/internal/misc/Unsafe;->loadFence()V

    .line 1196
    invoke-static {}, Ljava/lang/Thread;->onSpinWait()V

    move v4, v8

    goto :goto_2b

    .line 1199
    :cond_3a
    sub-int v4, v2, v8

    if-gtz v4, :cond_40

    move v4, v8

    goto :goto_4e

    :cond_40
    move v4, v8

    goto :goto_14

    .line 1185
    .end local v7    # "nb":I
    .end local v8    # "b":I
    .restart local v4    # "b":I
    :cond_42
    :goto_42
    add-int/lit8 v5, v6, -0x1

    and-int/2addr v5, v3

    invoke-static {v1, v5}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->getAndClearSlot([Ljava/util/concurrent/ForkJoinTask;I)Ljava/util/concurrent/ForkJoinTask;

    move-result-object v5

    move-object v0, v5

    if-eqz v5, :cond_4e

    .line 1186
    iput v3, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    .line 1200
    :cond_4e
    :goto_4e
    sget-object v5, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v5}, Ljdk/internal/misc/Unsafe;->storeStoreFence()V

    .line 1202
    .end local v6    # "cap":I
    :cond_53
    return-object v0
.end method

.method final greylist-max-o peek()Ljava/util/concurrent/ForkJoinTask;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;"
        }
    .end annotation

    .line 1239
    iget-object v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->array:[Ljava/util/concurrent/ForkJoinTask;

    .line 1240
    .local v0, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    iget v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->config:I

    .local v1, "cfg":I
    iget v2, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    .local v2, "p":I
    iget v3, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    .line 1241
    .local v3, "b":I
    if-eq v2, v3, :cond_2d

    if-eqz v0, :cond_2d

    array-length v4, v0

    move v5, v4

    .local v5, "cap":I
    if-lez v4, :cond_2d

    .line 1242
    const/high16 v4, 0x10000

    and-int/2addr v4, v1

    if-nez v4, :cond_1d

    .line 1243
    add-int/lit8 v4, v5, -0x1

    add-int/lit8 v6, v2, -0x1

    and-int/2addr v4, v6

    aget-object v4, v0, v4

    return-object v4

    .line 1246
    :cond_1d
    :goto_1d
    sub-int v4, v2, v3

    if-lez v4, :cond_2d

    .line 1247
    add-int/lit8 v4, v5, -0x1

    and-int/2addr v4, v3

    aget-object v4, v0, v4

    move-object v6, v4

    .local v6, "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    if-eqz v4, :cond_2a

    .line 1248
    return-object v6

    .line 1246
    :cond_2a
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 1252
    .end local v5    # "cap":I
    .end local v6    # "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    :cond_2d
    const/4 v4, 0x0

    return-object v4
.end method

.method final blacklist poll(Ljava/util/concurrent/ForkJoinPool;)Ljava/util/concurrent/ForkJoinTask;
    .registers 11
    .param p1, "pool"    # Ljava/util/concurrent/ForkJoinPool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ForkJoinPool;",
            ")",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;"
        }
    .end annotation

    .line 1262
    iget v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    .line 1264
    .local v0, "b":I
    :goto_2
    iget-object v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->array:[Ljava/util/concurrent/ForkJoinTask;

    move-object v2, v1

    .local v2, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    nop

    if-eqz v1, :cond_51

    array-length v1, v2

    move v3, v1

    .local v3, "cap":I
    if-gtz v1, :cond_d

    .line 1265
    goto :goto_51

    .line 1266
    :cond_d
    add-int/lit8 v1, v3, -0x1

    and-int/2addr v1, v0

    .local v1, "k":I
    add-int/lit8 v4, v0, 0x1

    .local v4, "nb":I
    add-int/lit8 v5, v3, -0x1

    and-int/2addr v5, v4

    .line 1267
    .local v5, "nk":I
    aget-object v6, v2, v1

    .line 1268
    .local v6, "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    sget-object v7, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v7}, Ljdk/internal/misc/Unsafe;->loadFence()V

    .line 1269
    iget v7, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    move v8, v7

    .end local v0    # "b":I
    .local v8, "b":I
    if-eq v0, v7, :cond_22

    .line 1270
    goto :goto_4f

    .line 1271
    :cond_22
    if-eqz v6, :cond_3b

    invoke-static {v2, v1, v6}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->casSlotToNull([Ljava/util/concurrent/ForkJoinTask;ILjava/util/concurrent/ForkJoinTask;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 1272
    iput v4, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    .line 1273
    sget-object v0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v0}, Ljdk/internal/misc/Unsafe;->storeFence()V

    .line 1274
    if-eqz p1, :cond_3a

    aget-object v0, v2, v5

    if-eqz v0, :cond_3a

    .line 1275
    invoke-virtual {p1}, Ljava/util/concurrent/ForkJoinPool;->signalWork()V

    .line 1276
    :cond_3a
    return-object v6

    .line 1278
    :cond_3b
    iget-object v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->array:[Ljava/util/concurrent/ForkJoinTask;

    nop

    if-ne v0, v2, :cond_4f

    aget-object v0, v2, v1

    if-eqz v0, :cond_45

    .line 1279
    goto :goto_4f

    .line 1280
    :cond_45
    aget-object v0, v2, v5

    if-nez v0, :cond_4f

    iget v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    sub-int/2addr v0, v8

    if-gtz v0, :cond_4f

    .line 1281
    goto :goto_51

    .line 1282
    .end local v1    # "k":I
    .end local v2    # "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    .end local v3    # "cap":I
    .end local v4    # "nb":I
    .end local v5    # "nk":I
    .end local v6    # "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    :cond_4f
    :goto_4f
    move v0, v8

    goto :goto_2

    .line 1283
    .end local v8    # "b":I
    :cond_51
    :goto_51
    const/4 v0, 0x0

    return-object v0
.end method

.method final blacklist push(Ljava/util/concurrent/ForkJoinTask;Ljava/util/concurrent/ForkJoinPool;Z)V
    .registers 16
    .param p2, "pool"    # Ljava/util/concurrent/ForkJoinPool;
    .param p3, "signalIfEmpty"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;",
            "Ljava/util/concurrent/ForkJoinPool;",
            "Z)V"
        }
    .end annotation

    .line 1141
    .local p1, "task":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    const/4 v0, 0x0

    .line 1142
    .local v0, "resize":Z
    iget v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    .local v1, "s":I
    iget v2, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    .line 1143
    .local v2, "b":I
    iget-object v3, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->array:[Ljava/util/concurrent/ForkJoinTask;

    move-object v4, v3

    .local v4, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    nop

    if-eqz v3, :cond_65

    array-length v3, v4

    move v5, v3

    .local v5, "cap":I
    if-lez v3, :cond_65

    .line 1144
    add-int/lit8 v3, v5, -0x1

    move v6, v3

    .local v6, "m":I
    sub-int v7, v1, v2

    const/4 v8, 0x0

    if-ne v3, v7, :cond_4e

    .line 1145
    const/4 v0, 0x1

    .line 1146
    const/high16 v3, 0x1000000

    if-ge v5, v3, :cond_23

    shl-int/lit8 v3, v5, 0x2

    goto :goto_25

    :cond_23
    shl-int/lit8 v3, v5, 0x1

    .line 1149
    .local v3, "newCap":I
    :goto_25
    :try_start_25
    new-array v7, v3, [Ljava/util/concurrent/ForkJoinTask;
    :try_end_27
    .catchall {:try_start_25 .. :try_end_27} :catchall_41

    .line 1155
    .local v7, "newArray":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    nop

    .line 1156
    if-lez v3, :cond_3e

    .line 1157
    add-int/lit8 v9, v3, -0x1

    .local v9, "newMask":I
    move v10, v1

    .line 1159
    .local v10, "k":I
    :goto_2d
    add-int/lit8 v11, v10, -0x1

    .end local v10    # "k":I
    .local v11, "k":I
    and-int/2addr v10, v9

    aput-object p1, v7, v10

    .line 1160
    and-int v10, v11, v6

    invoke-static {v4, v10}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->getAndClearSlot([Ljava/util/concurrent/ForkJoinTask;I)Ljava/util/concurrent/ForkJoinTask;

    move-result-object v10

    move-object p1, v10

    if-nez v10, :cond_3c

    goto :goto_3e

    :cond_3c
    move v10, v11

    goto :goto_2d

    .line 1162
    .end local v9    # "newMask":I
    .end local v11    # "k":I
    :cond_3e
    :goto_3e
    iput-object v7, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->array:[Ljava/util/concurrent/ForkJoinTask;

    .line 1163
    .end local v3    # "newCap":I
    .end local v7    # "newArray":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    goto :goto_52

    .line 1150
    .restart local v3    # "newCap":I
    :catchall_41
    move-exception v7

    .line 1151
    .local v7, "ex":Ljava/lang/Throwable;
    iput v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    .line 1152
    iput v8, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->access:I

    .line 1153
    new-instance v8, Ljava/util/concurrent/RejectedExecutionException;

    const-string v9, "Queue capacity exceeded"

    invoke-direct {v8, v9}, Ljava/util/concurrent/RejectedExecutionException;-><init>(Ljava/lang/String;)V

    throw v8

    .line 1165
    .end local v3    # "newCap":I
    .end local v7    # "ex":Ljava/lang/Throwable;
    :cond_4e
    and-int v3, v6, v1

    aput-object p1, v4, v3

    .line 1166
    :goto_52
    invoke-virtual {p0, v8}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->getAndSetAccess(I)I

    .line 1167
    if-nez v0, :cond_60

    add-int/lit8 v3, v1, -0x1

    and-int/2addr v3, v6

    aget-object v3, v4, v3

    if-nez v3, :cond_65

    if-eqz p3, :cond_65

    :cond_60
    if-eqz p2, :cond_65

    .line 1169
    invoke-virtual {p2}, Ljava/util/concurrent/ForkJoinPool;->signalWork()V

    .line 1171
    .end local v5    # "cap":I
    .end local v6    # "m":I
    :cond_65
    return-void
.end method

.method final greylist-max-o queueSize()I
    .registers 4

    .line 1127
    iget v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->access:I

    .line 1128
    .local v0, "unused":I
    iget v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    iget v2, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    return v1
.end method

.method final blacklist releaseAccess()V
    .registers 5

    .line 1103
    sget-object v0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    sget-wide v1, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->ACCESS:J

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v1, v2, v3}, Ljdk/internal/misc/Unsafe;->putIntRelease(Ljava/lang/Object;JI)V

    .line 1104
    return-void
.end method

.method final blacklist setClearThreadLocals()V
    .registers 3

    .line 1471
    iget v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->config:I

    const/high16 v1, 0x40000

    or-int/2addr v0, v1

    iput v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->config:I

    .line 1472
    return-void
.end method

.method final blacklist topLevelExec(Ljava/util/concurrent/ForkJoinTask;Ljava/util/concurrent/ForkJoinPool$WorkQueue;)V
    .registers 7
    .param p2, "src"    # Ljava/util/concurrent/ForkJoinPool$WorkQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;",
            "Ljava/util/concurrent/ForkJoinPool$WorkQueue;",
            ")V"
        }
    .end annotation

    .line 1323
    .local p1, "task":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    iget v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->config:I

    .local v0, "cfg":I
    const/high16 v1, 0x10000

    and-int/2addr v1, v0

    .local v1, "fifo":I
    const/4 v2, 0x1

    .line 1324
    .local v2, "nstolen":I
    :cond_6
    :goto_6
    if-eqz p1, :cond_1e

    .line 1325
    invoke-virtual {p1}, Ljava/util/concurrent/ForkJoinTask;->doExec()I

    .line 1326
    invoke-virtual {p0, v1}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->nextLocalTask(I)Ljava/util/concurrent/ForkJoinTask;

    move-result-object v3

    move-object p1, v3

    if-nez v3, :cond_6

    if-eqz p2, :cond_6

    .line 1327
    invoke-virtual {p2}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->tryPoll()Ljava/util/concurrent/ForkJoinTask;

    move-result-object v3

    move-object p1, v3

    if-eqz v3, :cond_6

    .line 1328
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 1330
    :cond_1e
    iget v3, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->nsteals:I

    add-int/2addr v3, v2

    iput v3, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->nsteals:I

    .line 1331
    const/4 v3, 0x0

    iput v3, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->source:I

    .line 1332
    const/high16 v3, 0x40000

    and-int/2addr v3, v0

    if-eqz v3, :cond_32

    .line 1333
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-static {v3}, Ljava/util/concurrent/ThreadLocalRandom;->eraseThreadLocals(Ljava/lang/Thread;)V

    .line 1334
    :cond_32
    return-void
.end method

.method final blacklist tryPoll()Ljava/util/concurrent/ForkJoinTask;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;"
        }
    .end annotation

    .line 1292
    iget v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    .line 1293
    .local v0, "b":I
    iget-object v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->array:[Ljava/util/concurrent/ForkJoinTask;

    move-object v2, v1

    .local v2, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    nop

    if-eqz v1, :cond_38

    array-length v1, v2

    move v3, v1

    .local v3, "cap":I
    nop

    if-lez v1, :cond_38

    .line 1295
    :goto_d
    add-int/lit8 v1, v3, -0x1

    and-int/2addr v1, v0

    .local v1, "k":I
    add-int/lit8 v4, v0, 0x1

    .line 1296
    .local v4, "nb":I
    aget-object v5, v2, v1

    .line 1297
    .local v5, "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    sget-object v6, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v6}, Ljdk/internal/misc/Unsafe;->loadFence()V

    .line 1298
    iget v6, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    move v7, v6

    .end local v0    # "b":I
    .local v7, "b":I
    if-eq v0, v6, :cond_1f

    .line 1299
    goto :goto_36

    .line 1300
    :cond_1f
    if-eqz v5, :cond_2f

    .line 1301
    invoke-static {v2, v1, v5}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->casSlotToNull([Ljava/util/concurrent/ForkJoinTask;ILjava/util/concurrent/ForkJoinTask;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 1302
    iput v4, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    .line 1303
    sget-object v0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->U:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v0}, Ljdk/internal/misc/Unsafe;->storeStoreFence()V

    .line 1304
    return-object v5

    .line 1308
    :cond_2f
    aget-object v0, v2, v1

    if-nez v0, :cond_36

    .line 1309
    nop

    .line 1312
    .end local v1    # "k":I
    .end local v3    # "cap":I
    .end local v4    # "nb":I
    .end local v5    # "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    :cond_34
    move v0, v7

    goto :goto_38

    .line 1310
    .restart local v3    # "cap":I
    :cond_36
    :goto_36
    move v0, v7

    goto :goto_d

    .line 1312
    .end local v3    # "cap":I
    .end local v7    # "b":I
    .restart local v0    # "b":I
    :cond_38
    :goto_38
    const/4 v1, 0x0

    return-object v1
.end method

.method final blacklist tryRemoveAndExec(Ljava/util/concurrent/ForkJoinTask;Z)I
    .registers 15
    .param p2, "owned"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;Z)I"
        }
    .end annotation

    .line 1342
    .local p1, "task":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    iget-object v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->array:[Ljava/util/concurrent/ForkJoinTask;

    .line 1343
    .local v0, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    iget v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    .local v1, "p":I
    add-int/lit8 v2, v1, -0x1

    .local v2, "s":I
    iget v3, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    sub-int v3, v1, v3

    .line 1344
    .local v3, "d":I
    const/4 v4, 0x0

    if-eqz p1, :cond_6f

    if-lez v3, :cond_6f

    if-eqz v0, :cond_6f

    array-length v5, v0

    move v6, v5

    .local v6, "cap":I
    if-lez v5, :cond_6f

    .line 1345
    add-int/lit8 v5, v6, -0x1

    .local v5, "m":I
    move v7, v2

    .line 1347
    .local v7, "i":I
    :goto_18
    and-int v8, v7, v5

    move v9, v8

    .local v9, "k":I
    aget-object v8, v0, v8

    move-object v10, v8

    .local v10, "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    if-ne v8, p1, :cond_62

    .line 1348
    if-nez p2, :cond_2a

    const/4 v8, 0x1

    invoke-virtual {p0, v8}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->getAndSetAccess(I)I

    move-result v8

    if-eqz v8, :cond_2a

    .line 1349
    goto :goto_6f

    .line 1350
    :cond_2a
    iget v8, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    if-ne v8, v1, :cond_5f

    aget-object v8, v0, v9

    if-ne v8, p1, :cond_5f

    .line 1351
    invoke-static {v0, v9}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->getAndClearSlot([Ljava/util/concurrent/ForkJoinTask;I)Ljava/util/concurrent/ForkJoinTask;

    move-result-object v8

    if-nez v8, :cond_39

    goto :goto_5f

    .line 1356
    :cond_39
    if-eq v7, v2, :cond_44

    iget v4, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    if-ne v7, v4, :cond_44

    .line 1357
    add-int/lit8 v4, v7, 0x1

    iput v4, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    goto :goto_57

    .line 1359
    :cond_44
    move v4, v7

    .local v4, "j":I
    :goto_45
    if-eq v4, v2, :cond_54

    .line 1360
    and-int v8, v4, v5

    add-int/lit8 v4, v4, 0x1

    and-int v11, v4, v5

    invoke-static {v0, v11}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->getAndClearSlot([Ljava/util/concurrent/ForkJoinTask;I)Ljava/util/concurrent/ForkJoinTask;

    move-result-object v11

    aput-object v11, v0, v8

    goto :goto_45

    .line 1359
    :cond_54
    nop

    .line 1361
    .end local v4    # "j":I
    iput v2, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    .line 1363
    :goto_57
    invoke-virtual {p0}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->releaseAccess()V

    .line 1364
    invoke-virtual {p1}, Ljava/util/concurrent/ForkJoinTask;->doExec()I

    move-result v4

    return v4

    .line 1352
    :cond_5f
    :goto_5f
    iput v4, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->access:I

    .line 1353
    goto :goto_6f

    .line 1367
    :cond_62
    nop

    nop

    if-eqz v10, :cond_6f

    add-int/lit8 v3, v3, -0x1

    if-nez v3, :cond_6b

    .line 1368
    goto :goto_6f

    .line 1367
    :cond_6b
    nop

    .line 1345
    .end local v9    # "k":I
    .end local v10    # "t":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    add-int/lit8 v7, v7, -0x1

    goto :goto_18

    .line 1371
    .end local v5    # "m":I
    .end local v6    # "cap":I
    .end local v7    # "i":I
    :cond_6f
    :goto_6f
    return v4
.end method

.method final blacklist tryUnpush(Ljava/util/concurrent/ForkJoinTask;Z)Z
    .registers 11
    .param p2, "owned"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ForkJoinTask<",
            "*>;Z)Z"
        }
    .end annotation

    .line 1217
    .local p1, "task":Ljava/util/concurrent/ForkJoinTask;, "Ljava/util/concurrent/ForkJoinTask<*>;"
    iget-object v0, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->array:[Ljava/util/concurrent/ForkJoinTask;

    .line 1218
    .local v0, "a":[Ljava/util/concurrent/ForkJoinTask;, "[Ljava/util/concurrent/ForkJoinTask<*>;"
    iget v1, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    .line 1219
    .local v1, "p":I
    const/4 v2, 0x0

    if-eqz p1, :cond_3c

    iget v3, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->base:I

    if-eq v3, v1, :cond_3c

    if-eqz v0, :cond_3c

    array-length v3, v0

    move v4, v3

    .local v4, "cap":I
    nop

    if-lez v3, :cond_3c

    add-int/lit8 v3, v4, -0x1

    add-int/lit8 v5, v1, -0x1

    move v6, v5

    .local v6, "s":I
    and-int/2addr v3, v5

    move v5, v3

    .local v5, "k":I
    aget-object v3, v0, v3

    if-ne v3, p1, :cond_3c

    .line 1221
    const/4 v3, 0x1

    if-nez p2, :cond_26

    invoke-virtual {p0, v3}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->getAndSetAccess(I)I

    move-result v7

    if-nez v7, :cond_3c

    .line 1222
    :cond_26
    iget v7, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    if-ne v7, v1, :cond_3a

    aget-object v7, v0, v5

    if-ne v7, p1, :cond_3a

    .line 1223
    invoke-static {v0, v5}, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->getAndClearSlot([Ljava/util/concurrent/ForkJoinTask;I)Ljava/util/concurrent/ForkJoinTask;

    move-result-object v7

    if-nez v7, :cond_35

    goto :goto_3a

    .line 1226
    :cond_35
    iput v6, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->top:I

    .line 1227
    iput v2, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->access:I

    .line 1228
    return v3

    .line 1224
    :cond_3a
    :goto_3a
    iput v2, p0, Ljava/util/concurrent/ForkJoinPool$WorkQueue;->access:I

    .line 1232
    .end local v4    # "cap":I
    .end local v5    # "k":I
    .end local v6    # "s":I
    :cond_3c
    return v2
.end method
