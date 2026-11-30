.class Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
.super Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;
.source "AndroidUrlResponseInfoWrapper.java"


# instance fields
.field private final blacklist mBackend:Landroid/net/http/UrlResponseInfo;

.field private final blacklist mProxyServerCompat:Ljava/lang/String;


# direct methods
.method private constructor blacklist <init>(Landroid/net/http/UrlResponseInfo;Ljava/lang/String;)V
    .registers 3
    .param p1, "backend"    # Landroid/net/http/UrlResponseInfo;
    .param p2, "proxyServerCompat"    # Ljava/lang/String;

    .line 28
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;-><init>()V

    .line 29
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mBackend:Landroid/net/http/UrlResponseInfo;

    .line 30
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mProxyServerCompat:Ljava/lang/String;

    .line 31
    return-void
.end method

.method public static blacklist createForBidirectionalStream(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    .registers 3
    .param p0, "backend"    # Landroid/net/http/UrlResponseInfo;

    .line 45
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->isResponseInfoNull(Landroid/net/http/UrlResponseInfo;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 46
    goto :goto_e

    .line 47
    :cond_8
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    invoke-direct {v0, p0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;-><init>(Landroid/net/http/UrlResponseInfo;Ljava/lang/String;)V

    move-object v1, v0

    .line 45
    :goto_e
    return-object v1
.end method

.method public static blacklist createForUrlRequest(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    .registers 3
    .param p0, "backend"    # Landroid/net/http/UrlResponseInfo;

    .line 36
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->isResponseInfoNull(Landroid/net/http/UrlResponseInfo;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 37
    const/4 v0, 0x0

    goto :goto_f

    .line 38
    :cond_8
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    const-string v1, ":0"

    invoke-direct {v0, p0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;-><init>(Landroid/net/http/UrlResponseInfo;Ljava/lang/String;)V

    .line 36
    :goto_f
    return-object v0
.end method

.method private static blacklist isResponseInfoNull(Landroid/net/http/UrlResponseInfo;)Z
    .registers 3
    .param p0, "backend"    # Landroid/net/http/UrlResponseInfo;

    .line 53
    const/4 v0, 0x1

    if-nez p0, :cond_4

    .line 54
    return v0

    .line 59
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/net/http/UrlResponseInfo;->getUrl()Ljava/lang/String;
    :try_end_7
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_7} :catch_a

    .line 62
    nop

    .line 63
    const/4 v0, 0x0

    return v0

    .line 60
    :catch_a
    move-exception v1

    .line 61
    .local v1, "e":Ljava/lang/NullPointerException;
    return v0
.end method


# virtual methods
.method public blacklist getAllHeaders()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 93
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mBackend:Landroid/net/http/UrlResponseInfo;

    invoke-virtual {v0}, Landroid/net/http/UrlResponseInfo;->getHeaders()Landroid/net/http/HeaderBlock;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/HeaderBlock;->getAsMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getAllHeadersAsList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 88
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mBackend:Landroid/net/http/UrlResponseInfo;

    invoke-virtual {v0}, Landroid/net/http/UrlResponseInfo;->getHeaders()Landroid/net/http/HeaderBlock;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/HeaderBlock;->getAsList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getHttpStatusCode()I
    .registers 2

    .line 78
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mBackend:Landroid/net/http/UrlResponseInfo;

    invoke-virtual {v0}, Landroid/net/http/UrlResponseInfo;->getHttpStatusCode()I

    move-result v0

    return v0
.end method

.method public blacklist getHttpStatusText()Ljava/lang/String;
    .registers 2

    .line 83
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mBackend:Landroid/net/http/UrlResponseInfo;

    invoke-virtual {v0}, Landroid/net/http/UrlResponseInfo;->getHttpStatusText()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getNegotiatedProtocol()Ljava/lang/String;
    .registers 2

    .line 103
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mBackend:Landroid/net/http/UrlResponseInfo;

    invoke-virtual {v0}, Landroid/net/http/UrlResponseInfo;->getNegotiatedProtocol()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getProxyServer()Ljava/lang/String;
    .registers 2

    .line 108
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mProxyServerCompat:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getReceivedByteCount()J
    .registers 3

    .line 113
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mBackend:Landroid/net/http/UrlResponseInfo;

    invoke-virtual {v0}, Landroid/net/http/UrlResponseInfo;->getReceivedByteCount()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getUrl()Ljava/lang/String;
    .registers 2

    .line 68
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mBackend:Landroid/net/http/UrlResponseInfo;

    invoke-virtual {v0}, Landroid/net/http/UrlResponseInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getUrlChain()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 73
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mBackend:Landroid/net/http/UrlResponseInfo;

    invoke-virtual {v0}, Landroid/net/http/UrlResponseInfo;->getUrlChain()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist wasCached()Z
    .registers 2

    .line 98
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->mBackend:Landroid/net/http/UrlResponseInfo;

    invoke-virtual {v0}, Landroid/net/http/UrlResponseInfo;->wasCached()Z

    move-result v0

    return v0
.end method
