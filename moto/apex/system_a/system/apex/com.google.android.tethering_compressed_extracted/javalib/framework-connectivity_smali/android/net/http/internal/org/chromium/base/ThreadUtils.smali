.class public Landroid/net/http/internal/org/chromium/base/ThreadUtils;
.super Ljava/lang/Object;
.source "ThreadUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static blacklist sInstrumentationThreadForTesting:Ljava/lang/Thread;

.field private static final blacklist sLock:Ljava/lang/Object;

.field private static blacklist sThreadAssertsDisabledForTesting:Z

.field private static volatile blacklist sUiThreadHandler:Landroid/os/Handler;

.field private static blacklist sUiThreadInitializer:Ljava/lang/Throwable;

.field private static volatile blacklist sWillOverride:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetsInstrumentationThreadForTesting()Ljava/lang/Thread;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sInstrumentationThreadForTesting:Ljava/lang/Thread;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsThreadAssertsDisabledForTesting()Z
    .registers 1

    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sThreadAssertsDisabledForTesting:Z

    return v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 23
    nop

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist assertOnBackgroundThread()V
    .registers 1

    .line 264
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sThreadAssertsDisabledForTesting:Z

    if-eqz v0, :cond_5

    return-void

    .line 266
    :cond_5
    nop

    .line 267
    return-void
.end method

.method public static blacklist assertOnUiThread()V
    .registers 1

    .line 240
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sThreadAssertsDisabledForTesting:Z

    if-eqz v0, :cond_5

    return-void

    .line 242
    :cond_5
    nop

    .line 243
    return-void
.end method

.method public static blacklist checkUiThread()V
    .registers 2

    .line 253
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sThreadAssertsDisabledForTesting:Z

    if-nez v0, :cond_13

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->runningOnUiThread()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_13

    .line 254
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Must be called on the UI thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 256
    :cond_13
    :goto_13
    return-void
.end method

.method public static blacklist clearUiThreadForTesting()V
    .registers 1

    .line 120
    const/4 v0, 0x0

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sWillOverride:Z

    .line 121
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->resetUiThreadForTesting()V

    .line 122
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadHandler:Landroid/os/Handler;

    .line 123
    sput-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadInitializer:Ljava/lang/Throwable;

    .line 124
    return-void
.end method

.method public static blacklist getUiThreadHandler()Landroid/os/Handler;
    .registers 2

    .line 165
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadHandler:Landroid/os/Handler;

    if-eqz v0, :cond_7

    sget-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadHandler:Landroid/os/Handler;

    return-object v0

    .line 167
    :cond_7
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sWillOverride:Z

    if-nez v0, :cond_16

    .line 170
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->setUiThread(Landroid/os/Looper;)V

    .line 171
    nop

    .line 172
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadHandler:Landroid/os/Handler;

    return-object v0

    .line 168
    :cond_16
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Did not yet override the UI thread"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist getUiThreadLooper()Landroid/os/Looper;
    .registers 1

    .line 313
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist hasSubtleSideEffectsSetThreadAssertsDisabledForTesting(Z)V
    .registers 2
    .param p0, "disabled"    # Z

    .line 280
    sput-boolean p0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sThreadAssertsDisabledForTesting:Z

    .line 281
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 282
    return-void
.end method

.method private static blacklist isThreadPriorityAudio(I)Z
    .registers 3
    .param p0, "tid"    # I

    .line 329
    invoke-static {p0}, Landroid/os/Process;->getThreadPriority(I)I

    move-result v0

    const/16 v1, -0x10

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method static synthetic blacklist lambda$hasSubtleSideEffectsSetThreadAssertsDisabledForTesting$0()V
    .registers 1

    .line 281
    const/4 v0, 0x0

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sThreadAssertsDisabledForTesting:Z

    return-void
.end method

.method static synthetic blacklist lambda$setThreadAssertsDisabledForTesting$1()V
    .registers 1

    .line 294
    const/4 v0, 0x0

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sThreadAssertsDisabledForTesting:Z

    return-void
.end method

.method public static blacklist postOnUiThread(Ljava/lang/Runnable;)V
    .registers 2
    .param p0, "r"    # Ljava/lang/Runnable;

    .line 220
    const/4 v0, 0x7

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postTask(ILjava/lang/Runnable;)V

    .line 221
    return-void
.end method

