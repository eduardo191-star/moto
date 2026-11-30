.class public abstract Ljava/util/stream/AbstractPipeline;
.super Ljava/util/stream/PipelineHelper;
.source "AbstractPipeline.java"

# interfaces
.implements Ljava/util/stream/BaseStream;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E_IN:",
        "Ljava/lang/Object;",
        "E_OUT:",
        "Ljava/lang/Object;",
        "S::",
        "Ljava/util/stream/BaseStream<",
        "TE_OUT;TS;>;>",
        "Ljava/util/stream/PipelineHelper<",
        "TE_OUT;>;",
        "Ljava/util/stream/BaseStream<",
        "TE_OUT;TS;>;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final greylist-max-o MSG_CONSUMED:Ljava/lang/String; = "source already consumed or closed"

.field private static final greylist-max-o MSG_STREAM_LINKED:Ljava/lang/String; = "stream has already been operated upon or closed"


# instance fields
.field private greylist-max-o combinedFlags:I

.field private greylist-max-o depth:I

.field private greylist-max-o linkedOrConsumed:Z

.field private greylist-max-o nextStage:Ljava/util/stream/AbstractPipeline;

.field private greylist-max-o parallel:Z

.field protected final greylist-max-o previousStage:Ljava/util/stream/AbstractPipeline;

.field private greylist-max-o sourceCloseAction:Ljava/lang/Runnable;

.field protected final greylist-max-o sourceOrOpFlags:I

.field private greylist-max-o sourceSpliterator:Ljava/util/Spliterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Spliterator<",
            "*>;"
        }
    .end annotation
.end field

.field private final greylist-max-o sourceStage:Ljava/util/stream/AbstractPipeline;

.field private greylist-max-o sourceSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "+",
            "Ljava/util/Spliterator<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$bo4enYs7Rhw3C7SbbYi4RURgla0(Ljava/util/stream/AbstractPipeline;)Ljava/util/Spliterator;
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/util/stream/AbstractPipeline;->lambda$spliterator$0()Ljava/util/Spliterator;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 74
    return-void
.end method

.method constructor greylist-max-o <init>(Ljava/util/Spliterator;IZ)V
    .registers 6
    .param p2, "sourceFlags"    # I
    .param p3, "parallel"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Spliterator<",
            "*>;IZ)V"
        }
    .end annotation

    .line 177
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "source":Ljava/util/Spliterator;, "Ljava/util/Spliterator<*>;"
    invoke-direct {p0}, Ljava/util/stream/PipelineHelper;-><init>()V

    .line 178
    const/4 v0, 0x0

    iput-object v0, p0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    .line 179
    iput-object p1, p0, Ljava/util/stream/AbstractPipeline;->sourceSpliterator:Ljava/util/Spliterator;

    .line 180
    iput-object p0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    .line 181
    sget v0, Ljava/util/stream/StreamOpFlag;->STREAM_MASK:I

    and-int/2addr v0, p2

    iput v0, p0, Ljava/util/stream/AbstractPipeline;->sourceOrOpFlags:I

    .line 184
    iget v0, p0, Ljava/util/stream/AbstractPipeline;->sourceOrOpFlags:I

    shl-int/lit8 v0, v0, 0x1

    not-int v0, v0

    sget v1, Ljava/util/stream/StreamOpFlag;->INITIAL_OPS_VALUE:I

    and-int/2addr v0, v1

    iput v0, p0, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    .line 185
    const/4 v0, 0x0

    iput v0, p0, Ljava/util/stream/AbstractPipeline;->depth:I

    .line 186
    iput-boolean p3, p0, Ljava/util/stream/AbstractPipeline;->parallel:Z

    .line 187
    return-void
.end method

.method constructor greylist-max-o <init>(Ljava/util/function/Supplier;IZ)V
    .registers 6
    .param p2, "sourceFlags"    # I
    .param p3, "parallel"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "+",
            "Ljava/util/Spliterator<",
            "*>;>;IZ)V"
        }
    .end annotation

    .line 156
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "source":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<+Ljava/util/Spliterator<*>;>;"
    invoke-direct {p0}, Ljava/util/stream/PipelineHelper;-><init>()V

    .line 157
    const/4 v0, 0x0

    iput-object v0, p0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    .line 158
    iput-object p1, p0, Ljava/util/stream/AbstractPipeline;->sourceSupplier:Ljava/util/function/Supplier;

    .line 159
    iput-object p0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    .line 160
    sget v0, Ljava/util/stream/StreamOpFlag;->STREAM_MASK:I

    and-int/2addr v0, p2

    iput v0, p0, Ljava/util/stream/AbstractPipeline;->sourceOrOpFlags:I

    .line 163
    iget v0, p0, Ljava/util/stream/AbstractPipeline;->sourceOrOpFlags:I

    shl-int/lit8 v0, v0, 0x1

    not-int v0, v0

    sget v1, Ljava/util/stream/StreamOpFlag;->INITIAL_OPS_VALUE:I

    and-int/2addr v0, v1

    iput v0, p0, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    .line 164
    const/4 v0, 0x0

    iput v0, p0, Ljava/util/stream/AbstractPipeline;->depth:I

    .line 165
    iput-boolean p3, p0, Ljava/util/stream/AbstractPipeline;->parallel:Z

    .line 166
    return-void
