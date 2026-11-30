.class public abstract Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier;
.super Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;
.source "UnownedUserDataSupplier.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/lifetime/Destroyable;
.implements Landroid/net/http/internal/org/chromium/base/UnownedUserData;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl<",
        "TE;>;",
        "Landroid/net/http/internal/org/chromium/base/lifetime/Destroyable;",
        "Landroid/net/http/internal/org/chromium/base/UnownedUserData;"
    }
.end annotation


# instance fields
.field private final blacklist mDestroyChecker:Landroid/net/http/internal/org/chromium/base/lifetime/DestroyChecker;

.field private final blacklist mUudKey:Landroid/net/http/internal/org/chromium/base/UnownedUserDataKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/org/chromium/base/UnownedUserDataKey<",
            "Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier<",
            "TE;>;>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/UnownedUserDataKey;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/UnownedUserDataKey<",
            "+",
            "Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier<",
            "TE;>;>;)V"
        }
    .end annotation

    .line 56
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier;, "Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier<TE;>;"
    .local p1, "uudKey":Landroid/net/http/internal/org/chromium/base/UnownedUserDataKey;, "Landroid/net/http/internal/org/chromium/base/UnownedUserDataKey<+Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier<TE;>;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;-><init>()V

    .line 49
    new-instance v0, Landroid/net/http/internal/org/chromium/base/lifetime/DestroyChecker;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/lifetime/DestroyChecker;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier;->mDestroyChecker:Landroid/net/http/internal/org/chromium/base/lifetime/DestroyChecker;

    .line 57
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier;->mUudKey:Landroid/net/http/internal/org/chromium/base/UnownedUserDataKey;

    .line 58
    return-void
.end method


# virtual methods
.method public blacklist attach(Landroid/net/http/internal/org/chromium/base/UnownedUserDataHost;)V
    .registers 3
    .param p1, "host"    # Landroid/net/http/internal/org/chromium/base/UnownedUserDataHost;

    .line 65
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier;, "Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier<TE;>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier;->mDestroyChecker:Landroid/net/http/internal/org/chromium/base/lifetime/DestroyChecker;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/lifetime/DestroyChecker;->checkNotDestroyed()V

    .line 66
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier;->mUudKey:Landroid/net/http/internal/org/chromium/base/UnownedUserDataKey;

    invoke-virtual {v0, p1, p0}, Landroid/net/http/internal/org/chromium/base/UnownedUserDataKey;->attachToHost(Landroid/net/http/internal/org/chromium/base/UnownedUserDataHost;Landroid/net/http/internal/org/chromium/base/UnownedUserData;)V

    .line 67
    return-void
.end method

.method public blacklist destroy()V
    .registers 2

    .line 72
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier;, "Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier<TE;>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier;->mDestroyChecker:Landroid/net/http/internal/org/chromium/base/lifetime/DestroyChecker;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/lifetime/DestroyChecker;->destroy()V

    .line 73
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/UnownedUserDataSupplier;->mUudKey:Landroid/net/http/internal/org/chromium/base/UnownedUserDataKey;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/UnownedUserDataKey;->detachFromAllHosts(Landroid/net/http/internal/org/chromium/base/UnownedUserData;)V

    .line 74
    return-void
.end method
