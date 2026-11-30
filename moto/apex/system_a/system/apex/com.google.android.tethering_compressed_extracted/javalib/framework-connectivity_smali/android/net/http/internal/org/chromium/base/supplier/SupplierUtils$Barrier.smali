.class Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;
.super Ljava/lang/Object;
.source "SupplierUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Barrier"
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private blacklist mCallback:Ljava/lang/Runnable;

.field private final blacklist mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

.field private blacklist mWaitingCount:I


# direct methods
.method public static synthetic blacklist $r8$lambda$4IYysDpG2AUtwDapsBnq_kRuAdg(Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->lambda$waitForAll$0(Ljava/lang/Object;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 19
    const-class v0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;-><init>()V

    return-void
.end method

.method private synthetic blacklist lambda$waitForAll$0(Ljava/lang/Object;)V
    .registers 2
    .param p1, "unused"    # Ljava/lang/Object;

    .line 29
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->onSupplierAvailable()V

    return-void
.end method

.method private blacklist notifyCallbackIfAppropriate()V
    .registers 2

    .line 60
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->mWaitingCount:I

    if-eqz v0, :cond_5

    return-void

    .line 61
    :cond_5
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->mCallback:Ljava/lang/Runnable;

    if-nez v0, :cond_a

    return-void

    .line 62
    :cond_a
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->mCallback:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 63
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->mCallback:Ljava/lang/Runnable;

    .line 64
    return-void
.end method

.method private blacklist onSupplierAvailable()V
    .registers 2

    .line 53
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;->assertOnValidThread()V

    .line 54
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->mWaitingCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->mWaitingCount:I

    .line 55
    nop

    .line 56
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->notifyCallbackIfAppropriate()V

    .line 57
    return-void
.end method


# virtual methods
.method varargs blacklist waitForAll(Ljava/lang/Runnable;[Ljava/util/function/Supplier;)V
    .registers 11
    .param p1, "callback"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            "[",
            "Ljava/util/function/Supplier<",
            "*>;)V"
        }
    .end annotation

    .line 25
    .local p2, "suppliers":[Ljava/util/function/Supplier;, "[Ljava/util/function/Supplier<*>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;->assertOnValidThread()V

    .line 26
    nop

    .line 27
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->mCallback:Ljava/lang/Runnable;

    .line 28
    const/4 v0, 0x0

    .line 29
    .local v0, "waitingSupplierCount":I
    new-instance v1, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;)V

    .line 30
    .local v1, "supplierCallback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<*>;"
    array-length v2, p2

    const/4 v3, 0x0

    :goto_10
    if-ge v3, v2, :cond_44

    aget-object v4, p2, v3

    .line 31
    .local v4, "supplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<*>;"
    invoke-interface {v4}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v5

    .line 32
    .local v5, "value":Ljava/lang/Object;
    if-eqz v5, :cond_1b

    goto :goto_41

    .line 34
    :cond_1b
    add-int/lit8 v0, v0, 0x1

    .line 35
    instance-of v6, v4, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;

    if-eqz v6, :cond_2a

    .line 36
    move-object v6, v4

    check-cast v6, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;

    .line 37
    .local v6, "observableSupplier":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier<*>;"
    new-instance v7, Landroid/net/http/internal/org/chromium/base/supplier/OneShotCallback;

    invoke-direct {v7, v6, v1}, Landroid/net/http/internal/org/chromium/base/supplier/OneShotCallback;-><init>(Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;Landroid/net/http/internal/org/chromium/base/Callback;)V

    .line 38
    .end local v6    # "observableSupplier":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier<*>;"
    goto :goto_41

    :cond_2a
    instance-of v6, v4, Landroid/net/http/internal/org/chromium/base/supplier/OneshotSupplier;

    if-eqz v6, :cond_35

    .line 39
    move-object v6, v4

    check-cast v6, Landroid/net/http/internal/org/chromium/base/supplier/OneshotSupplier;

    invoke-interface {v6, v1}, Landroid/net/http/internal/org/chromium/base/supplier/OneshotSupplier;->onAvailable(Landroid/net/http/internal/org/chromium/base/Callback;)Ljava/lang/Object;

    goto :goto_41

    .line 40
    :cond_35
    instance-of v6, v4, Landroid/net/http/internal/org/chromium/base/supplier/SyncOneshotSupplier;

    if-eqz v6, :cond_40

    .line 41
    move-object v6, v4

    check-cast v6, Landroid/net/http/internal/org/chromium/base/supplier/SyncOneshotSupplier;

    invoke-interface {v6, v1}, Landroid/net/http/internal/org/chromium/base/supplier/SyncOneshotSupplier;->onAvailable(Landroid/net/http/internal/org/chromium/base/Callback;)Ljava/lang/Object;

    goto :goto_41

    .line 43
    :cond_40
    nop

    .line 30
    .end local v4    # "supplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<*>;"
    .end local v5    # "value":Ljava/lang/Object;
    :goto_41
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 48
    :cond_44
    iput v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->mWaitingCount:I

    .line 49
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/supplier/SupplierUtils$Barrier;->notifyCallbackIfAppropriate()V

    .line 50
    return-void
.end method
