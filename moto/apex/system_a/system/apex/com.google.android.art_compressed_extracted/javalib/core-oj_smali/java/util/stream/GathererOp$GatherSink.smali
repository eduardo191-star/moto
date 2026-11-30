.class final Ljava/util/stream/GathererOp$GatherSink;
.super Ljava/lang/Object;
.source "GathererOp.java"

# interfaces
.implements Ljava/util/stream/Sink;
.implements Ljava/util/stream/Gatherer$Downstream;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/stream/GathererOp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GatherSink"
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
        "Ljava/lang/Object;",
        "Ljava/util/stream/Sink<",
        "TT;>;",
        "Ljava/util/stream/Gatherer$Downstream<",
        "TR;>;"
    }
.end annotation


# instance fields
.field private blacklist downstreamProceed:Z

.field private final blacklist gatherer:Ljava/util/stream/Gatherer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/Gatherer<",
            "TT;TA;TR;>;"
        }
    .end annotation
.end field

.field private final blacklist integrator:Ljava/util/stream/Gatherer$Integrator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/Gatherer$Integrator<",
            "TA;TT;TR;>;"
        }
    .end annotation
.end field

.field private blacklist proceed:Z

.field private final blacklist sink:Ljava/util/stream/Sink;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/Sink<",
            "TR;>;"
        }
    .end annotation
.end field

.field private blacklist state:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TA;"
        }
    .end annotation
.end field


# direct methods
.method constructor blacklist <init>(Ljava/util/stream/Gatherer;Ljava/util/stream/Sink;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/Gatherer<",
            "TT;TA;TR;>;",
            "Ljava/util/stream/Sink<",
            "TR;>;)V"
        }
    .end annotation

    .line 140
    .local p0, "this":Ljava/util/stream/GathererOp$GatherSink;, "Ljava/util/stream/GathererOp$GatherSink<TT;TA;TR;>;"
    .local p1, "gatherer":Ljava/util/stream/Gatherer;, "Ljava/util/stream/Gatherer<TT;TA;TR;>;"
    .local p2, "sink":Ljava/util/stream/Sink;, "Ljava/util/stream/Sink<TR;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/stream/GathererOp$GatherSink;->proceed:Z

    .line 138
    iput-boolean v0, p0, Ljava/util/stream/GathererOp$GatherSink;->downstreamProceed:Z

    .line 141
    iput-object p1, p0, Ljava/util/stream/GathererOp$GatherSink;->gatherer:Ljava/util/stream/Gatherer;

    .line 142
    iput-object p2, p0, Ljava/util/stream/GathererOp$GatherSink;->sink:Ljava/util/stream/Sink;

    .line 143
    invoke-interface {p1}, Ljava/util/stream/Gatherer;->integrator()Ljava/util/stream/Gatherer$Integrator;

    move-result-object v0

    iput-object v0, p0, Ljava/util/stream/GathererOp$GatherSink;->integrator:Ljava/util/stream/Gatherer$Integrator;

    .line 144
    return-void
.end method

.method private blacklist cancellationRequested(Z)Z
    .registers 4
    .param p1, "knownProceed"    # Z

    .line 175
    .local p0, "this":Ljava/util/stream/GathererOp$GatherSink;, "Ljava/util/stream/GathererOp$GatherSink<TT;TA;TR;>;"
    if-eqz p1, :cond_d

    iget-object v0, p0, Ljava/util/stream/GathererOp$GatherSink;->sink:Ljava/util/stream/Sink;

    invoke-interface {v0}, Ljava/util/stream/Sink;->cancellationRequested()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    iput-boolean v1, p0, Ljava/util/stream/GathererOp$GatherSink;->downstreamProceed:Z

    :cond_d
    const/4 v1, 0x1

    :cond_e
    return v1
.end method


