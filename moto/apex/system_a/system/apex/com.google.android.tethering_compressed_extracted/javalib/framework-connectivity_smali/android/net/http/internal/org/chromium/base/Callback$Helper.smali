.class public abstract Landroid/net/http/internal/org/chromium/base/Callback$Helper;
.super Ljava/lang/Object;
.source "Callback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/Callback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Helper"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist onBooleanResultFromNative(Landroid/net/http/internal/org/chromium/base/Callback;Z)V
    .registers 3
    .param p1, "result"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "Ljava/lang/Boolean;",
            ">;Z)V"
        }
    .end annotation

    .line 59
    .local p0, "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<Ljava/lang/Boolean;>;"
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/net/http/internal/org/chromium/base/Callback;->onResult(Ljava/lang/Object;)V

    .line 60
    return-void
.end method

.method static blacklist onIntResultFromNative(Landroid/net/http/internal/org/chromium/base/Callback;I)V
    .registers 3
    .param p1, "result"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "Ljava/lang/Integer;",
            ">;I)V"
        }
    .end annotation

    .line 64
    .local p0, "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<Ljava/lang/Integer;>;"
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/net/http/internal/org/chromium/base/Callback;->onResult(Ljava/lang/Object;)V

    .line 65
    return-void
.end method

.method static blacklist onLongResultFromNative(Landroid/net/http/internal/org/chromium/base/Callback;J)V
    .registers 4
    .param p1, "result"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "Ljava/lang/Long;",
            ">;J)V"
        }
    .end annotation

    .line 69
    .local p0, "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<Ljava/lang/Long;>;"
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/net/http/internal/org/chromium/base/Callback;->onResult(Ljava/lang/Object;)V

    .line 70
    return-void
.end method

.method static blacklist onObjectResultFromNative(Landroid/net/http/internal/org/chromium/base/Callback;Ljava/lang/Object;)V
    .registers 2
    .param p1, "result"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 54
    .local p0, "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<Ljava/lang/Object;>;"
    invoke-interface {p0, p1}, Landroid/net/http/internal/org/chromium/base/Callback;->onResult(Ljava/lang/Object;)V

    .line 55
    return-void
.end method

.method static blacklist runRunnable(Ljava/lang/Runnable;)V
    .registers 1
    .param p0, "runnable"    # Ljava/lang/Runnable;

    .line 74
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 75
    return-void
.end method
