.class Ljava/lang/VirtualThread$VThreadContinuation;
.super Ljdk/internal/vm/Continuation;
.source "VirtualThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/VirtualThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "VThreadContinuation"
.end annotation


# direct methods
.method constructor blacklist <init>(Ljava/lang/VirtualThread;Ljava/lang/Runnable;)V
    .registers 5
    .param p1, "vthread"    # Ljava/lang/VirtualThread;
    .param p2, "task"    # Ljava/lang/Runnable;

    .line 209
    invoke-static {}, Ljava/lang/VirtualThread;->-$$Nest$sfgetVTHREAD_SCOPE()Ljdk/internal/vm/ContinuationScope;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/VirtualThread$VThreadContinuation;->wrap(Ljava/lang/VirtualThread;Ljava/lang/Runnable;)Ldalvik/system/VirtualThreadContext;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ljdk/internal/vm/Continuation;-><init>(Ljdk/internal/vm/ContinuationScope;Ldalvik/system/VirtualThreadContext;)V

    .line 210
    return-void
.end method

.method private static blacklist wrap(Ljava/lang/VirtualThread;Ljava/lang/Runnable;)Ldalvik/system/VirtualThreadContext;
    .registers 6
    .param p0, "vthread"    # Ljava/lang/VirtualThread;
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 230
    new-instance v0, Ldalvik/system/VirtualThreadContext;

    new-instance v1, Ljava/lang/VirtualThread$VThreadContinuation$1;

    invoke-direct {v1, p0, p1}, Ljava/lang/VirtualThread$VThreadContinuation$1;-><init>(Ljava/lang/VirtualThread;Ljava/lang/Runnable;)V

    .line 235
    invoke-virtual {p0}, Ljava/lang/Thread;->threadId()J

    move-result-wide v2

    invoke-direct {v0, v1, v2, v3}, Ldalvik/system/VirtualThreadContext;-><init>(Ljava/lang/Runnable;J)V

    .line 230
    return-object v0
.end method


# virtual methods
.method protected blacklist onPinned(Ljdk/internal/vm/Continuation$Pinned;)V
    .registers 2
    .param p1, "reason"    # Ljdk/internal/vm/Continuation$Pinned;

    .line 228
    return-void
.end method