.end method

.method constructor greylist-max-o <init>(Ljava/util/stream/AbstractPipeline;I)V
    .registers 5
    .param p2, "opFlags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/AbstractPipeline<",
            "*TE_IN;*>;I)V"
        }
    .end annotation

    .line 201
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "previousStage":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TE_IN;*>;"
    invoke-direct {p0}, Ljava/util/stream/PipelineHelper;-><init>()V

    .line 202
    iget-boolean v0, p1, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    if-nez v0, :cond_25

    .line 204
    const/4 v0, 0x1

    iput-boolean v0, p1, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    .line 205
    iput-object p0, p1, Ljava/util/stream/AbstractPipeline;->nextStage:Ljava/util/stream/AbstractPipeline;

    .line 207
    iput-object p1, p0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    .line 208
    sget v1, Ljava/util/stream/StreamOpFlag;->OP_MASK:I

    and-int/2addr v1, p2

    iput v1, p0, Ljava/util/stream/AbstractPipeline;->sourceOrOpFlags:I

    .line 209
    iget v1, p1, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    invoke-static {p2, v1}, Ljava/util/stream/StreamOpFlag;->combineOpFlags(II)I

    move-result v1

    iput v1, p0, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    .line 210
    iget-object v1, p1, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iput-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    .line 211
    iget v1, p1, Ljava/util/stream/AbstractPipeline;->depth:I

    add-int/2addr v1, v0

    iput v1, p0, Ljava/util/stream/AbstractPipeline;->depth:I

    .line 212
    return-void

    .line 203
    :cond_25
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "stream has already been operated upon or closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected constructor blacklist <init>(Ljava/util/stream/AbstractPipeline;Ljava/util/stream/AbstractPipeline;I)V
    .registers 6
    .param p3, "opFlags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/stream/AbstractPipeline<",
            "*TE_IN;*>;",
            "Ljava/util/stream/AbstractPipeline<",
            "*TE_IN;*>;I)V"
        }
    .end annotation

    .line 225
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "previousPreviousStage":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TE_IN;*>;"
    .local p2, "previousStage":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TE_IN;*>;"
    invoke-direct {p0}, Ljava/util/stream/PipelineHelper;-><init>()V

    .line 226
    iget-boolean v0, p2, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    if-nez v0, :cond_31

    iget-boolean v0, p1, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    if-eqz v0, :cond_31

    iget-object v0, p1, Ljava/util/stream/AbstractPipeline;->nextStage:Ljava/util/stream/AbstractPipeline;

    if-ne v0, p2, :cond_31

    iget-object v0, p2, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    if-ne v0, p1, :cond_31

    .line 229
    const/4 v0, 0x1

    iput-boolean v0, p2, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    .line 231
    iput-object p0, p1, Ljava/util/stream/AbstractPipeline;->nextStage:Ljava/util/stream/AbstractPipeline;

    .line 233
    iput-object p1, p0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    .line 234
    sget v1, Ljava/util/stream/StreamOpFlag;->OP_MASK:I

    and-int/2addr v1, p3

    iput v1, p0, Ljava/util/stream/AbstractPipeline;->sourceOrOpFlags:I

    .line 235
    iget v1, p1, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    invoke-static {p3, v1}, Ljava/util/stream/StreamOpFlag;->combineOpFlags(II)I

    move-result v1

    iput v1, p0, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    .line 236
    iget-object v1, p1, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iput-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    .line 237
    iget v1, p1, Ljava/util/stream/AbstractPipeline;->depth:I

    add-int/2addr v1, v0

    iput v1, p0, Ljava/util/stream/AbstractPipeline;->depth:I

    .line 238
    return-void

    .line 227
    :cond_31
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "stream has already been operated upon or closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private synthetic blacklist lambda$spliterator$0()Ljava/util/Spliterator;
    .registers 2

    .line 402
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/stream/AbstractPipeline;->sourceSpliterator(I)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$wrapSpliterator$1(Ljava/util/Spliterator;)Ljava/util/Spliterator;
    .registers 1
    .param p0, "sourceSpliterator"    # Ljava/util/Spliterator;

    .line 626
    return-object p0
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 4

    .line 352
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    .line 353
    const/4 v0, 0x0

    iput-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceSupplier:Ljava/util/function/Supplier;

    .line 354
    iput-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceSpliterator:Ljava/util/Spliterator;

    .line 355
    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v1, v1, Ljava/util/stream/AbstractPipeline;->sourceCloseAction:Ljava/lang/Runnable;

    .line 356
    .local v1, "closeAction":Ljava/lang/Runnable;
    if-eqz v1, :cond_15

    .line 357
    iget-object v2, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iput-object v0, v2, Ljava/util/stream/AbstractPipeline;->sourceCloseAction:Ljava/lang/Runnable;

    .line 358
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 360
    :cond_15
    return-void
.end method

