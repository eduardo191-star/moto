.class final Ljava/util/stream/GathererOp$1Parallel;
.super Ljava/util/concurrent/CountedCompleter;
.source "GathererOp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/GathererOp;->evaluate(Ljava/util/Spliterator;ZLjava/util/stream/Gatherer;Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/function/Function;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Parallel"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/concurrent/CountedCompleter<",
        "Ljava/util/stream/GathererOp$1Sequential;",
        ">;"
    }
.end annotation


# instance fields
.field private volatile blacklist canceled:Z

.field private blacklist leftChild:Ljava/util/stream/GathererOp$1Parallel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/GathererOp$1Parallel;"
        }
    .end annotation
.end field

.field private blacklist localResult:Ljava/util/stream/GathererOp$1Sequential;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/GathererOp$1Sequential;"
        }
    .end annotation
.end field

.field private blacklist rightChild:Ljava/util/stream/GathererOp$1Parallel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/GathererOp$1Parallel;"
        }
    .end annotation
.end field

.field private blacklist spliterator:Ljava/util/Spliterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Spliterator<",
            "TT;>;"
        }
    .end annotation
.end field

.field private blacklist targetSize:J

.field final synthetic blacklist this$0:Ljava/util/stream/GathererOp;

.field final synthetic blacklist val$collectorAccumulator:Ljava/util/function/BiConsumer;

.field final synthetic blacklist val$collectorCombiner:Ljava/util/function/BinaryOperator;

.field final synthetic blacklist val$collectorFinisher:Ljava/util/function/Function;

.field final synthetic blacklist val$collectorSupplier:Ljava/util/function/Supplier;

.field final synthetic blacklist val$combiner:Ljava/util/function/BinaryOperator;

.field final synthetic blacklist val$gatherer:Ljava/util/stream/Gatherer;

.field final synthetic blacklist val$greedy:Z

.field final synthetic blacklist val$initializer:Ljava/util/function/Supplier;

.field final synthetic blacklist val$integrator:Ljava/util/stream/Gatherer$Integrator;


# direct methods
.method constructor blacklist <init>(Ljava/util/stream/GathererOp;Ljava/util/Spliterator;Ljava/util/function/Function;Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;ZLjava/util/function/Supplier;Ljava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;)V
    .registers 12
    .param p1, "this$0"    # Ljava/util/stream/GathererOp;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Spliterator<",
            "TT;>;)V"
        }
    .end annotation

    .line 623
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .local p2, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    iput-object p1, p0, Ljava/util/stream/GathererOp$1Parallel;->this$0:Ljava/util/stream/GathererOp;

    iput-object p3, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorFinisher:Ljava/util/function/Function;

    iput-object p4, p0, Ljava/util/stream/GathererOp$1Parallel;->val$gatherer:Ljava/util/stream/Gatherer;

    iput-object p5, p0, Ljava/util/stream/GathererOp$1Parallel;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iput-object p6, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    iput-boolean p7, p0, Ljava/util/stream/GathererOp$1Parallel;->val$greedy:Z

    iput-object p8, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorSupplier:Ljava/util/function/Supplier;

    iput-object p9, p0, Ljava/util/stream/GathererOp$1Parallel;->val$initializer:Ljava/util/function/Supplier;

    iput-object p10, p0, Ljava/util/stream/GathererOp$1Parallel;->val$combiner:Ljava/util/function/BinaryOperator;

    iput-object p11, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorCombiner:Ljava/util/function/BinaryOperator;

    .line 624
    const/4 p3, 0x0

    invoke-direct {p0, p3}, Ljava/util/concurrent/CountedCompleter;-><init>(Ljava/util/concurrent/CountedCompleter;)V

    .line 625
    const-wide/16 p3, 0x0

    iput-wide p3, p0, Ljava/util/stream/GathererOp$1Parallel;->targetSize:J

    .line 626
    iput-object p2, p0, Ljava/util/stream/GathererOp$1Parallel;->spliterator:Ljava/util/Spliterator;

    .line 627
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/stream/GathererOp;Ljava/util/stream/GathererOp$1Parallel;Ljava/util/Spliterator;Ljava/util/function/Function;Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;ZLjava/util/function/Supplier;Ljava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;)V
    .registers 13
    .param p1, "this$0"    # Ljava/util/stream/GathererOp;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/GathererOp$1Parallel;",
            "Ljava/util/Spliterator<",
            "TT;>;)V"
        }
    .end annotation

    .line 617
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .local p2, "parent":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .local p3, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    iput-object p1, p0, Ljava/util/stream/GathererOp$1Parallel;->this$0:Ljava/util/stream/GathererOp;

    iput-object p4, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorFinisher:Ljava/util/function/Function;

    iput-object p5, p0, Ljava/util/stream/GathererOp$1Parallel;->val$gatherer:Ljava/util/stream/Gatherer;

    iput-object p6, p0, Ljava/util/stream/GathererOp$1Parallel;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iput-object p7, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    iput-boolean p8, p0, Ljava/util/stream/GathererOp$1Parallel;->val$greedy:Z

    iput-object p9, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorSupplier:Ljava/util/function/Supplier;

    iput-object p10, p0, Ljava/util/stream/GathererOp$1Parallel;->val$initializer:Ljava/util/function/Supplier;

    iput-object p11, p0, Ljava/util/stream/GathererOp$1Parallel;->val$combiner:Ljava/util/function/BinaryOperator;

    iput-object p12, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorCombiner:Ljava/util/function/BinaryOperator;

    .line 618
    invoke-direct {p0, p2}, Ljava/util/concurrent/CountedCompleter;-><init>(Ljava/util/concurrent/CountedCompleter;)V

    .line 619
    iget-wide p4, p2, Ljava/util/stream/GathererOp$1Parallel;->targetSize:J

    iput-wide p4, p0, Ljava/util/stream/GathererOp$1Parallel;->targetSize:J

    .line 620
    iput-object p3, p0, Ljava/util/stream/GathererOp$1Parallel;->spliterator:Ljava/util/Spliterator;

    .line 621
    return-void
