.class final Ljava/util/stream/GathererOp;
.super Ljava/util/stream/ReferencePipeline;
.source "GathererOp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/util/stream/GathererOp$GatherSink;,
        Ljava/util/stream/GathererOp$NodeBuilder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "A:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/stream/ReferencePipeline<",
        "TT;TR;>;"
    }
.end annotation


# static fields
.field private static final blacklist DEFAULT_FLAGS:I

.field private static final blacklist GREEDY_FLAGS:I

.field private static final blacklist SHORT_CIRCUIT_FLAGS:I


# instance fields
.field final blacklist gatherer:Ljava/util/stream/Gatherer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/Gatherer<",
            "TT;TA;TR;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 208
    sget v0, Ljava/util/stream/StreamOpFlag;->NOT_SORTED:I

    sget v1, Ljava/util/stream/StreamOpFlag;->NOT_DISTINCT:I

    or-int/2addr v0, v1

    sget v1, Ljava/util/stream/StreamOpFlag;->NOT_SIZED:I

    or-int/2addr v0, v1

    sput v0, Ljava/util/stream/GathererOp;->DEFAULT_FLAGS:I

    .line 212
    sget v0, Ljava/util/stream/GathererOp;->DEFAULT_FLAGS:I

    sget v1, Ljava/util/stream/StreamOpFlag;->IS_SHORT_CIRCUIT:I

    or-int/2addr v0, v1

    sput v0, Ljava/util/stream/GathererOp;->SHORT_CIRCUIT_FLAGS:I

    .line 215
    sget v0, Ljava/util/stream/GathererOp;->DEFAULT_FLAGS:I

    sput v0, Ljava/util/stream/GathererOp;->GREEDY_FLAGS:I

    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/stream/Gatherer;Ljava/util/stream/GathererOp;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/Gatherer<",
            "TT;TA;TR;>;",
            "Ljava/util/stream/GathererOp<",
            "**TT;>;)V"
        }
    .end annotation

    .line 236
    .local p0, "this":Ljava/util/stream/GathererOp;, "Ljava/util/stream/GathererOp<TT;TA;TR;>;"
    .local p1, "gatherer":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;TR;>;"
    .local p2, "upstream":Ljava/util/stream/GathererOp;, "Ljava/util/stream/GathererOp<**TT;>;"
    invoke-direct {p2}, Ljava/util/stream/GathererOp;->upstream()Ljava/util/stream/AbstractPipeline;

    move-result-object v0

    .line 238
    invoke-interface {p1}, Ljava/util/stream/Gatherer;->integrator()Ljava/util/stream/Gatherer$Integrator;

    move-result-object v1

    invoke-static {v1}, Ljava/util/stream/GathererOp;->opFlagsFor(Ljava/util/stream/Gatherer$Integrator;)I

    move-result v1

    .line 236
    invoke-direct {p0, v0, p2, v1}, Ljava/util/stream/ReferencePipeline;-><init>(Ljava/util/stream/AbstractPipeline;Ljava/util/stream/AbstractPipeline;I)V

    .line 239
    iput-object p1, p0, Ljava/util/stream/GathererOp;->gatherer:Ljava/util/stream/Gatherer;

    .line 240
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/stream/ReferencePipeline;Ljava/util/stream/Gatherer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/ReferencePipeline<",
            "*TT;>;",
            "Ljava/util/stream/Gatherer<",
            "TT;TA;TR;>;)V"
        }
    .end annotation

    .line 227
    .local p0, "this":Ljava/util/stream/GathererOp;, "Ljava/util/stream/GathererOp<TT;TA;TR;>;"
    .local p1, "upstream":Ljava/util/stream/ReferencePipeline;, "Ljava/util/stream/ReferencePipeline<*TT;>;"
    .local p2, "gatherer":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;TR;>;"
    invoke-interface {p2}, Ljava/util/stream/Gatherer;->integrator()Ljava/util/stream/Gatherer$Integrator;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/GathererOp;->opFlagsFor(Ljava/util/stream/Gatherer$Integrator;)I

    move-result v0

    invoke-direct {p0, p1, v0}, Ljava/util/stream/ReferencePipeline;-><init>(Ljava/util/stream/AbstractPipeline;I)V

    .line 228
    iput-object p2, p0, Ljava/util/stream/GathererOp;->gatherer:Ljava/util/stream/Gatherer;

    .line 229
    return-void
.end method