.method final greylist-max-o copyInto(Ljava/util/stream/Sink;Ljava/util/Spliterator;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Sink<",
            "TP_IN;>;",
            "Ljava/util/Spliterator<",
            "TP_IN;>;)V"
        }
    .end annotation

    .line 570
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "wrappedSink":Ljava/util/stream/Sink;, "Ljava/util/stream/Sink<TP_IN;>;"
    .local p2, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 572
    sget-object v0, Ljava/util/stream/StreamOpFlag;->SHORT_CIRCUIT:Ljava/util/stream/StreamOpFlag;

    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->getStreamAndOpFlags()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/stream/StreamOpFlag;->isKnown(I)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 573
    invoke-interface {p2}, Ljava/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Ljava/util/stream/Sink;->begin(J)V

    .line 574
    invoke-interface {p2, p1}, Ljava/util/Spliterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    .line 575
    invoke-interface {p1}, Ljava/util/stream/Sink;->end()V

    goto :goto_20

    .line 578
    :cond_1d
    invoke-virtual {p0, p1, p2}, Ljava/util/stream/AbstractPipeline;->copyIntoWithCancel(Ljava/util/stream/Sink;Ljava/util/Spliterator;)Z

    .line 580
    :goto_20
    return-void
.end method

.method final blacklist copyIntoWithCancel(Ljava/util/stream/Sink;Ljava/util/Spliterator;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Sink<",
            "TP_IN;>;",
            "Ljava/util/Spliterator<",
            "TP_IN;>;)Z"
        }
    .end annotation

    .line 586
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "wrappedSink":Ljava/util/stream/Sink;, "Ljava/util/stream/Sink<TP_IN;>;"
    .local p2, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    move-object v0, p0

    .line 587
    .local v0, "p":Ljava/util/stream/AbstractPipeline;
    :goto_1
    iget v1, v0, Ljava/util/stream/AbstractPipeline;->depth:I

    if-lez v1, :cond_8

    .line 588
    iget-object v0, v0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    goto :goto_1

    .line 591
    :cond_8
    invoke-interface {p2}, Ljava/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide v1

    invoke-interface {p1, v1, v2}, Ljava/util/stream/Sink;->begin(J)V

    .line 592
    invoke-virtual {v0, p2, p1}, Ljava/util/stream/AbstractPipeline;->forEachWithCancel(Ljava/util/Spliterator;Ljava/util/stream/Sink;)Z

    move-result v1

    .line 593
    .local v1, "cancelled":Z
    invoke-interface {p1}, Ljava/util/stream/Sink;->end()V

    .line 594
    return v1
.end method

.method final greylist-max-o evaluate(Ljava/util/stream/TerminalOp;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/TerminalOp<",
            "TE_OUT;TR;>;)TR;"
        }
    .end annotation

    .line 260
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "terminalOp":Ljava/util/stream/TerminalOp;, "Ljava/util/stream/TerminalOp<TE_OUT;TR;>;"
    nop

    .line 261
    iget-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    if-nez v0, :cond_28

    .line 263
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    .line 265
    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->isParallel()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 266
    invoke-interface {p1}, Ljava/util/stream/TerminalOp;->getOpFlags()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/util/stream/AbstractPipeline;->sourceSpliterator(I)Ljava/util/Spliterator;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Ljava/util/stream/TerminalOp;->evaluateParallel(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_27

    .line 267
    :cond_1b
    invoke-interface {p1}, Ljava/util/stream/TerminalOp;->getOpFlags()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/util/stream/AbstractPipeline;->sourceSpliterator(I)Ljava/util/Spliterator;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Ljava/util/stream/TerminalOp;->evaluateSequential(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;)Ljava/lang/Object;

    move-result-object v0

    .line 265
    :goto_27
    return-object v0

    .line 262
    :cond_28
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "stream has already been operated upon or closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final greylist-max-o evaluate(Ljava/util/Spliterator;ZLjava/util/function/IntFunction;)Ljava/util/stream/Node;
    .registers 6
    .param p2, "flatten"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Spliterator<",
            "TP_IN;>;Z",
            "Ljava/util/function/IntFunction<",
            "[TE_OUT;>;)",
            "Ljava/util/stream/Node<",
            "TE_OUT;>;"
        }
    .end annotation

    .line 635
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    .local p3, "generator":Ljava/util/function/IntFunction;, "Ljava/util/function/IntFunction<[TE_OUT;>;"
    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->isParallel()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 637
    invoke-virtual {p0, p0, p1, p2, p3}, Ljava/util/stream/AbstractPipeline;->evaluateToNode(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;ZLjava/util/function/IntFunction;)Ljava/util/stream/Node;

    move-result-object v0

    return-object v0

    .line 640
    :cond_b
    nop

    .line 641
    invoke-virtual {p0, p1}, Ljava/util/stream/AbstractPipeline;->exactOutputSizeIfKnown(Ljava/util/Spliterator;)J

    move-result-wide v0

    .line 640
    invoke-virtual {p0, v0, v1, p3}, Ljava/util/stream/AbstractPipeline;->makeNodeBuilder(JLjava/util/function/IntFunction;)Ljava/util/stream/Node$Builder;

    move-result-object v0

    .line 642
    .local v0, "nb":Ljava/util/stream/Node$Builder;, "Ljava/util/stream/Node$Builder<TE_OUT;>;"
    invoke-virtual {p0, v0, p1}, Ljava/util/stream/AbstractPipeline;->wrapAndCopyInto(Ljava/util/stream/Sink;Ljava/util/Spliterator;)Ljava/util/stream/Sink;

    move-result-object v1

    check-cast v1, Ljava/util/stream/Node$Builder;

    invoke-interface {v1}, Ljava/util/stream/Node$Builder;->build()Ljava/util/stream/Node;

    move-result-object v1

    return-object v1
