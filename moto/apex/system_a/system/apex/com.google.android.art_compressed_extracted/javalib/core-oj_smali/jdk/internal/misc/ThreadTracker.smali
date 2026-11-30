.class public Ljdk/internal/misc/ThreadTracker;
.super Ljava/lang/Object;
.source "ThreadTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljdk/internal/misc/ThreadTracker$ThreadRef;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private final blacklist threads:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljdk/internal/misc/ThreadTracker$ThreadRef;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 35
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iput-object v0, p0, Ljdk/internal/misc/ThreadTracker;->threads:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public blacklist begin()Ljava/lang/Object;
    .registers 4

    .line 70
    new-instance v0, Ljdk/internal/misc/ThreadTracker$ThreadRef;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljdk/internal/misc/ThreadTracker$ThreadRef;-><init>(Ljava/lang/Thread;Ljdk/internal/misc/ThreadTracker-IA;)V

    .line 71
    .local v0, "threadRef":Ljdk/internal/misc/ThreadTracker$ThreadRef;
    iget-object v1, p0, Ljdk/internal/misc/ThreadTracker;->threads:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    .line 72
    .local v1, "added":Z
    nop

    .line 73
    return-object v0
.end method

.method public blacklist contains(Ljava/lang/Thread;)Z
    .registers 4
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 90
    new-instance v0, Ljdk/internal/misc/ThreadTracker$ThreadRef;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Ljdk/internal/misc/ThreadTracker$ThreadRef;-><init>(Ljava/lang/Thread;Ljdk/internal/misc/ThreadTracker-IA;)V

    .line 91
    .local v0, "threadRef":Ljdk/internal/misc/ThreadTracker$ThreadRef;
    iget-object v1, p0, Ljdk/internal/misc/ThreadTracker;->threads:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public blacklist end(Ljava/lang/Object;)V
    .registers 4
    .param p1, "key"    # Ljava/lang/Object;

    .line 80
    move-object v0, p1

    check-cast v0, Ljdk/internal/misc/ThreadTracker$ThreadRef;

    .line 81
    .local v0, "threadRef":Ljdk/internal/misc/ThreadTracker$ThreadRef;
    nop

    .line 82
    iget-object v1, p0, Ljdk/internal/misc/ThreadTracker;->threads:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v1

    .line 83
    .local v1, "removed":Z
    nop

    .line 84
    return-void
.end method

.method public blacklist tryBegin()Ljava/lang/Object;
    .registers 4

    .line 61
    new-instance v0, Ljdk/internal/misc/ThreadTracker$ThreadRef;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljdk/internal/misc/ThreadTracker$ThreadRef;-><init>(Ljava/lang/Thread;Ljdk/internal/misc/ThreadTracker-IA;)V

    .line 62
    .local v0, "threadRef":Ljdk/internal/misc/ThreadTracker$ThreadRef;
    iget-object v1, p0, Ljdk/internal/misc/ThreadTracker;->threads:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    move-object v2, v0

    :cond_13
    return-object v2
.end method