.method private blacklist evaluate(Ljava/util/Spliterator;ZLjava/util/stream/Gatherer;Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/function/Function;)Ljava/lang/Object;
    .registers 20
    .param p2, "parallel"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<CA:",
            "Ljava/lang/Object;",
            "CR:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Spliterator<",
            "TT;>;Z",
            "Ljava/util/stream/Gatherer<",
            "TT;TA;TR;>;",
            "Ljava/util/function/Supplier<",
            "TCA;>;",
            "Ljava/util/function/BiConsumer<",
            "TCA;-TR;>;",
            "Ljava/util/function/BinaryOperator<",
            "TCA;>;",
            "Ljava/util/function/Function<",
            "TCA;TCR;>;)TCR;"
        }
    .end annotation

    .line 363
    .local p0, "this":Ljava/util/stream/GathererOp;, "Ljava/util/stream/GathererOp<TT;TA;TR;>;"
    .local p1, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    .local p3, "gatherer":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;TR;>;"
    .local p4, "collectorSupplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TCA;>;"
    .local p5, "collectorAccumulator":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TCA;-TR;>;"
    .local p6, "collectorCombiner":Ljava/util/function/BinaryOperator;, "Ljava/util/function/BinaryOperator<TCA;>;"
    .local p7, "collectorFinisher":Ljava/util/function/Function;, "Ljava/util/function/Function<TCA;TCR;>;"
    invoke-interface {p3}, Ljava/util/stream/Gatherer;->initializer()Ljava/util/function/Supplier;

    move-result-object v9

    .line 364
    .local v9, "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    invoke-interface {p3}, Ljava/util/stream/Gatherer;->integrator()Ljava/util/stream/Gatherer$Integrator;

    move-result-object v5

    .line 367
    .local v5, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    instance-of v7, v5, Ljava/util/stream/Gatherer$Integrator$Greedy;

    .line 439
    .local v7, "greedy":Z
    if-nez p2, :cond_27

    .line 440
    new-instance v0, Ljava/util/stream/GathererOp$1Sequential;

    move-object v1, p0

    move-object/from16 v3, p4

    move-object/from16 v8, p7

    move-object v6, v5

    move v4, v7

    move-object v2, v9

    move-object v7, p3

    move-object/from16 v5, p5

    .end local v5    # "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    .end local v7    # "greedy":Z
    .end local v9    # "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    .local v2, "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    .local v4, "greedy":Z
    .local v6, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    invoke-direct/range {v0 .. v8}, Ljava/util/stream/GathererOp$1Sequential;-><init>(Ljava/util/stream/GathererOp;Ljava/util/function/Supplier;Ljava/util/function/Supplier;ZLjava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer;Ljava/util/function/Function;)V

    move v7, v4

    move-object v5, v6

    .end local v2    # "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    .end local v4    # "greedy":Z
    .end local v6    # "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    .restart local v5    # "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    .restart local v7    # "greedy":Z
    .restart local v9    # "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    invoke-virtual {v0, p1}, Ljava/util/stream/GathererOp$1Sequential;->evaluateUsing(Ljava/util/Spliterator;)Ljava/util/stream/GathererOp$1Sequential;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/stream/GathererOp$1Sequential;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 444
    :cond_27
    invoke-interface {p3}, Ljava/util/stream/Gatherer;->combiner()Ljava/util/function/BinaryOperator;

    move-result-object v10

    .line 739
    .local v10, "combiner":Ljava/util/function/BinaryOperator;, "Ljava/util/function/BinaryOperator<TA;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v0

    if-eq v10, v0, :cond_4c

    .line 740
    new-instance v0, Ljava/util/stream/GathererOp$1Parallel;

    move-object v1, p0

    move-object v2, p1

    move-object v4, p3

    move-object/from16 v8, p4

    move-object/from16 v6, p5

    move-object/from16 v11, p6

    move-object/from16 v3, p7

    invoke-direct/range {v0 .. v11}, Ljava/util/stream/GathererOp$1Parallel;-><init>(Ljava/util/stream/GathererOp;Ljava/util/Spliterator;Ljava/util/function/Function;Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;ZLjava/util/function/Supplier;Ljava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;)V

    invoke-virtual {v0}, Ljava/util/concurrent/ForkJoinTask;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/stream/GathererOp$1Sequential;

    invoke-virtual {v0}, Ljava/util/stream/GathererOp$1Sequential;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 742
    :cond_4c
    new-instance v0, Ljava/util/stream/GathererOp$1Hybrid;

    move-object v1, p0

    move-object v2, p1

    move-object v4, p3

    move-object/from16 v8, p4

    move-object/from16 v6, p5

    move-object/from16 v3, p7

    invoke-direct/range {v0 .. v9}, Ljava/util/stream/GathererOp$1Hybrid;-><init>(Ljava/util/stream/GathererOp;Ljava/util/Spliterator;Ljava/util/function/Function;Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;ZLjava/util/function/Supplier;Ljava/util/function/Supplier;)V

    invoke-virtual {v0}, Ljava/util/concurrent/ForkJoinTask;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/stream/GathererOp$1Sequential;

    invoke-virtual {v0}, Ljava/util/stream/GathererOp$1Sequential;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$collect$0(Ljava/util/function/BiConsumer;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p0, "combiner"    # Ljava/util/function/BiConsumer;
    .param p1, "l"    # Ljava/lang/Object;
    .param p2, "r"    # Ljava/lang/Object;

    .line 341
    invoke-interface {p0, p1, p2}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 342
    return-object p1
.end method

.method static blacklist of(Ljava/util/stream/ReferencePipeline;Ljava/util/stream/Gatherer;)Ljava/util/stream/Stream;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            "P_OUT:TT;T:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/ReferencePipeline<",
            "TP_IN;TP_OUT;>;",
            "Ljava/util/stream/Gatherer<",
            "TT;TA;TR;>;)",
            "Ljava/util/stream/Stream<",
            "TR;>;"
        }
    .end annotation

    .line 57
    .local p0, "upstream":Ljava/util/stream/ReferencePipeline;, "Ljava/util/stream/ReferencePipeline<TP_IN;TP_OUT;>;"
    .local p1, "gatherer":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;TR;>;"
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/util/stream/GathererOp;

    if-ne v0, v1, :cond_1a

    .line 58
    new-instance v0, Ljava/util/stream/GathererOp;

    move-object v1, p0

    check-cast v1, Ljava/util/stream/GathererOp;

    iget-object v1, v1, Ljava/util/stream/GathererOp;->gatherer:Ljava/util/stream/Gatherer;

    .line 59
    invoke-interface {v1, p1}, Ljava/util/stream/Gatherer;->andThen(Ljava/util/stream/Gatherer;)Ljava/util/stream/Gatherer;

    move-result-object v1

    move-object v2, p0

    check-cast v2, Ljava/util/stream/GathererOp;

    invoke-direct {v0, v1, v2}, Ljava/util/stream/GathererOp;-><init>(Ljava/util/stream/Gatherer;Ljava/util/stream/GathererOp;)V

    .line 58
    return-object v0

    .line 62
    :cond_1a
    new-instance v0, Ljava/util/stream/GathererOp;

    invoke-direct {v0, p0, p1}, Ljava/util/stream/GathererOp;-><init>(Ljava/util/stream/ReferencePipeline;Ljava/util/stream/Gatherer;)V

    return-object v0
