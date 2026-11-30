.class public Landroidx/window/extensions/util/DeduplicateConsumer;
.super Ljava/lang/Object;
.source "DeduplicateConsumer.java"

# interfaces
.implements Landroidx/window/extensions/core/util/function/Consumer;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroidx/window/extensions/core/util/function/Consumer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final mConsumer:Landroidx/window/extensions/core/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mLastReportedValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "TT;>;)V"
        }
    .end annotation

    .line 36
    .local p0, "this":Landroidx/window/extensions/util/DeduplicateConsumer;, "Landroidx/window/extensions/util/DeduplicateConsumer<TT;>;"
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/util/DeduplicateConsumer;->mLock:Ljava/lang/Object;

    .line 30
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/window/extensions/util/DeduplicateConsumer;->mLastReportedValue:Ljava/lang/Object;

    .line 37
    iput-object p1, p0, Landroidx/window/extensions/util/DeduplicateConsumer;->mConsumer:Landroidx/window/extensions/core/util/function/Consumer;

    .line 38
    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 55
    .local p0, "this":Landroidx/window/extensions/util/DeduplicateConsumer;, "Landroidx/window/extensions/util/DeduplicateConsumer<TT;>;"
    .local p1, "value":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Landroidx/window/extensions/util/DeduplicateConsumer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 56
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/util/DeduplicateConsumer;->mLastReportedValue:Ljava/lang/Object;

    if-eqz v1, :cond_11

    iget-object v1, p0, Landroidx/window/extensions/util/DeduplicateConsumer;->mLastReportedValue:Ljava/lang/Object;

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 57
    monitor-exit v0

    return-void

    .line 59
    :cond_11
    iput-object p1, p0, Landroidx/window/extensions/util/DeduplicateConsumer;->mLastReportedValue:Ljava/lang/Object;

    .line 60
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_1a

    .line 61
    iget-object v0, p0, Landroidx/window/extensions/util/DeduplicateConsumer;->mConsumer:Landroidx/window/extensions/core/util/function/Consumer;

    invoke-interface {v0, p1}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 62
    return-void

    .line 60
    :catchall_1a
    move-exception v1

    :try_start_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method public matchesConsumer(Landroidx/window/extensions/core/util/function/Consumer;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "TT;>;)Z"
        }
    .end annotation

    .line 45
    .local p0, "this":Landroidx/window/extensions/util/DeduplicateConsumer;, "Landroidx/window/extensions/util/DeduplicateConsumer<TT;>;"
    .local p1, "consumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<TT;>;"
    if-eq p1, p0, :cond_d

    iget-object v0, p0, Landroidx/window/extensions/util/DeduplicateConsumer;->mConsumer:Landroidx/window/extensions/core/util/function/Consumer;

    invoke-interface {v0, p1}, Landroidx/window/extensions/core/util/function/Consumer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method