.end method

.method public final greylist-max-o evaluateToArrayNode(Ljava/util/function/IntFunction;)Ljava/util/stream/Node;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/IntFunction<",
            "[TE_OUT;>;)",
            "Ljava/util/stream/Node<",
            "TE_OUT;>;"
        }
    .end annotation

    .line 279
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "generator":Ljava/util/function/IntFunction;, "Ljava/util/function/IntFunction<[TE_OUT;>;"
    iget-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    if-nez v0, :cond_30

    .line 281
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    .line 285
    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->isParallel()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_27

    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    if-eqz v1, :cond_27

    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->opIsStateful()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 290
    iput v2, p0, Ljava/util/stream/AbstractPipeline;->depth:I

    .line 291
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    invoke-virtual {v1, v2}, Ljava/util/stream/AbstractPipeline;->sourceSpliterator(I)Ljava/util/Spliterator;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Ljava/util/stream/AbstractPipeline;->opEvaluateParallel(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;Ljava/util/function/IntFunction;)Ljava/util/stream/Node;

    move-result-object v0

    return-object v0

    .line 294
    :cond_27
    invoke-virtual {p0, v2}, Ljava/util/stream/AbstractPipeline;->sourceSpliterator(I)Ljava/util/Spliterator;

    move-result-object v1

    invoke-virtual {p0, v1, v0, p1}, Ljava/util/stream/AbstractPipeline;->evaluate(Ljava/util/Spliterator;ZLjava/util/function/IntFunction;)Ljava/util/stream/Node;

    move-result-object v0

    return-object v0

    .line 280
    :cond_30
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "stream has already been operated upon or closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract greylist-max-o evaluateToNode(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;ZLjava/util/function/IntFunction;)Ljava/util/stream/Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/PipelineHelper<",
            "TE_OUT;>;",
            "Ljava/util/Spliterator<",
            "TP_IN;>;Z",
            "Ljava/util/function/IntFunction<",
            "[TE_OUT;>;)",
            "Ljava/util/stream/Node<",
            "TE_OUT;>;"
        }
    .end annotation
.end method

.method blacklist exactOutputSize(J)J
    .registers 3
    .param p1, "previousSize"    # J

    .line 559
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    return-wide p1
.end method

.method final greylist-max-o exactOutputSizeIfKnown(Ljava/util/Spliterator;)J
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Spliterator<",
            "TP_IN;>;)J"
        }
    .end annotation

    .line 534
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->getStreamAndOpFlags()I

    move-result v0

    .line 535
    .local v0, "flags":I
    sget-object v1, Ljava/util/stream/StreamOpFlag;->SIZED:Ljava/util/stream/StreamOpFlag;

    invoke-virtual {v1, v0}, Ljava/util/stream/StreamOpFlag;->isKnown(I)Z

    move-result v1

    const-wide/16 v2, -0x1

    if-eqz v1, :cond_13

    invoke-interface {p1}, Ljava/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide v4

    goto :goto_14

    :cond_13
    move-wide v4, v2

    .line 543
    .local v4, "size":J
    :goto_14
    cmp-long v1, v4, v2

    if-eqz v1, :cond_33

    sget-object v1, Ljava/util/stream/StreamOpFlag;->SIZE_ADJUSTING:Ljava/util/stream/StreamOpFlag;

    invoke-virtual {v1, v0}, Ljava/util/stream/StreamOpFlag;->isKnown(I)Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->isParallel()Z

    move-result v1

    if-nez v1, :cond_33

    .line 545
    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v1, v1, Ljava/util/stream/AbstractPipeline;->nextStage:Ljava/util/stream/AbstractPipeline;

    .local v1, "stage":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<***>;"
    :goto_2a
    if-eqz v1, :cond_33

    .line 546
    invoke-virtual {v1, v4, v5}, Ljava/util/stream/AbstractPipeline;->exactOutputSize(J)J

    move-result-wide v4

    .line 545
    iget-object v1, v1, Ljava/util/stream/AbstractPipeline;->nextStage:Ljava/util/stream/AbstractPipeline;

    goto :goto_2a

    .line 549
    .end local v1    # "stage":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<***>;"
    :cond_33
    return-wide v4
.end method

.method public abstract blacklist forEachWithCancel(Ljava/util/Spliterator;Ljava/util/stream/Sink;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Spliterator<",
            "TE_OUT;>;",
            "Ljava/util/stream/Sink<",
            "TE_OUT;>;)Z"
        }
    .end annotation
.end method

.method public abstract greylist-max-o getOutputShape()Ljava/util/stream/StreamShape;
.end method

.method final greylist-max-o getSourceShape()Ljava/util/stream/StreamShape;
    .registers 3

    .line 525
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    move-object v0, p0

    .line 526
    .local v0, "p":Ljava/util/stream/AbstractPipeline;
    :goto_1
    iget v1, v0, Ljava/util/stream/AbstractPipeline;->depth:I

    if-lez v1, :cond_8

    .line 527
    iget-object v0, v0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    goto :goto_1

    .line 529
    :cond_8
    invoke-virtual {v0}, Ljava/util/stream/AbstractPipeline;->getOutputShape()Ljava/util/stream/StreamShape;

    move-result-object v1

    return-object v1
