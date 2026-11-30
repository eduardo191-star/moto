.class Ljava/util/stream/Gatherers$Composite$1State;
.super Ljava/lang/Object;
.source "Gatherers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/Gatherers$Composite;->impl(Ljava/util/stream/Gatherer;Ljava/util/stream/Gatherer;)Ljava/util/stream/GathererImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "State"
.end annotation


# instance fields
.field blacklist leftProceed:Z

.field final blacklist leftState:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TA;"
        }
    .end annotation
.end field

.field blacklist rightProceed:Z

.field final blacklist rightState:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TAA;"
        }
    .end annotation
.end field

.field final synthetic blacklist val$leftCombiner:Ljava/util/function/BinaryOperator;

.field final synthetic blacklist val$leftFinisher:Ljava/util/function/BiConsumer;

.field final synthetic blacklist val$leftGreedy:Z

.field final synthetic blacklist val$leftInitializer:Ljava/util/function/Supplier;

.field final synthetic blacklist val$leftIntegrator:Ljava/util/stream/Gatherer$Integrator;

.field final synthetic blacklist val$leftStateless:Z

.field final synthetic blacklist val$rightCombiner:Ljava/util/function/BinaryOperator;

.field final synthetic blacklist val$rightFinisher:Ljava/util/function/BiConsumer;

.field final synthetic blacklist val$rightGreedy:Z

.field final synthetic blacklist val$rightInitializer:Ljava/util/function/Supplier;

.field final synthetic blacklist val$rightIntegrator:Ljava/util/stream/Gatherer$Integrator;

.field final synthetic blacklist val$rightStateless:Z


