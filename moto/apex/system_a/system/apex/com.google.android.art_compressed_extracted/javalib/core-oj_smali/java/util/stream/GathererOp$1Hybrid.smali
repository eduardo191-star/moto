.class final Ljava/util/stream/GathererOp$1Hybrid;
.super Ljava/util/concurrent/CountedCompleter;
.source "GathererOp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/GathererOp;->evaluate(Ljava/util/Spliterator;ZLjava/util/stream/Gatherer;Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/function/Function;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Hybrid"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/concurrent/CountedCompleter<",
        "Ljava/util/stream/GathererOp$1Sequential;",
        ">;"
    }
.end annotation


# static fields
.field private static final blacklist NEXT:Ljava/lang/invoke/VarHandle;


# instance fields
.field private final blacklist cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final blacklist leftPredecessor:Ljava/util/stream/GathererOp$1Hybrid;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/GathererOp$1Hybrid;"
        }
    .end annotation
.end field

.field private final blacklist localResult:Ljava/util/stream/GathererOp$1Sequential;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/GathererOp$1Sequential;"
        }
    .end annotation
.end field

.field private blacklist next:Ljava/util/stream/GathererOp$1Hybrid;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/GathererOp$1Hybrid;"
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

.field private final blacklist targetSize:J

.field final synthetic blacklist this$0:Ljava/util/stream/GathererOp;

.field final synthetic blacklist val$collectorAccumulator:Ljava/util/function/BiConsumer;

.field final synthetic blacklist val$collectorFinisher:Ljava/util/function/Function;

.field final synthetic blacklist val$collectorSupplier:Ljava/util/function/Supplier;

.field final synthetic blacklist val$gatherer:Ljava/util/stream/Gatherer;

.field final synthetic blacklist val$greedy:Z

.field final synthetic blacklist val$initializer:Ljava/util/function/Supplier;