.end method

.method public final greylist-max-o getStreamAndOpFlags()I
    .registers 2

    .line 600
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    iget v0, p0, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    return v0
.end method

.method public final greylist-max-o getStreamFlags()I
    .registers 2

    .line 422
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    iget v0, p0, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    invoke-static {v0}, Ljava/util/stream/StreamOpFlag;->toStreamFlags(I)I

    move-result v0

    return v0
.end method

.method protected final blacklist hasAnyStateful()Z
    .registers 4

    .line 432
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    const/4 v0, 0x0

    .line 433
    .local v0, "result":Z
    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v1, v1, Ljava/util/stream/AbstractPipeline;->nextStage:Ljava/util/stream/AbstractPipeline;

    .line 434
    .local v1, "u":Ljava/util/stream/AbstractPipeline;
    :goto_5
    if-eqz v1, :cond_13

    invoke-virtual {v1}, Ljava/util/stream/AbstractPipeline;->opIsStateful()Z

    move-result v2

    move v0, v2

    if-nez v2, :cond_13

    if-eq v1, p0, :cond_13

    .line 435
    iget-object v1, v1, Ljava/util/stream/AbstractPipeline;->nextStage:Ljava/util/stream/AbstractPipeline;

    goto :goto_5

    .line 437
    .end local v1    # "u":Ljava/util/stream/AbstractPipeline;
    :cond_13
    return v0
.end method

.method final greylist-max-o isOrdered()Z
    .registers 3

    .line 604
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    sget-object v0, Ljava/util/stream/StreamOpFlag;->ORDERED:Ljava/util/stream/StreamOpFlag;

    iget v1, p0, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    invoke-virtual {v0, v1}, Ljava/util/stream/StreamOpFlag;->isKnown(I)Z

    move-result v0

    return v0
.end method

.method public final whitelist test-api isParallel()Z
    .registers 2

    .line 408
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-boolean v0, v0, Ljava/util/stream/AbstractPipeline;->parallel:Z

    return v0
.end method

.method protected final blacklist isShortCircuitingPipeline()Z
    .registers 4

    .line 447
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v0, v0, Ljava/util/stream/AbstractPipeline;->nextStage:Ljava/util/stream/AbstractPipeline;

    .local v0, "u":Ljava/util/stream/AbstractPipeline;
    :goto_4
    if-eqz v0, :cond_15

    .line 448
    sget-object v1, Ljava/util/stream/StreamOpFlag;->SHORT_CIRCUIT:Ljava/util/stream/StreamOpFlag;

    iget v2, v0, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    invoke-virtual {v1, v2}, Ljava/util/stream/StreamOpFlag;->isKnown(I)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 449
    const/4 v1, 0x1

    return v1

    .line 447
    :cond_12
    iget-object v0, v0, Ljava/util/stream/AbstractPipeline;->nextStage:Ljava/util/stream/AbstractPipeline;

    goto :goto_4

    :cond_15
    nop

    .line 451
    .end local v0    # "u":Ljava/util/stream/AbstractPipeline;
    const/4 v0, 0x0

    return v0
.end method

.method public abstract greylist-max-o lazySpliterator(Ljava/util/function/Supplier;)Ljava/util/Spliterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "+",
            "Ljava/util/Spliterator<",
            "TE_OUT;>;>;)",
            "Ljava/util/Spliterator<",
            "TE_OUT;>;"
        }
    .end annotation
.end method

.method protected blacklist linkOrConsume()V
    .registers 3

    .line 245
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    iget-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    if-nez v0, :cond_8

    .line 247
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    .line 248
    return-void

    .line 246
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "stream has already been operated upon or closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract greylist-max-o makeNodeBuilder(JLjava/util/function/IntFunction;)Ljava/util/stream/Node$Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/function/IntFunction<",
            "[TE_OUT;>;)",
            "Ljava/util/stream/Node$Builder<",
            "TE_OUT;>;"
        }
    .end annotation
.end method

