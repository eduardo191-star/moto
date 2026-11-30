.class public final Ljava/util/stream/Gatherers;
.super Ljava/lang/Object;
.source "Gatherers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/util/stream/Gatherers$Composite;,
        Ljava/util/stream/Gatherers$Value;
    }
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static whitelist test-api fold(Ljava/util/function/Supplier;Ljava/util/function/BiFunction;)Ljava/util/stream/Gatherer;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Supplier<",
            "TR;>;",
            "Ljava/util/function/BiFunction<",
            "-TR;-TT;+TR;>;)",
            "Ljava/util/stream/Gatherer<",
            "TT;*TR;>;"
        }
    .end annotation

    .line 266
    .local p0, "initial":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TR;>;"
    .local p1, "folder":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<-TR;-TT;+TR;>;"
    const-string v0, "\'initial\' must not be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 267
    const-string v0, "\'folder\' must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 274
    new-instance v0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Supplier;)V

    new-instance v1, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/BiFunction;)V

    .line 276
    invoke-static {v1}, Ljava/util/stream/Gatherer$Integrator;->ofGreedy(Ljava/util/stream/Gatherer$Integrator$Greedy;)Ljava/util/stream/Gatherer$Integrator$Greedy;

    move-result-object v1

    new-instance v2, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda2;-><init>()V

    .line 274
    invoke-static {v0, v1, v2}, Ljava/util/stream/Gatherer;->ofSequential(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$fold$2(Ljava/util/function/Supplier;)Ljava/util/stream/Gatherers$1State;
    .registers 2
    .param p0, "initial"    # Ljava/util/function/Supplier;

    .line 275
    new-instance v0, Ljava/util/stream/Gatherers$1State;

    invoke-direct {v0, p0}, Ljava/util/stream/Gatherers$1State;-><init>(Ljava/util/function/Supplier;)V

    return-object v0
.end method

.method static synthetic blacklist lambda$fold$3(Ljava/util/function/BiFunction;Ljava/util/stream/Gatherers$1State;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z
    .registers 5
    .param p0, "folder"    # Ljava/util/function/BiFunction;
    .param p1, "state"    # Ljava/util/stream/Gatherers$1State;
    .param p2, "element"    # Ljava/lang/Object;
    .param p3, "downstream"    # Ljava/util/stream/Gatherer$Downstream;

    .line 277
    iget-object v0, p1, Ljava/util/stream/Gatherers$1State;->value:Ljava/lang/Object;

    invoke-interface {p0, v0, p2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Ljava/util/stream/Gatherers$1State;->value:Ljava/lang/Object;

    .line 278
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic blacklist lambda$fold$4(Ljava/util/stream/Gatherers$1State;Ljava/util/stream/Gatherer$Downstream;)V
    .registers 3
    .param p0, "state"    # Ljava/util/stream/Gatherers$1State;
    .param p1, "downstream"    # Ljava/util/stream/Gatherer$Downstream;

    .line 280
    iget-object v0, p0, Ljava/util/stream/Gatherers$1State;->value:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ljava/util/stream/Gatherer$Downstream;->push(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic blacklist lambda$scan$5(Ljava/util/function/Supplier;Ljava/util/function/BiFunction;)Ljava/util/stream/Gatherers$2State;
    .registers 3
    .param p0, "initial"    # Ljava/util/function/Supplier;
    .param p1, "scanner"    # Ljava/util/function/BiFunction;

    .line 323
    new-instance v0, Ljava/util/stream/Gatherers$2State;

    invoke-direct {v0, p0, p1}, Ljava/util/stream/Gatherers$2State;-><init>(Ljava/util/function/Supplier;Ljava/util/function/BiFunction;)V

    return-object v0
.end method

.method static synthetic blacklist lambda$windowFixed$0(I)Ljava/util/stream/Gatherers$1FixedWindow;
    .registers 2
    .param p0, "windowSize"    # I

    .line 130
    new-instance v0, Ljava/util/stream/Gatherers$1FixedWindow;

    invoke-direct {v0, p0}, Ljava/util/stream/Gatherers$1FixedWindow;-><init>(I)V

    return-object v0
.end method

.method static synthetic blacklist lambda$windowSliding$1(I)Ljava/util/stream/Gatherers$1SlidingWindow;
    .registers 2
    .param p0, "windowSize"    # I

    .line 224
    new-instance v0, Ljava/util/stream/Gatherers$1SlidingWindow;

    invoke-direct {v0, p0}, Ljava/util/stream/Gatherers$1SlidingWindow;-><init>(I)V

    return-object v0
.end method

.method public static whitelist test-api scan(Ljava/util/function/Supplier;Ljava/util/function/BiFunction;)Ljava/util/stream/Gatherer;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Supplier<",
            "TR;>;",
            "Ljava/util/function/BiFunction<",
            "-TR;-TT;+TR;>;)",
            "Ljava/util/stream/Gatherer<",
            "TT;*TR;>;"
        }
    .end annotation

    .line 313
    .local p0, "initial":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TR;>;"
    .local p1, "scanner":Ljava/util/function/BiFunction;, "Ljava/util/function/BiFunction<-TR;-TT;+TR;>;"
    const-string v0, "\'initial\' must not be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 314
    const-string v0, "\'scanner\' must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 323
    new-instance v0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda9;-><init>(Ljava/util/function/Supplier;Ljava/util/function/BiFunction;)V

    new-instance v1, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda10;-><init>()V

    .line 324
    invoke-static {v1}, Ljava/util/stream/Gatherer$Integrator;->ofGreedy(Ljava/util/stream/Gatherer$Integrator$Greedy;)Ljava/util/stream/Gatherer$Integrator$Greedy;

    move-result-object v1

    .line 323
    invoke-static {v0, v1}, Ljava/util/stream/Gatherer;->ofSequential(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;)Ljava/util/stream/Gatherer;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api windowFixed(I)Ljava/util/stream/Gatherer;
    .registers 4
    .param p0, "windowSize"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<TR:",
            "Ljava/lang/Object;",
            ">(I)",
            "Ljava/util/stream/Gatherer<",
            "TTR;*",
            "Ljava/util/List<",
            "TTR;>;>;"
        }
    .end annotation

    .line 88
    const/4 v0, 0x1

    if-lt p0, v0, :cond_1b

    .line 128
    new-instance v0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda3;-><init>(I)V

    new-instance v1, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda4;-><init>()V

    .line 133
    invoke-static {v1}, Ljava/util/stream/Gatherer$Integrator;->ofGreedy(Ljava/util/stream/Gatherer$Integrator$Greedy;)Ljava/util/stream/Gatherer$Integrator$Greedy;

    move-result-object v1

    new-instance v2, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda5;

    invoke-direct {v2}, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda5;-><init>()V

    .line 128
    invoke-static {v0, v1, v2}, Ljava/util/stream/Gatherer;->ofSequential(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;

    move-result-object v0

    return-object v0

    .line 89
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\'windowSize\' must be greater than zero"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api windowSliding(I)Ljava/util/stream/Gatherer;
    .registers 4
    .param p0, "windowSize"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<TR:",
            "Ljava/lang/Object;",
            ">(I)",
            "Ljava/util/stream/Gatherer<",
            "TTR;*",
            "Ljava/util/List<",
            "TTR;>;>;"
        }
    .end annotation

    .line 177
    const/4 v0, 0x1

    if-lt p0, v0, :cond_1b

    .line 222
    new-instance v0, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda6;-><init>(I)V

    new-instance v1, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda7;-><init>()V

    .line 227
    invoke-static {v1}, Ljava/util/stream/Gatherer$Integrator;->ofGreedy(Ljava/util/stream/Gatherer$Integrator$Greedy;)Ljava/util/stream/Gatherer$Integrator$Greedy;

    move-result-object v1

    new-instance v2, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Ljava/util/stream/Gatherers$$ExternalSyntheticLambda8;-><init>()V

    .line 222
    invoke-static {v0, v1, v2}, Ljava/util/stream/Gatherer;->ofSequential(Ljava/util/function/Supplier;Ljava/util/stream/Gatherer$Integrator;Ljava/util/function/BiConsumer;)Ljava/util/stream/Gatherer;

    move-result-object v0

    return-object v0

    .line 178
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "\'windowSize\' must be greater than zero"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