.end method

.method private blacklist cancelLaterTasks()V
    .registers 5

    .line 729
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    invoke-direct {p0}, Ljava/util/stream/GathererOp$1Parallel;->getParent()Ljava/util/stream/GathererOp$1Parallel;

    move-result-object v0

    .local v0, "parent":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    move-object v1, p0

    .line 730
    .local v1, "node":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    :goto_5
    if-eqz v0, :cond_16

    .line 733
    iget-object v2, v0, Ljava/util/stream/GathererOp$1Parallel;->leftChild:Ljava/util/stream/GathererOp$1Parallel;

    if-ne v2, v1, :cond_10

    .line 734
    iget-object v2, v0, Ljava/util/stream/GathererOp$1Parallel;->rightChild:Ljava/util/stream/GathererOp$1Parallel;

    const/4 v3, 0x1

    iput-boolean v3, v2, Ljava/util/stream/GathererOp$1Parallel;->canceled:Z

    .line 731
    :cond_10
    move-object v1, v0

    invoke-direct {v0}, Ljava/util/stream/GathererOp$1Parallel;->getParent()Ljava/util/stream/GathererOp$1Parallel;

    move-result-object v0

    goto :goto_5

    .line 730
    :cond_16
    nop

    .line 736
    .end local v0    # "parent":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .end local v1    # "node":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    return-void
.end method

.method private blacklist doProcess()V
    .registers 10

    .line 647
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    new-instance v0, Ljava/util/stream/GathererOp$1Sequential;

    iget-object v1, p0, Ljava/util/stream/GathererOp$1Parallel;->this$0:Ljava/util/stream/GathererOp;

    iget-object v2, p0, Ljava/util/stream/GathererOp$1Parallel;->val$initializer:Ljava/util/function/Supplier;

    iget-object v3, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorSupplier:Ljava/util/function/Supplier;

    iget-boolean v4, p0, Ljava/util/stream/GathererOp$1Parallel;->val$greedy:Z

    iget-object v5, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    iget-object v6, p0, Ljava/util/stream/GathererOp$1Parallel;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iget-object v7, p0, Ljava/util/stream/GathererOp$1Parallel;->val$gatherer:Ljava/util/stream/Gatherer;

    iget-object v8, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorFinisher:Ljava/util/function/Function;

    invoke-direct/range {v0 .. v8}, Ljava/util/stream/GathererOp$1Sequential;-><init>(Ljava/util/stream/GathererOp;Ljava/util/function/Supplier;Ljava/util/function/Supplier;ZLjava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer;Ljava/util/function/Function;)V

    iput-object v0, p0, Ljava/util/stream/GathererOp$1Parallel;->localResult:Ljava/util/stream/GathererOp$1Sequential;

    iget-object v1, p0, Ljava/util/stream/GathererOp$1Parallel;->spliterator:Ljava/util/Spliterator;

    invoke-virtual {v0, v1}, Ljava/util/stream/GathererOp$1Sequential;->evaluateUsing(Ljava/util/Spliterator;)Ljava/util/stream/GathererOp$1Sequential;

    move-result-object v0

    iget-boolean v0, v0, Ljava/util/stream/GathererOp$1Sequential;->proceed:Z

    if-nez v0, :cond_28

    iget-boolean v0, p0, Ljava/util/stream/GathererOp$1Parallel;->val$greedy:Z

    if-nez v0, :cond_28

    .line 649
    invoke-direct {p0}, Ljava/util/stream/GathererOp$1Parallel;->cancelLaterTasks()V

    .line 650
    :cond_28
    return-void
