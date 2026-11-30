.class Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;
.super Ljava/lang/Object;
.source "AndroidUrlRequestCallbackWrapper.java"

# interfaces
.implements Landroid/net/http/UrlRequest$Callback;


# instance fields
.field private final blacklist mBackend:Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;

.field private blacklist mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;


# direct methods
.method public static synthetic blacklist $r8$lambda$X0TtXpuFV1MY6WC7TvtGC5G9vwE(Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;Landroid/net/http/UrlResponseInfo;)Ljava/lang/Object;
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->lambda$onResponseStarted$1(Landroid/net/http/UrlResponseInfo;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$rzcGTL7FWfM6UHSnjSNsavd4-qA(Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;Landroid/net/http/UrlResponseInfo;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->lambda$onRedirectReceived$0(Landroid/net/http/UrlResponseInfo;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$tafritvfba8wX2Vd4EsLzCpa9fE(Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;Landroid/net/http/UrlResponseInfo;Ljava/nio/ByteBuffer;)Ljava/lang/Object;
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->lambda$onReadCompleted$2(Landroid/net/http/UrlResponseInfo;Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;)V
    .registers 3
    .param p1, "backend"    # Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const-string v0, "Callback is required."

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;

    .line 30
    return-void
.end method

.method private synthetic blacklist lambda$onReadCompleted$2(Landroid/net/http/UrlResponseInfo;Ljava/nio/ByteBuffer;)Ljava/lang/Object;
    .registers 6
    .param p1, "info"    # Landroid/net/http/UrlResponseInfo;
    .param p2, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 76
    nop

    .line 77
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForUrlRequest(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 78
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v1, v2, v0, p2}, Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;->onReadCompleted(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Ljava/nio/ByteBuffer;)V

    .line 79
    const/4 v1, 0x0

    return-object v1
.end method

.method private synthetic blacklist lambda$onRedirectReceived$0(Landroid/net/http/UrlResponseInfo;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6
    .param p1, "info"    # Landroid/net/http/UrlResponseInfo;
    .param p2, "newLocationUrl"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    nop

    .line 46
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForUrlRequest(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 47
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v1, v2, v0, p2}, Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;->onRedirectReceived(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Ljava/lang/String;)V

    .line 49
    const/4 v1, 0x0

    return-object v1
.end method

.method private synthetic blacklist lambda$onResponseStarted$1(Landroid/net/http/UrlResponseInfo;)Ljava/lang/Object;
    .registers 5
    .param p1, "info"    # Landroid/net/http/UrlResponseInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    nop

    .line 61
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForUrlRequest(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 62
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v1, v2, v0}, Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;->onResponseStarted(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V

    .line 63
    const/4 v1, 0x0

    return-object v1
.end method


# virtual methods
.method public whitelist onCanceled(Landroid/net/http/UrlRequest;Landroid/net/http/UrlResponseInfo;)V
    .registers 8
    .param p1, "request"    # Landroid/net/http/UrlRequest;
    .param p2, "info"    # Landroid/net/http/UrlResponseInfo;

    .line 124
    nop

    .line 125
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForUrlRequest(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 127
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    const/4 v1, 0x0

    const/4 v2, 0x2

    :try_start_7
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v3, v4, v0}, Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;->onCanceled(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_15

    .line 130
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v3, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 132
    nop

    .line 133
    return-void

    .line 130
    :catchall_15
    move-exception v3

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v4, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 132
    throw v3
.end method

.method public whitelist onFailed(Landroid/net/http/UrlRequest;Landroid/net/http/UrlResponseInfo;Landroid/net/http/HttpException;)V
    .registers 9
    .param p1, "request"    # Landroid/net/http/UrlRequest;
    .param p2, "info"    # Landroid/net/http/UrlResponseInfo;
    .param p3, "error"    # Landroid/net/http/HttpException;

    .line 107
    nop

    .line 108
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForUrlRequest(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 109
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    nop

    .line 110
    invoke-static {p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->translateCheckedAndroidCronetException(Ljava/lang/Exception;)Landroid/net/http/internal/org/chromium/net/CronetException;

    move-result-object v1

    .line 112
    .local v1, "translatedException":Landroid/net/http/internal/org/chromium/net/CronetException;
    const/4 v2, 0x1

    :try_start_b
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v3, v4, v0, v1}, Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;->onFailed(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_19

    .line 115
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v3, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 117
    nop

    .line 118
    return-void

    .line 115
    :catchall_19
    move-exception v3

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v4, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 117
    throw v3
.end method

.method public whitelist onReadCompleted(Landroid/net/http/UrlRequest;Landroid/net/http/UrlResponseInfo;Ljava/nio/ByteBuffer;)V
    .registers 6
    .param p1, "request"    # Landroid/net/http/UrlRequest;
    .param p2, "info"    # Landroid/net/http/UrlResponseInfo;
    .param p3, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p2, p3}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper$$ExternalSyntheticLambda2;-><init>(Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;Landroid/net/http/UrlResponseInfo;Ljava/nio/ByteBuffer;)V

    const-class v1, Ljava/lang/Exception;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->executeTranslatingCronetExceptions(Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils$CronetWork;Ljava/lang/Class;)Ljava/lang/Object;

    .line 82
    return-void
.end method

.method public whitelist onRedirectReceived(Landroid/net/http/UrlRequest;Landroid/net/http/UrlResponseInfo;Ljava/lang/String;)V
    .registers 6
    .param p1, "request"    # Landroid/net/http/UrlRequest;
    .param p2, "info"    # Landroid/net/http/UrlResponseInfo;
    .param p3, "newLocationUrl"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p3}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;Landroid/net/http/UrlResponseInfo;Ljava/lang/String;)V

    const-class v1, Ljava/lang/Exception;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->executeTranslatingCronetExceptions(Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils$CronetWork;Ljava/lang/Class;)Ljava/lang/Object;

    .line 52
    return-void
.end method

.method public whitelist onResponseStarted(Landroid/net/http/UrlRequest;Landroid/net/http/UrlResponseInfo;)V
    .registers 5
    .param p1, "request"    # Landroid/net/http/UrlRequest;
    .param p2, "info"    # Landroid/net/http/UrlResponseInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;Landroid/net/http/UrlResponseInfo;)V

    const-class v1, Ljava/lang/Exception;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->executeTranslatingCronetExceptions(Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils$CronetWork;Ljava/lang/Class;)Ljava/lang/Object;

    .line 66
    return-void
.end method

.method public whitelist onSucceeded(Landroid/net/http/UrlRequest;Landroid/net/http/UrlResponseInfo;)V
    .registers 8
    .param p1, "request"    # Landroid/net/http/UrlRequest;
    .param p2, "info"    # Landroid/net/http/UrlResponseInfo;

    .line 87
    nop

    .line 88
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForUrlRequest(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 90
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_7
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v3, v4, v0}, Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;->onSucceeded(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_15

    .line 97
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v3, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 99
    nop

    .line 100
    return-void

    .line 97
    :catchall_15
    move-exception v3

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    invoke-virtual {v4, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 99
    throw v3
.end method

.method blacklist setRequest(Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;)V
    .registers 2
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    .line 136
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->mWrappedRequest:Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    .line 137
    return-void
.end method
