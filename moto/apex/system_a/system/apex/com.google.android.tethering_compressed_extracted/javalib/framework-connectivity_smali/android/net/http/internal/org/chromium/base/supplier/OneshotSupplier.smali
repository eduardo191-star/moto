.class public interface abstract Landroid/net/http/internal/org/chromium/base/supplier/OneshotSupplier;
.super Ljava/lang/Object;
.source "OneshotSupplier.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "TT;>;"
    }
.end annotation


# virtual methods
.method public abstract blacklist onAvailable(Landroid/net/http/internal/org/chromium/base/Callback;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TT;>;)TT;"
        }
    .end annotation
.end method

.method public blacklist runSyncOrOnAvailable(Landroid/net/http/internal/org/chromium/base/Callback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TT;>;)V"
        }
    .end annotation

    .line 63
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/OneshotSupplier;, "Landroid/net/http/internal/org/chromium/base/supplier/OneshotSupplier<TT;>;"
    .local p1, "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TT;>;"
    invoke-interface {p0}, Landroid/net/http/internal/org/chromium/base/supplier/OneshotSupplier;->get()Ljava/lang/Object;

    move-result-object v0

    .line 64
    .local v0, "value":Ljava/lang/Object;, "TT;"
    if-eqz v0, :cond_a

    .line 65
    invoke-interface {p1, v0}, Landroid/net/http/internal/org/chromium/base/Callback;->onResult(Ljava/lang/Object;)V

    goto :goto_d

    .line 67
    :cond_a
    invoke-interface {p0, p1}, Landroid/net/http/internal/org/chromium/base/supplier/OneshotSupplier;->onAvailable(Landroid/net/http/internal/org/chromium/base/Callback;)Ljava/lang/Object;

    .line 69
    :goto_d
    return-void
.end method
