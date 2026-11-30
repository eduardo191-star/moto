.class final Ljava/util/stream/Gatherers$Composite;
.super Ljava/lang/Object;
.source "Gatherers.java"

# interfaces
.implements Ljava/util/stream/Gatherer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/stream/Gatherers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Composite"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "A:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        "AA:",
        "Ljava/lang/Object;",
        "RR:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/stream/Gatherer<",
        "TT;",
        "Ljava/lang/Object;",
        "TRR;>;"
    }
.end annotation


# instance fields
.field private blacklist impl:Ljava/util/stream/GathererImpl;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/GathererImpl<",
            "TT;",
            "Ljava/lang/Object;",
            "TRR;>;"
        }
    .end annotation
.end field

.field private final blacklist left:Ljava/util/stream/Gatherer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/Gatherer<",
            "TT;TA;+TR;>;"
        }
    .end annotation
.end field

.field private final blacklist right:Ljava/util/stream/Gatherer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/Gatherer<",
            "-TR;TAA;+TRR;>;"
        }
    .end annotation
.end field


# direct methods
.method private constructor blacklist <init>(Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/Gatherer<",
            "TT;TA;+TR;>;",
            "Ljava/util/stream/Gatherer<",
            "-TR;TAA;+TRR;>;)V"
        }
    .end annotation

    .line 542
    .local p0, "this":Ljava/util/stream/Gatherers$Composite;, "Ljava/util/stream/Gatherers$Composite<TT;TA;TR;TAA;TRR;>;"
    .local p1, "left":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;+TR;>;"
    .local p2, "right":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<-TR;TAA;+TRR;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 543
    iput-object p1, p0, Ljava/util/stream/Gatherers$Composite;->left:Ljava/util/stream/Gatherer;

    .line 544
    iput-object p2, p0, Ljava/util/stream/Gatherers$Composite;->right:Ljava/util/stream/Gatherer;

    .line 545
    return-void
.end method

.method private blacklist impl()Ljava/util/stream/GathererImpl;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/GathererImpl<",
            "TT;",
            "Ljava/lang/Object;",
            "TRR;>;"
        }
    .end annotation

    .line 552
    .local p0, "this":Ljava/util/stream/Gatherers$Composite;, "Ljava/util/stream/Gatherers$Composite<TT;TA;TR;TAA;TRR;>;"
    iget-object v0, p0, Ljava/util/stream/Gatherers$Composite;->impl:Ljava/util/stream/GathererImpl;

    .line 553
    .local v0, "i":Ljava/util/stream/GathererImpl;, "Ljava/util/stream/GathererImpl<TT;Ljava/lang/Object;TRR;>;"
    if-eqz v0, :cond_6

    .line 554
    move-object v1, v0

    goto :goto_10

    .line 555
    :cond_6
    iget-object v1, p0, Ljava/util/stream/Gatherers$Composite;->left:Ljava/util/stream/Gatherer;

    iget-object v2, p0, Ljava/util/stream/Gatherers$Composite;->right:Ljava/util/stream/Gatherer;

    invoke-static {v1, v2}, Ljava/util/stream/Gatherers$Composite;->impl(Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer;)Ljava/util/stream/GathererImpl;

    move-result-object v1

    iput-object v1, p0, Ljava/util/stream/Gatherers$Composite;->impl:Ljava/util/stream/GathererImpl;

    .line 553
    :goto_10
    return-object v1
.end method