.method public whitelist test-api onClose(Ljava/lang/Runnable;)Ljava/util/stream/BaseStream;
    .registers 5
    .param p1, "closeHandler"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            ")TS;"
        }
    .end annotation

    .line 365
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    iget-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    if-nez v0, :cond_18

    .line 367
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v0, v0, Ljava/util/stream/AbstractPipeline;->sourceCloseAction:Ljava/lang/Runnable;

    .line 369
    .local v0, "existingHandler":Ljava/lang/Runnable;
    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    .line 370
    if-nez v0, :cond_11

    .line 371
    move-object v2, p1

    goto :goto_15

    .line 372
    :cond_11
    invoke-static {v0, p1}, Ljava/util/stream/Streams;->composeWithExceptions(Ljava/lang/Runnable;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v2

    :goto_15
    iput-object v2, v1, Ljava/util/stream/AbstractPipeline;->sourceCloseAction:Ljava/lang/Runnable;

    .line 373
    return-object p0

    .line 366
    .end local v0    # "existingHandler":Ljava/lang/Runnable;
    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "stream has already been operated upon or closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-o opEvaluateParallel(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;Ljava/util/function/IntFunction;)Ljava/util/stream/Node;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/PipelineHelper<",
            "TE_OUT;>;",
            "Ljava/util/Spliterator<",
            "TP_IN;>;",
            "Ljava/util/function/IntFunction<",
            "[TE_OUT;>;)",
            "Ljava/util/stream/Node<",
            "TE_OUT;>;"
        }
    .end annotation

    .line 785
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "helper":Ljava/util/stream/PipelineHelper;, "Ljava/util/stream/PipelineHelper<TE_OUT;>;"
    .local p2, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    .local p3, "generator":Ljava/util/function/IntFunction;, "Ljava/util/function/IntFunction<[TE_OUT;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Parallel evaluation is not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public greylist-max-o opEvaluateParallelLazy(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;)Ljava/util/Spliterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/PipelineHelper<",
            "TE_OUT;>;",
            "Ljava/util/Spliterator<",
            "TP_IN;>;)",
            "Ljava/util/Spliterator<",
            "TE_OUT;>;"
        }
    .end annotation

    .line 811
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "helper":Ljava/util/stream/PipelineHelper;, "Ljava/util/stream/PipelineHelper<TE_OUT;>;"
    .local p2, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    invoke-static {}, Ljava/util/stream/Nodes;->castingArray()Ljava/util/function/IntFunction;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Ljava/util/stream/AbstractPipeline;->opEvaluateParallel(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;Ljava/util/function/IntFunction;)Ljava/util/stream/Node;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Node;->spliterator()Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public abstract greylist-max-o opIsStateful()Z
.end method

.method public abstract greylist-max-o opWrapSink(ILjava/util/stream/Sink;)Ljava/util/stream/Sink;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/stream/Sink<",
            "TE_OUT;>;)",
            "Ljava/util/stream/Sink<",
            "TE_IN;>;"
        }
    .end annotation
.end method

.method public final whitelist test-api parallel()Ljava/util/stream/BaseStream;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TS;"
        }
    .end annotation

    .line 346
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ljava/util/stream/AbstractPipeline;->parallel:Z

    .line 347
    return-object p0
.end method

.method public final whitelist test-api sequential()Ljava/util/stream/BaseStream;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TS;"
        }
    .end annotation

    .line 339
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    const/4 v1, 0x0

    iput-boolean v1, v0, Ljava/util/stream/AbstractPipeline;->parallel:Z

    .line 340
    return-object p0
.end method

