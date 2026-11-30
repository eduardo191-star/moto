.class final Ljava/util/stream/WhileOps$TakeWhileTask;
.super Ljava/util/stream/AbstractShortCircuitTask;
.source "WhileOps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/stream/WhileOps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TakeWhileTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P_IN:",
        "Ljava/lang/Object;",
        "P_OUT:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/stream/AbstractShortCircuitTask<",
        "TP_IN;TP_OUT;",
        "Ljava/util/stream/Node<",
        "TP_OUT;>;",
        "Ljava/util/stream/WhileOps$TakeWhileTask<",
        "TP_IN;TP_OUT;>;>;"
    }
.end annotation


# instance fields
.field private volatile blacklist completed:Z

.field private final blacklist generator:Ljava/util/function/IntFunction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/IntFunction<",
            "[TP_OUT;>;"
        }
    .end annotation
.end field

.field private final blacklist isOrdered:Z

.field private final blacklist op:Ljava/util/stream/AbstractPipeline;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/stream/AbstractPipeline<",
            "TP_OUT;TP_OUT;*>;"
        }
    .end annotation
.end field

.field private blacklist shortCircuited:Z

.field private blacklist thisNodeSize:J


# direct methods
.method constructor blacklist <init>(Ljava/util/stream/AbstractPipeline;Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;Ljava/util/function/IntFunction;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/AbstractPipeline<",
            "TP_OUT;TP_OUT;*>;",
            "Ljava/util/stream/PipelineHelper<",
            "TP_OUT;>;",
            "Ljava/util/Spliterator<",
            "TP_IN;>;",
            "Ljava/util/function/IntFunction<",
            "[TP_OUT;>;)V"
        }
    .end annotation

    .line 1200
    .local p0, "this":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    .local p1, "op":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TP_OUT;TP_OUT;*>;"
    .local p2, "helper":Ljava/util/stream/PipelineHelper;, "Ljava/util/stream/PipelineHelper<TP_OUT;>;"
    .local p3, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    .local p4, "generator":Ljava/util/function/IntFunction;, "Ljava/util/function/IntFunction<[TP_OUT;>;"
    invoke-direct {p0, p2, p3}, Ljava/util/stream/AbstractShortCircuitTask;-><init>(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;)V

    .line 1201
    iput-object p1, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->op:Ljava/util/stream/AbstractPipeline;

    .line 1202
    iput-object p4, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->generator:Ljava/util/function/IntFunction;

    .line 1203
    sget-object v0, Ljava/util/stream/StreamOpFlag;->ORDERED:Ljava/util/stream/StreamOpFlag;

    invoke-virtual {p2}, Ljava/util/stream/PipelineHelper;->getStreamAndOpFlags()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/stream/StreamOpFlag;->isKnown(I)Z

    move-result v0

    iput-boolean v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->isOrdered:Z

    .line 1204
    return-void
.end method

.method constructor blacklist <init>(Ljava/util/stream/WhileOps$TakeWhileTask;Ljava/util/Spliterator;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/WhileOps$TakeWhileTask<",
            "TP_IN;TP_OUT;>;",
            "Ljava/util/Spliterator<",
            "TP_IN;>;)V"
        }
    .end annotation

    .line 1207
    .local p0, "this":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    .local p1, "parent":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    .local p2, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    invoke-direct {p0, p1, p2}, Ljava/util/stream/AbstractShortCircuitTask;-><init>(Ljava/util/stream/AbstractShortCircuitTask;Ljava/util/Spliterator;)V

    .line 1208
    iget-object v0, p1, Ljava/util/stream/WhileOps$TakeWhileTask;->op:Ljava/util/stream/AbstractPipeline;

    iput-object v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->op:Ljava/util/stream/AbstractPipeline;

    .line 1209
    iget-object v0, p1, Ljava/util/stream/WhileOps$TakeWhileTask;->generator:Ljava/util/function/IntFunction;

    iput-object v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->generator:Ljava/util/function/IntFunction;

    .line 1210
    iget-boolean v0, p1, Ljava/util/stream/WhileOps$TakeWhileTask;->isOrdered:Z

    iput-boolean v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->isOrdered:Z

    .line 1211
    return-void
.end method


# virtual methods
.method protected blacklist cancel()V
    .registers 2

    .line 1286
    .local p0, "this":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    invoke-super {p0}, Ljava/util/stream/AbstractShortCircuitTask;->cancel()V

    .line 1287
    iget-boolean v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->isOrdered:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->completed:Z

    if-eqz v0, :cond_12

    .line 1290
    invoke-virtual {p0}, Ljava/util/stream/WhileOps$TakeWhileTask;->getEmptyResult()Ljava/util/stream/Node;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/stream/AbstractShortCircuitTask;->setLocalResult(Ljava/lang/Object;)V

    .line 1291
    :cond_12
    return-void
