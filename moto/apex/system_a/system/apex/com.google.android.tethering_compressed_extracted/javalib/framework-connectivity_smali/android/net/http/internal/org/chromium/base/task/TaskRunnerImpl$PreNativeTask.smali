.class Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;
.super Ljava/lang/Object;
.source "TaskRunnerImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PreNativeTask"
.end annotation


# instance fields
.field private final blacklist mDelay:J

.field private final blacklist mLocation:Landroid/net/http/internal/org/chromium/base/task/Location;

.field private final blacklist mRunnable:Ljava/lang/Runnable;


# direct methods
.method constructor blacklist <init>(Ljava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V
    .registers 5
    .param p1, "runnable"    # Ljava/lang/Runnable;
    .param p2, "delay"    # J
    .param p4, "location"    # Landroid/net/http/internal/org/chromium/base/task/Location;

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;->mRunnable:Ljava/lang/Runnable;

    .line 104
    iput-wide p2, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;->mDelay:J

    .line 105
    iput-object p4, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;->mLocation:Landroid/net/http/internal/org/chromium/base/task/Location;

    .line 106
    return-void
.end method


# virtual methods
.method blacklist queueToNative(J)V
    .registers 9
    .param p1, "nativeTaskRunnerAndroid"    # J

    .line 119
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;->mRunnable:Ljava/lang/Runnable;

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;->mDelay:J

    iget-object v5, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;->mLocation:Landroid/net/http/internal/org/chromium/base/task/Location;

    move-wide v0, p1

    .end local p1    # "nativeTaskRunnerAndroid":J
    .local v0, "nativeTaskRunnerAndroid":J
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl;->-$$Nest$smqueueDelayedTaskToNative(JLjava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 120
    return-void
.end method

.method public whitelist test-api run()V
    .registers 4

    .line 110
    nop

    .line 113
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;->mLocation:Landroid/net/http/internal/org/chromium/base/task/Location;

    if-eqz v0, :cond_c

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;->mLocation:Landroid/net/http/internal/org/chromium/base/task/Location;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/task/Location;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 111
    :goto_d
    const-string v1, "PreNativeTask.run"

    invoke-static {v1, v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 114
    .local v0, "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :try_start_13
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/TaskRunnerImpl$PreNativeTask;->mRunnable:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_1e

    .line 115
    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 116
    .end local v0    # "e":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_1d
    return-void

    .line 110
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
