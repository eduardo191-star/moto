.class Ljava/util/stream/LongPipeline$6;
.super Ljava/util/stream/LongPipeline$StatelessOp;
.source "LongPipeline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/LongPipeline;->flatMap(Ljava/util/function/LongFunction;)Ljava/util/stream/LongStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/stream/LongPipeline$StatelessOp<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic blacklist val$mapper:Ljava/util/function/LongFunction;


# direct methods
.method constructor blacklist <init>(Ljava/util/stream/LongPipeline;Ljava/util/stream/AbstractPipeline;Ljava/util/stream/StreamShape;ILjava/util/function/LongFunction;)V
    .registers 6
    .param p1, "this$0"    # Ljava/util/stream/LongPipeline;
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

    .line 293
    .local p0, "this":Ljava/util/stream/LongPipeline$6;, "Ljava/util/stream/LongPipeline$6;"
    .local p2, "upstream":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*Ljava/lang/Long;*>;"
    iput-object p5, p0, Ljava/util/stream/LongPipeline$6;->val$mapper:Ljava/util/function/LongFunction;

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
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 298
    .local p0, "this":Ljava/util/stream/LongPipeline$6;, "Ljava/util/stream/LongPipeline$6;"
    .local p2, "sink":Ljava/util/stream/Sink;, "Ljava/util/stream/Sink<Ljava/lang/Long;>;"
    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->isShortCircuitingPipeline()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 299
    const/4 v0, 0x0

    goto :goto_18

    .line 300
    :cond_8
    instance-of v0, p2, Ljava/util/function/LongConsumer;

    if-eqz v0, :cond_10

    move-object v0, p2

    check-cast v0, Ljava/util/function/LongConsumer;

    .line 301
    .local v0, "lc":Ljava/util/function/LongConsumer;
    goto :goto_18

    .line 302
    .end local v0    # "lc":Ljava/util/function/LongConsumer;
    :cond_10
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/stream/LongPipeline$$ExternalSyntheticLambda12;

    invoke-direct {v0, p2}, Ljava/util/stream/LongPipeline$$ExternalSyntheticLambda12;-><init>(Ljava/util/stream/Sink;)V

    :goto_18
    nop

    .line 336
    .local v0, "fastPath":Ljava/util/function/LongConsumer;
    new-instance v1, Ljava/util/stream/LongPipeline$6$1FlatMap;

    invoke-direct {v1, p0, p2, v0}, Ljava/util/stream/LongPipeline$6$1FlatMap;-><init>(Ljava/util/stream/LongPipeline$6;Ljava/util/stream/Sink;Ljava/util/function/LongConsumer;)V

    return-object v1
.end method