.end method

.method private blacklist getParent()Ljava/util/stream/GathererOp$1Parallel;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/GathererOp$1Parallel;"
        }
    .end annotation

    .line 713
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    invoke-virtual {p0}, Ljava/util/concurrent/CountedCompleter;->getCompleter()Ljava/util/concurrent/CountedCompleter;

    move-result-object v0

    check-cast v0, Ljava/util/stream/GathererOp$1Parallel;

    return-object v0
.end method

.method private blacklist getTargetSize(J)J
    .registers 9
    .param p1, "sizeEstimate"    # J

    .line 631
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    iget-wide v0, p0, Ljava/util/stream/GathererOp$1Parallel;->targetSize:J

    move-wide v2, v0

    .local v2, "s":J
    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-eqz v0, :cond_b

    .line 632
    move-wide v0, v2

    goto :goto_11

    .line 633
    :cond_b
    invoke-static {p1, p2}, Ljava/util/stream/AbstractTask;->suggestTargetSize(J)J

    move-result-wide v0

    iput-wide v0, p0, Ljava/util/stream/GathererOp$1Parallel;->targetSize:J

    .line 631
    :goto_11
    return-wide v0
.end method

.method private blacklist isRequestedToCancel()Z
    .registers 3

    .line 717
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    iget-boolean v0, p0, Ljava/util/stream/GathererOp$1Parallel;->canceled:Z

    .line 718
    .local v0, "cancel":Z
    if-nez v0, :cond_13

    .line 719
    invoke-direct {p0}, Ljava/util/stream/GathererOp$1Parallel;->getParent()Ljava/util/stream/GathererOp$1Parallel;

    move-result-object v1

    .line 720
    .local v1, "parent":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    :goto_8
    if-nez v0, :cond_13

    if-eqz v1, :cond_13

    .line 722
    iget-boolean v0, v1, Ljava/util/stream/GathererOp$1Parallel;->canceled:Z

    .line 721
    invoke-direct {v1}, Ljava/util/stream/GathererOp$1Parallel;->getParent()Ljava/util/stream/GathererOp$1Parallel;

    move-result-object v1

    goto :goto_8

    .line 724
    .end local v1    # "parent":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    :cond_13
    return v0
.end method