.method public static blacklist postOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    .registers 4
    .param p0, "r"    # Ljava/lang/Runnable;
    .param p1, "delayMillis"    # J

    .line 231
    const/4 v0, 0x7

    invoke-static {v0, p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->postDelayedTask(ILjava/lang/Runnable;J)V

    .line 232
    return-void
.end method

.method public static blacklist recordInstrumentationThreadForTesting()V
    .registers 1

    .line 159
    nop

    .line 160
    nop

    .line 161
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sInstrumentationThreadForTesting:Ljava/lang/Thread;

    .line 162
    return-void
.end method

.method public static blacklist runOnUiThread(Ljava/lang/Runnable;)V
    .registers 2
    .param p0, "r"    # Ljava/lang/Runnable;

    .line 210
    const/4 v0, 0x7

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->runOrPostTask(ILjava/lang/Runnable;)V

    .line 211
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

    .line 200
    .local p0, "c":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    const/4 v0, 0x7

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->runSynchronously(ILjava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist runOnUiThreadBlocking(Ljava/lang/Runnable;)V
    .registers 2
    .param p0, "r"    # Ljava/lang/Runnable;

    .line 185
    const/4 v0, 0x7

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->runSynchronously(ILjava/lang/Runnable;)V

    .line 186
    return-void
.end method

.method public static blacklist runningOnInstrumentationThread()Z
    .registers 2

    .line 308
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sInstrumentationThreadForTesting:Ljava/lang/Thread;

    if-eqz v0, :cond_e

    sget-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sInstrumentationThreadForTesting:Ljava/lang/Thread;

    .line 309
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 308
    :goto_f
    return v0
.end method

.method public static blacklist runningOnUiThread()Z
    .registers 2

    .line 301
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static blacklist setThreadAssertsDisabledForTesting(Z)V
    .registers 2
    .param p0, "disabled"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 293
    sput-boolean p0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sThreadAssertsDisabledForTesting:Z

    .line 294
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 295
    return-void
.end method

.method public static blacklist setThreadPriorityAudio(I)V
    .registers 2
    .param p0, "tid"    # I

    .line 319
    const/16 v0, -0x10

    invoke-static {p0, v0}, Landroid/os/Process;->setThreadPriority(II)V

    .line 320
    return-void
.end method

.method public static blacklist setUiThread(Landroid/os/Looper;)V
    .registers 5
    .param p0, "looper"    # Landroid/os/Looper;

    .line 128
    nop

    .line 129
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 130
    :try_start_4
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadHandler:Landroid/os/Handler;

    if-nez v1, :cond_20

    .line 131
    sget-boolean v1, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    if-eqz v1, :cond_15

    .line 132
    new-instance v1, Ljava/lang/Throwable;

    const-string v2, "This is who set sUiThreadHandler."

    invoke-direct {v1, v2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    sput-object v1, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadInitializer:Ljava/lang/Throwable;

    .line 134
    :cond_15
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 137
    .local v1, "uiThreadHandler":Landroid/os/Handler;
    sput-object v1, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadHandler:Landroid/os/Handler;

    .line 139
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->onUiThreadReady()V

    .end local v1    # "uiThreadHandler":Landroid/os/Handler;
    goto :goto_69

    .line 140
    :cond_20
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v1, p0, :cond_69

    .line 141
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UI thread looper is already set to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadHandler:Landroid/os/Handler;

    .line 144
    invoke-virtual {v3}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " (Main thread looper is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 146
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "), cannot set to new looper "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 149
    .local v1, "exception":Ljava/lang/RuntimeException;
    sget-boolean v2, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    if-eqz v2, :cond_67

    .line 150
    sget-object v2, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadInitializer:Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Ljava/lang/RuntimeException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 152
    :cond_67
    nop

    .end local p0    # "looper":Landroid/os/Looper;
    throw v1

    .line 140
    .end local v1    # "exception":Ljava/lang/RuntimeException;
    .restart local p0    # "looper":Landroid/os/Looper;
    :cond_69
    :goto_69
    nop

    .line 154
    monitor-exit v0

    .line 155
    return-void

    .line 154
    :catchall_6c
    move-exception v1

    monitor-exit v0
    :try_end_6e
    .catchall {:try_start_4 .. :try_end_6e} :catchall_6c

    throw v1
.end method

.method public static blacklist setWillOverrideUiThread()V
    .registers 3

    .line 112
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sWillOverride:Z

    .line 113
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    if-eqz v0, :cond_16

    sget-object v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadHandler:Landroid/os/Handler;

    if-nez v0, :cond_c

    goto :goto_16

    .line 114
    :cond_c
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "UI Thread already set"

    sget-object v2, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->sUiThreadInitializer:Ljava/lang/Throwable;

    invoke-direct {v0, v1, v2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 116
    :cond_16
    :goto_16
    return-void
.end method