.end method

.method protected bridge synthetic blacklist doLeaf()Ljava/lang/Object;
    .registers 2

    .line 1184
    .local p0, "this":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    invoke-virtual {p0}, Ljava/util/stream/WhileOps$TakeWhileTask;->doLeaf()Ljava/util/stream/Node;

    move-result-object v0

    return-object v0
.end method

.method protected final blacklist doLeaf()Ljava/util/stream/Node;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Node<",
            "TP_OUT;>;"
        }
    .end annotation

    .line 1225
    .local p0, "this":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    iget-object v0, p0, Ljava/util/stream/AbstractTask;->helper:Ljava/util/stream/PipelineHelper;

    const-wide/16 v1, -0x1

    iget-object v3, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->generator:Ljava/util/function/IntFunction;

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/stream/PipelineHelper;->makeNodeBuilder(JLjava/util/function/IntFunction;)Ljava/util/stream/Node$Builder;

    move-result-object v0

    .line 1226
    .local v0, "builder":Ljava/util/stream/Node$Builder;, "Ljava/util/stream/Node$Builder<TP_OUT;>;"
    iget-object v1, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->op:Ljava/util/stream/AbstractPipeline;

    iget-object v2, p0, Ljava/util/stream/AbstractTask;->helper:Ljava/util/stream/PipelineHelper;

    invoke-virtual {v2}, Ljava/util/stream/PipelineHelper;->getStreamAndOpFlags()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Ljava/util/stream/AbstractPipeline;->opWrapSink(ILjava/util/stream/Sink;)Ljava/util/stream/Sink;

    move-result-object v1

    .line 1228
    .local v1, "s":Ljava/util/stream/Sink;, "Ljava/util/stream/Sink<TP_OUT;>;"
    iget-object v2, p0, Ljava/util/stream/AbstractTask;->helper:Ljava/util/stream/PipelineHelper;

    iget-object v3, p0, Ljava/util/stream/AbstractTask;->helper:Ljava/util/stream/PipelineHelper;

    invoke-virtual {v3, v1}, Ljava/util/stream/PipelineHelper;->wrapSink(Ljava/util/stream/Sink;)Ljava/util/stream/Sink;

    move-result-object v3

    iget-object v4, p0, Ljava/util/stream/AbstractTask;->spliterator:Ljava/util/Spliterator;

    invoke-virtual {v2, v3, v4}, Ljava/util/stream/PipelineHelper;->copyIntoWithCancel(Ljava/util/stream/Sink;Ljava/util/Spliterator;)Z

    move-result v2

    iput-boolean v2, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->shortCircuited:Z

    if-eqz v2, :cond_2b

    .line 1231
    invoke-virtual {p0}, Ljava/util/stream/AbstractShortCircuitTask;->cancelLaterNodes()V

    .line 1234
    :cond_2b
    invoke-interface {v0}, Ljava/util/stream/Node$Builder;->build()Ljava/util/stream/Node;

    move-result-object v2

    .line 1235
    .local v2, "node":Ljava/util/stream/Node;, "Ljava/util/stream/Node<TP_OUT;>;"
    invoke-interface {v2}, Ljava/util/stream/Node;->count()J

    move-result-wide v3

    iput-wide v3, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->thisNodeSize:J

    .line 1236
    return-object v2
.end method

.method protected bridge synthetic blacklist getEmptyResult()Ljava/lang/Object;
    .registers 2

    .line 1184
    .local p0, "this":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    invoke-virtual {p0}, Ljava/util/stream/WhileOps$TakeWhileTask;->getEmptyResult()Ljava/util/stream/Node;

    move-result-object v0

    return-object v0
.end method

.method protected final blacklist getEmptyResult()Ljava/util/stream/Node;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Node<",
            "TP_OUT;>;"
        }
    .end annotation

    .line 1220
    .local p0, "this":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    iget-object v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->op:Ljava/util/stream/AbstractPipeline;

    invoke-virtual {v0}, Ljava/util/stream/AbstractPipeline;->getOutputShape()Ljava/util/stream/StreamShape;

    move-result-object v0

    invoke-static {v0}, Ljava/util/stream/Nodes;->emptyNode(Ljava/util/stream/StreamShape;)Ljava/util/stream/Node;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic blacklist makeChild(Ljava/util/Spliterator;)Ljava/util/stream/AbstractTask;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1184
    .local p0, "this":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    invoke-virtual {p0, p1}, Ljava/util/stream/WhileOps$TakeWhileTask;->makeChild(Ljava/util/Spliterator;)Ljava/util/stream/WhileOps$TakeWhileTask;

    move-result-object p1

    return-object p1