# virtual methods
.method public whitelist test-api compute()V
    .registers 27

    .line 654
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    move-object/from16 v0, p0

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Parallel;->spliterator:Ljava/util/Spliterator;

    .line 655
    .local v1, "rs":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    invoke-interface {v1}, Ljava/util/Spliterator;->estimateSize()J

    move-result-wide v2

    .line 656
    .local v2, "sizeEstimate":J
    invoke-direct {v0, v2, v3}, Ljava/util/stream/GathererOp$1Parallel;->getTargetSize(J)J

    move-result-wide v4

    .line 657
    .local v4, "sizeThreshold":J
    move-object/from16 v6, p0

    .line 658
    .local v6, "task":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    const/4 v7, 0x0

    move-object v11, v1

    move-object v10, v6

    .line 660
    .end local v1    # "rs":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .end local v6    # "task":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .local v7, "forkRight":Z
    .local v10, "task":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .local v11, "rs":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    :goto_11
    iget-boolean v1, v0, Ljava/util/stream/GathererOp$1Parallel;->val$greedy:Z

    if-nez v1, :cond_1b

    invoke-direct {v10}, Ljava/util/stream/GathererOp$1Parallel;->isRequestedToCancel()Z

    move-result v1

    if-nez v1, :cond_1c

    :cond_1b
    goto :goto_1e

    :cond_1c
    const/4 v1, 0x0

    goto :goto_1f

    :goto_1e
    const/4 v1, 0x1

    :goto_1f
    move/from16 v25, v1

    .local v25, "proceed":Z
    if-eqz v1, :cond_a5

    cmp-long v1, v2, v4

    if-lez v1, :cond_a5

    .line 662
    invoke-interface {v11}, Ljava/util/Spliterator;->trySplit()Ljava/util/Spliterator;

    move-result-object v15

    move-object v1, v15

    .local v15, "ls":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    if-eqz v1, :cond_a3

    .line 663
    new-instance v12, Ljava/util/stream/GathererOp$1Parallel;

    iget-object v13, v0, Ljava/util/stream/GathererOp$1Parallel;->this$0:Ljava/util/stream/GathererOp;

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorFinisher:Ljava/util/function/Function;

    iget-object v9, v0, Ljava/util/stream/GathererOp$1Parallel;->val$gatherer:Ljava/util/stream/Gatherer;

    iget-object v14, v0, Ljava/util/stream/GathererOp$1Parallel;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iget-object v6, v0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    iget-boolean v8, v0, Ljava/util/stream/GathererOp$1Parallel;->val$greedy:Z

    move-object/from16 v16, v1

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorSupplier:Ljava/util/function/Supplier;

    move-object/from16 v21, v1

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Parallel;->val$initializer:Ljava/util/function/Supplier;

    move-object/from16 v22, v1

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Parallel;->val$combiner:Ljava/util/function/BinaryOperator;

    move-object/from16 v23, v1

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorCombiner:Ljava/util/function/BinaryOperator;

    move-object/from16 v24, v1

    move-object/from16 v19, v6

    move/from16 v20, v8

    move-object/from16 v17, v9

    move-object/from16 v18, v14

    move-object v14, v10

    .end local v10    # "task":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .local v14, "task":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    invoke-direct/range {v12 .. v24}, Ljava/util/stream/GathererOp$1Parallel;-><init>(Ljava/util/stream/GathererOp;Ljava/util/stream/GathererOp$1Parallel;Ljava/util/Spliterator;Ljava/util/function/Function;Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;ZLjava/util/function/Supplier;Ljava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;)V

    move-object v1, v15

    .end local v14    # "task":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .end local v15    # "ls":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .local v1, "ls":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .restart local v10    # "task":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    iput-object v12, v10, Ljava/util/stream/GathererOp$1Parallel;->leftChild:Ljava/util/stream/GathererOp$1Parallel;

    move-object v6, v12

    .line 664
    .local v6, "leftChild":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    new-instance v8, Ljava/util/stream/GathererOp$1Parallel;

    iget-object v9, v0, Ljava/util/stream/GathererOp$1Parallel;->this$0:Ljava/util/stream/GathererOp;

    iget-object v12, v0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorFinisher:Ljava/util/function/Function;

    iget-object v13, v0, Ljava/util/stream/GathererOp$1Parallel;->val$gatherer:Ljava/util/stream/Gatherer;

    iget-object v14, v0, Ljava/util/stream/GathererOp$1Parallel;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iget-object v15, v0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    move-object/from16 v21, v1

    .end local v1    # "ls":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .local v21, "ls":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    iget-boolean v1, v0, Ljava/util/stream/GathererOp$1Parallel;->val$greedy:Z

    move/from16 v16, v1

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorSupplier:Ljava/util/function/Supplier;

    move-object/from16 v17, v1

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Parallel;->val$initializer:Ljava/util/function/Supplier;

    move-object/from16 v18, v1

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Parallel;->val$combiner:Ljava/util/function/BinaryOperator;

    move-object/from16 v19, v1

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorCombiner:Ljava/util/function/BinaryOperator;

    move-object/from16 v20, v1

    const/4 v1, 0x1

    invoke-direct/range {v8 .. v20}, Ljava/util/stream/GathererOp$1Parallel;-><init>(Ljava/util/stream/GathererOp;Ljava/util/stream/GathererOp$1Parallel;Ljava/util/Spliterator;Ljava/util/function/Function;Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;ZLjava/util/function/Supplier;Ljava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;)V

    iput-object v8, v10, Ljava/util/stream/GathererOp$1Parallel;->rightChild:Ljava/util/stream/GathererOp$1Parallel;

    .line 665
    .local v8, "rightChild":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    invoke-virtual {v10, v1}, Ljava/util/concurrent/CountedCompleter;->setPendingCount(I)V

    .line 666
    if-eqz v7, :cond_93

    .line 667
    move-object/from16 v9, v21

    .line 668
    .end local v11    # "rs":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .local v9, "rs":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    move-object v10, v6

    .line 669
    invoke-virtual {v8}, Ljava/util/concurrent/ForkJoinTask;->fork()Ljava/util/concurrent/ForkJoinTask;

    move-object v11, v9

    goto :goto_98

    .line 671
    .end local v9    # "rs":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .restart local v11    # "rs":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    :cond_93
    move-object v9, v8

    .line 672
    .end local v10    # "task":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .local v9, "task":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    invoke-virtual {v6}, Ljava/util/concurrent/ForkJoinTask;->fork()Ljava/util/concurrent/ForkJoinTask;

    move-object v10, v9

    .line 674
    .end local v9    # "task":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .restart local v10    # "task":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    :goto_98
    if-nez v7, :cond_9b

    goto :goto_9c

    :cond_9b
    const/4 v1, 0x0

    :goto_9c
    move v7, v1

    .line 675
    invoke-interface {v11}, Ljava/util/Spliterator;->estimateSize()J

    move-result-wide v2

    .line 676
    .end local v6    # "leftChild":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .end local v8    # "rightChild":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    goto/16 :goto_11

    .line 662
    .end local v21    # "ls":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .restart local v15    # "ls":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    :cond_a3
    move-object/from16 v21, v15

    .line 677
    .end local v15    # "ls":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    :cond_a5
    if-eqz v25, :cond_aa

    .line 678
    invoke-direct {v10}, Ljava/util/stream/GathererOp$1Parallel;->doProcess()V

    .line 679
    :cond_aa
    invoke-virtual {v10}, Ljava/util/concurrent/CountedCompleter;->tryComplete()V

    .line 680
    return-void
