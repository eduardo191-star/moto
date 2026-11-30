.class final Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;
.super Ljava/lang/Object;
.source "CompletionOnceCallback.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "cronet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback$Natives;
    }
.end annotation


# instance fields
.field private final blacklist mCompletionOnceCallbackAdapter:J

.field private blacklist mIsConsumed:Z


# direct methods
.method constructor blacklist <init>(J)V
    .registers 3
    .param p1, "completionOnceCallbackAdapter"    # J

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-wide p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;->mCompletionOnceCallbackAdapter:J

    .line 26
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 3

    .line 43
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;->mIsConsumed:Z

    if-eqz v0, :cond_5

    .line 49
    return-void

    .line 47
    :cond_5
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "run should always be called prior to close"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public blacklist run(I)V
    .registers 5
    .param p1, "result"    # I

    .line 33
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;->mIsConsumed:Z

    if-nez v0, :cond_11

    .line 36
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallbackJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback$Natives;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;->mCompletionOnceCallbackAdapter:J

    invoke-interface {v0, v1, v2, p1}, Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback$Natives;->run(JI)V

    .line 37
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;->mIsConsumed:Z

    .line 38
    return-void

    .line 34
    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This callback can only be run once"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