.end method

.method protected blacklist makeChild(Ljava/util/Spliterator;)Ljava/util/stream/WhileOps$TakeWhileTask;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Spliterator<",
            "TP_IN;>;)",
            "Ljava/util/stream/WhileOps$TakeWhileTask<",
            "TP_IN;TP_OUT;>;"
        }
    .end annotation

    .line 1215
    .local p0, "this":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    .local p1, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    new-instance v0, Ljava/util/stream/WhileOps$TakeWhileTask;

    invoke-direct {v0, p0, p1}, Ljava/util/stream/WhileOps$TakeWhileTask;-><init>(Ljava/util/stream/WhileOps$TakeWhileTask;Ljava/util/Spliterator;)V

    return-object v0
.end method

.method blacklist merge()Ljava/util/stream/Node;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Node<",
            "TP_OUT;>;"
        }
    .end annotation

    .line 1267
    .local p0, "this":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    iget-object v0, p0, Ljava/util/stream/AbstractTask;->leftChild:Ljava/util/stream/AbstractTask;

    check-cast v0, Ljava/util/stream/WhileOps$TakeWhileTask;

    iget-wide v0, v0, Ljava/util/stream/WhileOps$TakeWhileTask;->thisNodeSize:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_17

    .line 1270
    iget-object v0, p0, Ljava/util/stream/AbstractTask;->rightChild:Ljava/util/stream/AbstractTask;

    check-cast v0, Ljava/util/stream/WhileOps$TakeWhileTask;

    invoke-virtual {v0}, Ljava/util/stream/AbstractShortCircuitTask;->getLocalResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/stream/Node;

    return-object v0

    .line 1272
    :cond_17
    iget-object v0, p0, Ljava/util/stream/AbstractTask;->rightChild:Ljava/util/stream/AbstractTask;

    check-cast v0, Ljava/util/stream/WhileOps$TakeWhileTask;

    iget-wide v0, v0, Ljava/util/stream/WhileOps$TakeWhileTask;->thisNodeSize:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_2c

    .line 1275
    iget-object v0, p0, Ljava/util/stream/AbstractTask;->leftChild:Ljava/util/stream/AbstractTask;

    check-cast v0, Ljava/util/stream/WhileOps$TakeWhileTask;

    invoke-virtual {v0}, Ljava/util/stream/AbstractShortCircuitTask;->getLocalResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/stream/Node;

    return-object v0

    .line 1279
    :cond_2c
    iget-object v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->op:Ljava/util/stream/AbstractPipeline;

    invoke-virtual {v0}, Ljava/util/stream/AbstractPipeline;->getOutputShape()Ljava/util/stream/StreamShape;

    move-result-object v0

    iget-object v1, p0, Ljava/util/stream/AbstractTask;->leftChild:Ljava/util/stream/AbstractTask;

    check-cast v1, Ljava/util/stream/WhileOps$TakeWhileTask;

    .line 1280
    invoke-virtual {v1}, Ljava/util/stream/AbstractShortCircuitTask;->getLocalResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/stream/Node;

    iget-object v2, p0, Ljava/util/stream/AbstractTask;->rightChild:Ljava/util/stream/AbstractTask;

    check-cast v2, Ljava/util/stream/WhileOps$TakeWhileTask;

    invoke-virtual {v2}, Ljava/util/stream/AbstractShortCircuitTask;->getLocalResult()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/stream/Node;

    .line 1279
    invoke-static {v0, v1, v2}, Ljava/util/stream/Nodes;->conc(Ljava/util/stream/StreamShape;Ljava/util/stream/Node;Ljava/util/stream/Node;)Ljava/util/stream/Node;

    move-result-object v0

    return-object v0
.end method