.method static final blacklist impl(Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer;)Ljava/util/stream/GathererImpl;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            "AA:",
            "Ljava/lang/Object;",
            "RR:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Gatherer<",
            "TT;TA;TR;>;",
            "Ljava/util/stream/Gatherer<",
            "-TR;TAA;TRR;>;)",
            "Ljava/util/stream/GathererImpl<",
            "TT;*TRR;>;"
        }
    .end annotation

    .line 589
    .local p0, "left":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;TR;>;"
    .local p1, "right":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<-TR;TAA;TRR;>;"
    invoke-interface/range {p0 .. p0}, Ljava/util/stream/Gatherer;->initializer()Ljava/util/function/Supplier;

    move-result-object v2

    .line 590
    .local v2, "leftInitializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    invoke-interface/range {p0 .. p0}, Ljava/util/stream/Gatherer;->integrator()Ljava/util/stream/Gatherer$Integrator;

    move-result-object v7

    .line 591
    .local v7, "leftIntegrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TA;TT;TR;>;"
    invoke-interface/range {p0 .. p0}, Ljava/util/stream/Gatherer;->combiner()Ljava/util/function/BinaryOperator;

    move-result-object v5

    .line 592
    .local v5, "leftCombiner":Ljava/util/function/BinaryOperator;, "Ljava/util/function/BinaryOperator<TA;>;"
    invoke-interface/range {p0 .. p0}, Ljava/util/stream/Gatherer;->finisher()Ljava/util/function/BiConsumer;

    move-result-object v10

    .line 594
    .local v10, "leftFinisher":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TA;Ljava/util/stream/Gatherer$Downstream<-TR;>;>;"
    invoke-interface/range {p1 .. p1}, Ljava/util/stream/Gatherer;->initializer()Ljava/util/function/Supplier;

    move-result-object v4

    .line 595
    .local v4, "rightInitializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TAA;>;"
    invoke-interface/range {p1 .. p1}, Ljava/util/stream/Gatherer;->integrator()Ljava/util/stream/Gatherer$Integrator;

    move-result-object v12

    .line 596
    .local v12, "rightIntegrator":Ljava/util/stream/Gatherer$Integrator;, "Ljava/util/stream/Gatherer$Integrator<TAA;-TR;TRR;>;"
    invoke-interface/range {p1 .. p1}, Ljava/util/stream/Gatherer;->combiner()Ljava/util/function/BinaryOperator;

    move-result-object v6

    .line 597
    .local v6, "rightCombiner":Ljava/util/function/BinaryOperator;, "Ljava/util/function/BinaryOperator<TAA;>;"
    invoke-interface/range {p1 .. p1}, Ljava/util/stream/Gatherer;->finisher()Ljava/util/function/BiConsumer;

    move-result-object v11

    .line 599
    .local v11, "rightFinisher":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TAA;Ljava/util/stream/Gatherer$Downstream<-TRR;>;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultInitializer()Ljava/util/function/Supplier;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v3, 0x1

    if-ne v2, v0, :cond_2a

    move v0, v3

    goto :goto_2b

    :cond_2a
    move v0, v1

    .line 600
    .local v0, "leftStateless":Z
    :goto_2b
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultInitializer()Ljava/util/function/Supplier;

    move-result-object v8

    if-ne v4, v8, :cond_32

    goto :goto_33

    :cond_32
    move v3, v1

    .line 602
    .local v3, "rightStateless":Z
    :goto_33
    instance-of v8, v7, Ljava/util/stream/Gatherer$Integrator$Greedy;

    .line 603
    .local v8, "leftGreedy":Z
    instance-of v9, v12, Ljava/util/stream/Gatherer$Integrator$Greedy;

    .line 611
    .local v9, "rightGreedy":Z
    if-eqz v0, :cond_80

    if-eqz v3, :cond_80

    if-eqz v8, :cond_80

    if-eqz v9, :cond_80

    .line 612
    new-instance v1, Ljava/util/stream/GathererImpl;

    .line 613
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultInitializer()Ljava/util/function/Supplier;

    move-result-object v13

    new-instance v14, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda1;

    invoke-direct {v14, v7, v12}, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda1;-><init>(Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer$Integrator;)V

    .line 614
    invoke-static {v14}, Ljava/util/stream/Gatherer$Integrator;->ofGreedy(Ljava/util/stream/Gatherer$Integrator$Greedy;)Ljava/util/stream/Gatherer$Integrator$Greedy;

    move-result-object v14

    .line 620
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v15

    if-eq v5, v15, :cond_60

    .line 621
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v15

    if-ne v6, v15, :cond_5b

    goto :goto_60

    .line 623
    :cond_5b
    sget-object v15, Ljava/util/stream/Gatherers$Value;->DEFAULT:Ljava/util/stream/Gatherers$Value;

    iget-object v15, v15, Ljava/util/stream/Gatherers$Value;->statelessCombiner:Ljava/util/function/BinaryOperator;

    goto :goto_64

    .line 622
    :cond_60
    :goto_60
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v15

    .line 625
    :goto_64
    move/from16 v16, v0

    .end local v0    # "leftStateless":Z
    .local v16, "leftStateless":Z
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v0

    if-ne v10, v0, :cond_77

    .line 626
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v0

    if-ne v11, v0, :cond_77

    .line 627
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v0

    goto :goto_7c

    .line 628
    :cond_77
    new-instance v0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda2;

    invoke-direct {v0, v10, v12, v11}, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;)V

    :goto_7c
    invoke-direct {v1, v13, v14, v15, v0}, Ljava/util/stream/GathererImpl;-><init>(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)V

    .line 612
    return-object v1

    .line 611
    .end local v16    # "leftStateless":Z
    .restart local v0    # "leftStateless":Z
    :cond_80
    move/from16 v16, v0

    .line 713
    .end local v0    # "leftStateless":Z
    .restart local v16    # "leftStateless":Z
    new-instance v13, Ljava/util/stream/GathererImpl;

    new-instance v0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;

    move/from16 v1, v16

    .end local v16    # "leftStateless":Z
    .local v1, "leftStateless":Z
    invoke-direct/range {v0 .. v12}, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda3;-><init>(ZLjava/util/function/Supplier;ZLjava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;Ljava/util/stream/Gatherer$Integrator;ZZLjava/util/function/BiConsumer;Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;)V

    .line 715
    .end local v1    # "leftStateless":Z
    .restart local v16    # "leftStateless":Z
    if-eqz v8, :cond_99

    if-eqz v9, :cond_99

    .line 716
    new-instance v1, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v1}, Ljava/util/stream/Gatherer$Integrator;->ofGreedy(Ljava/util/stream/Gatherer$Integrator$Greedy;)Ljava/util/stream/Gatherer$Integrator$Greedy;

    move-result-object v1

    goto :goto_a2

    .line 717
    :cond_99
    new-instance v1, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v1}, Ljava/util/stream/Gatherer$Integrator;->of(Ljava/util/stream/Gatherer$Integrator;)Ljava/util/stream/Gatherer$Integrator;

    move-result-object v1

    .line 718
    :goto_a2
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v14

    if-eq v5, v14, :cond_b5

    .line 719
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v14

    if-ne v6, v14, :cond_af

    goto :goto_b5

    .line 721
    :cond_af
    new-instance v14, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda6;

    invoke-direct {v14}, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda6;-><init>()V

    goto :goto_b9

    .line 720
    :cond_b5
    :goto_b5
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultCombiner()Ljava/util/function/BinaryOperator;

    move-result-object v14

    .line 722
    :goto_b9
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v15

    if-ne v10, v15, :cond_ca

    .line 723
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v15

    if-ne v11, v15, :cond_ca

    .line 724
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v15

    goto :goto_cf

    .line 725
    :cond_ca
    new-instance v15, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda7;

    invoke-direct {v15}, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda7;-><init>()V

    :goto_cf
    invoke-direct {v13, v0, v1, v14, v15}, Ljava/util/stream/GathererImpl;-><init>(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BinaryOperator;Ljava/util/function/BiConsumer;)V

    .line 713
    return-object v13
