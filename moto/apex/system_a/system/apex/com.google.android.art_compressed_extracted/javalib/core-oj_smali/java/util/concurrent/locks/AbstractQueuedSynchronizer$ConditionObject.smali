.class public Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;
.super Ljava/lang/Object;
.source "AbstractQueuedSynchronizer.java"

# interfaces
.implements Ljava/util/concurrent/locks/Condition;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ConditionObject"
.end annotation


# static fields
.field static final blacklist OOME_COND_WAIT_DELAY:J = 0x989680L

.field private static final whitelist serialVersionUID:J = 0x104ad505855c6aebL


# instance fields
.field private transient blacklist firstWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

.field private transient blacklist lastWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

.field final synthetic blacklist this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;


# direct methods
.method public constructor whitelist test-api <init>(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;)V
    .registers 2
    .param p1, "this$0"    # Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1499
    iput-object p1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist canReacquire(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)Z
    .registers 4
    .param p1, "node"    # Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1591
    nop

    nop

    if-eqz p1, :cond_19

    iget-object v0, p1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->prev:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;

    move-object v1, v0

    .local v1, "p":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;
    nop

    if-eqz v0, :cond_19

    iget-object v0, v1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->next:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;

    nop

    if-eq v0, p1, :cond_17

    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    .line 1592
    invoke-virtual {v0, p1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->isEnqueued(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;)Z

    move-result v0

    if-eqz v0, :cond_19

    :cond_17
    const/4 v0, 0x1

    goto :goto_1a

    .end local v1    # "p":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;
    :cond_19
    const/4 v0, 0x0

    .line 1591
    :goto_1a
    return v0
.end method

.method private blacklist doSignal(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;Z)V
    .registers 6
    .param p1, "first"    # Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    .param p2, "all"    # Z

    .line 1507
    nop

    :goto_1
    if-eqz p1, :cond_21

    .line 1508
    iget-object v0, p1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->nextWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1510
    .local v0, "next":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    iput-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->firstWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 1511
    iput-object v1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->lastWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    goto :goto_f

    .line 1513
    :cond_d
    iput-object v1, p1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->nextWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1515
    :goto_f
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->getAndUnsetStatus(I)I

    move-result v2

    and-int/2addr v1, v2

    if-eqz v1, :cond_1f

    .line 1516
    iget-object v1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->enqueue(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)V

    .line 1517
    if-nez p2, :cond_1f

    .line 1518
    goto :goto_21

    .line 1521
    :cond_1f
    move-object p1, v0

    .line 1522
    .end local v0    # "next":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    goto :goto_1

    .line 1523
    :cond_21
    :goto_21
    return-void
.end method

.method private blacklist enableWait(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)I
    .registers 5
    .param p1, "node"    # Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1565
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->isHeldExclusively()Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1566
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->waiter:Ljava/lang/Thread;

    .line 1567
    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->setStatusRelaxed(I)V

    .line 1568
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->lastWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1569
    .local v0, "last":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    if-nez v0, :cond_19

    .line 1570
    iput-object p1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->firstWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    goto :goto_1b

    .line 1572
    :cond_19
    iput-object p1, v0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->nextWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1573
    :goto_1b
    iput-object p1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->lastWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1574
    iget-object v1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->getState()I

    move-result v1

    .line 1575
    .local v1, "savedState":I
    iget-object v2, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->release(I)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 1576
    return v1

    .line 1578
    .end local v0    # "last":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    .end local v1    # "savedState":I
    :cond_2c
    const/high16 v0, -0x80000000

    iput v0, p1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->status:I

    .line 1579
    new-instance v0, Ljava/lang/IllegalMonitorStateException;

    invoke-direct {v0}, Ljava/lang/IllegalMonitorStateException;-><init>()V

    throw v0
.end method

.method private blacklist newConditionNode()Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    .registers 6

    .line 1625
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-static {v0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->-$$Nest$mtryInitializeHead(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;)Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 1627
    :try_start_8
    new-instance v0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    invoke-direct {v0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;-><init>()V
    :try_end_d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_8 .. :try_end_d} :catch_e

    return-object v0

    .line 1628
    :catch_e
    move-exception v0

    .line 1632
    :cond_f
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->isHeldExclusively()Z

    move-result v0

    nop

    if-eqz v0, :cond_39

    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    iget-object v1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->getState()I

    move-result v1

    move v2, v1

    .local v2, "savedState":I
    invoke-virtual {v0, v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->release(I)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 1634
    invoke-static {}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->-$$Nest$sfgetU()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    const-wide/32 v3, 0x989680

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v3, v4}, Ljdk/internal/misc/Unsafe;->park(ZJ)V

    .line 1635
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-static {v0, v1, v2}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->-$$Nest$macquireOnOOME(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;ZI)I

    .line 1636
    const/4 v0, 0x0

    return-object v0

    .line 1633
    .end local v2    # "savedState":I
    :cond_39
    new-instance v0, Ljava/lang/IllegalMonitorStateException;

    invoke-direct {v0}, Ljava/lang/IllegalMonitorStateException;-><init>()V

    throw v0
.end method

.method private blacklist unlinkCancelledWaiters(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)V
    .registers 6
    .param p1, "node"    # Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1600
    if-eqz p1, :cond_a

    iget-object v0, p1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->nextWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    if-nez v0, :cond_a

    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->lastWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    if-ne p1, v0, :cond_29

    .line 1601
    :cond_a
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->firstWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .local v0, "w":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    const/4 v1, 0x0

    .line 1602
    .local v1, "trail":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    :goto_d
    if-eqz v0, :cond_29

    .line 1603
    iget-object v2, v0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->nextWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1604
    .local v2, "next":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    iget v3, v0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->status:I

    and-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_26

    .line 1605
    const/4 v3, 0x0

    iput-object v3, v0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->nextWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1606
    if-nez v1, :cond_1f

    .line 1607
    iput-object v2, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->firstWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    goto :goto_21

    .line 1609
    :cond_1f
    iput-object v2, v1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->nextWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1610
    :goto_21
    if-nez v2, :cond_27

    .line 1611
    iput-object v1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->lastWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    goto :goto_27

    .line 1613
    :cond_26
    move-object v1, v0

    .line 1614
    :cond_27
    :goto_27
    move-object v0, v2

    .line 1615
    .end local v2    # "next":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    goto :goto_d

    .line 1617
    .end local v0    # "w":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    .end local v1    # "trail":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    :cond_29
    return-void
.end method


# virtual methods
.method public final whitelist test-api await()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1695
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_80

    .line 1697
    invoke-direct {p0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->newConditionNode()Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    move-result-object v2

    .line 1698
    .local v2, "node":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    if-nez v2, :cond_d

    .line 1699
    return-void

    .line 1700
    :cond_d
    invoke-direct {p0, v2}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->enableWait(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)I

    move-result v3

    .line 1701
    .local v3, "savedState":I
    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->setCurrentBlocker(Ljava/lang/Object;)V

    .line 1702
    const/4 v0, 0x0

    .local v0, "interrupted":Z
    const/4 v1, 0x0

    .local v1, "cancelled":Z
    const/4 v4, 0x0

    move v9, v4

    .line 1703
    .local v9, "rejected":Z
    :goto_18
    invoke-direct {p0, v2}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->canReacquire(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)Z

    move-result v4

    if-nez v4, :cond_58

    .line 1704
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v4

    or-int/2addr v4, v0

    move v5, v4

    .end local v0    # "interrupted":Z
    .local v5, "interrupted":Z
    const/4 v0, 0x2

    if-eqz v4, :cond_39

    .line 1705
    invoke-virtual {v2, v0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->getAndUnsetStatus(I)I

    move-result v4

    and-int/2addr v0, v4

    if-eqz v0, :cond_30

    const/4 v0, 0x1

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    :goto_31
    move v1, v0

    if-eqz v0, :cond_37

    .line 1706
    move v0, v5

    move v10, v1

    goto :goto_59

    .line 1705
    :cond_37
    move v0, v5

    goto :goto_18

    .line 1707
    :cond_39
    iget v4, v2, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->status:I

    and-int/2addr v0, v4

    if-eqz v0, :cond_53

    .line 1709
    if-eqz v9, :cond_48

    .line 1710
    :try_start_40
    invoke-virtual {v2}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->block()Z

    goto :goto_4b

    .line 1715
    :catch_44
    move-exception v0

    goto :goto_4c

    .line 1713
    :catch_46
    move-exception v0

    goto :goto_4f

    .line 1712
    :cond_48
    invoke-static {v2}, Ljava/util/concurrent/ForkJoinPool;->managedBlock(Ljava/util/concurrent/ForkJoinPool$ManagedBlocker;)V
    :try_end_4b
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_40 .. :try_end_4b} :catch_46
    .catch Ljava/lang/InterruptedException; {:try_start_40 .. :try_end_4b} :catch_44

    .line 1717
    :goto_4b
    goto :goto_56

    .line 1715
    :goto_4c
    nop

    .line 1716
    .local v0, "ie":Ljava/lang/InterruptedException;
    const/4 v0, 0x1

    .line 1717
    .end local v5    # "interrupted":Z
    .local v0, "interrupted":Z
    goto :goto_18

    .line 1713
    .end local v0    # "interrupted":Z
    .restart local v5    # "interrupted":Z
    :goto_4f
    nop

    .line 1714
    .local v0, "ex":Ljava/util/concurrent/RejectedExecutionException;
    const/4 v9, 0x1

    .line 1717
    .end local v0    # "ex":Ljava/util/concurrent/RejectedExecutionException;
    move v0, v5

    goto :goto_18

    .line 1719
    :cond_53
    invoke-static {}, Ljava/lang/Thread;->onSpinWait()V

    .line 1703
    :goto_56
    move v0, v5

    goto :goto_18

    .end local v5    # "interrupted":Z
    .local v0, "interrupted":Z
    :cond_58
    move v10, v1

    .line 1721
    .end local v1    # "cancelled":Z
    .local v10, "cancelled":Z
    :goto_59
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/util/concurrent/locks/LockSupport;->setCurrentBlocker(Ljava/lang/Object;)V

    .line 1722
    invoke-virtual {v2}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->clearStatus()V

    .line 1723
    iget-object v1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v8}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->acquire(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;IZZZJ)I

    .line 1724
    if-eqz v0, :cond_7f

    .line 1725
    if-nez v10, :cond_76

    .line 1729
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_7f

    .line 1726
    :cond_76
    invoke-direct {p0, v2}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->unlinkCancelledWaiters(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)V

    .line 1727
    new-instance v1, Ljava/lang/InterruptedException;

    invoke-direct {v1}, Ljava/lang/InterruptedException;-><init>()V

    throw v1

    .line 1731
    :cond_7f
    :goto_7f
    return-void

    .line 1696
    .end local v0    # "interrupted":Z
    .end local v2    # "node":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    .end local v3    # "savedState":I
    .end local v9    # "rejected":Z
    .end local v10    # "cancelled":Z
    :cond_80
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0
.end method

.method public final whitelist test-api await(JLjava/util/concurrent/TimeUnit;)Z
    .registers 26
    .param p1, "time"    # J
    .param p3, "unit"    # Ljava/util/concurrent/TimeUnit;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1836
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    invoke-virtual {v3, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v4

    .line 1837
    .local v4, "nanosTimeout":J
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v6

    if-nez v6, :cond_99

    .line 1839
    invoke-direct {v0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->newConditionNode()Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    move-result-object v8

    .line 1840
    .local v8, "node":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    const/4 v6, 0x0

    if-nez v8, :cond_18

    .line 1841
    return v6

    .line 1842
    :cond_18
    invoke-direct {v0, v8}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->enableWait(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)I

    move-result v9

    .line 1843
    .local v9, "savedState":I
    const-wide/16 v10, 0x0

    cmp-long v7, v4, v10

    if-gez v7, :cond_24

    move-wide v12, v10

    goto :goto_25

    :cond_24
    move-wide v12, v4

    .line 1844
    .local v12, "nanos":J
    :goto_25
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    add-long v15, v14, v12

    .line 1845
    .local v15, "deadline":J
    const/4 v7, 0x0

    .local v7, "cancelled":Z
    const/4 v14, 0x0

    .line 1846
    .local v14, "interrupted":Z
    :goto_2d
    invoke-direct {v0, v8}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->canReacquire(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)Z

    move-result v17

    const/16 v18, 0x1

    if-nez v17, :cond_68

    .line 1847
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v17

    or-int v17, v14, v17

    move/from16 v14, v17

    if-nez v17, :cond_50

    .line 1848
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v19

    sub-long v19, v15, v19

    move-wide/from16 v12, v19

    cmp-long v17, v19, v10

    if-gtz v17, :cond_4c

    goto :goto_50

    .line 1852
    :cond_4c
    invoke-static {v0, v12, v13}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(Ljava/lang/Object;J)V

    goto :goto_2d

    .line 1849
    :cond_50
    :goto_50
    const/4 v6, 0x2

    invoke-virtual {v8, v6}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->getAndUnsetStatus(I)I

    move-result v19

    and-int/lit8 v6, v19, 0x2

    if-eqz v6, :cond_5c

    move/from16 v6, v18

    goto :goto_5d

    :cond_5c
    const/4 v6, 0x0

    :goto_5d
    move v7, v6

    if-eqz v6, :cond_66

    .line 1850
    move v6, v7

    move-wide/from16 v19, v12

    move/from16 v21, v14

    goto :goto_6d

    .line 1849
    :cond_66
    const/4 v6, 0x0

    goto :goto_2d

    .line 1846
    :cond_68
    move v6, v7

    move-wide/from16 v19, v12

    move/from16 v21, v14

    .line 1854
    .end local v7    # "cancelled":Z
    .end local v12    # "nanos":J
    .end local v14    # "interrupted":Z
    .local v6, "cancelled":Z
    .local v19, "nanos":J
    .local v21, "interrupted":Z
    :goto_6d
    invoke-virtual {v8}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->clearStatus()V

    .line 1855
    iget-object v7, v0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v7 .. v14}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->acquire(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;IZZZJ)I

    .line 1856
    if-eqz v6, :cond_88

    .line 1857
    invoke-direct {v0, v8}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->unlinkCancelledWaiters(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)V

    .line 1858
    if-nez v21, :cond_82

    goto :goto_91

    .line 1859
    :cond_82
    new-instance v7, Ljava/lang/InterruptedException;

    invoke-direct {v7}, Ljava/lang/InterruptedException;-><init>()V

    throw v7

    .line 1860
    :cond_88
    if-eqz v21, :cond_91

    .line 1861
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Thread;->interrupt()V

    .line 1862
    :cond_91
    :goto_91
    if-nez v6, :cond_96

    move/from16 v17, v18

    goto :goto_98

    :cond_96
    const/16 v17, 0x0

    :goto_98
    return v17

    .line 1838
    .end local v6    # "cancelled":Z
    .end local v8    # "node":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    .end local v9    # "savedState":I
    .end local v15    # "deadline":J
    .end local v19    # "nanos":J
    .end local v21    # "interrupted":Z
    :cond_99
    new-instance v6, Ljava/lang/InterruptedException;

    invoke-direct {v6}, Ljava/lang/InterruptedException;-><init>()V

    throw v6
.end method

.method public final whitelist test-api awaitNanos(J)J
    .registers 17
    .param p1, "nanosTimeout"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1748
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_8d

    .line 1750
    invoke-direct {p0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->newConditionNode()Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    move-result-object v2

    .line 1751
    .local v2, "node":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    if-nez v2, :cond_12

    .line 1752
    const-wide/32 v0, 0x989680

    sub-long v0, p1, v0

    return-wide v0

    .line 1753
    :cond_12
    invoke-direct {p0, v2}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->enableWait(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)I

    move-result v3

    .line 1754
    .local v3, "savedState":I
    const-wide/16 v0, 0x0

    cmp-long v4, p1, v0

    if-gez v4, :cond_1e

    move-wide v4, v0

    goto :goto_1f

    :cond_1e
    move-wide v4, p1

    .line 1755
    .local v4, "nanos":J
    :goto_1f
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    add-long v9, v6, v4

    .line 1756
    .local v9, "deadline":J
    const/4 v6, 0x0

    .local v6, "cancelled":Z
    const/4 v7, 0x0

    .line 1757
    .local v7, "interrupted":Z
    :cond_27
    :goto_27
    invoke-direct {p0, v2}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->canReacquire(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)Z

    move-result v8

    if-nez v8, :cond_57

    .line 1758
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v8

    or-int/2addr v8, v7

    move v7, v8

    if-nez v8, :cond_45

    .line 1759
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    sub-long v11, v9, v11

    move-wide v4, v11

    cmp-long v8, v11, v0

    if-gtz v8, :cond_41

    goto :goto_45

    .line 1763
    :cond_41
    invoke-static {p0, v4, v5}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(Ljava/lang/Object;J)V

    goto :goto_27

    .line 1760
    :cond_45
    :goto_45
    const/4 v8, 0x2

    invoke-virtual {v2, v8}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->getAndUnsetStatus(I)I

    move-result v11

    and-int/2addr v8, v11

    if-eqz v8, :cond_4f

    const/4 v8, 0x1

    goto :goto_50

    :cond_4f
    const/4 v8, 0x0

    :goto_50
    move v6, v8

    if-eqz v8, :cond_27

    .line 1761
    move-wide v11, v4

    move v0, v6

    move v13, v7

    goto :goto_5a

    .line 1757
    :cond_57
    move-wide v11, v4

    move v0, v6

    move v13, v7

    .line 1765
    .end local v4    # "nanos":J
    .end local v6    # "cancelled":Z
    .end local v7    # "interrupted":Z
    .local v0, "cancelled":Z
    .local v11, "nanos":J
    .local v13, "interrupted":Z
    :goto_5a
    invoke-virtual {v2}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->clearStatus()V

    .line 1766
    iget-object v1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v8}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->acquire(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;IZZZJ)I

    .line 1767
    if-eqz v0, :cond_75

    .line 1768
    invoke-direct {p0, v2}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->unlinkCancelledWaiters(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)V

    .line 1769
    if-nez v13, :cond_6f

    goto :goto_7e

    .line 1770
    :cond_6f
    new-instance v1, Ljava/lang/InterruptedException;

    invoke-direct {v1}, Ljava/lang/InterruptedException;-><init>()V

    throw v1

    .line 1771
    :cond_75
    if-eqz v13, :cond_7e

    .line 1772
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 1773
    :cond_7e
    :goto_7e
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long v4, v9, v4

    .line 1774
    .local v4, "remaining":J
    cmp-long v1, v4, p1

    if-gtz v1, :cond_8a

    move-wide v6, v4

    goto :goto_8c

    :cond_8a
    const-wide/high16 v6, -0x8000000000000000L

    :goto_8c
    return-wide v6

    .line 1749
    .end local v0    # "cancelled":Z
    .end local v2    # "node":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    .end local v3    # "savedState":I
    .end local v4    # "remaining":J
    .end local v9    # "deadline":J
    .end local v11    # "nanos":J
    .end local v13    # "interrupted":Z
    :cond_8d
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0
.end method

.method public final whitelist test-api awaitUninterruptibly()V
    .registers 11

    .line 1651
    invoke-direct {p0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->newConditionNode()Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    move-result-object v1

    .line 1652
    .local v1, "node":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    if-nez v1, :cond_7

    .line 1653
    return-void

    .line 1654
    :cond_7
    invoke-direct {p0, v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->enableWait(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)I

    move-result v2

    .line 1655
    .local v2, "savedState":I
    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->setCurrentBlocker(Ljava/lang/Object;)V

    .line 1656
    const/4 v0, 0x0

    .local v0, "interrupted":Z
    const/4 v3, 0x0

    move v8, v0

    move v9, v3

    .line 1657
    .end local v0    # "interrupted":Z
    .local v8, "interrupted":Z
    .local v9, "rejected":Z
    :goto_12
    invoke-direct {p0, v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->canReacquire(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)Z

    move-result v0

    if-nez v0, :cond_3e

    .line 1658
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 1659
    const/4 v8, 0x1

    goto :goto_12

    .line 1660
    :cond_20
    iget v0, v1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->status:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_3a

    .line 1662
    if-eqz v9, :cond_30

    .line 1663
    :try_start_28
    invoke-virtual {v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->block()Z

    goto :goto_36

    .line 1668
    :catch_2c
    move-exception v0

    goto :goto_34

    .line 1666
    :catch_2e
    move-exception v0

    goto :goto_37

    .line 1665
    :cond_30
    invoke-static {v1}, Ljava/util/concurrent/ForkJoinPool;->managedBlock(Ljava/util/concurrent/ForkJoinPool$ManagedBlocker;)V
    :try_end_33
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_28 .. :try_end_33} :catch_2e
    .catch Ljava/lang/InterruptedException; {:try_start_28 .. :try_end_33} :catch_2c

    goto :goto_36

    .line 1668
    :goto_34
    nop

    .line 1669
    .local v0, "ie":Ljava/lang/InterruptedException;
    const/4 v8, 0x1

    .line 1670
    .end local v0    # "ie":Ljava/lang/InterruptedException;
    :goto_36
    goto :goto_12

    .line 1666
    :goto_37
    nop

    .line 1667
    .local v0, "ex":Ljava/util/concurrent/RejectedExecutionException;
    const/4 v9, 0x1

    .end local v0    # "ex":Ljava/util/concurrent/RejectedExecutionException;
    goto :goto_36

    .line 1672
    :cond_3a
    invoke-static {}, Ljava/lang/Thread;->onSpinWait()V

    goto :goto_12

    .line 1674
    :cond_3e
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/util/concurrent/locks/LockSupport;->setCurrentBlocker(Ljava/lang/Object;)V

    .line 1675
    invoke-virtual {v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->clearStatus()V

    .line 1676
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v7}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->acquire(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;IZZZJ)I

    .line 1677
    if-eqz v8, :cond_58

    .line 1678
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 1679
    :cond_58
    return-void
.end method

.method public final whitelist test-api awaitUntil(Ljava/util/Date;)Z
    .registers 16
    .param p1, "deadline"    # Ljava/util/Date;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 1793
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    .line 1794
    .local v0, "abstime":J
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v2

    if-nez v2, :cond_6f

    .line 1796
    invoke-direct {p0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->newConditionNode()Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    move-result-object v4

    .line 1797
    .local v4, "node":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    const/4 v2, 0x0

    if-nez v4, :cond_12

    .line 1798
    return v2

    .line 1799
    :cond_12
    invoke-direct {p0, v4}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->enableWait(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)I

    move-result v5

    .line 1800
    .local v5, "savedState":I
    const/4 v3, 0x0

    .local v3, "cancelled":Z
    const/4 v6, 0x0

    .line 1801
    .local v6, "interrupted":Z
    :cond_18
    :goto_18
    invoke-direct {p0, v4}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->canReacquire(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)Z

    move-result v7

    const/4 v11, 0x1

    if-nez v7, :cond_45

    .line 1802
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v7

    or-int/2addr v7, v6

    move v6, v7

    if-nez v7, :cond_34

    .line 1803
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    cmp-long v7, v7, v0

    if-ltz v7, :cond_30

    goto :goto_34

    .line 1807
    :cond_30
    invoke-static {p0, v0, v1}, Ljava/util/concurrent/locks/LockSupport;->parkUntil(Ljava/lang/Object;J)V

    goto :goto_18

    .line 1804
    :cond_34
    :goto_34
    const/4 v7, 0x2

    invoke-virtual {v4, v7}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->getAndUnsetStatus(I)I

    move-result v8

    and-int/2addr v7, v8

    if-eqz v7, :cond_3e

    move v7, v11

    goto :goto_3f

    :cond_3e
    move v7, v2

    :goto_3f
    move v3, v7

    if-eqz v7, :cond_18

    .line 1805
    move v12, v3

    move v13, v6

    goto :goto_47

    .line 1801
    :cond_45
    move v12, v3

    move v13, v6

    .line 1809
    .end local v3    # "cancelled":Z
    .end local v6    # "interrupted":Z
    .local v12, "cancelled":Z
    .local v13, "interrupted":Z
    :goto_47
    invoke-virtual {v4}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->clearStatus()V

    .line 1810
    iget-object v3, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v3 .. v10}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->acquire(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;IZZZJ)I

    .line 1811
    if-eqz v12, :cond_62

    .line 1812
    invoke-direct {p0, v4}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->unlinkCancelledWaiters(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;)V

    .line 1813
    if-nez v13, :cond_5c

    goto :goto_6b

    .line 1814
    :cond_5c
    new-instance v2, Ljava/lang/InterruptedException;

    invoke-direct {v2}, Ljava/lang/InterruptedException;-><init>()V

    throw v2

    .line 1815
    :cond_62
    if-eqz v13, :cond_6b

    .line 1816
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V

    .line 1817
    :cond_6b
    :goto_6b
    if-nez v12, :cond_6e

    move v2, v11

    :cond_6e
    return v2

    .line 1795
    .end local v4    # "node":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    .end local v5    # "savedState":I
    .end local v12    # "cancelled":Z
    .end local v13    # "interrupted":Z
    :cond_6f
    new-instance v2, Ljava/lang/InterruptedException;

    invoke-direct {v2}, Ljava/lang/InterruptedException;-><init>()V

    throw v2
.end method

.method protected final whitelist test-api getWaitQueueLength()I
    .registers 4

    .line 1905
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->isHeldExclusively()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1907
    const/4 v0, 0x0

    .line 1908
    .local v0, "n":I
    iget-object v1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->firstWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .local v1, "w":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    :goto_b
    if-eqz v1, :cond_18

    .line 1909
    iget v2, v1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->status:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_15

    .line 1910
    add-int/lit8 v0, v0, 0x1

    .line 1908
    :cond_15
    iget-object v1, v1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->nextWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    goto :goto_b

    :cond_18
    nop

    .line 1912
    .end local v1    # "w":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    return v0

    .line 1906
    .end local v0    # "n":I
    :cond_1a
    new-instance v0, Ljava/lang/IllegalMonitorStateException;

    invoke-direct {v0}, Ljava/lang/IllegalMonitorStateException;-><init>()V

    throw v0
.end method

.method protected final whitelist test-api getWaitingThreads()Ljava/util/Collection;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation

    .line 1925
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->isHeldExclusively()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 1927
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1928
    .local v0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    iget-object v1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->firstWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .local v1, "w":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    :goto_f
    if-eqz v1, :cond_21

    .line 1929
    iget v2, v1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->status:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_1e

    .line 1930
    iget-object v2, v1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->waiter:Ljava/lang/Thread;

    .line 1931
    .local v2, "t":Ljava/lang/Thread;
    if-eqz v2, :cond_1e

    .line 1932
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1928
    .end local v2    # "t":Ljava/lang/Thread;
    :cond_1e
    iget-object v1, v1, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->nextWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    goto :goto_f

    :cond_21
    nop

    .line 1935
    .end local v1    # "w":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    return-object v0

    .line 1926
    .end local v0    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Thread;>;"
    :cond_23
    new-instance v0, Ljava/lang/IllegalMonitorStateException;

    invoke-direct {v0}, Ljava/lang/IllegalMonitorStateException;-><init>()V

    throw v0
.end method

.method protected final whitelist test-api hasWaiters()Z
    .registers 3

    .line 1886
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->isHeldExclusively()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1888
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->firstWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .local v0, "w":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    :goto_a
    if-eqz v0, :cond_17

    .line 1889
    iget v1, v0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$Node;->status:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_14

    .line 1890
    const/4 v1, 0x1

    return v1

    .line 1888
    :cond_14
    iget-object v0, v0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;->nextWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    goto :goto_a

    :cond_17
    nop

    .line 1892
    .end local v0    # "w":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    const/4 v0, 0x0

    return v0

    .line 1887
    :cond_1a
    new-instance v0, Ljava/lang/IllegalMonitorStateException;

    invoke-direct {v0}, Ljava/lang/IllegalMonitorStateException;-><init>()V

    throw v0
.end method

.method final greylist-max-o isOwnedBy(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;)Z
    .registers 3
    .param p1, "sync"    # Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    .line 1874
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    if-ne p1, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public final whitelist test-api signal()V
    .registers 3

    .line 1534
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->firstWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1535
    .local v0, "first":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    iget-object v1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->isHeldExclusively()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1537
    if-eqz v0, :cond_10

    .line 1538
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->doSignal(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;Z)V

    .line 1539
    :cond_10
    return-void

    .line 1536
    :cond_11
    new-instance v1, Ljava/lang/IllegalMonitorStateException;

    invoke-direct {v1}, Ljava/lang/IllegalMonitorStateException;-><init>()V

    throw v1
.end method

.method public final whitelist test-api signalAll()V
    .registers 3

    .line 1549
    iget-object v0, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->firstWaiter:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;

    .line 1550
    .local v0, "first":Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;
    iget-object v1, p0, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->this$0:Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer;->isHeldExclusively()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 1552
    if-eqz v0, :cond_10

    .line 1553
    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionObject;->doSignal(Ljava/util/concurrent/locks/AbstractQueuedSynchronizer$ConditionNode;Z)V

    .line 1554
    :cond_10
    return-void

    .line 1551
    :cond_11
    new-instance v1, Ljava/lang/IllegalMonitorStateException;

    invoke-direct {v1}, Ljava/lang/IllegalMonitorStateException;-><init>()V

    throw v1
.end method