.method protected greylist-max-o sourceSpliterator(I)Ljava/util/Spliterator;
    .registers 10
    .param p1, "terminalFlags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Spliterator<",
            "*>;"
        }
    .end annotation

    .line 464
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    const/4 v0, 0x0

    .line 465
    .local v0, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<*>;"
    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v1, v1, Ljava/util/stream/AbstractPipeline;->sourceSpliterator:Ljava/util/Spliterator;

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    .line 466
    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v0, v1, Ljava/util/stream/AbstractPipeline;->sourceSpliterator:Ljava/util/Spliterator;

    .line 467
    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iput-object v2, v1, Ljava/util/stream/AbstractPipeline;->sourceSpliterator:Ljava/util/Spliterator;

    goto :goto_26

    .line 469
    :cond_11
    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v1, v1, Ljava/util/stream/AbstractPipeline;->sourceSupplier:Ljava/util/function/Supplier;

    if-eqz v1, :cond_89

    .line 470
    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v1, v1, Ljava/util/stream/AbstractPipeline;->sourceSupplier:Ljava/util/function/Supplier;

    invoke-interface {v1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v0, v1

    check-cast v0, Ljava/util/Spliterator;

    .line 471
    iget-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iput-object v2, v1, Ljava/util/stream/AbstractPipeline;->sourceSupplier:Ljava/util/function/Supplier;

    .line 477
    :goto_26
    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->isParallel()Z

    move-result v1

    if-eqz v1, :cond_7e

    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->hasAnyStateful()Z

    move-result v1

    if-eqz v1, :cond_7e

    .line 481
    const/4 v1, 0x1

    .line 482
    .local v1, "depth":I
    iget-object v2, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    .local v2, "u":Ljava/util/stream/AbstractPipeline;
    iget-object v3, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v3, v3, Ljava/util/stream/AbstractPipeline;->nextStage:Ljava/util/stream/AbstractPipeline;

    .local v3, "p":Ljava/util/stream/AbstractPipeline;
    move-object v4, p0

    .line 483
    .local v4, "e":Ljava/util/stream/AbstractPipeline;
    :goto_3a
    if-eq v2, v4, :cond_7e

    .line 486
    iget v5, v3, Ljava/util/stream/AbstractPipeline;->sourceOrOpFlags:I

    .line 487
    .local v5, "thisOpFlags":I
    invoke-virtual {v3}, Ljava/util/stream/AbstractPipeline;->opIsStateful()Z

    move-result v6

    if-eqz v6, :cond_6d

    .line 488
    const/4 v1, 0x0

    .line 490
    sget-object v6, Ljava/util/stream/StreamOpFlag;->SHORT_CIRCUIT:Ljava/util/stream/StreamOpFlag;

    invoke-virtual {v6, v5}, Ljava/util/stream/StreamOpFlag;->isKnown(I)Z

    move-result v6

    if-eqz v6, :cond_51

    .line 496
    sget v6, Ljava/util/stream/StreamOpFlag;->IS_SHORT_CIRCUIT:I

    not-int v6, v6

    and-int/2addr v5, v6

    .line 499
    :cond_51
    invoke-virtual {v3, v2, v0}, Ljava/util/stream/AbstractPipeline;->opEvaluateParallelLazy(Ljava/util/stream/PipelineHelper;Ljava/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v0

    .line 503
    const/16 v6, 0x40

    invoke-interface {v0, v6}, Ljava/util/Spliterator;->hasCharacteristics(I)Z

    move-result v6

    if-eqz v6, :cond_65

    .line 504
    sget v6, Ljava/util/stream/StreamOpFlag;->NOT_SIZED:I

    not-int v6, v6

    and-int/2addr v6, v5

    sget v7, Ljava/util/stream/StreamOpFlag;->IS_SIZED:I

    or-int/2addr v6, v7

    goto :goto_6c

    .line 505
    :cond_65
    sget v6, Ljava/util/stream/StreamOpFlag;->IS_SIZED:I

    not-int v6, v6

    and-int/2addr v6, v5

    sget v7, Ljava/util/stream/StreamOpFlag;->NOT_SIZED:I

    or-int/2addr v6, v7

    :goto_6c
    move v5, v6

    .line 507
    :cond_6d
    add-int/lit8 v6, v1, 0x1

    .end local v1    # "depth":I
    .local v6, "depth":I
    iput v1, v3, Ljava/util/stream/AbstractPipeline;->depth:I

    .line 508
    iget v1, v2, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    invoke-static {v5, v1}, Ljava/util/stream/StreamOpFlag;->combineOpFlags(II)I

    move-result v1

    iput v1, v3, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    .line 484
    .end local v5    # "thisOpFlags":I
    move-object v2, v3

    iget-object v3, v3, Ljava/util/stream/AbstractPipeline;->nextStage:Ljava/util/stream/AbstractPipeline;

    move v1, v6

    goto :goto_3a

    .line 512
    .end local v2    # "u":Ljava/util/stream/AbstractPipeline;
    .end local v3    # "p":Ljava/util/stream/AbstractPipeline;
    .end local v4    # "e":Ljava/util/stream/AbstractPipeline;
    .end local v6    # "depth":I
    :cond_7e
    if-eqz p1, :cond_88

    .line 514
    iget v1, p0, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    invoke-static {p1, v1}, Ljava/util/stream/StreamOpFlag;->combineOpFlags(II)I

    move-result v1

    iput v1, p0, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    .line 517
    :cond_88
    return-object v0

    .line 474
    :cond_89
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "source already consumed or closed"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method final greylist-max-o sourceStageSpliterator()Ljava/util/Spliterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Spliterator<",
            "TE_OUT;>;"
        }
    .end annotation

    .line 310
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    if-ne p0, v0, :cond_34

    .line 313
    iget-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    if-nez v0, :cond_2c

    .line 315
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    .line 317
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceSpliterator:Ljava/util/Spliterator;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 319
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceSpliterator:Ljava/util/Spliterator;

    .line 320
    .local v0, "s":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TE_OUT;>;"
    iput-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceSpliterator:Ljava/util/Spliterator;

    .line 321
    return-object v0

    .line 323
    .end local v0    # "s":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TE_OUT;>;"
    :cond_15
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceSupplier:Ljava/util/function/Supplier;

    if-eqz v0, :cond_24

    .line 325
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceSupplier:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Spliterator;

    .line 326
    .restart local v0    # "s":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TE_OUT;>;"
    iput-object v1, p0, Ljava/util/stream/AbstractPipeline;->sourceSupplier:Ljava/util/function/Supplier;

    .line 327
    return-object v0

    .line 330
    .end local v0    # "s":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TE_OUT;>;"
    :cond_24
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "source already consumed or closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 314
    :cond_2c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "stream has already been operated upon or closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 311
    :cond_34
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public whitelist test-api spliterator()Ljava/util/Spliterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Spliterator<",
            "TE_OUT;>;"
        }
    .end annotation

    .line 380
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    iget-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    if-nez v0, :cond_44

    .line 382
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/stream/AbstractPipeline;->linkedOrConsumed:Z

    .line 384
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    if-ne p0, v0, :cond_36

    .line 385
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v0, v0, Ljava/util/stream/AbstractPipeline;->sourceSpliterator:Ljava/util/Spliterator;

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    .line 387
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v0, v0, Ljava/util/stream/AbstractPipeline;->sourceSpliterator:Ljava/util/Spliterator;

    .line 388
    .local v0, "s":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TE_OUT;>;"
    iget-object v2, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iput-object v1, v2, Ljava/util/stream/AbstractPipeline;->sourceSpliterator:Ljava/util/Spliterator;

    .line 389
    return-object v0

    .line 391
    .end local v0    # "s":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TE_OUT;>;"
    :cond_1b
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v0, v0, Ljava/util/stream/AbstractPipeline;->sourceSupplier:Ljava/util/function/Supplier;

    if-eqz v0, :cond_2e

    .line 393
    iget-object v0, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iget-object v0, v0, Ljava/util/stream/AbstractPipeline;->sourceSupplier:Ljava/util/function/Supplier;

    .line 394
    .local v0, "s":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/util/Spliterator<TE_OUT;>;>;"
    iget-object v2, p0, Ljava/util/stream/AbstractPipeline;->sourceStage:Ljava/util/stream/AbstractPipeline;

    iput-object v1, v2, Ljava/util/stream/AbstractPipeline;->sourceSupplier:Ljava/util/function/Supplier;

    .line 395
    invoke-virtual {p0, v0}, Ljava/util/stream/AbstractPipeline;->lazySpliterator(Ljava/util/function/Supplier;)Ljava/util/Spliterator;

    move-result-object v1

    return-object v1

    .line 398
    .end local v0    # "s":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/util/Spliterator<TE_OUT;>;>;"
    :cond_2e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "source already consumed or closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 402
    :cond_36
    new-instance v0, Ljava/util/stream/AbstractPipeline$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Ljava/util/stream/AbstractPipeline$$ExternalSyntheticLambda0;-><init>(Ljava/util/stream/AbstractPipeline;)V

    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->isParallel()Z

    move-result v1

    invoke-virtual {p0, p0, v0, v1}, Ljava/util/stream/AbstractPipeline;->wrap(Ljava/util/stream/PipelineHelper;Ljava/util/function/Supplier;Z)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0

    .line 381
    :cond_44
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "stream has already been operated upon or closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public abstract greylist-max-o wrap(Ljava/util/stream/PipelineHelper;Ljava/util/function/Supplier;Z)Ljava/util/Spliterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/PipelineHelper<",
            "TE_OUT;>;",
            "Ljava/util/function/Supplier<",
            "Ljava/util/Spliterator<",
            "TP_IN;>;>;Z)",
            "Ljava/util/Spliterator<",
            "TE_OUT;>;"
        }
    .end annotation
