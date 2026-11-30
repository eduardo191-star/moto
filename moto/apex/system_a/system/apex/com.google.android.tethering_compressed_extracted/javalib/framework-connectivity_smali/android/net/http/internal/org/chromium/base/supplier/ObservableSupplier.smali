.class public interface abstract Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;
.super Ljava/lang/Object;
.source "ObservableSupplier.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier$NotifyBehavior;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "TE;>;"
    }
.end annotation


# virtual methods
.method public blacklist addObserver(Landroid/net/http/internal/org/chromium/base/Callback;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 123
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier<TE;>;"
    .local p1, "obs":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TE;>;"
    invoke-interface {p0, p1}, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;->addSyncObserverAndPostIfNonNull(Landroid/net/http/internal/org/chromium/base/Callback;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public abstract blacklist addObserver(Landroid/net/http/internal/org/chromium/base/Callback;I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TE;>;I)TE;"
        }
    .end annotation
.end method

.method public blacklist addSyncObserver(Landroid/net/http/internal/org/chromium/base/Callback;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 82
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier<TE;>;"
    .local p1, "obs":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TE;>;"
    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;->addObserver(Landroid/net/http/internal/org/chromium/base/Callback;I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist addSyncObserverAndCallIfNonNull(Landroid/net/http/internal/org/chromium/base/Callback;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 95
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier<TE;>;"
    .local p1, "obs":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TE;>;"
    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;->addObserver(Landroid/net/http/internal/org/chromium/base/Callback;I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist addSyncObserverAndPostIfNonNull(Landroid/net/http/internal/org/chromium/base/Callback;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TE;>;)TE;"
        }
    .end annotation

    .line 108
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier<TE;>;"
    .local p1, "obs":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TE;>;"
    const/4 v0, 0x3

    invoke-interface {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;->addObserver(Landroid/net/http/internal/org/chromium/base/Callback;I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public abstract whitelist test-api get()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation
.end method

.method public abstract blacklist removeObserver(Landroid/net/http/internal/org/chromium/base/Callback;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TE;>;)V"
        }
    .end annotation
.end method
