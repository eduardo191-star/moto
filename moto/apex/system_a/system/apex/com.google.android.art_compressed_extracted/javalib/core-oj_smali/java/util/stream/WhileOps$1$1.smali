.class Ljava/util/stream/WhileOps$1$1;
.super Ljava/util/stream/Sink$ChainedReference;
.source "WhileOps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/util/stream/WhileOps$1;->opWrapSink(ILjava/util/stream/Sink;)Ljava/util/stream/Sink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/stream/Sink$ChainedReference<",
        "TT;TT;>;"
    }
.end annotation


# instance fields
.field blacklist take:Z

.field final synthetic blacklist this$0:Ljava/util/stream/WhileOps$1;


# direct methods
.method constructor blacklist <init>(Ljava/util/stream/WhileOps$1;Ljava/util/stream/Sink;)V
    .registers 4
    .param p1, "this$0"    # Ljava/util/stream/WhileOps$1;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 90
    .local p2, "downstream":Ljava/util/stream/Sink;, "Ljava/util/stream/Sink<-TT;>;"
    iput-object p1, p0, Ljava/util/stream/WhileOps$1$1;->this$0:Ljava/util/stream/WhileOps$1;

    invoke-direct {p0, p2}, Ljava/util/stream/Sink$ChainedReference;-><init>(Ljava/util/stream/Sink;)V

    .line 91
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/stream/WhileOps$1$1;->take:Z

    return-void
.end method


# virtual methods
.method public whitelist test-api accept(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 100
    .local p1, "t":Ljava/lang/Object;, "TT;"
    iget-boolean v0, p0, Ljava/util/stream/WhileOps$1$1;->take:Z

    if-eqz v0, :cond_15

    iget-object v0, p0, Ljava/util/stream/WhileOps$1$1;->this$0:Ljava/util/stream/WhileOps$1;

    iget-object v0, v0, Ljava/util/stream/WhileOps$1;->val$predicate:Ljava/util/function/Predicate;

    invoke-interface {v0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Ljava/util/stream/WhileOps$1$1;->take:Z

    if-eqz v0, :cond_15

    .line 101
    iget-object v0, p0, Ljava/util/stream/Sink$ChainedReference;->downstream:Ljava/util/stream/Sink;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 103
    :cond_15
    return-void
.end method

.method public blacklist begin(J)V
    .registers 6
    .param p1, "size"    # J

    .line 95
    iget-object v0, p0, Ljava/util/stream/Sink$ChainedReference;->downstream:Ljava/util/stream/Sink;

    const-wide/16 v1, -0x1

    invoke-interface {v0, v1, v2}, Ljava/util/stream/Sink;->begin(J)V

    .line 96
    return-void
.end method

.method public blacklist cancellationRequested()Z
    .registers 2

    .line 107
    iget-boolean v0, p0, Ljava/util/stream/WhileOps$1$1;->take:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Ljava/util/stream/Sink$ChainedReference;->downstream:Ljava/util/stream/Sink;

    invoke-interface {v0}, Ljava/util/stream/Sink;->cancellationRequested()Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method