.end method

.method private static blacklist opFlagsFor(Ljava/util/stream/Gatherer$Integrator;)I
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/Gatherer$Integrator<",
            "***>;)I"
        }
    .end annotation

    .line 204
    .local p0, "integrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<***>;"
    instance-of v0, p0, Ljava/util/stream/Gatherer$Integrator$Greedy;

    if-eqz v0, :cond_7

    .line 205
    sget v0, Ljava/util/stream/GathererOp;->GREEDY_FLAGS:I

    goto :goto_9

    :cond_7
    sget v0, Ljava/util/stream/GathererOp;->SHORT_CIRCUIT_FLAGS:I

    .line 204
    :goto_9
    return v0
.end method

.method private blacklist upstream()Ljava/util/stream/AbstractPipeline;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/AbstractPipeline<",
            "*TT;*>;"
        }
    .end annotation

    .line 247
    .local p0, "this":Ljava/util/stream/GathererOp;, "Ljava/util/stream/GathererOp<TT;TA;TR;>;"
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    return-object v0
.end method


# virtual methods
.method public whitelist test-api collect(Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BiConsumer;)Ljava/lang/Object;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RR:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Supplier<",
            "TRR;>;",
            "Ljava/util/function/BiConsumer<",
            "TRR;-TR;>;",
            "Ljava/util/function/BiConsumer<",
            "TRR;TRR;>;)TRR;"
        }
    .end annotation

    .line 331
    .local p0, "this":Ljava/util/stream/GathererOp;, "Ljava/util/stream/GathererOp<TT;TA;TR;>;"
    .local p1, "supplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TRR;>;"
    .local p2, "accumulator":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TRR;-TR;>;"
    .local p3, "combiner":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TRR;TRR;>;"
    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->linkOrConsume()V

    .line 332
    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->isParallel()Z

    move-result v2

    .line 333
    .local v2, "parallel":Z
    invoke-direct {p0}, Ljava/util/stream/GathererOp;->upstream()Ljava/util/stream/AbstractPipeline;

    move-result-object v8

    .line 334
    .local v8, "u":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TT;+Ljava/util/stream/BaseStream<TT;*>;>;"
    nop

    .line 335
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Ljava/util/stream/AbstractPipeline;->sourceSpliterator(I)Ljava/util/Spliterator;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/util/stream/AbstractPipeline;->wrapSpliterator(Ljava/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v1

    iget-object v3, p0, Ljava/util/stream/GathererOp;->gatherer:Ljava/util/stream/Gatherer;

    .line 340
    if-eqz v2, :cond_20

    new-instance v0, Ljava/util/stream/GathererOp$$ExternalSyntheticLambda4;

    invoke-direct {v0, p3}, Ljava/util/stream/GathererOp$$ExternalSyntheticLambda4;-><init>(Ljava/util/function/BiConsumer;)V

    move-object v6, v0

    goto :goto_22

    .line 343
    :cond_20
    const/4 v0, 0x0

    move-object v6, v0

    :goto_22
    nop

    .line 334
    const/4 v7, 0x0

    move-object v0, p0

    move-object v4, p1

    move-object v5, p2

    .end local p1    # "supplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TRR;>;"
    .end local p2    # "accumulator":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TRR;-TR;>;"
    .local v4, "supplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TRR;>;"
    .local v5, "accumulator":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TRR;-TR;>;"
    invoke-direct/range {v0 .. v7}, Ljava/util/stream/GathererOp;->evaluate(Ljava/util/Spliterator;ZLjava/util/stream/Gatherer;Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public whitelist test-api collect(Ljava/util/stream/Collector;)Ljava/lang/Object;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<CR:",
            "Ljava/lang/Object;",
            "CA:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Collector<",
            "-TR;TCA;TCR;>;)TCR;"
        }
    .end annotation

    .line 311
    .local p0, "this":Ljava/util/stream/GathererOp;, "Ljava/util/stream/GathererOp<TT;TA;TR;>;"
    .local p1, "c":Ljava/util/stream/Collector;, "Ljava/util/stream/Collector<-TR;TCA;TCR;>;"
    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->linkOrConsume()V

    .line 312
    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->isParallel()Z

    move-result v2

    .line 313
    .local v2, "parallel":Z
    invoke-direct {p0}, Ljava/util/stream/GathererOp;->upstream()Ljava/util/stream/AbstractPipeline;

    move-result-object v8

    .line 314
    .local v8, "u":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TT;+Ljava/util/stream/BaseStream<TT;*>;>;"
    nop

    .line 315
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Ljava/util/stream/AbstractPipeline;->sourceSpliterator(I)Ljava/util/Spliterator;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/util/stream/AbstractPipeline;->wrapSpliterator(Ljava/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v1

    iget-object v3, p0, Ljava/util/stream/GathererOp;->gatherer:Ljava/util/stream/Gatherer;

    .line 318
    invoke-interface {p1}, Ljava/util/stream/Collector;->supplier()Ljava/util/function/Supplier;

    move-result-object v4

    .line 319
    invoke-interface {p1}, Ljava/util/stream/Collector;->accumulator()Ljava/util/function/BiConsumer;

    move-result-object v5

    .line 320
    const/4 v0, 0x0

    if-eqz v2, :cond_27

    invoke-interface {p1}, Ljava/util/stream/Collector;->combiner()Ljava/util/function/BinaryOperator;

    move-result-object v6

    goto :goto_28

    :cond_27
    move-object v6, v0

    .line 321
    :goto_28
    invoke-interface {p1}, Ljava/util/stream/Collector;->characteristics()Ljava/util/Set;

    move-result-object v7

    sget-object v9, Ljava/util/stream/Collector$Characteristics;->IDENTITY_FINISH:Ljava/util/stream/Collector$Characteristics;

    invoke-interface {v7, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_36

    .line 322
    move-object v7, v0

    goto :goto_3b

    .line 323
    :cond_36
    invoke-interface {p1}, Ljava/util/stream/Collector;->finisher()Ljava/util/function/Function;

    move-result-object v0

    move-object v7, v0

    .line 314
    :goto_3b
    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Ljava/util/stream/GathererOp;->evaluate(Ljava/util/Spliterator;ZLjava/util/stream/Gatherer;Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public blacklist opEvaluateParallel(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;Ljava/util/function/IntFunction;)Ljava/util/stream/Node;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<I:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/PipelineHelper<",
            "TR;>;",
            "Ljava/util/Spliterator<",
            "TI;>;",
            "Ljava/util/function/IntFunction<",
            "[TR;>;)",
            "Ljava/util/stream/Node<",
            "TR;>;"
        }
    .end annotation

    .line 277
    .local p0, "this":Ljava/util/stream/GathererOp;, "Ljava/util/stream/GathererOp<TT;TA;TR;>;"
    .local p1, "unused1":Ljava/util/stream/PipelineHelper;, "Ljava/util/stream/PipelineHelper<TR;>;"
    .local p2, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TI;>;"
    .local p3, "unused2":Ljava/util/function/IntFunction;, "Ljava/util/function/IntFunction<[TR;>;"
    nop

    .line 278
    invoke-direct {p0}, Ljava/util/stream/GathererOp;->upstream()Ljava/util/stream/AbstractPipeline;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/util/stream/AbstractPipeline;->wrapSpliterator(Ljava/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v2

    iget-object v4, p0, Ljava/util/stream/GathererOp;->gatherer:Ljava/util/stream/Gatherer;

    new-instance v5, Ljava/util/stream/GathererOp$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Ljava/util/stream/GathererOp$$ExternalSyntheticLambda0;-><init>()V

    new-instance v6, Ljava/util/stream/GathererOp$$ExternalSyntheticLambda1;

    invoke-direct {v6}, Ljava/util/stream/GathererOp$$ExternalSyntheticLambda1;-><init>()V

    new-instance v7, Ljava/util/stream/GathererOp$$ExternalSyntheticLambda2;

    invoke-direct {v7}, Ljava/util/stream/GathererOp$$ExternalSyntheticLambda2;-><init>()V

    new-instance v8, Ljava/util/stream/GathererOp$$ExternalSyntheticLambda3;

    invoke-direct {v8}, Ljava/util/stream/GathererOp$$ExternalSyntheticLambda3;-><init>()V

    .line 277
    const/4 v3, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Ljava/util/stream/GathererOp;->evaluate(Ljava/util/Spliterator;ZLjava/util/stream/Gatherer;Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/stream/Node;

    return-object v0
.end method

.method public blacklist opEvaluateParallelLazy(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;)Ljava/util/Spliterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/PipelineHelper<",
            "TR;>;",
            "Ljava/util/Spliterator<",
            "TP_IN;>;)",
            "Ljava/util/Spliterator<",
            "TR;>;"
        }
    .end annotation

    .line 299
    .local p0, "this":Ljava/util/stream/GathererOp;, "Ljava/util/stream/GathererOp<TT;TA;TR;>;"
    .local p1, "helper":Ljava/util/stream/PipelineHelper;, "Ljava/util/stream/PipelineHelper<TR;>;"
    .local p2, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p2, v0}, Ljava/util/stream/GathererOp;->opEvaluateParallel(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;Ljava/util/function/IntFunction;)Ljava/util/stream/Node;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Node;->spliterator()Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public blacklist opIsStateful()Z
    .registers 2

    .line 259
    .local p0, "this":Ljava/util/stream/GathererOp;, "Ljava/util/stream/GathererOp<TT;TA;TR;>;"
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist opWrapSink(ILjava/util/stream/Sink;)Ljava/util/stream/Sink;
    .registers 5
    .param p1, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/stream/Sink<",
            "TR;>;)",
            "Ljava/util/stream/Sink<",
            "TT;>;"
        }
    .end annotation

    .line 265
    .local p0, "this":Ljava/util/stream/GathererOp;, "Ljava/util/stream/GathererOp<TT;TA;TR;>;"
    .local p2, "downstream":Ljava/util/stream/Sink;, "Ljava/util/stream/Sink<TR;>;"
    new-instance v0, Ljava/util/stream/GathererOp$GatherSink;

    iget-object v1, p0, Ljava/util/stream/GathererOp;->gatherer:Ljava/util/stream/Gatherer;

    invoke-direct {v0, v1, p2}, Ljava/util/stream/GathererOp$GatherSink;-><init>(Ljava/util/stream/Gatherer;Ljava/util/stream/Sink;)V

    return-object v0
.end method
