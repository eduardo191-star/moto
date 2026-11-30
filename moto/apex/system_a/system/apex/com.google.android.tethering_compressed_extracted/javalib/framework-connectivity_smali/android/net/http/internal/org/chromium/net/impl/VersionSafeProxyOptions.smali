.class final Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;
.super Ljava/lang/Object;
.source "VersionSafeProxyOptions.java"


# static fields
.field private static final blacklist SET_PROXY_OPTIONS_API_LEVEL:I = 0x26


# instance fields
.field private final blacklist mBackend:Landroid/net/http/internal/org/chromium/net/ProxyOptions;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/ProxyOptions;)V
    .registers 5
    .param p1, "backend"    # Landroid/net/http/internal/org/chromium/net/ProxyOptions;

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;->apiContainsProxyOptionsClass()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 36
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/ProxyOptions;

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;->mBackend:Landroid/net/http/internal/org/chromium/net/ProxyOptions;

    .line 37
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;->mBackend:Landroid/net/http/internal/org/chromium/net/ProxyOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/ProxyOptions;->getProxyList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 41
    return-void

    .line 38
    :cond_1e
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "The list of proxies should never be empty, this is checked in the API layer"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 29
    :cond_26
    new-instance v0, Ljava/lang/AssertionError;

    .line 33
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$ApiVersion;->getMaximumAvailableApiLevel()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 34
    const/16 v2, 0x26

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 30
    const-string v2, "This should have not been created: the Cronet API being used has an ApiLevel of %s, but setProxyOptions was added in ApiLevel %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method private static blacklist apiContainsProxyOptionsClass()Z
    .registers 2

    .line 21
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
.method blacklist createProxyCallbackList()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;",
            ">;"
        }
    .end annotation

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 48
    .local v0, "proxyCallbacks":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;>;"
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;->mBackend:Landroid/net/http/internal/org/chromium/net/ProxyOptions;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/ProxyOptions;->getProxyList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/Proxy;

    .line 52
    .local v2, "proxy":Landroid/net/http/internal/org/chromium/net/Proxy;
    if-nez v2, :cond_1f

    const/4 v3, 0x1

    goto :goto_20

    :cond_1f
    const/4 v3, 0x0

    .line 55
    .local v3, "isDirect":Z
    :goto_20
    nop

    .line 56
    if-eqz v3, :cond_25

    .line 57
    const/4 v4, 0x0

    goto :goto_32

    .line 58
    :cond_25
    new-instance v4, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;

    .line 59
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/Proxy;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v5

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/Proxy;->getCallback()Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;-><init>(Ljava/util/concurrent/Executor;Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;)V

    .line 55
    :goto_32
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    .end local v2    # "proxy":Landroid/net/http/internal/org/chromium/net/Proxy;
    .end local v3    # "isDirect":Z
    goto :goto_f

    .line 61
    :cond_36
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method blacklist createProxyOptionsProto()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 8

    .line 67
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->newBuilder()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;

    move-result-object v0

    .line 68
    .local v0, "proxyOptionsProtoBuilder":Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;->mBackend:Landroid/net/http/internal/org/chromium/net/ProxyOptions;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/ProxyOptions;->getProxyList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_66

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/Proxy;

    .line 70
    .local v2, "proxy":Landroid/net/http/internal/org/chromium/net/Proxy;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;->newBuilder()Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    move-result-object v3

    .line 71
    .local v3, "proxyProtoBuilder":Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    if-nez v2, :cond_26

    .line 72
    sget-object v4, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->DIRECT:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    invoke-virtual {v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->setScheme(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    goto :goto_48

    .line 74
    :cond_26
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/Proxy;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->setHost(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    .line 75
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/Proxy;->getPort()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->setPort(I)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    .line 76
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/Proxy;->getScheme()I

    move-result v4

    .line 77
    .local v4, "scheme":I
    if-nez v4, :cond_40

    .line 78
    sget-object v5, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->HTTP:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    invoke-virtual {v3, v5}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->setScheme(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    goto :goto_48

    .line 79
    :cond_40
    const/4 v5, 0x1

    if-ne v4, v5, :cond_52

    .line 80
    sget-object v5, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;->HTTPS:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;

    invoke-virtual {v3, v5}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->setScheme(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyScheme;)Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;

    .line 91
    .end local v4    # "scheme":I
    :goto_48
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v4

    check-cast v4, Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;

    invoke-virtual {v0, v4}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->addProxies(Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;

    .line 92
    .end local v2    # "proxy":Landroid/net/http/internal/org/chromium/net/Proxy;
    .end local v3    # "proxyProtoBuilder":Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    goto :goto_e

    .line 82
    .restart local v2    # "proxy":Landroid/net/http/internal/org/chromium/net/Proxy;
    .restart local v3    # "proxyProtoBuilder":Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    .restart local v4    # "scheme":I
    :cond_52
    new-instance v1, Ljava/lang/AssertionError;

    .line 86
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 83
    const-string v6, "Unknown Proxy.Scheme: %s. This should have been caught by the API layer"

    invoke-static {v6, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v1

    .line 93
    .end local v2    # "proxy":Landroid/net/http/internal/org/chromium/net/Proxy;
    .end local v3    # "proxyProtoBuilder":Landroid/net/http/internal/org/chromium/net/impl/proto/Proxy$Builder;
    .end local v4    # "scheme":I
    :cond_66
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    return-object v1
.end method