# virtual methods
.method public whitelist test-api accept(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 165
    .local p0, "this":Ljava/util/stream/GathererOp$GatherSink;, "Ljava/util/stream/GathererOp$GatherSink<TT;TA;TR;>;"
    .local p1, "t":Ljava/lang/Object;, "TT;"
    iget-boolean v0, p0, Ljava/util/stream/GathererOp$GatherSink;->proceed:Z

    iget-object v1, p0, Ljava/util/stream/GathererOp$GatherSink;->integrator:Ljava/util/stream/Gatherer$Integrator;

    iget-object v2, p0, Ljava/util/stream/GathererOp$GatherSink;->state:Ljava/lang/Object;

    invoke-interface {v1, v2, p1, p0}, Ljava/util/stream/Gatherer$Integrator;->integrate(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/stream/Gatherer$Downstream;)Z

    move-result v1

    and-int/2addr v0, v1

    iput-boolean v0, p0, Ljava/util/stream/GathererOp$GatherSink;->proceed:Z

    .line 166
    return-void
.end method

.method public blacklist begin(J)V
    .registers 7
    .param p1, "size"    # J

    .line 150
    .local p0, "this":Ljava/util/stream/GathererOp$GatherSink;, "Ljava/util/stream/GathererOp$GatherSink<TT;TA;TR;>;"
    iget-object v0, p0, Ljava/util/stream/GathererOp$GatherSink;->gatherer:Ljava/util/stream/Gatherer;

    invoke-interface {v0}, Ljava/util/stream/Gatherer;->initializer()Ljava/util/function/Supplier;

    move-result-object v0

    .line 151
    .local v0, "initializer":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TA;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultInitializer()Ljava/util/function/Supplier;

    move-result-object v1

    if-eq v0, v1, :cond_12

    .line 152
    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Ljava/util/stream/GathererOp$GatherSink;->state:Ljava/lang/Object;

    .line 153
    :cond_12
    iget-object v1, p0, Ljava/util/stream/GathererOp$GatherSink;->sink:Ljava/util/stream/Sink;

    const-wide/16 v2, -0x1

    invoke-interface {v1, v2, v3}, Ljava/util/stream/Sink;->begin(J)V

    .line 154
    return-void
.end method

.method public blacklist cancellationRequested()Z
    .registers 2

    .line 170
    .local p0, "this":Ljava/util/stream/GathererOp$GatherSink;, "Ljava/util/stream/GathererOp$GatherSink<TT;TA;TR;>;"
    iget-boolean v0, p0, Ljava/util/stream/GathererOp$GatherSink;->proceed:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Ljava/util/stream/GathererOp$GatherSink;->downstreamProceed:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    invoke-direct {p0, v0}, Ljava/util/stream/GathererOp$GatherSink;->cancellationRequested(Z)Z

    move-result v0

    return v0
.end method

.method public blacklist end()V
    .registers 3

    .line 180
    .local p0, "this":Ljava/util/stream/GathererOp$GatherSink;, "Ljava/util/stream/GathererOp$GatherSink<TT;TA;TR;>;"
    iget-object v0, p0, Ljava/util/stream/GathererOp$GatherSink;->gatherer:Ljava/util/stream/Gatherer;

    invoke-interface {v0}, Ljava/util/stream/Gatherer;->finisher()Ljava/util/function/BiConsumer;

    move-result-object v0

    .line 181
    .local v0, "finisher":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<TA;Ljava/util/stream/Gatherer$Downstream<-TR;>;>;"
    invoke-static {}, Ljava/util/stream/Gatherer;->defaultFinisher()Ljava/util/function/BiConsumer;

    move-result-object v1

    if-eq v0, v1, :cond_11

    .line 182
    iget-object v1, p0, Ljava/util/stream/GathererOp$GatherSink;->state:Ljava/lang/Object;

    invoke-interface {v0, v1, p0}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 183
    :cond_11
    iget-object v1, p0, Ljava/util/stream/GathererOp$GatherSink;->sink:Ljava/util/stream/Sink;

    invoke-interface {v1}, Ljava/util/stream/Sink;->end()V

    .line 184
    const/4 v1, 0x0

    iput-object v1, p0, Ljava/util/stream/GathererOp$GatherSink;->state:Ljava/lang/Object;

    .line 185
    return-void
.end method

.method public whitelist test-api isRejecting()Z
    .registers 2

    .line 191
    .local p0, "this":Ljava/util/stream/GathererOp$GatherSink;, "Ljava/util/stream/GathererOp$GatherSink<TT;TA;TR;>;"
    iget-boolean v0, p0, Ljava/util/stream/GathererOp$GatherSink;->downstreamProceed:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public whitelist test-api push(Ljava/lang/Object;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)Z"
        }
    .end annotation

    .line 196
    .local p0, "this":Ljava/util/stream/GathererOp$GatherSink;, "Ljava/util/stream/GathererOp$GatherSink<TT;TA;TR;>;"
    .local p1, "r":Ljava/lang/Object;, "TR;"
    iget-boolean v0, p0, Ljava/util/stream/GathererOp$GatherSink;->downstreamProceed:Z

    .line 197
    .local v0, "p":Z
    if-eqz v0, :cond_9

    .line 198
    iget-object v1, p0, Ljava/util/stream/GathererOp$GatherSink;->sink:Ljava/util/stream/Sink;

    invoke-interface {v1, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 199
    :cond_9
    invoke-direct {p0, v0}, Ljava/util/stream/GathererOp$GatherSink;->cancellationRequested(Z)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1
.end method
