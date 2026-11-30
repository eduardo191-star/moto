.class Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier$2;
.super Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplierImpl;
.source "LazyOneshotSupplier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier;->fromSupplier(Ljava/util/function/Supplier;)Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplierImpl<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic blacklist val$supplier:Ljava/util/function/Supplier;


# direct methods
.method constructor blacklist <init>(Ljava/util/function/Supplier;)V
    .registers 2

    .line 60
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier$2;->val$supplier:Ljava/util/function/Supplier;

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplierImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist doSet()V
    .registers 2

    .line 63
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier$2;->val$supplier:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/base/supplier/LazyOneshotSupplier$2;->set(Ljava/lang/Object;)V

    .line 64
    return-void
.end method
