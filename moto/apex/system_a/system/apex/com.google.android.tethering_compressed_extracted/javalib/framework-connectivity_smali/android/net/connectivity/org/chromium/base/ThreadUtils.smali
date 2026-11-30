.class public final Landroid/net/connectivity/org/chromium/base/ThreadUtils;
.super Ljava/lang/Object;
.source "ThreadUtils.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist assertOnUiThread()V
    .registers 0

    .line 48
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 49
    return-void
.end method

.method public static blacklist getUiThreadHandler()Landroid/os/Handler;
    .registers 1

    .line 23
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getUiThreadLooper()Landroid/os/Looper;
    .registers 1

    .line 56
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->getUiThreadLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist postOnUiThread(Ljava/lang/Runnable;)V
    .registers 1
    .param p0, "r"    # Ljava/lang/Runnable;

    .line 39
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->postOnUiThread(Ljava/lang/Runnable;)V

    .line 40
    return-void
.end method

.method public static blacklist postOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    .registers 3
    .param p0, "task"    # Ljava/lang/Runnable;
    .param p1, "delayMillis"    # J

    .line 43
    invoke-static {p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->postOnUiThreadDelayed(Ljava/lang/Runnable;J)V

    .line 45
    return-void
.end method

.method public static blacklist runOnUiThread(Ljava/lang/Runnable;)V
    .registers 1
    .param p0, "r"    # Ljava/lang/Runnable;

    .line 35
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 36
    return-void
.end method

.method public static blacklist runOnUiThreadBlocking(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/concurrent/Callable<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 31
    .local p0, "c":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->runOnUiThreadBlocking(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist runOnUiThreadBlocking(Ljava/lang/Runnable;)V
    .registers 1
    .param p0, "r"    # Ljava/lang/Runnable;

    .line 27
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->runOnUiThreadBlocking(Ljava/lang/Runnable;)V

    .line 28
    return-void
.end method

.method public static blacklist runningOnUiThread()Z
    .registers 1

    .line 52
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->runningOnUiThread()Z

    move-result v0

    return v0
.end method

.method public static blacklist setThreadPriorityAudio(I)V
    .registers 1
    .param p0, "tid"    # I

    .line 60
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->setThreadPriorityAudio(I)V

    .line 61
    return-void
.end method

.method public static blacklist setUiThread(Landroid/os/Looper;)V
    .registers 1
    .param p0, "looper"    # Landroid/os/Looper;

    .line 19
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->setUiThread(Landroid/os/Looper;)V

    .line 20
    return-void
.end method

.method public static blacklist setWillOverrideUiThread()V
    .registers 0

    .line 15
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->setWillOverrideUiThread()V

    .line 16
    return-void
.end method