# direct methods
.method public static synthetic blacklist $r8$lambda$EryGfDP2daLRpXOXzZfxLBeK9g4(Ljava/util/stream/Gatherers$Composite$1State;Ljava/util/stream/Gatherer$Downstream;Ljava/lang/Object;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Ljava/util/stream/Gatherers$Composite$1State;->lambda$integrate$0(Ljava/util/stream/Gatherer$Downstream;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic blacklist $r8$lambda$Oopz-StwTJFXukY52p6d38wMtwE(Ljava/util/stream/Gatherers$Composite$1State;Ljava/util/stream/Gatherer$Downstream;Ljava/lang/Object;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Ljava/util/stream/Gatherers$Composite$1State;->lambda$finish$1(Ljava/util/stream/Gatherer$Downstream;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private constructor blacklist <init>(Ljava/lang/Object;Ljava/lang/Object;ZZZLjava/util/function/Supplier;ZLjava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;Ljava/util/stream/Gatherer$Integrator;ZZLjava/util/function/BiConsumer;Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;)V
    .registers 17
    .param p3, "leftProceed"    # Z
    .param p4, "rightProceed"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;TAA;ZZ)V"
        }
    .end annotation

    .line 645
    .local p1, "leftState":Ljava/lang/Object;, "TA;"
    .local p2, "rightState":Ljava/lang/Object;, "TAA;"
    iput-boolean p5, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftStateless:Z

    iput-object p6, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftInitializer:Ljava/util/function/Supplier;

    iput-boolean p7, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightStateless:Z

    iput-object p8, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightInitializer:Ljava/util/function/Supplier;

    iput-object p9, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftCombiner:Ljava/util/function/BinaryOperator;

    iput-object p10, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightCombiner:Ljava/util/function/BinaryOperator;

    iput-object p11, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftIntegrator:Ljava/util/stream/Gatherer$Integrator;

    iput-boolean p12, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftGreedy:Z

    iput-boolean p13, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightGreedy:Z

    iput-object p14, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftFinisher:Ljava/util/function/BiConsumer;

    iput-object p15, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightFinisher:Ljava/util/function/BiConsumer;

    move-object/from16 p5, p16

    iput-object p5, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightIntegrator:Ljava/util/stream/Gatherer$Integrator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 646
    iput-object p1, p0, Ljava/util/stream/Gatherers$Composite$1State;->leftState:Ljava/lang/Object;

    .line 647
    iput-object p2, p0, Ljava/util/stream/Gatherers$Composite$1State;->rightState:Ljava/lang/Object;

    .line 648
    iput-boolean p3, p0, Ljava/util/stream/Gatherers$Composite$1State;->leftProceed:Z

    .line 649
    iput-boolean p4, p0, Ljava/util/stream/Gatherers$Composite$1State;->rightProceed:Z

    .line 650
    return-void
.end method

.method constructor blacklist <init>(ZLjava/util/function/Supplier;ZLjava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;Ljava/util/stream/Gatherer$Integrator;ZZLjava/util/function/BiConsumer;Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;)V
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 653
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    move-object v3, v0

    goto :goto_a

    :cond_5
    invoke-interface/range {p2 .. p2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    .line 654
    :goto_a
    if-eqz p3, :cond_e

    :goto_c
    move-object v4, v0

    goto :goto_13

    :cond_e
    invoke-interface/range {p4 .. p4}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_c

    .line 653
    :goto_13
    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object/from16 v2, p0

    move/from16 v7, p1

    move-object/from16 v8, p2

    move/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p7

    move/from16 v14, p8

    move/from16 v15, p9

    move-object/from16 v16, p10

    move-object/from16 v17, p11

    move-object/from16 v18, p12

    invoke-direct/range {v2 .. v18}, Ljava/util/stream/Gatherers$Composite$1State;-><init>(Ljava/lang/Object;Ljava/lang/Object;ZZZLjava/util/function/Supplier;ZLjava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;Ljava/util/stream/Gatherer$Integrator;ZZLjava/util/function/BiConsumer;Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;)V

    .line 656
    return-void
.end method

.method private synthetic blacklist lambda$finish$1(Ljava/util/stream/Gatherer$Downstream;Ljava/lang/Object;)Z
    .registers 4
    .param p1, "c"    # Ljava/util/stream/Gatherer$Downstream;
    .param p2, "r"    # Ljava/lang/Object;

    .line 682
    invoke-virtual {p0, p2, p1}, Ljava/util/stream/Gatherers$Composite$1State;->rightIntegrate(Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result v0

    return v0
.end method

.method private synthetic blacklist lambda$integrate$0(Ljava/util/stream/Gatherer$Downstream;Ljava/lang/Object;)Z
    .registers 4
    .param p1, "c"    # Ljava/util/stream/Gatherer$Downstream;
    .param p2, "r"    # Ljava/lang/Object;

    .line 674
    invoke-virtual {p0, p2, p1}, Ljava/util/stream/Gatherers$Composite$1State;->rightIntegrate(Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method blacklist finish(Ljava/util/stream/Gatherer$Downstream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TRR;>;)V"
        }
    .end annotation

    .line 681
    .local p1, "c":Ljava/util/stream/Gatherer$Downstream;, "Ljava/util/stream/Gatherer$Downstream<-TRR;>;"
    iget-object v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftFinisher:Ljava/util/function/BiConsumer;

    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v1

    if-eq v0, v1, :cond_14

    .line 682
    iget-object v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftFinisher:Ljava/util/function/BiConsumer;

    iget-object v1, p0, Ljava/util/stream/Gatherers$Composite$1State;->leftState:Ljava/lang/Object;

    new-instance v2, Ljava/util/stream/Gatherers$Composite$1State$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1}, Ljava/util/stream/Gatherers$Composite$1State$$ExternalSyntheticLambda1;-><init>(Ljava/util/stream/Gatherers$Composite$1State;Ljava/util/stream/Gatherer$Downstream;)V

    invoke-interface {v0, v1, v2}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 683
    :cond_14
    iget-object v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightFinisher:Ljava/util/function/BiConsumer;

    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v1

    if-eq v0, v1, :cond_23

    .line 684
    iget-object v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightFinisher:Ljava/util/function/BiConsumer;

    iget-object v1, p0, Ljava/util/stream/Gatherers$Composite$1State;->rightState:Ljava/lang/Object;

    invoke-interface {v0, v1, p1}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 685
    :cond_23
    return-void
.end method

.method blacklist integrate(Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TRR;>;)Z"
        }
    .end annotation

    .line 674
    .local p1, "t":Ljava/lang/Object;, "TT;"
    .local p2, "c":Ljava/util/stream/Gatherer$Downstream;, "Ljava/util/stream/Gatherer$Downstream<-TRR;>;"
    iget-object v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftIntegrator:Ljava/util/stream/Gatherer$Integrator;

    iget-object v1, p0, Ljava/util/stream/Gatherers$Composite$1State;->leftState:Ljava/lang/Object;

    new-instance v2, Ljava/util/stream/Gatherers$Composite$1State$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2}, Ljava/util/stream/Gatherers$Composite$1State$$ExternalSyntheticLambda0;-><init>(Ljava/util/stream/Gatherers$Composite$1State;Ljava/util/stream/Gatherer$Downstream;)V

    invoke-interface {v0, v1, p1, v2}, Ljava/util/stream/Gatherer$Integrator;->integrate(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_17

    iget-boolean v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftGreedy:Z

    if-nez v0, :cond_17

    iput-boolean v1, p0, Ljava/util/stream/Gatherers$Composite$1State;->leftProceed:Z

    goto :goto_20

    :cond_17
    iget-boolean v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightGreedy:Z

    if-nez v0, :cond_1f

    iget-boolean v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->rightProceed:Z

    if-eqz v0, :cond_20

    :cond_1f
    const/4 v1, 0x1

    :cond_20
    :goto_20
    return v1
.end method

.method blacklist joinLeft(Ljava/util/stream/Gatherers$Composite$1State;)Ljava/util/stream/Gatherers$Composite$1State;
    .registers 21
    .param p1, "right"    # Ljava/util/stream/Gatherers$Composite$1State;

    .line 659
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/stream/Gatherers$Composite$1State;

    .line 660
    iget-boolean v3, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftStateless:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_d

    move-object v3, v4

    goto :goto_17

    :cond_d
    iget-object v3, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftCombiner:Ljava/util/function/BinaryOperator;

    iget-object v5, v0, Ljava/util/stream/Gatherers$Composite$1State;->leftState:Ljava/lang/Object;

    iget-object v6, v1, Ljava/util/stream/Gatherers$Composite$1State;->leftState:Ljava/lang/Object;

    invoke-interface {v3, v5, v6}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 661
    :goto_17
    iget-boolean v5, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightStateless:Z

    if-eqz v5, :cond_1c

    goto :goto_26

    :cond_1c
    iget-object v4, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightCombiner:Ljava/util/function/BinaryOperator;

    iget-object v5, v0, Ljava/util/stream/Gatherers$Composite$1State;->rightState:Ljava/lang/Object;

    iget-object v6, v1, Ljava/util/stream/Gatherers$Composite$1State;->rightState:Ljava/lang/Object;

    invoke-interface {v4, v5, v6}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    :goto_26
    iget-boolean v5, v0, Ljava/util/stream/Gatherers$Composite$1State;->leftProceed:Z

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_32

    iget-boolean v5, v0, Ljava/util/stream/Gatherers$Composite$1State;->rightProceed:Z

    if-eqz v5, :cond_32

    move v5, v7

    goto :goto_33

    :cond_32
    move v5, v6

    :goto_33
    iget-boolean v8, v1, Ljava/util/stream/Gatherers$Composite$1State;->leftProceed:Z

    if-eqz v8, :cond_3c

    iget-boolean v8, v1, Ljava/util/stream/Gatherers$Composite$1State;->rightProceed:Z

    if-eqz v8, :cond_3c

    move v6, v7

    :cond_3c
    iget-boolean v7, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftStateless:Z

    iget-object v8, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftInitializer:Ljava/util/function/Supplier;

    iget-boolean v9, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightStateless:Z

    iget-object v10, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightInitializer:Ljava/util/function/Supplier;

    iget-object v11, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftCombiner:Ljava/util/function/BinaryOperator;

    iget-object v12, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightCombiner:Ljava/util/function/BinaryOperator;

    iget-object v13, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftIntegrator:Ljava/util/stream/Gatherer$Integrator;

    iget-boolean v14, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftGreedy:Z

    iget-boolean v15, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightGreedy:Z

    iget-object v1, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$leftFinisher:Ljava/util/function/BiConsumer;

    move-object/from16 v16, v1

    iget-object v1, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightFinisher:Ljava/util/function/BiConsumer;

    move-object/from16 v17, v1

    iget-object v1, v0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightIntegrator:Ljava/util/stream/Gatherer$Integrator;

    move-object/from16 v18, v1

    invoke-direct/range {v2 .. v18}, Ljava/util/stream/Gatherers$Composite$1State;-><init>(Ljava/lang/Object;Ljava/lang/Object;ZZZLjava/util/function/Supplier;ZLjava/util/function/Supplier;Ljava/util/function/BinaryOperator;Ljava/util/function/BinaryOperator;Ljava/util/stream/Gatherer$Integrator;ZZLjava/util/function/BiConsumer;Ljava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;)V

    .line 659
    return-object v2
.end method

.method public blacklist rightIntegrate(Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;",
            "Ljava/util/stream/Gatherer$Downstream<",
            "-TRR;>;)Z"
        }
    .end annotation

    .line 706
    .local p1, "r":Ljava/lang/Object;, "TR;"
    .local p2, "downstream":Ljava/util/stream/Gatherer$Downstream;, "Ljava/util/stream/Gatherer$Downstream<-TRR;>;"
    iget-boolean v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightGreedy:Z

    const/4 v1, 0x0

    if-nez v0, :cond_9

    iget-boolean v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->rightProceed:Z

    if-eqz v0, :cond_19

    :cond_9
    iget-object v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightIntegrator:Ljava/util/stream/Gatherer$Integrator;

    iget-object v2, p0, Ljava/util/stream/Gatherers$Composite$1State;->rightState:Ljava/lang/Object;

    .line 707
    invoke-interface {v0, v2, p1, p2}, Ljava/util/stream/Gatherer$Integrator;->integrate(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result v0

    if-nez v0, :cond_1a

    iget-boolean v0, p0, Ljava/util/stream/Gatherers$Composite$1State;->val$rightGreedy:Z

    if-nez v0, :cond_1a

    iput-boolean v1, p0, Ljava/util/stream/Gatherers$Composite$1State;->rightProceed:Z

    :cond_19
    goto :goto_1b

    :cond_1a
    const/4 v1, 0x1

    .line 706
    :goto_1b
    return v1
.end method
