.class Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;
.super Ljava/lang/Object;
.source "AndroidBidirectionalStreamCallbackWrapper.java"

# interfaces
.implements Landroid/net/http/BidirectionalStream$Callback;


# instance fields
.field private final blacklist mBackend:Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

.field private blacklist mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;


# direct methods
.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;)V
    .registers 3
    .param p1, "backend"    # Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const-string v0, "Callback is required."

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

    .line 32
    return-void
.end method


# virtual methods
.method public whitelist onCanceled(Landroid/net/http/BidirectionalStream;Landroid/net/http/UrlResponseInfo;)V
    .registers 8
    .param p1, "bidirectionalStream"    # Landroid/net/http/BidirectionalStream;
    .param p2, "urlResponseInfo"    # Landroid/net/http/UrlResponseInfo;

    .line 124
    nop

    .line 125
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForBidirectionalStream(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 127
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    const/4 v1, 0x0

    const/4 v2, 0x2

    :try_start_7
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v3, v4, v0}, Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;->onCanceled(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_15

    .line 130
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v3, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 132
    nop

    .line 133
    return-void

    .line 130
    :catchall_15
    move-exception v3

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v4, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 132
    throw v3
.end method

.method public whitelist onFailed(Landroid/net/http/BidirectionalStream;Landroid/net/http/UrlResponseInfo;Landroid/net/http/HttpException;)V
    .registers 9
    .param p1, "bidirectionalStream"    # Landroid/net/http/BidirectionalStream;
    .param p2, "urlResponseInfo"    # Landroid/net/http/UrlResponseInfo;
    .param p3, "e"    # Landroid/net/http/HttpException;

    .line 107
    nop

    .line 108
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForBidirectionalStream(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 109
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    nop

    .line 110
    invoke-static {p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->translateCheckedAndroidCronetException(Ljava/lang/Exception;)Landroid/net/http/internal/org/chromium/net/CronetException;

    move-result-object v1

    .line 112
    .local v1, "exception":Landroid/net/http/internal/org/chromium/net/CronetException;
    const/4 v2, 0x1

    :try_start_b
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v3, v4, v0, v1}, Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;->onFailed(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_19

    .line 115
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v3, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 117
    nop

    .line 118
    return-void

    .line 115
    :catchall_19
    move-exception v3

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v4, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 117
    throw v3
.end method

.method public whitelist onReadCompleted(Landroid/net/http/BidirectionalStream;Landroid/net/http/UrlResponseInfo;Ljava/nio/ByteBuffer;Z)V
    .registers 8
    .param p1, "bidirectionalStream"    # Landroid/net/http/BidirectionalStream;
    .param p2, "urlResponseInfo"    # Landroid/net/http/UrlResponseInfo;
    .param p3, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .param p4, "endOfStream"    # Z

    .line 54
    nop

    .line 55
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForBidirectionalStream(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 56
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v1, v2, v0, p3, p4}, Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;->onReadCompleted(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Ljava/nio/ByteBuffer;Z)V

    .line 57
    return-void
.end method

.method public whitelist onResponseHeadersReceived(Landroid/net/http/BidirectionalStream;Landroid/net/http/UrlResponseInfo;)V
    .registers 6
    .param p1, "bidirectionalStream"    # Landroid/net/http/BidirectionalStream;
    .param p2, "urlResponseInfo"    # Landroid/net/http/UrlResponseInfo;

    .line 43
    nop

    .line 44
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForBidirectionalStream(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 45
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v1, v2, v0}, Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;->onResponseHeadersReceived(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V

    .line 46
    return-void
.end method

.method public whitelist onResponseTrailersReceived(Landroid/net/http/BidirectionalStream;Landroid/net/http/UrlResponseInfo;Landroid/net/http/HeaderBlock;)V
    .registers 8
    .param p1, "bidirectionalStream"    # Landroid/net/http/BidirectionalStream;
    .param p2, "urlResponseInfo"    # Landroid/net/http/UrlResponseInfo;
    .param p3, "headerBlock"    # Landroid/net/http/HeaderBlock;

    .line 75
    nop

    .line 76
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForBidirectionalStream(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 77
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/AndroidHeaderBlockWrapper;

    invoke-direct {v1, p3}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHeaderBlockWrapper;-><init>(Landroid/net/http/HeaderBlock;)V

    .line 79
    .local v1, "specializedHeaderBlock":Landroid/net/http/internal/org/chromium/net/impl/AndroidHeaderBlockWrapper;
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v2, v3, v0, v1}, Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;->onResponseTrailersReceived(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo$HeaderBlock;)V

    .line 81
    return-void
.end method

.method public whitelist onStreamReady(Landroid/net/http/BidirectionalStream;)V
    .registers 4
    .param p1, "bidirectionalStream"    # Landroid/net/http/BidirectionalStream;

    .line 36
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v0, v1}, Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;->onStreamReady(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;)V

    .line 37
    return-void
.end method

.method public whitelist onSucceeded(Landroid/net/http/BidirectionalStream;Landroid/net/http/UrlResponseInfo;)V
    .registers 8
    .param p1, "bidirectionalStream"    # Landroid/net/http/BidirectionalStream;
    .param p2, "urlResponseInfo"    # Landroid/net/http/UrlResponseInfo;

    .line 87
    nop

    .line 88
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForBidirectionalStream(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 90
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_7
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v3, v4, v0}, Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;->onSucceeded(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_15

    .line 97
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v3, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 99
    nop

    .line 100
    return-void

    .line 97
    :catchall_15
    move-exception v3

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v4, v2, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 99
    throw v3
.end method

.method public whitelist onWriteCompleted(Landroid/net/http/BidirectionalStream;Landroid/net/http/UrlResponseInfo;Ljava/nio/ByteBuffer;Z)V
    .registers 8
    .param p1, "bidirectionalStream"    # Landroid/net/http/BidirectionalStream;
    .param p2, "urlResponseInfo"    # Landroid/net/http/UrlResponseInfo;
    .param p3, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .param p4, "endOfStream"    # Z

    .line 65
    nop

    .line 66
    invoke-static {p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;->createForBidirectionalStream(Landroid/net/http/UrlResponseInfo;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;

    move-result-object v0

    .line 67
    .local v0, "specializedResponseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mBackend:Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-virtual {v1, v2, v0, p3, p4}, Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;->onWriteCompleted(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Ljava/nio/ByteBuffer;Z)V

    .line 68
    return-void
.end method

.method blacklist setStream(Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;)V
    .registers 2
    .param p1, "stream"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    .line 136
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->mWrappedStream:Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    .line 137
    return-void
.end method
