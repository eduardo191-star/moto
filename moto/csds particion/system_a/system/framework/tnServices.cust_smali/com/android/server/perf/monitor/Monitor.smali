.class public abstract Lcom/android/server/perf/monitor/Monitor;
.super Ljava/lang/Object;
.source "Monitor.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected final mBgHandler:Landroid/os/Handler;

.field protected final mListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 14
    .local p0, "this":Lcom/android/server/perf/monitor/Monitor;, "Lcom/android/server/perf/monitor/Monitor<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/perf/monitor/Monitor;->mBgHandler:Landroid/os/Handler;

    .line 12
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/perf/monitor/Monitor;->mListeners:Ljava/util/Set;

    .line 15
    return-void
.end method


# virtual methods
.method public addListener(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 18
    .local p0, "this":Lcom/android/server/perf/monitor/Monitor;, "Lcom/android/server/perf/monitor/Monitor<TT;>;"
    .local p1, "listener":Ljava/lang/Object;, "TT;"
    if-eqz p1, :cond_7

    .line 19
    iget-object v0, p0, Lcom/android/server/perf/monitor/Monitor;->mListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 22
    :cond_7
    return-void
.end method

.method public removeListener(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 25
    .local p0, "this":Lcom/android/server/perf/monitor/Monitor;, "Lcom/android/server/perf/monitor/Monitor<TT;>;"
    .local p1, "listener":Ljava/lang/Object;, "TT;"
    if-eqz p1, :cond_7

    .line 26
    iget-object v0, p0, Lcom/android/server/perf/monitor/Monitor;->mListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 28
    :cond_7
    return-void
.end method
