.class Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;
.super Ljava/lang/Object;
.source "ChainedTasks.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/task/ChainedTasks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ChainedTask"
.end annotation


# instance fields
.field private final blacklist mLocation:Landroid/net/http/internal/org/chromium/base/task/Location;

.field private final blacklist mRunnable:Ljava/lang/Runnable;

.field private final blacklist mTaskTraits:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmLocation(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;)Landroid/net/http/internal/org/chromium/base/task/Location;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->mLocation:Landroid/net/http/internal/org/chromium/base/task/Location;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTaskTraits(Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;)I
    .registers 1

    iget p0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->mTaskTraits:I

    return p0
.end method

.method constructor blacklist <init>(ILjava/lang/Runnable;Landroid/net/http/internal/org/chromium/base/task/Location;)V
    .registers 4
    .param p1, "traits"    # I
    .param p2, "runnable"    # Ljava/lang/Runnable;
    .param p3, "location"    # Landroid/net/http/internal/org/chromium/base/task/Location;

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput p1, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->mTaskTraits:I

    .line 58
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->mRunnable:Ljava/lang/Runnable;

    .line 59
    iput-object p3, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->mLocation:Landroid/net/http/internal/org/chromium/base/task/Location;

    .line 60
    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 4

    .line 65
    nop

    .line 67
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->mLocation:Landroid/net/http/internal/org/chromium/base/task/Location;

    if-eqz v0, :cond_c

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->mLocation:Landroid/net/http/internal/org/chromium/base/task/Location;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/task/Location;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 66
    :goto_d
    const-string v1, "ChainedTask.run"

    invoke-static {v1, v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 68
    .local v0, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_13
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/ChainedTasks$ChainedTask;->mRunnable:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_1e

    .line 69
    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 70
    .end local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_1d
    return-void

    .line 65
    .restart local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :catchall_1e
    move-exception v1

    if-eqz v0, :cond_29

    :try_start_21
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_25

    goto :goto_29

    :catchall_25
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_29
    :goto_29
    throw v1
.end method
