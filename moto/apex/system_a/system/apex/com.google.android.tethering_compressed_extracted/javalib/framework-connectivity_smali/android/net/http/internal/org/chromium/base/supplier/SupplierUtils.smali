.class public Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils;
.super Ljava/lang/Object;
.source "SupplierUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 15
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs blacklist waitForAll(Ljava/lang/Runnable;[Ljava/util/function/Supplier;)V
    .registers 4
    .param p0, "callback"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            "[",
            "Ljava/util/function/Supplier<",
            "*>;)V"
        }
    .end annotation

    .line 83
    .local p1, "suppliers":[Ljava/util/function/Supplier;, "[Ljava/util/function/Supplier<*>;"
    nop

    .line 84
    new-instance v0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;-><init>(Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils-IA;)V

    invoke-virtual {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->waitForAll(Ljava/lang/Runnable;[Ljava/util/function/Supplier;)V

    .line 85
    return-void
.end method
