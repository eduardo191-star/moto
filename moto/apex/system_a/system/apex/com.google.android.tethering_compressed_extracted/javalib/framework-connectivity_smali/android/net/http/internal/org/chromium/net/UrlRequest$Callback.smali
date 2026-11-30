.class public abstract Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;
.super Ljava/lang/Object;
.source "UrlRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/UrlRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Callback"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 232
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onCanceled(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
    .registers 3
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/UrlRequest;
    .param p2, "info"    # Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;

    .line 320
    return-void
.end method

.method public abstract blacklist onFailed(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V
.end method

.method public abstract blacklist onReadCompleted(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Ljava/nio/ByteBuffer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract blacklist onRedirectReceived(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract blacklist onResponseStarted(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract blacklist onSucceeded(Landroid/net/http/internal/org/chromium/net/UrlRequest;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V
.end method
