.class Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;
.super Landroid/net/http/internal/org/chromium/net/NetworkException;
.source "AndroidNetworkExceptionWrapper.java"


# instance fields
.field private final blacklist mBackend:Landroid/net/http/NetworkException;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/NetworkException;)V
    .registers 3
    .param p1, "backend"    # Landroid/net/http/NetworkException;

    .line 17
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;-><init>(Landroid/net/http/NetworkException;Z)V

    .line 18
    return-void
.end method

.method constructor blacklist <init>(Landroid/net/http/NetworkException;Z)V
    .registers 5
    .param p1, "backend"    # Landroid/net/http/NetworkException;
    .param p2, "expectQuicException"    # Z

    .line 22
    invoke-virtual {p1}, Landroid/net/http/NetworkException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Landroid/net/http/internal/org/chromium/net/NetworkException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 23
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;->mBackend:Landroid/net/http/NetworkException;

    .line 25
    if-nez p2, :cond_18

    instance-of v0, p1, Landroid/net/http/QuicException;

    if-nez v0, :cond_10

    goto :goto_18

    .line 26
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Translating QuicException as NetworkException results in loss of information. Make sure you handle QuicException first. See the stacktrace for where the translation is being performed, and the cause for the exception being translated."

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 33
    :cond_18
    :goto_18
    return-void
.end method


# virtual methods
.method public blacklist getCronetInternalErrorCode()I
    .registers 2

    .line 43
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist getErrorCode()I
    .registers 2

    .line 37
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;->mBackend:Landroid/net/http/NetworkException;

    invoke-virtual {v0}, Landroid/net/http/NetworkException;->getErrorCode()I

    move-result v0

    return v0
.end method

.method public blacklist immediatelyRetryable()Z
    .registers 2

    .line 48
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;->mBackend:Landroid/net/http/NetworkException;

    invoke-virtual {v0}, Landroid/net/http/NetworkException;->isImmediatelyRetryable()Z

    move-result v0

    return v0
.end method