.end method

.method final greylist-max-o wrapAndCopyInto(Ljava/util/stream/Sink;Ljava/util/Spliterator;)Ljava/util/stream/Sink;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            "S::",
            "Ljava/util/stream/Sink<",
            "TE_OUT;>;>(TS;",
            "Ljava/util/Spliterator<",
            "TP_IN;>;)TS;"
        }
    .end annotation

    .line 564
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "sink":Ljava/util/stream/Sink;, "TS;"
    .local p2, "spliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/util/stream/Sink;

    invoke-virtual {p0, v0}, Ljava/util/stream/AbstractPipeline;->wrapSink(Ljava/util/stream/Sink;)Ljava/util/stream/Sink;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Ljava/util/stream/AbstractPipeline;->copyInto(Ljava/util/stream/Sink;Ljava/util/Spliterator;)V

    .line 565
    return-object p1
.end method

.method public final greylist-max-o wrapSink(Ljava/util/stream/Sink;)Ljava/util/stream/Sink;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/stream/Sink<",
            "TE_OUT;>;)",
            "Ljava/util/stream/Sink<",
            "TP_IN;>;"
        }
    .end annotation

    .line 611
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "sink":Ljava/util/stream/Sink;, "Ljava/util/stream/Sink<TE_OUT;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 613
    move-object v0, p0

    .local v0, "p":Ljava/util/stream/AbstractPipeline;
    :goto_4
    iget v1, v0, Ljava/util/stream/AbstractPipeline;->depth:I

    if-lez v1, :cond_13

    .line 614
    iget-object v1, v0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    iget v1, v1, Ljava/util/stream/AbstractPipeline;->combinedFlags:I

    invoke-virtual {v0, v1, p1}, Ljava/util/stream/AbstractPipeline;->opWrapSink(ILjava/util/stream/Sink;)Ljava/util/stream/Sink;

    move-result-object p1

    .line 613
    iget-object v0, v0, Ljava/util/stream/AbstractPipeline;->previousStage:Ljava/util/stream/AbstractPipeline;

    goto :goto_4

    :cond_13
    nop

    .line 616
    .end local v0    # "p":Ljava/util/stream/AbstractPipeline;
    return-object p1
.end method

.method final greylist-max-o wrapSpliterator(Ljava/util/Spliterator;)Ljava/util/Spliterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<P_IN:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Spliterator<",
            "TP_IN;>;)",
            "Ljava/util/Spliterator<",
            "TE_OUT;>;"
        }
    .end annotation

    .line 622
    .local p0, "this":Ljava/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<TE_IN;TE_OUT;TS;>;"
    .local p1, "sourceSpliterator":Ljava/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    iget v0, p0, Ljava/util/stream/AbstractPipeline;->depth:I

    if-nez v0, :cond_5

    .line 623
    return-object p1

    .line 626
    :cond_5
    new-instance v0, Ljava/util/stream/AbstractPipeline$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Ljava/util/stream/AbstractPipeline$$ExternalSyntheticLambda1;-><init>(Ljava/util/Spliterator;)V

    invoke-virtual {p0}, Ljava/util/stream/AbstractPipeline;->isParallel()Z

    move-result v1

    invoke-virtual {p0, p0, v0, v1}, Ljava/util/stream/AbstractPipeline;->wrap(Ljava/util/stream/PipelineHelper;Ljava/util/function/Supplier;Z)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method
