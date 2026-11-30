.class final Ljava/util/stream/LongPipeline$6$1FlatMap;
.super Ljava/lang/Object;
.source "LongPipeline.java"

# interfaces
.implements Ljava/util/stream/Sink$OfLong;
.implements Ljava/util/function/LongPredicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/LongPipeline$6;->opWrapSink(ILjava/util/stream/Sink;)Ljava/util/stream/Sink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "FlatMap"
.end annotation


# instance fields
.field blacklist cancel:Z

.field final synthetic blacklist this$1:Ljava/util/stream/LongPipeline$6;

.field final synthetic blacklist val$fastPath:Ljava/util/function/LongConsumer;

.field final synthetic blacklist val$sink:Ljava/util/stream/Sink;


# direct methods
.method constructor blacklist <init>(Ljava/util/stream/LongPipeline$6;Ljava/util/stream/Sink;Ljava/util/function/LongConsumer;)V
    .registers 4
    .param p1, "this$1"    # Ljava/util/stream/LongPipeline$6;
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

    .line 303
    .local p0, "this":Ljava/util/stream/LongPipeline$6$1FlatMap;, "Ljava/util/stream/LongPipeline$6$1FlatMap;"
    iput-object p1, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->this$1:Ljava/util/stream/LongPipeline$6;

    iput-object p2, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    iput-object p3, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->val$fastPath:Ljava/util/function/LongConsumer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api accept(J)V
    .registers 6
    .param p1, "e"    # J

    .line 311
    .local p0, "this":Ljava/util/stream/LongPipeline$6$1FlatMap;, "Ljava/util/stream/LongPipeline$6$1FlatMap;"
    iget-object v0, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->this$1:Ljava/util/stream/LongPipeline$6;

    iget-object v0, v0, Ljava/util/stream/LongPipeline$6;->val$mapper:Ljava/util/function/LongFunction;

    invoke-interface {v0, p1, p2}, Ljava/util/function/LongFunction;->apply(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/stream/LongStream;

    .line 312
    .local v0, "result":Ljava/util/stream/LongStream;
    if-eqz v0, :cond_2d

    .line 313
    :try_start_c
    iget-object v1, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->val$fastPath:Ljava/util/function/LongConsumer;

    if-nez v1, :cond_1a

    .line 314
    invoke-interface {v0}, Ljava/util/stream/LongStream;->sequential()Ljava/util/stream/LongStream;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/stream/LongStream;->allMatch(Ljava/util/function/LongPredicate;)Z

    goto :goto_2d

    .line 311
    :catchall_18
    move-exception v1

    goto :goto_24

    .line 316
    :cond_1a
    invoke-interface {v0}, Ljava/util/stream/LongStream;->sequential()Ljava/util/stream/LongStream;

    move-result-object v1

    iget-object v2, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->val$fastPath:Ljava/util/function/LongConsumer;

    invoke-interface {v1, v2}, Ljava/util/stream/LongStream;->forEach(Ljava/util/function/LongConsumer;)V
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_18

    goto :goto_2d

    .line 311
    :goto_24
    :try_start_24
    invoke-interface {v0}, Ljava/util/stream/BaseStream;->close()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    goto :goto_2c

    :catchall_28
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2c
    throw v1

    .line 318
    :cond_2d
    :goto_2d
    if-eqz v0, :cond_32

    invoke-interface {v0}, Ljava/util/stream/BaseStream;->close()V

    .line 319
    .end local v0    # "result":Ljava/util/stream/LongStream;
    :cond_32
    return-void
.end method

.method public blacklist begin(J)V
    .registers 6
    .param p1, "size"    # J

    .line 306
    .local p0, "this":Ljava/util/stream/LongPipeline$6$1FlatMap;, "Ljava/util/stream/LongPipeline$6$1FlatMap;"
    iget-object v0, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    const-wide/16 v1, -0x1

    invoke-interface {v0, v1, v2}, Ljava/util/stream/Sink;->begin(J)V

    return-void
.end method

.method public blacklist cancellationRequested()Z
    .registers 3

    .line 323
    .local p0, "this":Ljava/util/stream/LongPipeline$6$1FlatMap;, "Ljava/util/stream/LongPipeline$6$1FlatMap;"
    iget-boolean v0, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->cancel:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->cancel:Z

    iget-object v1, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v1}, Ljava/util/stream/Sink;->cancellationRequested()Z

    move-result v1

    or-int/2addr v0, v1

    iput-boolean v0, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->cancel:Z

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

    .line 307
    .local p0, "this":Ljava/util/stream/LongPipeline$6$1FlatMap;, "Ljava/util/stream/LongPipeline$6$1FlatMap;"
    iget-object v0, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v0}, Ljava/util/stream/Sink;->end()V

    return-void
.end method

.method public whitelist test-api test(J)Z
    .registers 5
    .param p1, "output"    # J

    .line 328
    .local p0, "this":Ljava/util/stream/LongPipeline$6$1FlatMap;, "Ljava/util/stream/LongPipeline$6$1FlatMap;"
    iget-boolean v0, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->cancel:Z

    if-nez v0, :cond_17

    .line 329
    iget-object v0, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v0, p1, p2}, Ljava/util/stream/Sink;->accept(J)V

    .line 330
    iget-boolean v0, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->cancel:Z

    iget-object v1, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v1}, Ljava/util/stream/Sink;->cancellationRequested()Z

    move-result v1

    or-int/2addr v0, v1

    iput-boolean v0, p0, Ljava/util/stream/LongPipeline$6$1FlatMap;->cancel:Z

    xor-int/lit8 v0, v0, 0x1

    return v0

    .line 332
    :cond_17
    const/4 v0, 0x0

    return v0
.end method