.method public final whitelist test-api onCompletion(Ljava/util/concurrent/CountedCompleter;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CountedCompleter<",
            "*>;)V"
        }
    .end annotation

    .line 1241
    .local p0, "this":Ljava/util/stream/WhileOps$TakeWhileTask;, "Ljava/util/stream/WhileOps$TakeWhileTask<TP_IN;TP_OUT;>;"
    .local p1, "caller":Ljava/util/concurrent/CountedCompleter;, "Ljava/util/concurrent/CountedCompleter<*>;"
    invoke-virtual {p0}, Ljava/util/stream/AbstractTask;->isLeaf()Z

    move-result v0

    if-nez v0, :cond_5b

    .line 1243
    iget-object v0, p0, Ljava/util/stream/AbstractTask;->leftChild:Ljava/util/stream/AbstractTask;

    check-cast v0, Ljava/util/stream/WhileOps$TakeWhileTask;

    iget-boolean v0, v0, Ljava/util/stream/WhileOps$TakeWhileTask;->shortCircuited:Z

    iget-object v1, p0, Ljava/util/stream/AbstractTask;->rightChild:Ljava/util/stream/AbstractTask;

    check-cast v1, Ljava/util/stream/WhileOps$TakeWhileTask;

    iget-boolean v1, v1, Ljava/util/stream/WhileOps$TakeWhileTask;->shortCircuited:Z

    or-int/2addr v0, v1

    iput-boolean v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->shortCircuited:Z

    .line 1244
    iget-boolean v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->isOrdered:Z

    if-eqz v0, :cond_26

    iget-boolean v0, p0, Ljava/util/stream/AbstractShortCircuitTask;->canceled:Z

    if-eqz v0, :cond_26

    .line 1245
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->thisNodeSize:J

    .line 1246
    invoke-virtual {p0}, Ljava/util/stream/WhileOps$TakeWhileTask;->getEmptyResult()Ljava/util/stream/Node;

    move-result-object v0

    .local v0, "result":Ljava/util/stream/Node;, "Ljava/util/stream/Node<TP_OUT;>;"
    goto :goto_58

    .line 1248
    .end local v0    # "result":Ljava/util/stream/Node;, "Ljava/util/stream/Node<TP_OUT;>;"
    :cond_26
    iget-boolean v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->isOrdered:Z

    if-eqz v0, :cond_45

    iget-object v0, p0, Ljava/util/stream/AbstractTask;->leftChild:Ljava/util/stream/AbstractTask;

    check-cast v0, Ljava/util/stream/WhileOps$TakeWhileTask;

    iget-boolean v0, v0, Ljava/util/stream/WhileOps$TakeWhileTask;->shortCircuited:Z

    if-eqz v0, :cond_45

    .line 1251
    iget-object v0, p0, Ljava/util/stream/AbstractTask;->leftChild:Ljava/util/stream/AbstractTask;

    check-cast v0, Ljava/util/stream/WhileOps$TakeWhileTask;

    iget-wide v0, v0, Ljava/util/stream/WhileOps$TakeWhileTask;->thisNodeSize:J

    iput-wide v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->thisNodeSize:J

    .line 1252
    iget-object v0, p0, Ljava/util/stream/AbstractTask;->leftChild:Ljava/util/stream/AbstractTask;

    check-cast v0, Ljava/util/stream/WhileOps$TakeWhileTask;

    invoke-virtual {v0}, Ljava/util/stream/AbstractShortCircuitTask;->getLocalResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/stream/Node;

    .restart local v0    # "result":Ljava/util/stream/Node;, "Ljava/util/stream/Node<TP_OUT;>;"
    goto :goto_58

    .line 1255
    .end local v0    # "result":Ljava/util/stream/Node;, "Ljava/util/stream/Node<TP_OUT;>;"
    :cond_45
    iget-object v0, p0, Ljava/util/stream/AbstractTask;->leftChild:Ljava/util/stream/AbstractTask;

    check-cast v0, Ljava/util/stream/WhileOps$TakeWhileTask;

    iget-wide v0, v0, Ljava/util/stream/WhileOps$TakeWhileTask;->thisNodeSize:J

    iget-object v2, p0, Ljava/util/stream/AbstractTask;->rightChild:Ljava/util/stream/AbstractTask;

    check-cast v2, Ljava/util/stream/WhileOps$TakeWhileTask;

    iget-wide v2, v2, Ljava/util/stream/WhileOps$TakeWhileTask;->thisNodeSize:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->thisNodeSize:J

    .line 1256
    invoke-virtual {p0}, Ljava/util/stream/WhileOps$TakeWhileTask;->merge()Ljava/util/stream/Node;

    move-result-object v0

    .line 1259
    .restart local v0    # "result":Ljava/util/stream/Node;, "Ljava/util/stream/Node<TP_OUT;>;"
    :goto_58
    invoke-virtual {p0, v0}, Ljava/util/stream/AbstractShortCircuitTask;->setLocalResult(Ljava/lang/Object;)V

    .line 1262
    .end local v0    # "result":Ljava/util/stream/Node;, "Ljava/util/stream/Node<TP_OUT;>;"
    :cond_5b
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/stream/WhileOps$TakeWhileTask;->completed:Z

    .line 1263
    invoke-super {p0, p1}, Ljava/util/stream/AbstractTask;->onCompletion(Ljava/util/concurrent/CountedCompleter;)V

    .line 1264
    return-void
.end method
