.class public Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;
.super Ljava/lang/Object;
.source "ObservableSupplierImpl.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplier<",
        "TE;>;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private blacklist mObject:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field

.field protected final blacklist mObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/org/chromium/base/ObserverList<",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TE;>;>;"
        }
    .end annotation
.end field

.field private final blacklist mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;


# direct methods
.method public static synthetic blacklist $r8$lambda$G9RbzhOFBJVOfzoOOB2VjryEXPs(Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;Ljava/lang/Object;Landroid/net/http/internal/org/chromium/base/Callback;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->lambda$addObserver$0(Ljava/lang/Object;Landroid/net/http/internal/org/chromium/base/Callback;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 32
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 39
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl<TE;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    .line 37
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;

    .line 41
    nop

    .line 42
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 44
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl<TE;>;"
    .local p1, "initialValue":Ljava/lang/Object;, "TE;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    .line 37
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;

    .line 45
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObject:Ljava/lang/Object;

    .line 46
    return-void
.end method

.method private synthetic blacklist lambda$addObserver$0(Ljava/lang/Object;Landroid/net/http/internal/org/chromium/base/Callback;)V
    .registers 4
    .param p1, "currentObject"    # Ljava/lang/Object;
    .param p2, "obs"    # Landroid/net/http/internal/org/chromium/base/Callback;

    .line 61
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl<TE;>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObject:Ljava/lang/Object;

    if-ne v0, p1, :cond_f

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p2}, Landroid/net/http/internal/org/chromium/base/ObserverList;->hasObserver(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 62
    invoke-interface {p2, p1}, Landroid/net/http/internal/org/chromium/base/Callback;->onResult(Ljava/lang/Object;)V

    .line 64
    :cond_f
    return-void
.end method

.method private static blacklist shouldNotifyOnAdd(I)Z
    .registers 2
    .param p0, "behavior"    # I

    .line 123
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private static blacklist shouldPostOnAdd(I)Z
    .registers 2
    .param p0, "behavior"    # I

    .line 128
    and-int/lit8 v0, p0, 0x2

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method


# virtual methods
.method public blacklist addObserver(Landroid/net/http/internal/org/chromium/base/Callback;I)Ljava/lang/Object;
    .registers 6
    .param p2, "behavior"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TE;>;I)TE;"
        }
    .end annotation

    .line 52
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl<TE;>;"
    .local p1, "obs":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TE;>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->addObserver(Ljava/lang/Object;)Z

    .line 54
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->shouldNotifyOnAdd(I)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObject:Ljava/lang/Object;

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 55
    .local v0, "notify":Z
    :goto_12
    if-eqz v0, :cond_2b

    .line 56
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObject:Ljava/lang/Object;

    .line 57
    .local v1, "currentObject":Ljava/lang/Object;, "TE;"
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->shouldPostOnAdd(I)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 58
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->assertOnUiThread()V

    .line 59
    new-instance v2, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1, p1}, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;Ljava/lang/Object;Landroid/net/http/internal/org/chromium/base/Callback;)V

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->postOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_2b

    .line 66
    :cond_28
    invoke-interface {p1, v1}, Landroid/net/http/internal/org/chromium/base/Callback;->onResult(Ljava/lang/Object;)V

    .line 70
    .end local v1    # "currentObject":Ljava/lang/Object;, "TE;"
    :cond_2b
    :goto_2b
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObject:Ljava/lang/Object;

    return-object v1
.end method

.method public whitelist test-api get()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 111
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl<TE;>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;->assertOnValidOrInstrumentationThread()V

    .line 112
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObject:Ljava/lang/Object;

    return-object v0
.end method

.method public blacklist hasObservers()Z
    .registers 2

    .line 118
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl<TE;>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public blacklist removeObserver(Landroid/net/http/internal/org/chromium/base/Callback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TE;>;)V"
        }
    .end annotation

    .line 76
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl<TE;>;"
    .local p1, "obs":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TE;>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->removeObserver(Ljava/lang/Object;)Z

    .line 77
    return-void
.end method

.method public blacklist set(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 87
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;, "Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl<TE;>;"
    .local p1, "object":Ljava/lang/Object;, "TE;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;->assertOnValidThread()V

    .line 88
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObject:Ljava/lang/Object;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 89
    return-void

    .line 92
    :cond_e
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObject:Ljava/lang/Object;

    .line 94
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/supplier/ObservableSupplierImpl;->mObservers:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/base/Callback;

    .line 95
    .local v1, "observer":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TE;>;"
    invoke-interface {v1, p1}, Landroid/net/http/internal/org/chromium/base/Callback;->onResult(Ljava/lang/Object;)V

    .line 96
    .end local v1    # "observer":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TE;>;"
    goto :goto_16

    .line 97
    :cond_26
    return-void
.end method
