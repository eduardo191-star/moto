.class final Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;
.super Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;
.source "ProxyCallbackRequestImpl.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "cronet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl$Natives;
    }
.end annotation


# instance fields
.field private blacklist mIsConsumed:Z

.field private final blacklist mProxyCallbackRequestAdapter:J


# direct methods
.method constructor blacklist <init>(J)V
    .registers 3
    .param p1, "proxyCallbackRequestAdapter"    # J

    .line 28
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;-><init>()V

    .line 29
    iput-wide p1, p0, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;->mProxyCallbackRequestAdapter:J

    .line 30
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 4

    .line 55
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;->mIsConsumed:Z

    if-eqz v0, :cond_5

    .line 56
    return-void

    .line 58
    :cond_5
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImplJni;->get()Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl$Natives;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;->mProxyCallbackRequestAdapter:J

    invoke-interface {v0, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl$Natives;->cancel(J)V

    .line 59
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;->mIsConsumed:Z

    .line 60
    return-void
.end method

.method public blacklist proceed(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 34
    .local p1, "extraHeaders":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;->mIsConsumed:Z

    if-nez v0, :cond_4f

    .line 39
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 42
    .local v0, "output":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 43
    .local v2, "header":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 45
    .end local v2    # "header":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_10

    .line 46
    :cond_2b
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImplJni;->get()Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl$Natives;

    move-result-object v1

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;->mProxyCallbackRequestAdapter:J

    .line 47
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v0, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    invoke-interface {v1, v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl$Natives;->proceed(J[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_47

    .line 50
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;->mIsConsumed:Z

    .line 51
    return-void

    .line 48
    :cond_47
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "One of the headers is invalid"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 35
    .end local v0    # "output":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_4f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This request has already been consumed: either proceed or close has already been called"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
