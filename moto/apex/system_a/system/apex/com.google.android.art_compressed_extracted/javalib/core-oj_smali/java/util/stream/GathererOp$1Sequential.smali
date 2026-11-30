.class final Ljava/util/stream/GathererOp$1Sequential;
.super Ljava/lang/Object;
.source "GathererOp.java"

# interfaces
.implements Ljava/util/function/Consumer;
.implements Ljava/util/stream/Gatherer$Downstream;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/GathererOp;->evaluate(Ljava/util/Spliterator;ZLjava/util/stream/Gatherer;Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/function/Function;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Sequential"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Consumer<",
        "TT;>;",
        "Ljava/util/stream/Gatherer$Downstream<",
        "TR;>;"
    }
.end annotation


# instance fields
.field blacklist collectorState:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TCA;"
        }
    .end annotation
.end field

.field blacklist proceed:Z

.field blacklist state:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TA;"
        }
    .end annotation
.end field

.field final synthetic blacklist val$collectorAccumulator:Ljava/util/function/BiConsumer;

.field final synthetic blacklist val$collectorFinisher:Ljava/util/function/Function;

.field final synthetic blacklist val$collectorSupplier:Ljava/util/function/Supplier;

.field final synthetic blacklist val$gatherer:Ljava/util/stream/Gatherer;

.field final synthetic blacklist val$greedy:Z

.field final synthetic blacklist val$initializer:Ljava/util/function/Supplier;

.field final synthetic blacklist val$integrator:Ljava/util/stream/Gatherer$Integrator;


