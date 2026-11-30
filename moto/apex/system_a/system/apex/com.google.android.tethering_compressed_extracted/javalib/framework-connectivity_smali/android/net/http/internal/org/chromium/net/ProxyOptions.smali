.class public final Landroid/net/http/internal/org/chromium/net/ProxyOptions;
.super Ljava/lang/Object;
.source "ProxyOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/ProxyOptions$Experimental;
    }
.end annotation


# instance fields
.field private final blacklist mProxyList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/net/Proxy;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/net/Proxy;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 64
    .local p1, "proxyList":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/org/chromium/net/Proxy;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_34

    .line 68
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 69
    .local v0, "nullElemPos":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_28

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_20

    goto :goto_28

    .line 70
    :cond_20
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Null is allowed only as the last element in the proxy list"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 73
    :cond_28
    :goto_28
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/ProxyOptions;->mProxyList:Ljava/util/List;

    .line 74
    return-void

    .line 66
    .end local v0    # "nullElemPos":I
    :cond_34
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ProxyList cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist fromProxyList(Ljava/util/List;)Landroid/net/http/internal/org/chromium/net/ProxyOptions;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/net/Proxy;",
            ">;)",
            "Landroid/net/http/internal/org/chromium/net/ProxyOptions;"
        }
    .end annotation

    .line 40
    .local p0, "proxyList":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/org/chromium/net/Proxy;>;"
    new-instance v0, Landroid/net/http/internal/org/chromium/net/ProxyOptions;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/ProxyOptions;-><init>(Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public blacklist getProxyList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/net/Proxy;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 84
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/ProxyOptions;->mProxyList:Ljava/util/List;

    return-object v0
.end method
