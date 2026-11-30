.class final Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;
.super Ljava/lang/Object;
.source "JniCallbackImpl.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/JniOnceCallback;
.implements Landroid/net/http/internal/org/chromium/base/JniOnceRunnable;
.implements Landroid/net/http/internal/org/chromium/base/JniRepeatingCallback;
.implements Landroid/net/http/internal/org/chromium/base/JniRepeatingRunnable;


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/JniCallbackImpl$Natives;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/net/http/internal/org/chromium/base/JniOnceCallback<",
        "TT;>;",
        "Landroid/net/http/internal/org/chromium/base/JniOnceRunnable;",
        "Landroid/net/http/internal/org/chromium/base/JniRepeatingCallback<",
        "TT;>;",
        "Landroid/net/http/internal/org/chromium/base/JniRepeatingRunnable;"
    }
.end annotation


# instance fields
.field private final blacklist mIsRepeating:Z

.field private final blacklist mLifetimeAssert:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

.field private blacklist mNativePointer:J


# direct methods
.method private constructor blacklist <init>(ZJ)V
    .registers 5
    .param p1, "isRepeating"    # Z
    .param p2, "nativePointer"    # J

    .line 40
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;, "Landroid/net/http/internal/org/chromium/base/JniCallbackImpl<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;->create(Ljava/lang/Object;)Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mLifetimeAssert:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

    .line 41
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mIsRepeating:Z

    .line 42
    iput-wide p2, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mNativePointer:J

    .line 43
    return-void
.end method


# virtual methods
.method public blacklist destroy()V
    .registers 7

    .line 71
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;, "Landroid/net/http/internal/org/chromium/base/JniCallbackImpl<TT;>;"
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mNativePointer:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1a

    .line 72
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/JniCallbackImplJni;->get()Landroid/net/http/internal/org/chromium/base/JniCallbackImpl$Natives;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mIsRepeating:Z

    iget-wide v4, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mNativePointer:J

    invoke-interface {v0, v1, v4, v5}, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl$Natives;->destroy(ZJ)V

    .line 73
    iput-wide v2, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mNativePointer:J

    .line 74
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mLifetimeAssert:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;->destroy(Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;)V

    .line 76
    :cond_1a
    return-void
.end method

.method public blacklist onResult(Ljava/lang/Object;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 58
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;, "Landroid/net/http/internal/org/chromium/base/JniCallbackImpl<TT;>;"
    .local p1, "result":Ljava/lang/Object;, "TT;"
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mNativePointer:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1f

    .line 61
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/JniCallbackImplJni;->get()Landroid/net/http/internal/org/chromium/base/JniCallbackImpl$Natives;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mIsRepeating:Z

    iget-wide v4, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mNativePointer:J

    invoke-interface {v0, v1, v4, v5, p1}, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl$Natives;->onResult(ZJLjava/lang/Object;)V

    .line 62
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mIsRepeating:Z

    if-nez v0, :cond_1e

    .line 63
    iput-wide v2, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mNativePointer:J

    .line 64
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->mLifetimeAssert:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;->destroy(Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;)V

    .line 66
    :cond_1e
    return-void

    .line 59
    :cond_1f
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api run()V
    .registers 2

    .line 51
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;, "Landroid/net/http/internal/org/chromium/base/JniCallbackImpl<TT;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/base/JniCallbackImpl;->onResult(Ljava/lang/Object;)V

    .line 52
    return-void
.end method
