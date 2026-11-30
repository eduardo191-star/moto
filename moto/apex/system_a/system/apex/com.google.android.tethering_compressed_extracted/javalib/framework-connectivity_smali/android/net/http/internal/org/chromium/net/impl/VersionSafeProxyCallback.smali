.class final Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;
.super Ljava/lang/Object;
.source "VersionSafeProxyCallback.java"


# static fields
.field private static final blacklist PROXY_CALLBACK_API_LEVEL:I = 0x26


# instance fields
.field private final blacklist mBackend:Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;


# direct methods
.method constructor blacklist <init>(Ljava/util/concurrent/Executor;Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "backend"    # Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;->apiContainsProxyCallbackClass()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 39
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Executor;

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;->mExecutor:Ljava/util/concurrent/Executor;

    .line 40
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;->mBackend:Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

    .line 41
    return-void

    .line 32
    :cond_1a
    new-instance v0, Ljava/lang/AssertionError;

    .line 36
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$ApiVersion;->getMaximumAvailableApiLevel()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 37
    const/16 v2, 0x26

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 33
    const-string v2, "This should not have been created: the Cronet API being used has an ApiLevel of %s, but ProxyCallback was added in ApiLevel %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method private blacklist apiContainsProxyCallbackClass()Z
    .registers 3

    .line 22
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$ApiVersion;->getMaximumAvailableApiLevel()I

    move-result v0

    const/16 v1, 0x26

    if-lt v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method


# virtual methods
.method blacklist getExecutor()Ljava/util/concurrent/Executor;
    .registers 2

    .line 45
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;->mExecutor:Ljava/util/concurrent/Executor;

    return-object v0
.end method

.method blacklist onBeforeTunnelRequest(Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;)V
    .registers 3
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;

    .line 49
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;->mBackend:Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;->onBeforeRequest(Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;)V

    .line 50
    return-void
.end method

.method blacklist onTunnelHeadersReceived(Ljava/util/List;I)Z
    .registers 5
    .param p2, "statusCode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;I)Z"
        }
    .end annotation

    .line 54
    .local p1, "responseHeaders":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;->mBackend:Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;->onResponseReceived(Ljava/util/List;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method
