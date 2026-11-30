.class Ljava/util/stream/ReferencePipeline$10;
.super Ljava/util/stream/LongPipeline$StatelessOp;
.source "ReferencePipeline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/ReferencePipeline;->flatMapToLong(Ljava/util/function/Function;)Ljava/util/stream/LongStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/stream/LongPipeline$StatelessOp<",
        "TP_OUT;>;"
    }
.end annotation


# instance fields
.field final synthetic blacklist val$mapper:Ljava/util/function/Function;


# direct methods
.method constructor blacklist <init>(Ljava/util/stream/ReferencePipeline;Ljava/util/stream/AbstractPipeline;Ljava/util/stream/StreamShape;ILjava/util/function/Function;)V
    .registers 6
    .param p1, "this$0"    # Ljava/util/stream/ReferencePipeline;
    .param p3, "inputShape"    # Ljava/util/stream/StreamShape;
    .param p4, "opFlags"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 444
    .local p0, "this":Ljava/util/stream/ReferencePipeline$10;, "Ljava/util/stream/ReferencePipeline$10;"
    .local p2, "upstream":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TP_OUT;*>;"
    iput-object p5, p0, Ljava/util/stream/ReferencePipeline$10;->val$mapper:Ljava/util/function/Function;

    invoke-direct {p0, p2, p3, p4}, Ljava/util/stream/LongPipeline$StatelessOp;-><init>(Ljava/util/stream/AbstractPipeline;Ljava/util/stream/StreamShape;I)V

    return-void
.end method


# virtual methods
.method public blacklist opWrapSink(ILjava/util/stream/Sink;)Ljava/util/stream/Sink;
    .registers 5
    .param p1, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/stream/Sink<",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/util/stream/Sink<",
            "TP_OUT;>;"
        }
    .end annotation

    .line 449
    .local p0, "this":Ljava/util/stream/ReferencePipeline$10;, "Ljava/util/stream/ReferencePipeline$10;"
    .local p2, "sink":Ljava/util/stream/Sink;, "Ljava/util/stream/Sink<Ljava/lang/Long;>;"
    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->isShortCircuitingPipeline()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 450
    const/4 v0, 0x0

    goto :goto_18

    .line 451
    :cond_8
    instance-of v0, p2, Ljava/util/function/LongConsumer;

    if-eqz v0, :cond_10

    move-object v0, p2

    check-cast v0, Ljava/util/function/LongConsumer;

    .line 452
    .local v0, "lc":Ljava/util/function/LongConsumer;
    goto :goto_18

    .line 453
    .end local v0    # "lc":Ljava/util/function/LongConsumer;
    :cond_10
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/stream/LongPipeline$$ExternalSyntheticLambda12;

    invoke-direct {v0, p2}, Ljava/util/stream/LongPipeline$$ExternalSyntheticLambda12;-><init>(Ljava/util/stream/Sink;)V

    :goto_18
    nop

    .line 487
    .local v0, "fastPath":Ljava/util/function/LongConsumer;
    new-instance v1, Ljava/util/stream/ReferencePipeline$10$1FlatMap;

    invoke-direct {v1, p0, p2, v0}, Ljava/util/stream/ReferencePipeline$10$1FlatMap;-><init>(Ljava/util/stream/ReferencePipeline$10;Ljava/util/stream/Sink;Ljava/util/function/LongConsumer;)V

    return-object v1
.end method
