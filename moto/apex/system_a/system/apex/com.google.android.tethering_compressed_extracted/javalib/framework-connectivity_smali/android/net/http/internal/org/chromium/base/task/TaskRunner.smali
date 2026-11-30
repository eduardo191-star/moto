.class public interface abstract Landroid/net/http/internal/org/chromium/base/task/TaskRunner;
.super Ljava/lang/Object;
.source "TaskRunner.java"

# interfaces
.implements Ljava/util/concurrent/Executor;


# virtual methods
.method public blacklist postDelayedTask(Ljava/lang/Runnable;J)V
    .registers 5
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "delay"    # J

    .line 27
    const/4 v0, 0x0

    invoke-interface {p0, p1, p2, p3, v0}, Landroid/net/http/internal/org/chromium/base/task/TaskRunner;->postDelayedTask(Ljava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V

    .line 28
    return-void
.end method

.method public abstract blacklist postDelayedTask(Ljava/lang/Runnable;JLandroid/net/http/internal/org/chromium/base/task/Location;)V
.end method
