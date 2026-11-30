.class public abstract Ljdk/internal/vm/ThreadContainer;
.super Ljdk/internal/vm/StackableScope;
.source "ThreadContainer.java"


# direct methods
.method protected constructor blacklist <init>(Z)V
    .registers 2
    .param p1, "shared"    # Z

    .line 42
    invoke-direct {p0, p1}, Ljdk/internal/vm/StackableScope;-><init>(Z)V

    .line 43
    return-void
.end method

.method static synthetic blacklist lambda$threadCount$0(Ljava/lang/Thread;)J
    .registers 3
    .param p0, "e"    # Ljava/lang/Thread;

    .line 70
    const-wide/16 v0, 0x1

    return-wide v0
.end method


# virtual methods
.method public final blacklist children()Ljava/util/stream/Stream;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljdk/internal/vm/ThreadContainer;",
            ">;"
        }
    .end annotation

    .line 63
    invoke-static {p0}, Ljdk/internal/vm/ThreadContainers;->children(Ljdk/internal/vm/ThreadContainer;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public blacklist name()Ljava/lang/String;
    .registers 2

    .line 49
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist onExit(Ljava/lang/Thread;)V
    .registers 2
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 97
    return-void
.end method

.method public blacklist onStart(Ljava/lang/Thread;)V
    .registers 2
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 83
    return-void
.end method

.method public blacklist parent()Ljdk/internal/vm/ThreadContainer;
    .registers 2

    .line 56
    invoke-static {p0}, Ljdk/internal/vm/ThreadContainers;->parent(Ljdk/internal/vm/ThreadContainer;)Ljdk/internal/vm/ThreadContainer;

    move-result-object v0

    return-object v0
.end method

.method public blacklist threadCount()J
    .registers 3

    .line 70
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainer;->threads()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Ljdk/internal/vm/ThreadContainer$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Ljdk/internal/vm/ThreadContainer$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->mapToLong(Ljava/util/function/ToLongFunction;)Ljava/util/stream/LongStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/LongStream;->sum()J

    move-result-wide v0

    return-wide v0
.end method

.method public abstract blacklist threads()Ljava/util/stream/Stream;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 5

    .line 111
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainer;->name()Ljava/lang/String;

    move-result-object v0

    .line 112
    .local v0, "name":Ljava/lang/String;
    if-eqz v0, :cond_f

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_f

    .line 113
    return-object v0

    .line 115
    :cond_f
    invoke-static {p0}, Ljava/util/concurrent/ThreadPoolExecutor$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 116
    .local v1, "id":Ljava/lang/String;
    if-eqz v0, :cond_2a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2b

    :cond_2a
    move-object v2, v1

    :goto_2b
    return-object v2
.end method
