.class Landroid/net/http/internal/org/chromium/net/impl/AndroidQuicExceptionWrapper;
.super Landroid/net/http/internal/org/chromium/net/QuicException;
.source "AndroidQuicExceptionWrapper.java"


# instance fields
.field private final blacklist mBackend:Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/QuicException;)V
    .registers 4
    .param p1, "backend"    # Landroid/net/http/QuicException;

    .line 19
    invoke-virtual {p1}, Landroid/net/http/QuicException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Landroid/net/http/internal/org/chromium/net/QuicException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 20
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;-><init>(Landroid/net/http/NetworkException;Z)V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidQuicExceptionWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;

    .line 21
    return-void
.end method


# virtual methods
.method public blacklist getConnectionCloseSource()I
    .registers 2

    .line 47
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getCronetInternalErrorCode()I
    .registers 2

    .line 36
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidQuicExceptionWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;->getCronetInternalErrorCode()I

    move-result v0

    return v0
.end method

.method public blacklist getErrorCode()I
    .registers 2

    .line 31
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidQuicExceptionWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;->getErrorCode()I

    move-result v0

    return v0
.end method

.method public blacklist getQuicDetailedErrorCode()I
    .registers 2

    .line 26
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist immediatelyRetryable()Z
    .registers 2

    .line 41
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidQuicExceptionWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;->immediatelyRetryable()Z

    move-result v0

    return v0
.end method