# direct methods
.method constructor blacklist <init>(Ljava/util/stream/GathererOp;Ljava/util/function/Supplier;Ljava/util/function/Supplier;ZLjava/util/function/BiConsumer;Ljava/util/stream/Gatherer$Integrator;Ljava/util/stream/Gatherer;Ljava/util/function/Function;)V
    .registers 9
    .param p1, "this$0"    # Ljava/util/stream/GathererOp;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 378
    .local p0, "this":Ljava/util/stream/GathererOp$1Sequential;, "Ljava/util/stream/GathererOp$1Sequential;"
    iput-object p2, p0, Ljava/util/stream/GathererOp$1Sequential;->val$initializer:Ljava/util/function/Supplier;

    iput-object p3, p0, Ljava/util/stream/GathererOp$1Sequential;->val$collectorSupplier:Ljava/util/function/Supplier;

    iput-boolean p4, p0, Ljava/util/stream/GathererOp$1Sequential;->val$greedy:Z

    iput-object p5, p0, Ljava/util/stream/GathererOp$1Sequential;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    iput-object p6, p0, Ljava/util/stream/GathererOp$1Sequential;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iput-object p7, p0, Ljava/util/stream/GathererOp$1Sequential;->val$gatherer:Ljava/util/stream/Gatherer;

    iput-object p8, p0, Ljava/util/stream/GathererOp$1Sequential;->val$collectorFinisher:Ljava/util/function/Function;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 379
    iget-object p2, p0, Ljava/util/stream/GathererOp$1Sequential;->val$initializer:Ljava/util/function/Supplier;

    invoke-static {}, Ljava/util/stream/Gatherer;->defaultInitializer()Ljava/util/function/Supplier;

    move-result-object p3

    if-eq p2, p3, :cond_21

    .line 380
    iget-object p2, p0, Ljava/util/stream/GathererOp$1Sequential;->val$initializer:Ljava/util/function/Supplier;

    invoke-interface {p2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Ljava/util/stream/GathererOp$1Sequential;->state:Ljava/lang/Object;

    .line 381
    :cond_21
    iget-object p2, p0, Ljava/util/stream/GathererOp$1Sequential;->val$collectorSupplier:Ljava/util/function/Supplier;

    invoke-interface {p2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Ljava/util/stream/GathererOp$1Sequential;->collectorState:Ljava/lang/Object;

    .line 382
    const/4 p2, 0x1

    iput-boolean p2, p0, Ljava/util/stream/GathererOp$1Sequential;->proceed:Z

    .line 383
    return-void
.end method


# virtual methods
.method public whitelist test-api accept(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 416
    .local p0, "this":Ljava/util/stream/GathererOp$1Sequential;, "Ljava/util/stream/GathererOp$1Sequential;"
    .local p1, "t":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Ljava/util/stream/GathererOp$1Sequential;->val$integrator:Ljava/util/stream/Gatherer$Integrator;

    iget-object v1, p0, Ljava/util/stream/GathererOp$1Sequential;->state:Ljava/lang/Object;

    invoke-interface {v0, v1, p1, p0}, Ljava/util/stream/Gatherer$Integrator;->integrate(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result v0

    if-nez v0, :cond_12

    iget-boolean v0, p0, Ljava/util/stream/GathererOp$1Sequential;->val$greedy:Z

    const/4 v1, 0x0

    if-nez v0, :cond_13

    iput-boolean v1, p0, Ljava/util/stream/GathererOp$1Sequential;->proceed:Z

    goto :goto_13

    :cond_12
    const/4 v1, 0x1

    .line 418
    .local v1, "ignore":Z
    :cond_13
    :goto_13
    return-void
.end method

.method blacklist evaluateUsing(Ljava/util/Spliterator;)Ljava/util/stream/GathererOp$1Sequential;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Spliterator<",
            "TT;>;)",
            "Ljava/util/stream/GathererOp$1Sequential;"
        }
    .end annotation

    .line 387
    .local p0, "this":Ljava/util/stream/GathererOp$1Sequential;, "Ljava/util/stream/GathererOp$1Sequential;"
    .local p1, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    iget-boolean v0, p0, Ljava/util/stream/GathererOp$1Sequential;->val$greedy:Z

    if-eqz v0, :cond_8

    .line 388
    invoke-interface {p1, p0}, Ljava/util/Spliterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    goto :goto_12

    .line 391
    :cond_8
    iget-boolean v0, p0, Ljava/util/stream/GathererOp$1Sequential;->proceed:Z

    if-eqz v0, :cond_12

    invoke-interface {p1, p0}, Ljava/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 393
    :cond_12
    :goto_12
    return-object p0
.end method

.method public blacklist get()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TCR;"
        }
    .end annotation

    .line 422
    .local p0, "this":Ljava/util/stream/GathererOp$1Sequential;, "Ljava/util/stream/GathererOp$1Sequential;"
    iget-object v0, p0, Ljava/util/stream/GathererOp$1Sequential;->val$gatherer:Ljava/util/stream/Gatherer;

    invoke-interface {v0}, Ljava/util/stream/Gatherer;->finisher()Ljava/util/function/BiConsumer;

    move-result-object v0

    .line 423
    .local v0, "finisher":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TA;Ljava/util/stream/Gatherer$Downstream<-TR;>;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v1

    if-eq v0, v1, :cond_11

    .line 424
    iget-object v1, p0, Ljava/util/stream/GathererOp$1Sequential;->state:Ljava/lang/Object;

    invoke-interface {v0, v1, p0}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 426
    :cond_11
    iget-object v1, p0, Ljava/util/stream/GathererOp$1Sequential;->val$collectorFinisher:Ljava/util/function/Function;

    if-nez v1, :cond_18

    .line 427
    iget-object v1, p0, Ljava/util/stream/GathererOp$1Sequential;->collectorState:Ljava/lang/Object;

    goto :goto_20

    .line 428
    :cond_18
    iget-object v1, p0, Ljava/util/stream/GathererOp$1Sequential;->val$collectorFinisher:Ljava/util/function/Function;

    iget-object v2, p0, Ljava/util/stream/GathererOp$1Sequential;->collectorState:Ljava/lang/Object;

    invoke-interface {v1, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 426
    :goto_20
    return-object v1
.end method

.method public whitelist test-api push(Ljava/lang/Object;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)Z"
        }
    .end annotation

    .line 402
    .local p0, "this":Ljava/util/stream/GathererOp$1Sequential;, "Ljava/util/stream/GathererOp$1Sequential;"
    .local p1, "r":Ljava/lang/Object;, "TR;"
    iget-object v0, p0, Ljava/util/stream/GathererOp$1Sequential;->val$collectorAccumulator:Ljava/util/function/BiConsumer;

    iget-object v1, p0, Ljava/util/stream/GathererOp$1Sequential;->collectorState:Ljava/lang/Object;

    invoke-interface {v0, v1, p1}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 403
    const/4 v0, 0x1

    return v0
.end method