.end method

.method public bridge synthetic whitelist test-api getRawResult()Ljava/lang/Object;
    .registers 2

    .line 608
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    invoke-virtual {p0}, Ljava/util/stream/GathererOp$1Parallel;->getRawResult()Ljava/util/stream/GathererOp$1Sequential;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getRawResult()Ljava/util/stream/GathererOp$1Sequential;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/GathererOp$1Sequential;"
        }
    .end annotation

    .line 638
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    iget-object v0, p0, Ljava/util/stream/GathererOp$1Parallel;->localResult:Ljava/util/stream/GathererOp$1Sequential;

    return-object v0
.end method

.method blacklist merge(Ljava/util/stream/GathererOp$1Sequential;Ljava/util/stream/GathererOp$1Sequential;)Ljava/util/stream/GathererOp$1Sequential;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/GathererOp$1Sequential;",
            "Ljava/util/stream/GathererOp$1Sequential;",
            ")",
            "Ljava/util/stream/GathererOp$1Sequential;"
        }
    .end annotation

    .line 687
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .local p1, "l":Ljava/util/stream/GathererOp$1Sequential;, "Ljava/util/stream/GathererOp$1Sequential;"
    .local p2, "r":Ljava/util/stream/GathererOp$1Sequential;, "Ljava/util/stream/GathererOp$1Sequential;"
    iget-boolean v0, p0, Ljava/util/stream/GathererOp$1Parallel;->val$greedy:Z

    if-nez v0, :cond_c

    if-eqz p1, :cond_d

    if-eqz p2, :cond_d

    iget-boolean v0, p1, Ljava/util/stream/GathererOp$1Sequential;->proceed:Z

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_13

    .line 695
    :cond_d
    if-eqz p1, :cond_11

    move-object v0, p1

    goto :goto_12

    :cond_11
    move-object v0, p2

    :goto_12
    return-object v0

    .line 688
    :goto_13
    iget-object v0, p0, Ljava/util/stream/GathererOp$1Parallel;->val$combiner:Ljava/util/function/BinaryOperator;

    iget-object v1, p1, Ljava/util/stream/GathererOp$1Sequential;->state:Ljava/lang/Object;

    iget-object v2, p2, Ljava/util/stream/GathererOp$1Sequential;->state:Ljava/lang/Object;

    invoke-interface {v0, v1, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Ljava/util/stream/GathererOp$1Sequential;->state:Ljava/lang/Object;

    .line 689
    iget-object v0, p0, Ljava/util/stream/GathererOp$1Parallel;->val$collectorCombiner:Ljava/util/function/BinaryOperator;

    iget-object v1, p1, Ljava/util/stream/GathererOp$1Sequential;->collectorState:Ljava/lang/Object;

    iget-object v2, p2, Ljava/util/stream/GathererOp$1Sequential;->collectorState:Ljava/lang/Object;

    .line 690
    invoke-interface {v0, v1, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Ljava/util/stream/GathererOp$1Sequential;->collectorState:Ljava/lang/Object;

    .line 691
    iget-boolean v0, p2, Ljava/util/stream/GathererOp$1Sequential;->proceed:Z

    iput-boolean v0, p1, Ljava/util/stream/GathererOp$1Sequential;->proceed:Z

    .line 692
    return-object p1
.end method

.method public whitelist test-api onCompletion(Ljava/util/concurrent/CountedCompleter;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CountedCompleter<",
            "*>;)V"
        }
    .end annotation

    .line 700
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .local p1, "caller":Ljava/util/concurrent/CountedCompleter;, "Ljava/util/concurrent/CountedCompleter<*>;"
    const/4 v0, 0x0

    iput-object v0, p0, Ljava/util/stream/GathererOp$1Parallel;->spliterator:Ljava/util/Spliterator;

    .line 701
    iget-object v1, p0, Ljava/util/stream/GathererOp$1Parallel;->leftChild:Ljava/util/stream/GathererOp$1Parallel;

    if-eqz v1, :cond_19

    .line 706
    iget-object v1, p0, Ljava/util/stream/GathererOp$1Parallel;->leftChild:Ljava/util/stream/GathererOp$1Parallel;

    iget-object v1, v1, Ljava/util/stream/GathererOp$1Parallel;->localResult:Ljava/util/stream/GathererOp$1Sequential;

    iget-object v2, p0, Ljava/util/stream/GathererOp$1Parallel;->rightChild:Ljava/util/stream/GathererOp$1Parallel;

    iget-object v2, v2, Ljava/util/stream/GathererOp$1Parallel;->localResult:Ljava/util/stream/GathererOp$1Sequential;

    invoke-virtual {p0, v1, v2}, Ljava/util/stream/GathererOp$1Parallel;->merge(Ljava/util/stream/GathererOp$1Sequential;Ljava/util/stream/GathererOp$1Sequential;)Ljava/util/stream/GathererOp$1Sequential;

    move-result-object v1

    iput-object v1, p0, Ljava/util/stream/GathererOp$1Parallel;->localResult:Ljava/util/stream/GathererOp$1Sequential;

    .line 707
    iput-object v0, p0, Ljava/util/stream/GathererOp$1Parallel;->rightChild:Ljava/util/stream/GathererOp$1Parallel;

    iput-object v0, p0, Ljava/util/stream/GathererOp$1Parallel;->leftChild:Ljava/util/stream/GathererOp$1Parallel;

    .line 709
    :cond_19
    return-void
.end method

.method public bridge synthetic whitelist test-api setRawResult(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 608
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    check-cast p1, Ljava/util/stream/GathererOp$1Sequential;

    invoke-virtual {p0, p1}, Ljava/util/stream/GathererOp$1Parallel;->setRawResult(Ljava/util/stream/GathererOp$1Sequential;)V

    return-void
.end method

.method public blacklist setRawResult(Ljava/util/stream/GathererOp$1Sequential;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/GathererOp$1Sequential;",
            ")V"
        }
    .end annotation

    .line 643
    .local p0, "this":Ljava/util/stream/GathererOp$1Parallel;, "Ljava/util/stream/GathererOp$1Parallel;"
    .local p1, "result":Ljava/util/stream/GathererOp$1Sequential;, "Ljava/util/stream/GathererOp$1Sequential;"
    if-nez p1, :cond_3

    .line 644
    return-void

    .line 643
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
