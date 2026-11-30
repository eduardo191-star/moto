.class Landroid/net/http/internal/org/chromium/base/task/PostTask$TaskOriginRunnable;
.super Ljava/lang/Object;
.source "PostTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/task/PostTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TaskOriginRunnable"
.end annotation


# instance fields
.field private final blacklist mTaskOrigin:Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;

.field private final blacklist mWrappedRunnable:Ljava/lang/Runnable;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "taskOrigin"    # Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;
    .param p2, "wrappedRunnable"    # Ljava/lang/Runnable;

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/task/PostTask$TaskOriginRunnable;->mTaskOrigin:Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;

    .line 73
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/base/task/PostTask$TaskOriginRunnable;->mWrappedRunnable:Ljava/lang/Runnable;

    .line 74
    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 4

    .line 78
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->-$$Nest$sfgetsTaskOrigin()Ljava/lang/ThreadLocal;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ThreadLocal;

    .line 79
    .local v0, "taskOrigin":Ljava/lang/ThreadLocal;, "Ljava/lang/ThreadLocal<Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;>;"
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/PostTask$TaskOriginRunnable;->mTaskOrigin:Landroid/net/http/internal/org/chromium/base/task/TaskOriginException;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 81
    :try_start_f
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/task/PostTask$TaskOriginRunnable;->mWrappedRunnable:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_19

    .line 85
    nop

    :goto_15
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 86
    goto :goto_23

    .line 82
    :catchall_19
    move-exception v1

    .line 83
    .local v1, "t":Ljava/lang/Throwable;
    :try_start_1a
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/task/PostTask;->maybeAddTaskOrigin(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object v2

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/JavaUtils;->throwUnchecked(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;
    :try_end_21
    .catchall {:try_start_1a .. :try_end_21} :catchall_24

    .line 85
    nop

    .end local v1    # "t":Ljava/lang/Throwable;
    goto :goto_15

    .line 87
    :goto_23
    return-void

    .line 85
    :catchall_24
    move-exception v1

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 86
    throw v1
.end method
