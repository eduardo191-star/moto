.class Ljava/lang/ThreadBuilders;
.super Ljava/lang/Object;
.source "ThreadBuilders.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/lang/ThreadBuilders$BoundVirtualThread;,
        Ljava/lang/ThreadBuilders$VirtualThreadFactory;,
        Ljava/lang/ThreadBuilders$PlatformThreadFactory;,
        Ljava/lang/ThreadBuilders$BaseThreadFactory;,
        Ljava/lang/ThreadBuilders$VirtualThreadBuilder;,
        Ljava/lang/ThreadBuilders$PlatformThreadBuilder;,
        Ljava/lang/ThreadBuilders$BaseThreadBuilder;
    }
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist newVirtualThread(Ljava/util/concurrent/Executor;Ljava/lang/String;ILjava/lang/Runnable;)Ljava/lang/Thread;
    .registers 5
    .param p0, "scheduler"    # Ljava/util/concurrent/Executor;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "characteristics"    # I
    .param p3, "task"    # Ljava/lang/Runnable;

    .line 407
    invoke-static {}, Ljdk/internal/vm/ContinuationSupport;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 408
    new-instance v0, Ljava/lang/VirtualThread;

    invoke-direct {v0, p0, p1, p2, p3}, Ljava/lang/VirtualThread;-><init>(Ljava/util/concurrent/Executor;Ljava/lang/String;ILjava/lang/Runnable;)V

    return-object v0

    .line 410
    :cond_c
    if-nez p0, :cond_14

    .line 412
    new-instance v0, Ljava/lang/ThreadBuilders$BoundVirtualThread;

    invoke-direct {v0, p1, p2, p3}, Ljava/lang/ThreadBuilders$BoundVirtualThread;-><init>(Ljava/lang/String;ILjava/lang/Runnable;)V

    return-object v0

    .line 411
    :cond_14
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
