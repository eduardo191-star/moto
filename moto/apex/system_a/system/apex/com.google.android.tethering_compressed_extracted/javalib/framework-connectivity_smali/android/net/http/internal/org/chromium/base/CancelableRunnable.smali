.class public Landroid/net/http/internal/org/chromium/base/CancelableRunnable;
.super Ljava/lang/Object;
.source "CancelableRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private blacklist mExpectedThread:Ljava/lang/Thread;

.field private blacklist mRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 18
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/Runnable;)V
    .registers 2
    .param p1, "runnable"    # Ljava/lang/Runnable;

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/CancelableRunnable;->mRunnable:Ljava/lang/Runnable;

    .line 25
    return-void
.end method


# virtual methods
.method public blacklist cancel()V
    .registers 2

    .line 28
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/CancelableRunnable;->mRunnable:Ljava/lang/Runnable;

    .line 29
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->ENABLE_ASSERTS:Z

    if-eqz v0, :cond_d

    .line 30
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/CancelableRunnable;->mExpectedThread:Ljava/lang/Thread;

    .line 32
    :cond_d
    return-void
.end method

.method public whitelist test-api run()V
    .registers 2

    .line 36
    nop

    .line 38
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/CancelableRunnable;->mRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_a

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/CancelableRunnable;->mRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 39
    :cond_a
    return-void
.end method
