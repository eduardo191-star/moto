.class public Landroid/net/http/internal/org/chromium/base/RequiredCallback;
.super Ljava/lang/Object;
.source "RequiredCallback.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/Callback;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/net/http/internal/org/chromium/base/Callback<",
        "TT;>;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private blacklist mCallback:Landroid/net/http/internal/org/chromium/base/Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final blacklist mLifetimeAssert:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 17
    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/Callback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "TT;>;)V"
        }
    .end annotation

    .line 23
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/RequiredCallback;, "Landroid/net/http/internal/org/chromium/base/RequiredCallback<TT;>;"
    .local p1, "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;->create(Ljava/lang/Object;)Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/RequiredCallback;->mLifetimeAssert:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

    .line 24
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/RequiredCallback;->mCallback:Landroid/net/http/internal/org/chromium/base/Callback;

    .line 25
    return-void
.end method


# virtual methods
.method public blacklist onResult(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 29
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/RequiredCallback;, "Landroid/net/http/internal/org/chromium/base/RequiredCallback<TT;>;"
    .local p1, "result":Ljava/lang/Object;, "TT;"
    nop

    .line 30
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/RequiredCallback;->mCallback:Landroid/net/http/internal/org/chromium/base/Callback;

    invoke-interface {v0, p1}, Landroid/net/http/internal/org/chromium/base/Callback;->onResult(Ljava/lang/Object;)V

    .line 31
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/RequiredCallback;->mLifetimeAssert:Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;->destroy(Landroid/net/http/internal/org/chromium/base/lifetime/LifetimeAssert;)V

    .line 32
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/RequiredCallback;->mCallback:Landroid/net/http/internal/org/chromium/base/Callback;

    .line 33
    return-void
.end method
