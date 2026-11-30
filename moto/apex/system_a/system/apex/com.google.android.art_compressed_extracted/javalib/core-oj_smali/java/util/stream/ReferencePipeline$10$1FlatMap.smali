.class final Ljava/util/stream/ReferencePipeline$10$1FlatMap;
.super Ljava/lang/Object;
.source "ReferencePipeline.java"

# interfaces
.implements Ljava/util/stream/Sink;
.implements Ljava/util/function/LongPredicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/ReferencePipeline$10;->opWrapSink(ILjava/util/stream/Sink;)Ljava/util/stream/Sink;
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
        "Ljava/util/function/LongPredicate;"
    }
.end annotation


# instance fields
.field blacklist cancel:Z

.field final synthetic blacklist this$1:Ljava/util/stream/ReferencePipeline$10;

.field final synthetic blacklist val$fastPath:Ljava/util/function/LongConsumer;

.field final synthetic blacklist val$sink:Ljava/util/stream/Sink;


# direct methods
.method constructor blacklist <init>(Ljava/util/stream/ReferencePipeline$10;Ljava/util/stream/Sink;Ljava/util/function/LongConsumer;)V
    .registers 4
    .param p1, "this$1"    # Ljava/util/stream/ReferencePipeline$10;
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

    .line 454
    .local p0, "this":Ljava/util/stream/ReferencePipeline$10$1FlatMap;, "Ljava/util/stream/ReferencePipeline$10$1FlatMap;"
    iput-object p1, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->this$1:Ljava/util/stream/ReferencePipeline$10;

    iput-object p2, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    iput-object p3, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->val$fastPath:Ljava/util/function/LongConsumer;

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

    .line 462
    .local p0, "this":Ljava/util/stream/ReferencePipeline$10$1FlatMap;, "Ljava/util/stream/ReferencePipeline$10$1FlatMap;"
    .local p1, "e":Ljava/lang/Object;, "TP_OUT;"
    iget-object v0, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->this$1:Ljava/util/stream/ReferencePipeline$10;

    iget-object v0, v0, Ljava/util/stream/ReferencePipeline$10;->val$mapper:Ljava/util/function/Function;

    invoke-interface {v0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/stream/LongStream;

    .line 463
    .local v0, "result":Ljava/util/stream/LongStream;
    if-eqz v0, :cond_2d

    .line 464
    :try_start_c
    iget-object v1, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->val$fastPath:Ljava/util/function/LongConsumer;

    if-nez v1, :cond_1a

    .line 465
    invoke-interface {v0}, Ljava/util/stream/LongStream;->sequential()Ljava/util/stream/LongStream;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/stream/LongStream;->allMatch(Ljava/util/function/LongPredicate;)Z

    goto :goto_2d

    .line 462
    :catchall_18
    move-exception v1

    goto :goto_24

    .line 467
    :cond_1a
    invoke-interface {v0}, Ljava/util/stream/LongStream;->sequential()Ljava/util/stream/LongStream;

    move-result-object v1

    iget-object v2, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->val$fastPath:Ljava/util/function/LongConsumer;

    invoke-interface {v1, v2}, Ljava/util/stream/LongStream;->forEach(Ljava/util/function/LongConsumer;)V
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_18

    goto :goto_2d

    .line 462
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

    .line 469
    :cond_2d
    :goto_2d
    if-eqz v0, :cond_32

    invoke-interface {v0}, Ljava/util/stream/BaseStream;->close()V

    .line 470
    .end local v0    # "result":Ljava/util/stream/LongStream;
    :cond_32
    return-void
.end method

.method public blacklist begin(J)V
    .registers 6
    .param p1, "size"    # J

    .line 457
    .local p0, "this":Ljava/util/stream/ReferencePipeline$10$1FlatMap;, "Ljava/util/stream/ReferencePipeline$10$1FlatMap;"
    iget-object v0, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    const-wide/16 v1, -0x1

    invoke-interface {v0, v1, v2}, Ljava/util/stream/Sink;->begin(J)V

    return-void
.end method

.method public blacklist cancellationRequested()Z
    .registers 3

    .line 474
    .local p0, "this":Ljava/util/stream/ReferencePipeline$10$1FlatMap;, "Ljava/util/stream/ReferencePipeline$10$1FlatMap;"
    iget-boolean v0, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->cancel:Z

    if-nez v0, :cond_11

    iget-boolean v0, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->cancel:Z

    iget-object v1, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v1}, Ljava/util/stream/Sink;->cancellationRequested()Z

    move-result v1

    or-int/2addr v0, v1

    iput-boolean v0, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->cancel:Z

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

    .line 458
    .local p0, "this":Ljava/util/stream/ReferencePipeline$10$1FlatMap;, "Ljava/util/stream/ReferencePipeline$10$1FlatMap;"
    iget-object v0, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v0}, Ljava/util/stream/Sink;->end()V

    return-void
.end method

.method public whitelist test-api test(J)Z
    .registers 5
    .param p1, "output"    # J

    .line 479
    .local p0, "this":Ljava/util/stream/ReferencePipeline$10$1FlatMap;, "Ljava/util/stream/ReferencePipeline$10$1FlatMap;"
    iget-boolean v0, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->cancel:Z

    if-nez v0, :cond_17

    .line 480
    iget-object v0, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v0, p1, p2}, Ljava/util/stream/Sink;->accept(J)V

    .line 481
    iget-boolean v0, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->cancel:Z

    iget-object v1, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->val$sink:Ljava/util/stream/Sink;

    invoke-interface {v1}, Ljava/util/stream/Sink;->cancellationRequested()Z

    move-result v1

    or-int/2addr v0, v1

    iput-boolean v0, p0, Ljava/util/stream/ReferencePipeline$10$1FlatMap;->cancel:Z

    xor-int/lit8 v0, v0, 0x1

    return v0

    .line 483
    :cond_17
    const/4 v0, 0x0

    return v0
.end method
