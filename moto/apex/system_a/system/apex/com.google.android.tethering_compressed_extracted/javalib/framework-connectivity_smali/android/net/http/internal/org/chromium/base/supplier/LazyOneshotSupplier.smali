.class public interface abstract Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier;
.super Ljava/lang/Object;
.source "LazyOneshotSupplier.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# direct methods
.method public static blacklist fromSupplier(Ljava/util/function/Supplier;)Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Supplier<",
            "TT;>;)",
            "Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier<",
            "TT;>;"
        }
    .end annotation

    .line 60
    .local p0, "supplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<TT;>;"
    new-instance v0, Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier$2;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier$2;-><init>(Ljava/util/function/Supplier;)V

    return-object v0
.end method

.method public static blacklist fromValue(Ljava/lang/Object;)Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)",
            "Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier<",
            "TT;>;"
        }
    .end annotation

    .line 47
    .local p0, "value":Ljava/lang/Object;, "TT;"
    new-instance v0, Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier$1;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier$1;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public abstract blacklist get()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation
.end method

.method public abstract blacklist hasValue()Z
.end method

.method public abstract blacklist onAvailable(Landroid/net/http/internal/org/chromium/base/Callback;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TT;>;)V"
        }
    .end annotation
.end method