.field final synthetic blacklist val$integrator:Ljava/util/stream/Gatherer$Integrator;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 462
    invoke-static {}, Ljava/lang/invoke/MethodHandles;->lookup()Ljava/lang/invoke/MethodHandles$Lookup;

    move-result-object v0

    .line 461
    const-string v1, "next"

    const-class v2, Ljava/util/stream/GathererOp$1Hybrid;

    invoke-static {v0, v1, v2}, Ljdk/internal/invoke/MhUtil;->findVarHandle(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/invoke/VarHandle;

    move-result-object v0

    sput-object v0, Ljava/util/stream/GathererOp$1Hybrid;->NEXT:Ljava/lang/invoke/VarHandle;

    return-void
.end method

.method protected constructor blacklist <init>(Ljava/util/stream/GathererOp;Ljava/util/Spliterator;Ljava/util/function/Function;Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;ZLjava/util/function/Supplier;Ljava/util/function/Supplier;)V
    .registers 19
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

    .line 464
    .local p0, "this":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    .local p2, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    iput-object p1, p0, Ljava/util/stream/GathererOp$1Hybrid;->this$0:Ljava/util/stream/GathererOp;

    iput-object p3, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorFinisher:Ljava/util/function/Function;

    iput-object p4, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$gatherer:Ljava/util/stream/Gatherer;

    iput-object p5, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iput-object p6, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    move/from16 p3, p7

    iput-boolean p3, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$greedy:Z

    move-object/from16 p3, p8

    iput-object p3, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorSupplier:Ljava/util/function/Supplier;

    move-object/from16 p3, p9

    iput-object p3, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$initializer:Ljava/util/function/Supplier;

    .line 465
    const/4 p3, 0x0

    invoke-direct {p0, p3}, Ljava/util/concurrent/CountedCompleter;-><init>(Ljava/util/concurrent/CountedCompleter;)V

    .line 466
    iput-object p2, p0, Ljava/util/stream/GathererOp$1Hybrid;->spliterator:Ljava/util/Spliterator;

    .line 467
    nop

    .line 468
    invoke-interface {p2}, Ljava/util/Spliterator;->estimateSize()J

    move-result-wide p4

    invoke-static {p4, p5}, Ljava/util/stream/AbstractTask;->suggestTargetSize(J)J

    move-result-wide p4

    iput-wide p4, p0, Ljava/util/stream/GathererOp$1Hybrid;->targetSize:J

    .line 469
    new-instance v0, Ljava/util/stream/GathererOp$1Sequential;

    iget-object v2, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$initializer:Ljava/util/function/Supplier;

    iget-object v3, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorSupplier:Ljava/util/function/Supplier;

    iget-boolean v4, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$greedy:Z

    iget-object v5, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    iget-object v6, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iget-object v7, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$gatherer:Ljava/util/stream/Gatherer;

    iget-object v8, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorFinisher:Ljava/util/function/Function;

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Ljava/util/stream/GathererOp$1Sequential;-><init>(Ljava/util/stream/GathererOp;Ljava/util/function/Supplier;Ljava/util/function/Supplier;ZLjava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer;Ljava/util/function/Function;)V

    iput-object v0, p0, Ljava/util/stream/GathererOp$1Hybrid;->localResult:Ljava/util/stream/GathererOp$1Sequential;

    .line 470
    iget-boolean p4, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$greedy:Z

    if-eqz p4, :cond_43

    move-object p4, p3

    goto :goto_49

    :cond_43
    new-instance p4, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p5, 0x0

    invoke-direct {p4, p5}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    :goto_49
    iput-object p4, p0, Ljava/util/stream/GathererOp$1Hybrid;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 471
    iput-object p3, p0, Ljava/util/stream/GathererOp$1Hybrid;->leftPredecessor:Ljava/util/stream/GathererOp$1Hybrid;

    .line 472
    return-void
.end method

.method constructor blacklist <init>(Ljava/util/stream/GathererOp;Ljava/util/stream/GathererOp$1Hybrid;Ljava/util/Spliterator;Ljava/util/stream/GathererOp$1Hybrid;Ljava/util/function/Function;Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;ZLjava/util/function/Supplier;Ljava/util/function/Supplier;)V
    .registers 12
    .param p1, "this$0"    # Ljava/util/stream/GathererOp;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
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
            "Ljava/util/stream/GathererOp$1Hybrid;",
            "Ljava/util/Spliterator<",
            "TT;>;",
            "Ljava/util/stream/GathererOp$1Hybrid;",
            ")V"
        }
    .end annotation

    .line 474
    .local p0, "this":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    .local p2, "parent":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    .local p3, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .local p4, "leftPredecessor":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    iput-object p1, p0, Ljava/util/stream/GathererOp$1Hybrid;->this$0:Ljava/util/stream/GathererOp;

    iput-object p5, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorFinisher:Ljava/util/function/Function;

    iput-object p6, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$gatherer:Ljava/util/stream/Gatherer;

    iput-object p7, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iput-object p8, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    iput-boolean p9, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$greedy:Z

    iput-object p10, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorSupplier:Ljava/util/function/Supplier;

    iput-object p11, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$initializer:Ljava/util/function/Supplier;

    .line 475
    invoke-direct {p0, p2}, Ljava/util/concurrent/CountedCompleter;-><init>(Ljava/util/concurrent/CountedCompleter;)V

    .line 476
    iput-object p3, p0, Ljava/util/stream/GathererOp$1Hybrid;->spliterator:Ljava/util/Spliterator;

    .line 477
    iget-wide p5, p2, Ljava/util/stream/GathererOp$1Hybrid;->targetSize:J

    iput-wide p5, p0, Ljava/util/stream/GathererOp$1Hybrid;->targetSize:J

    .line 478
    iget-object p5, p2, Ljava/util/stream/GathererOp$1Hybrid;->localResult:Ljava/util/stream/GathererOp$1Sequential;

    iput-object p5, p0, Ljava/util/stream/GathererOp$1Hybrid;->localResult:Ljava/util/stream/GathererOp$1Sequential;

    .line 479
    iget-object p5, p2, Ljava/util/stream/GathererOp$1Hybrid;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p5, p0, Ljava/util/stream/GathererOp$1Hybrid;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 480
    iput-object p4, p0, Ljava/util/stream/GathererOp$1Hybrid;->leftPredecessor:Ljava/util/stream/GathererOp$1Hybrid;

    .line 481
    return-void
.end method


