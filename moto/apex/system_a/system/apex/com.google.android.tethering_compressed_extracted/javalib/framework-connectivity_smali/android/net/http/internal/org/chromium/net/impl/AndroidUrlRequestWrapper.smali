.class Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;
.super Landroid/net/http/internal/org/chromium/net/ExperimentalUrlRequest;
.source "AndroidUrlRequestWrapper.java"


# instance fields
.field private final blacklist mAnnotations:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mBackend:Landroid/net/http/UrlRequest;

.field private final blacklist mEngine:Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;

.field private final blacklist mInitialUrl:Ljava/lang/String;

.field private final blacklist mRequestFinishedInfoListener:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/UrlRequest;Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/lang/String;Ljava/util/Collection;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)V
    .registers 7
    .param p1, "backend"    # Landroid/net/http/UrlRequest;
    .param p2, "engine"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;
    .param p3, "url"    # Ljava/lang/String;
    .param p5, "requestFinishedInfoListener"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/UrlRequest;",
            "Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;",
            ")V"
        }
    .end annotation

    .line 33
    .local p4, "annotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ExperimentalUrlRequest;-><init>()V

    .line 34
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mBackend:Landroid/net/http/UrlRequest;

    .line 35
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mEngine:Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;

    .line 36
    iput-object p3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mInitialUrl:Ljava/lang/String;

    .line 37
    iput-object p4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mAnnotations:Ljava/util/Collection;

    .line 38
    nop

    .line 39
    if-nez p5, :cond_10

    .line 40
    const/4 v0, 0x0

    goto :goto_15

    .line 41
    :cond_10
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    invoke-direct {v0, p5}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;-><init>(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)V

    :goto_15
    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mRequestFinishedInfoListener:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    .line 43
    return-void
.end method

.method static blacklist createAndAddToCallback(Landroid/net/http/UrlRequest;Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/lang/String;Ljava/util/Collection;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;
    .registers 12
    .param p0, "backend"    # Landroid/net/http/UrlRequest;
    .param p1, "callback"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;
    .param p2, "engine"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;
    .param p3, "url"    # Ljava/lang/String;
    .param p5, "requestFinishedInfoListener"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/UrlRequest;",
            "Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;",
            "Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;",
            ")",
            "Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;"
        }
    .end annotation

    .line 89
    .local p4, "annotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .end local p0    # "backend":Landroid/net/http/UrlRequest;
    .end local p2    # "engine":Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;
    .end local p3    # "url":Ljava/lang/String;
    .end local p4    # "annotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .end local p5    # "requestFinishedInfoListener":Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;
    .local v1, "backend":Landroid/net/http/UrlRequest;
    .local v2, "engine":Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;
    .local v3, "url":Ljava/lang/String;
    .local v4, "annotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .local v5, "requestFinishedInfoListener":Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;-><init>(Landroid/net/http/UrlRequest;Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/lang/String;Ljava/util/Collection;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)V

    .line 92
    .local v0, "wrappedRequest":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;
    invoke-virtual {p1, v0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;->setRequest(Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;)V

    .line 93
    return-object v0
.end method


# virtual methods
.method public blacklist cancel()V
    .registers 2

    .line 62
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mBackend:Landroid/net/http/UrlRequest;

    invoke-virtual {v0}, Landroid/net/http/UrlRequest;->cancel()V

    .line 63
    return-void
.end method

.method public blacklist followRedirect()V
    .registers 2

    .line 52
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mBackend:Landroid/net/http/UrlRequest;

    invoke-virtual {v0}, Landroid/net/http/UrlRequest;->followRedirect()V

    .line 53
    return-void
.end method

.method public blacklist getStatus(Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;)V
    .registers 4
    .param p1, "listener"    # Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;

    .line 72
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mBackend:Landroid/net/http/UrlRequest;

    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestStatusListenerWrapper;

    invoke-direct {v1, p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestStatusListenerWrapper;-><init>(Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;)V

    invoke-virtual {v0, v1}, Landroid/net/http/UrlRequest;->getStatus(Landroid/net/http/UrlRequest$StatusListener;)V

    .line 73
    return-void
.end method

.method public blacklist isDone()Z
    .registers 2

    .line 67
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mBackend:Landroid/net/http/UrlRequest;

    invoke-virtual {v0}, Landroid/net/http/UrlRequest;->isDone()Z

    move-result v0

    return v0
.end method

.method blacklist maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V
    .registers 11
    .param p1, "finishedReason"    # I
    .param p2, "responseInfo"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    .param p3, "exception"    # Landroid/net/http/internal/org/chromium/net/CronetException;

    .line 107
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mEngine:Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mInitialUrl:Ljava/lang/String;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mAnnotations:Ljava/util/Collection;

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mRequestFinishedInfoListener:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    .end local p1    # "finishedReason":I
    .end local p2    # "responseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    .end local p3    # "exception":Landroid/net/http/internal/org/chromium/net/CronetException;
    .local v4, "finishedReason":I
    .local v5, "responseInfo":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    .local v6, "exception":Landroid/net/http/internal/org/chromium/net/CronetException;
    invoke-static/range {v0 .. v6}, Landroid/net/http/internal/org/chromium/net/impl/AndroidRequestFinishedInfoWrapper;->reportFinished(Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/lang/String;Ljava/util/Collection;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;ILandroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 115
    return-void
.end method

.method public blacklist read(Ljava/nio/ByteBuffer;)V
    .registers 3
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    .line 57
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mBackend:Landroid/net/http/UrlRequest;

    invoke-virtual {v0, p1}, Landroid/net/http/UrlRequest;->read(Ljava/nio/ByteBuffer;)V

    .line 58
    return-void
.end method

.method public blacklist start()V
    .registers 2

    .line 47
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->mBackend:Landroid/net/http/UrlRequest;

    invoke-virtual {v0}, Landroid/net/http/UrlRequest;->start()V

    .line 48
    return-void
.end method
