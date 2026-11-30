.class final Ljava/util/stream/ReferencePipeline$7$1FlatMap;
.super Ljava/lang/Object;
.source "ReferencePipeline.java"

# interfaces
.implements Ljava/util/stream/Sink;
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/ReferencePipeline$7;->opWrapSink(ILjava/util/stream/Sink;)Ljava/util/stream/Sink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "FlatMap"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/stream/Sink<",
        "TP_OUT;>;",
        "Ljava/util/function/Predicate<",
        "TR;>;"
    }
.end annotation


# instance fields
.field blacklist cancel:Z

.field final synthetic blacklist this$1:Ljava/util/stream/ReferencePipeline$7;

.field final synthetic blacklist val$shorts:Z

.field final synthetic blacklist val$sink:Ljava/util/stream/Sink;


# direct methods
.method constructor blacklist <init>(Ljava/util/stream/ReferencePipeline$7;Ljava/util/stream/Sink;Z)V
    .registers 4
    .param p1, "this$1"    # Ljava/util/stream/ReferencePipeline$7;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 297
    .local p0, "this":Ljava/util/stream/ReferencePipeline$7$1FlatMap;, "Ljava/util/stream/ReferencePipeline$7$1FlatMap;"
    iput-object p1, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->this$1:Ljava/util/stream/ReferencePipeline$7;

    iput-object p2, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    iput-boolean p3, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->val$shorts:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api accept(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP_OUT;)V"
        }
    .end annotation

    .line 305
    .local p0, "this":Ljava/util/stream/ReferencePipeline$7$1FlatMap;, "Ljava/util/stream/ReferencePipeline$7$1FlatMap;"
    .local p1, "e":Ljava/lang/Object;, "TP_OUT;"
    iget-object v0, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->this$1:Ljava/util/stream/ReferencePipeline$7;

    iget-object v0, v0, Ljava/util/stream/ReferencePipeline$7;->val$mapper:Ljava/util/function/Function;

    invoke-interface {v0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/stream/Stream;

    .line 306
    .local v0, "result":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<+TR;>;"
    if-eqz v0, :cond_31

    .line 307
    :try_start_c
    iget-boolean v1, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->val$shorts:Z

    if-eqz v1, :cond_1c

    .line 308
    invoke-interface {v0}, Ljava/util/stream/BaseStream;->sequential()Ljava/util/stream/BaseStream;

    move-result-object v1

    check-cast v1, Ljava/util/stream/Stream;

    invoke-interface {v1, p0}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    goto :goto_31

    .line 305
    :catchall_1a
    move-exception v1

    goto :goto_28

    .line 310
    :cond_1c
    invoke-interface {v0}, Ljava/util/stream/BaseStream;->sequential()Ljava/util/stream/BaseStream;

    move-result-object v1

    check-cast v1, Ljava/util/stream/Stream;

    iget-object v2, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_1a

    goto :goto_31

    .line 305
    :goto_28
    :try_start_28
    invoke-interface {v0}, Ljava/util/stream/BaseStream;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_30

    :catchall_2c
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_30
    throw v1

    .line 312
    :cond_31
    :goto_31
    if-eqz v0, :cond_36

    invoke-interface {v0}, Ljava/util/stream/BaseStream;->close()V

    .line 313
    .end local v0    # "result":Ljava/util/stream/Stream;, "Ljava/util/stream/Stream<+TR;>;"
    :cond_36
    return-void
.end method

.method public blacklist begin(J)V
    .registers 6
    .param p1, "size"    # J

    .line 300
    .local p0, "this":Ljava/util/stream/ReferencePipeline$7$1FlatMap;, "Ljava/util/stream/ReferencePipeline$7$1FlatMap;"
    iget-object v0, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    const-wide/16 v1, -0x1

    invoke-interface {v0, v1, v2}, Ljava/util/stream/Sink;->begin(J)V

    return-void
.end method

.method public blacklist cancellationRequested()Z
    .registers 3

    .line 317
    .local p0, "this":Ljava/util/stream/ReferencePipeline$7$1FlatMap;, "Ljava/util/stream/ReferencePipeline$7$1FlatMap;"
    iget-boolean v0, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->cancel:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->cancel:Z

    iget-object v1, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v1}, Ljava/util/stream/Sink;->cancellationRequested()Z

    move-result v1

    or-int/2addr v0, v1

    iput-boolean v0, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->cancel:Z

    if-eqz v0, :cond_12

    :cond_11
    goto :goto_14

    :cond_12
    const/4 v0, 0x0

    goto :goto_15

    :goto_14
    const/4 v0, 0x1

    :goto_15
    return v0
.end method

.method public blacklist end()V
    .registers 2

    .line 301
    .local p0, "this":Ljava/util/stream/ReferencePipeline$7$1FlatMap;, "Ljava/util/stream/ReferencePipeline$7$1FlatMap;"
    iget-object v0, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v0}, Ljava/util/stream/Sink;->end()V

    return-void
.end method

.method public whitelist test-api test(Ljava/lang/Object;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)Z"
        }
    .end annotation

    .line 322
    .local p0, "this":Ljava/util/stream/ReferencePipeline$7$1FlatMap;, "Ljava/util/stream/ReferencePipeline$7$1FlatMap;"
    .local p1, "output":Ljava/lang/Object;, "TR;"
    iget-boolean v0, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->cancel:Z

    if-nez v0, :cond_17

    .line 323
    iget-object v0, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 324
    iget-boolean v0, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->cancel:Z

    iget-object v1, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v1}, Ljava/util/stream/Sink;->cancellationRequested()Z

    move-result v1

    or-int/2addr v0, v1

    iput-boolean v0, p0, Ljava/util/stream/ReferencePipeline$7$1FlatMap;->cancel:Z

    xor-int/lit8 v0, v0, 0x1

    return v0

    .line 326
    :cond_17
    const/4 v0, 0x0

    return v0
.end method