.end method

.method static synthetic blacklist lambda$impl$0(Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer$Downstream;Ljava/lang/Object;)Z
    .registers 4
    .param p0, "rightIntegrator"    # Ljava/util/stream/Gatherer$Integrator;
    .param p1, "downstream"    # Ljava/util/stream/Gatherer$Downstream;
    .param p2, "r"    # Ljava/lang/Object;

    .line 618
    const/4 v0, 0x0

    invoke-interface {p0, v0, p2, p1}, Ljava/util/stream/Gatherer$Integrator;->integrate(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$impl$1(Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer$Integrator;Ljava/lang/Void;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z
    .registers 7
    .param p0, "leftIntegrator"    # Ljava/util/stream/Gatherer$Integrator;
    .param p1, "rightIntegrator"    # Ljava/util/stream/Gatherer$Integrator;
    .param p2, "unused"    # Ljava/lang/Void;
    .param p3, "element"    # Ljava/lang/Object;
    .param p4, "downstream"    # Ljava/util/stream/Gatherer$Downstream;

    .line 615
    new-instance v0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda8;

    invoke-direct {v0, p1, p4}, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda8;-><init>(Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer$Downstream;)V

    const/4 v1, 0x0

    invoke-interface {p0, v1, p3, v0}, Ljava/util/stream/Gatherer$Integrator;->integrate(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$impl$2(Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer$Downstream;Ljava/lang/Object;)Z
    .registers 4
    .param p0, "rightIntegrator"    # Ljava/util/stream/Gatherer$Integrator;
    .param p1, "downstream"    # Ljava/util/stream/Gatherer$Downstream;
    .param p2, "r"    # Ljava/lang/Object;

    .line 632
    const/4 v0, 0x0

    invoke-interface {p0, v0, p2, p1}, Ljava/util/stream/Gatherer$Integrator;->integrate(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$impl$3(Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;Ljava/lang/Void;Ljava/util/stream/Gatherer$Downstream;)V
    .registers 7
    .param p0, "leftFinisher"    # Ljava/util/function/BiConsumer;
    .param p1, "rightIntegrator"    # Ljava/util/stream/Gatherer$Integrator;
    .param p2, "rightFinisher"    # Ljava/util/function/BiConsumer;
    .param p3, "unused"    # Ljava/lang/Void;
    .param p4, "downstream"    # Ljava/util/stream/Gatherer$Downstream;

    .line 629
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v0

    const/4 v1, 0x0

    if-eq p0, v0, :cond_f

    .line 630
    new-instance v0, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p4}, Ljava/util/stream/Gatherers$Composite$$ExternalSyntheticLambda0;-><init>(Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer$Downstream;)V

    invoke-interface {p0, v1, v0}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 633
    :cond_f
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v0

    if-eq p2, v0, :cond_18

    .line 634
    invoke-interface {p2, v1, p4}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 635
    :cond_18
    return-void
.end method

.method static synthetic blacklist lambda$impl$4(ZLjava/util/function/Supplier;ZLjava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;Ljava/util/stream/Gatherer$Integrator;ZZLjava/util/function/BiConsumer;Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;)Ljava/util/stream/Gatherers$Composite$1State;
    .registers 25
    .param p0, "leftStateless"    # Z
    .param p1, "leftInitializer"    # Ljava/util/function/Supplier;
    .param p2, "rightStateless"    # Z
    .param p3, "rightInitializer"    # Ljava/util/function/Supplier;
    .param p4, "leftCombiner"    # Ljava/util/function/BinaryOperator;
    .param p5, "rightCombiner"    # Ljava/util/function/BinaryOperator;
    .param p6, "leftIntegrator"    # Ljava/util/stream/Gatherer$Integrator;
    .param p7, "leftGreedy"    # Z
    .param p8, "rightGreedy"    # Z
    .param p9, "leftFinisher"    # Ljava/util/function/BiConsumer;
    .param p10, "rightFinisher"    # Ljava/util/function/BiConsumer;
    .param p11, "rightIntegrator"    # Ljava/util/stream/Gatherer$Integrator;

    .line 714
    new-instance v0, Ljava/util/stream/Gatherers$Composite$1State;

    move v1, p0

    move-object v2, p1

    move v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    invoke-direct/range {v0 .. v12}, Ljava/util/stream/Gatherers$Composite$1State;-><init>(ZLjava/util/function/Supplier;ZLjava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;Ljava/util/stream/Gatherer$Integrator;ZZLjava/util/function/BiConsumer;Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;)V

    return-object v0
.end method

.method static blacklist of(Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer;)Ljava/util/stream/Gatherers$Composite;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "A:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            "AA:",
            "Ljava/lang/Object;",
            "RR:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Gatherer<",
            "TT;TA;+TR;>;",
            "Ljava/util/stream/Gatherer<",
            "-TR;TAA;+TRR;>;)",
            "Ljava/util/stream/Gatherers$Composite<",
            "TT;TA;TR;TAA;TRR;>;"
        }
    .end annotation

    .line 538
    .local p0, "left":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;+TR;>;"
    .local p1, "right":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<-TR;TAA;+TRR;>;"
    new-instance v0, Ljava/util/stream/Gatherers$Composite;

    invoke-direct {v0, p0, p1}, Ljava/util/stream/Gatherers$Composite;-><init>(Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer;)V

    return-object v0
.end method


# virtual methods
.method public whitelist test-api andThen(Ljava/util/stream/Gatherer;)Ljava/util/stream/Gatherer;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RRR:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Gatherer<",
            "-TRR;*+TRRR;>;)",
            "Ljava/util/stream/Gatherer<",
            "TT;*TRRR;>;"
        }
    .end annotation

    .line 577
    .local p0, "this":Ljava/util/stream/Gatherers$Composite;, "Ljava/util/stream/Gatherers$Composite<TT;TA;TR;TAA;TRR;>;"
    .local p1, "that":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<-TRR;*+TRRR;>;"
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/util/stream/Gatherers$Composite;

    if-ne v0, v1, :cond_20

    .line 579
    move-object v0, p1

    check-cast v0, Ljava/util/stream/Gatherers$Composite;

    .line 581
    .local v0, "c":Ljava/util/stream/Gatherers$Composite;, "Ljava/util/stream/Gatherers$Composite<-TRR;*Ljava/lang/Object;*+TRRR;>;"
    iget-object v1, p0, Ljava/util/stream/Gatherers$Composite;->left:Ljava/util/stream/Gatherer;

    iget-object v2, p0, Ljava/util/stream/Gatherers$Composite;->right:Ljava/util/stream/Gatherer;

    iget-object v3, v0, Ljava/util/stream/Gatherers$Composite;->left:Ljava/util/stream/Gatherer;

    invoke-interface {v2, v3}, Ljava/util/stream/Gatherer;->andThen(Ljava/util/stream/Gatherer;)Ljava/util/stream/Gatherer;

    move-result-object v2

    iget-object v3, v0, Ljava/util/stream/Gatherers$Composite;->right:Ljava/util/stream/Gatherer;

    invoke-interface {v2, v3}, Ljava/util/stream/Gatherer;->andThen(Ljava/util/stream/Gatherer;)Ljava/util/stream/Gatherer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Gatherer;->andThen(Ljava/util/stream/Gatherer;)Ljava/util/stream/Gatherer;

    move-result-object v1

    return-object v1

    .line 583
    .end local v0    # "c":Ljava/util/stream/Gatherers$Composite;, "Ljava/util/stream/Gatherers$Composite<-TRR;*Ljava/lang/Object;*+TRRR;>;"
    :cond_20
    iget-object v0, p0, Ljava/util/stream/Gatherers$Composite;->left:Ljava/util/stream/Gatherer;

    iget-object v1, p0, Ljava/util/stream/Gatherers$Composite;->right:Ljava/util/stream/Gatherer;

    invoke-interface {v1, p1}, Ljava/util/stream/Gatherer;->andThen(Ljava/util/stream/Gatherer;)Ljava/util/stream/Gatherer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Gatherer;->andThen(Ljava/util/stream/Gatherer;)Ljava/util/stream/Gatherer;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api combiner()Ljava/util/function/BinaryOperator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/BinaryOperator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 567
    .local p0, "this":Ljava/util/stream/Gatherers$Composite;, "Ljava/util/stream/Gatherers$Composite<TT;TA;TR;TAA;TRR;>;"
    invoke-direct {p0}, Ljava/util/stream/Gatherers$Composite;->impl()Ljava/util/stream/GathererImpl;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/stream/GathererImpl;->combiner()Ljava/util/function/BinaryOperator;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api finisher()Ljava/util/function/BiConsumer;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/Object;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TRR;>;>;"
        }
    .end annotation

    .line 571
    .local p0, "this":Ljava/util/stream/Gatherers$Composite;, "Ljava/util/stream/Gatherers$Composite<TT;TA;TR;TAA;TRR;>;"
    invoke-direct {p0}, Ljava/util/stream/Gatherers$Composite;->impl()Ljava/util/stream/GathererImpl;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/stream/GathererImpl;->finisher()Ljava/util/function/BiConsumer;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api initializer()Ljava/util/function/Supplier;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 559
    .local p0, "this":Ljava/util/stream/Gatherers$Composite;, "Ljava/util/stream/Gatherers$Composite<TT;TA;TR;TAA;TRR;>;"
    invoke-direct {p0}, Ljava/util/stream/Gatherers$Composite;->impl()Ljava/util/stream/GathererImpl;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/stream/GathererImpl;->initializer()Ljava/util/function/Supplier;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api integrator()Ljava/util/stream/Gatherer$Integrator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Gatherer$Integrator<",
            "Ljava/lang/Object;",
            "TT;TRR;>;"
        }
    .end annotation

    .line 563
    .local p0, "this":Ljava/util/stream/Gatherers$Composite;, "Ljava/util/stream/Gatherers$Composite<TT;TA;TR;TAA;TRR;>;"
    invoke-direct {p0}, Ljava/util/stream/Gatherers$Composite;->impl()Ljava/util/stream/GathererImpl;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/stream/GathererImpl;->integrator()Ljava/util/stream/Gatherer$Integrator;

    move-result-object v0

    return-object v0
.end method
