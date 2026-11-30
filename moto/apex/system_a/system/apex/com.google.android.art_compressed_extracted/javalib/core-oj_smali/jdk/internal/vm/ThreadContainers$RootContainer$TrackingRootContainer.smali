.class Ljdk/internal/vm/ThreadContainers$RootContainer$TrackingRootContainer;
.super Ljdk/internal/vm/ThreadContainers$RootContainer;
.source "ThreadContainers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljdk/internal/vm/ThreadContainers$RootContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TrackingRootContainer"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static final blacklist VTHREADS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 243
    nop

    .line 244
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    sput-object v0, Ljdk/internal/vm/ThreadContainers$RootContainer$TrackingRootContainer;->VTHREADS:Ljava/util/Set;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 243
    invoke-direct {p0}, Ljdk/internal/vm/ThreadContainers$RootContainer;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Ljdk/internal/vm/ThreadContainers-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljdk/internal/vm/ThreadContainers$RootContainer$TrackingRootContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onExit(Ljava/lang/Thread;)V
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 252
    nop

    .line 253
    sget-object v0, Ljdk/internal/vm/ThreadContainers$RootContainer$TrackingRootContainer;->VTHREADS:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 254
    return-void
.end method

.method public blacklist onStart(Ljava/lang/Thread;)V
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 247
    nop

    .line 248
    sget-object v0, Ljdk/internal/vm/ThreadContainers$RootContainer$TrackingRootContainer;->VTHREADS:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 249
    return-void
.end method

.method public blacklist threadCount()J
    .registers 5

    .line 257
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainers$RootContainer;->platformThreads()Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->count()J

    move-result-wide v0

    sget-object v2, Ljdk/internal/vm/ThreadContainers$RootContainer$TrackingRootContainer;->VTHREADS:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public blacklist threads()Ljava/util/stream/Stream;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation

    .line 261
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainers$RootContainer;->platformThreads()Ljava/util/stream/Stream;

    move-result-object v0

    sget-object v1, Ljdk/internal/vm/ThreadContainers$RootContainer$TrackingRootContainer;->VTHREADS:Ljava/util/Set;

    .line 262
    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Ljava/util/concurrent/ThreadPerTaskExecutor$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 261
    invoke-static {v0, v1}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method