# virtual methods
.method public whitelist test-api compute()V
    .registers 20

    .line 495
    .local p0, "this":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    move-object/from16 v0, p0

    move-object/from16 v1, p0

    .line 496
    .local v1, "task":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    iget-object v2, v1, Ljava/util/stream/GathererOp$1Hybrid;->spliterator:Ljava/util/Spliterator;

    .line 497
    .local v2, "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    iget-wide v3, v1, Ljava/util/stream/GathererOp$1Hybrid;->targetSize:J

    .line 498
    .local v3, "sizeThreshold":J
    const/4 v5, 0x0

    move-object v8, v1

    .line 499
    .end local v1    # "task":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    .local v5, "forkRight":Z
    .local v8, "task":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    :goto_a
    iget-boolean v1, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$greedy:Z

    if-nez v1, :cond_16

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Hybrid;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_17

    :cond_16
    goto :goto_1a

    :cond_17
    move-object v9, v2

    goto/16 :goto_a1

    .line 500
    :goto_1a
    invoke-interface {v2}, Ljava/util/Spliterator;->estimateSize()J

    move-result-wide v6

    cmp-long v1, v6, v3

    if-lez v1, :cond_a0

    .line 501
    invoke-interface {v2}, Ljava/util/Spliterator;->trySplit()Ljava/util/Spliterator;

    move-result-object v9

    move-object v1, v9

    .local v9, "leftSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    if-eqz v1, :cond_9c

    .line 503
    new-instance v6, Ljava/util/stream/GathererOp$1Hybrid;

    iget-object v7, v0, Ljava/util/stream/GathererOp$1Hybrid;->this$0:Ljava/util/stream/GathererOp;

    iget-object v10, v8, Ljava/util/stream/GathererOp$1Hybrid;->leftPredecessor:Ljava/util/stream/GathererOp$1Hybrid;

    iget-object v11, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorFinisher:Ljava/util/function/Function;

    iget-object v12, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$gatherer:Ljava/util/stream/Gatherer;

    iget-object v13, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iget-object v14, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    iget-boolean v15, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$greedy:Z

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorSupplier:Ljava/util/function/Supplier;

    move-object/from16 v16, v1

    iget-object v1, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$initializer:Ljava/util/function/Supplier;

    move-object/from16 v17, v1

    invoke-direct/range {v6 .. v17}, Ljava/util/stream/GathererOp$1Hybrid;-><init>(Ljava/util/stream/GathererOp;Ljava/util/stream/GathererOp$1Hybrid;Ljava/util/Spliterator;Ljava/util/stream/GathererOp$1Hybrid;Ljava/util/function/Function;Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;ZLjava/util/function/Supplier;Ljava/util/function/Supplier;)V

    move-object v1, v9

    .end local v9    # "leftSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .local v1, "leftSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    move-object v10, v6

    .line 504
    .local v10, "leftChild":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    new-instance v6, Ljava/util/stream/GathererOp$1Hybrid;

    iget-object v7, v0, Ljava/util/stream/GathererOp$1Hybrid;->this$0:Ljava/util/stream/GathererOp;

    iget-object v11, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorFinisher:Ljava/util/function/Function;

    iget-object v12, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$gatherer:Ljava/util/stream/Gatherer;

    iget-object v13, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iget-object v14, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    iget-boolean v15, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$greedy:Z

    iget-object v9, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$collectorSupplier:Ljava/util/function/Supplier;

    move-object/from16 v18, v1

    .end local v1    # "leftSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .local v18, "leftSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    iget-object v1, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$initializer:Ljava/util/function/Supplier;

    move-object/from16 v17, v1

    move-object/from16 v16, v9

    move-object v9, v2

    .end local v2    # "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .local v9, "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    invoke-direct/range {v6 .. v17}, Ljava/util/stream/GathererOp$1Hybrid;-><init>(Ljava/util/stream/GathererOp;Ljava/util/stream/GathererOp$1Hybrid;Ljava/util/Spliterator;Ljava/util/stream/GathererOp$1Hybrid;Ljava/util/function/Function;Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;ZLjava/util/function/Supplier;Ljava/util/function/Supplier;)V

    .line 509
    .local v6, "rightChild":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    iput-object v6, v10, Ljava/util/stream/GathererOp$1Hybrid;->next:Ljava/util/stream/GathererOp$1Hybrid;

    .line 514
    const/4 v1, 0x1

    invoke-virtual {v8, v1}, Ljava/util/concurrent/CountedCompleter;->addToPendingCount(I)V

    .line 517
    invoke-virtual {v6, v1}, Ljava/util/concurrent/CountedCompleter;->addToPendingCount(I)V

    .line 520
    iget-object v2, v8, Ljava/util/stream/GathererOp$1Hybrid;->leftPredecessor:Ljava/util/stream/GathererOp$1Hybrid;

    if-eqz v2, :cond_85

    .line 530
    invoke-virtual {v10, v1}, Ljava/util/concurrent/CountedCompleter;->addToPendingCount(I)V

    .line 533
    sget-object v2, Ljava/util/stream/GathererOp$1Hybrid;->NEXT:Ljava/lang/invoke/VarHandle;

    iget-object v7, v8, Ljava/util/stream/GathererOp$1Hybrid;->leftPredecessor:Ljava/util/stream/GathererOp$1Hybrid;

    invoke-polymorphic {v2, v7, v8, v10}, Ljava/lang/invoke/VarHandle;->compareAndSet([Ljava/lang/Object;)Z, (Ljava/util/stream/GathererOp$1Hybrid;Ljava/util/stream/GathererOp$1Hybrid;Ljava/util/stream/GathererOp$1Hybrid;)Z

    move-result v2

    const/4 v7, -0x1

    if-eqz v2, :cond_82

    .line 536
    invoke-virtual {v8, v7}, Ljava/util/concurrent/CountedCompleter;->addToPendingCount(I)V

    goto :goto_85

    .line 541
    :cond_82
    invoke-virtual {v10, v7}, Ljava/util/concurrent/CountedCompleter;->addToPendingCount(I)V

    .line 545
    :cond_85
    :goto_85
    if-eqz v5, :cond_8f

    .line 546
    move-object/from16 v2, v18

    .line 547
    .end local v9    # "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .restart local v2    # "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    move-object v7, v10

    .line 548
    .end local v8    # "task":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    .local v7, "task":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    invoke-virtual {v6}, Ljava/util/concurrent/ForkJoinTask;->fork()Ljava/util/concurrent/ForkJoinTask;

    move-object v8, v7

    goto :goto_95

    .line 550
    .end local v2    # "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .end local v7    # "task":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    .restart local v8    # "task":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    .restart local v9    # "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    :cond_8f
    move-object v2, v6

    .line 551
    .end local v8    # "task":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    .local v2, "task":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    invoke-virtual {v10}, Ljava/util/concurrent/ForkJoinTask;->fork()Ljava/util/concurrent/ForkJoinTask;

    move-object v8, v2

    move-object v2, v9

    .line 553
    .end local v9    # "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .local v2, "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .restart local v8    # "task":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    :goto_95
    if-nez v5, :cond_98

    goto :goto_99

    :cond_98
    const/4 v1, 0x0

    :goto_99
    move v5, v1

    .line 554
    .end local v6    # "rightChild":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    .end local v10    # "leftChild":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    goto/16 :goto_a

    .line 501
    .end local v18    # "leftSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .local v9, "leftSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    :cond_9c
    move-object/from16 v18, v9

    move-object v9, v2

    .end local v2    # "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .local v9, "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .restart local v18    # "leftSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    goto :goto_a1

    .line 500
    .end local v9    # "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .end local v18    # "leftSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .restart local v2    # "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    :cond_a0
    move-object v9, v2

    .line 569
    .end local v2    # "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .restart local v9    # "rightSplit":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    :goto_a1
    iget-boolean v1, v0, Ljava/util/stream/GathererOp$1Hybrid;->val$greedy:Z

    if-eqz v1, :cond_bd

    invoke-virtual {v8}, Ljava/util/concurrent/CountedCompleter;->getPendingCount()I

    move-result v1

    if-lez v1, :cond_bd

    .line 571
    new-instance v1, Ljava/util/stream/GathererOp$NodeBuilder;

    invoke-direct {v1}, Ljava/util/stream/GathererOp$NodeBuilder;-><init>()V

    .line 572
    .local v1, "nb":Ljava/util/stream/GathererOp$NodeBuilder;, "Ljava/util/stream/GathererOp$NodeBuilder<TT;>;"
    invoke-interface {v9, v1}, Ljava/util/Spliterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    .line 573
    invoke-virtual {v1}, Ljava/util/stream/GathererOp$NodeBuilder;->build()Ljava/util/stream/Node;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/stream/Node;->spliterator()Ljava/util/Spliterator;

    move-result-object v2

    iput-object v2, v8, Ljava/util/stream/GathererOp$1Hybrid;->spliterator:Ljava/util/Spliterator;

    .line 575
    .end local v1    # "nb":Ljava/util/stream/GathererOp$NodeBuilder;, "Ljava/util/stream/GathererOp$NodeBuilder<TT;>;"
    :cond_bd
    invoke-virtual {v8}, Ljava/util/concurrent/CountedCompleter;->tryComplete()V

    .line 576
    return-void
.end method

.method public bridge synthetic whitelist test-api getRawResult()Ljava/lang/Object;
    .registers 2

    .line 451
    .local p0, "this":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    invoke-virtual {p0}, Ljava/util/stream/GathererOp$1Hybrid;->getRawResult()Ljava/util/stream/GathererOp$1Sequential;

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

    .line 485
    .local p0, "this":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    iget-object v0, p0, Ljava/util/stream/GathererOp$1Hybrid;->localResult:Ljava/util/stream/GathererOp$1Sequential;

    return-object v0
.end method

.method public whitelist test-api onCompletion(Ljava/util/concurrent/CountedCompleter;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CountedCompleter<",
            "*>;)V"
        }
    .end annotation

    .line 580
    .local p0, "this":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    .local p1, "caller":Ljava/util/concurrent/CountedCompleter;, "Ljava/util/concurrent/CountedCompleter<*>;"
    iget-object v0, p0, Ljava/util/stream/GathererOp$1Hybrid;->spliterator:Ljava/util/Spliterator;

    .line 581
    .local v0, "s":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    const/4 v1, 0x0

    iput-object v1, p0, Ljava/util/stream/GathererOp$1Hybrid;->spliterator:Ljava/util/Spliterator;

    .line 587
    nop

    nop

    if-eqz v0, :cond_2a

    iget-boolean v2, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$greedy:Z

    nop

    if-nez v2, :cond_16

    iget-object v2, p0, Ljava/util/stream/GathererOp$1Hybrid;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 588
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_2a

    :cond_16
    iget-object v2, p0, Ljava/util/stream/GathererOp$1Hybrid;->localResult:Ljava/util/stream/GathererOp$1Sequential;

    .line 589
    invoke-virtual {v2, v0}, Ljava/util/stream/GathererOp$1Sequential;->evaluateUsing(Ljava/util/Spliterator;)Ljava/util/stream/GathererOp$1Sequential;

    move-result-object v2

    iget-boolean v2, v2, Ljava/util/stream/GathererOp$1Sequential;->proceed:Z

    if-nez v2, :cond_2a

    iget-boolean v2, p0, Ljava/util/stream/GathererOp$1Hybrid;->val$greedy:Z

    if-nez v2, :cond_2a

    .line 591
    iget-object v2, p0, Ljava/util/stream/GathererOp$1Hybrid;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 597
    :cond_2a
    sget-object v2, Ljava/util/stream/GathererOp$1Hybrid;->NEXT:Ljava/lang/invoke/VarHandle;

    invoke-polymorphic {v2, p0, v1}, Ljava/lang/invoke/VarHandle;->getAndSet([Ljava/lang/Object;)Ljava/lang/Object;, (Ljava/util/stream/GathererOp$1Hybrid;Ljava/lang/Void;)Ljava/util/stream/GathererOp$1Hybrid;

    move-result-object v1

    .line 598
    .local v1, "leftDescendant":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    if-eqz v1, :cond_36

    .line 599
    invoke-virtual {v1}, Ljava/util/concurrent/CountedCompleter;->tryComplete()V

    .line 601
    :cond_36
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

    .line 451
    .local p0, "this":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    check-cast p1, Ljava/util/stream/GathererOp$1Sequential;

    invoke-virtual {p0, p1}, Ljava/util/stream/GathererOp$1Hybrid;->setRawResult(Ljava/util/stream/GathererOp$1Sequential;)V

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

    .line 490
    .local p0, "this":Ljava/util/stream/GathererOp$1Hybrid;, "Ljava/util/stream/GathererOp$1Hybrid;"
    .local p1, "result":Ljava/util/stream/GathererOp$1Sequential;, "Ljava/util/stream/GathererOp$1Sequential;"
    if-nez p1, :cond_3

    .line 491
    return-void

    .line 490
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
