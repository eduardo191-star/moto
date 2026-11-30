.class Ljdk/internal/vm/ThreadContainers$RootContainer$CountingRootContainer;
.super Ljdk/internal/vm/ThreadContainers$RootContainer;
.source "ThreadContainers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljdk/internal/vm/ThreadContainers$RootContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CountingRootContainer"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static final blacklist VTHREAD_COUNT:Ljava/util/concurrent/atomic/LongAdder;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 270
    nop

    .line 271
    new-instance v0, Ljava/util/concurrent/atomic/LongAdder;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/LongAdder;-><init>()V

    sput-object v0, Ljdk/internal/vm/ThreadContainers$RootContainer$CountingRootContainer;->VTHREAD_COUNT:Ljava/util/concurrent/atomic/LongAdder;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 270
    invoke-direct {p0}, Ljdk/internal/vm/ThreadContainers$RootContainer;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Ljdk/internal/vm/ThreadContainers-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljdk/internal/vm/ThreadContainers$RootContainer$CountingRootContainer;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onExit(Ljava/lang/Thread;)V
    .registers 5
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 279
    nop

    .line 280
    sget-object v0, Ljdk/internal/vm/ThreadContainers$RootContainer$CountingRootContainer;->VTHREAD_COUNT:Ljava/util/concurrent/atomic/LongAdder;

    const-wide/16 v1, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/LongAdder;->add(J)V

    .line 281
    return-void
.end method

.method public blacklist onStart(Ljava/lang/Thread;)V
    .registers 5
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 274
    nop

    .line 275
    sget-object v0, Ljdk/internal/vm/ThreadContainers$RootContainer$CountingRootContainer;->VTHREAD_COUNT:Ljava/util/concurrent/atomic/LongAdder;

    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/LongAdder;->add(J)V

    .line 276
    return-void
.end method

.method public blacklist threadCount()J
    .registers 5

    .line 284
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainers$RootContainer;->platformThreads()Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->count()J

    move-result-wide v0

    sget-object v2, Ljdk/internal/vm/ThreadContainers$RootContainer$CountingRootContainer;->VTHREAD_COUNT:Ljava/util/concurrent/atomic/LongAdder;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/LongAdder;->sum()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public blacklist threads()Ljava/util/stream/Stream;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation

    .line 288
    invoke-virtual {p0}, Ljdk/internal/vm/ThreadContainers$RootContainer;->platformThreads()Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method
