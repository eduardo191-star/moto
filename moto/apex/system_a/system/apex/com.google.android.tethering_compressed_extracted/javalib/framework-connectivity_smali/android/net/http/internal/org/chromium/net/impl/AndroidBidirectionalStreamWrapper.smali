.class Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;
.super Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream;
.source "AndroidBidirectionalStreamWrapper.java"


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

.field private final blacklist mBackend:Landroid/net/http/BidirectionalStream;

.field private final blacklist mEngine:Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;

.field private final blacklist mInitialUrl:Ljava/lang/String;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/lang/String;Ljava/util/Collection;)V
    .registers 5
    .param p1, "backend"    # Landroid/net/http/BidirectionalStream;
    .param p2, "engine"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;
    .param p3, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/BidirectionalStream;",
            "Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 31
    .local p4, "annotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream;-><init>()V

    .line 32
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mBackend:Landroid/net/http/BidirectionalStream;

    .line 33
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mEngine:Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;

    .line 34
    iput-object p3, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mInitialUrl:Ljava/lang/String;

    .line 35
    iput-object p4, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mAnnotations:Ljava/util/Collection;

    .line 36
    return-void
.end method

.method static blacklist createAndAddToCallback(Landroid/net/http/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/lang/String;Ljava/util/Collection;)Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;
    .registers 6
    .param p0, "backend"    # Landroid/net/http/BidirectionalStream;
    .param p1, "callback"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;
    .param p2, "engine"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;
    .param p3, "url"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/BidirectionalStream;",
            "Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;",
            "Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;)",
            "Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;"
        }
    .end annotation

    .line 81
    .local p4, "annotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    invoke-direct {v0, p0, p2, p3, p4}, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;-><init>(Landroid/net/http/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/lang/String;Ljava/util/Collection;)V

    .line 83
    .local v0, "wrappedStream":Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;
    invoke-virtual {p1, v0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;->setStream(Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;)V

    .line 84
    return-object v0
.end method


# virtual methods
.method public blacklist cancel()V
    .registers 2

    .line 60
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mBackend:Landroid/net/http/BidirectionalStream;

    invoke-virtual {v0}, Landroid/net/http/BidirectionalStream;->cancel()V

    .line 61
    return-void
.end method

.method public blacklist flush()V
    .registers 2

    .line 55
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mBackend:Landroid/net/http/BidirectionalStream;

    invoke-virtual {v0}, Landroid/net/http/BidirectionalStream;->flush()V

    .line 56
    return-void
.end method

.method public blacklist isDone()Z
    .registers 2

    .line 65
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mBackend:Landroid/net/http/BidirectionalStream;

    invoke-virtual {v0}, Landroid/net/http/BidirectionalStream;->isDone()Z

    move-result v0

    return v0
.end method

.method blacklist maybeReportMetrics(ILandroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;Landroid/net/http/internal/org/chromium/net/CronetException;)V
    .registers 11
    .param p1, "finishedReason"    # I
    .param p2, "responseInfo"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlResponseInfoWrapper;
    .param p3, "exception"    # Landroid/net/http/internal/org/chromium/net/CronetException;

    .line 98
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mEngine:Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mInitialUrl:Ljava/lang/String;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mAnnotations:Ljava/util/Collection;

    const/4 v3, 0x0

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

    .line 100
    return-void
.end method

.method public blacklist read(Ljava/nio/ByteBuffer;)V
    .registers 3
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    .line 45
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mBackend:Landroid/net/http/BidirectionalStream;

    invoke-virtual {v0, p1}, Landroid/net/http/BidirectionalStream;->read(Ljava/nio/ByteBuffer;)V

    .line 46
    return-void
.end method

.method public blacklist start()V
    .registers 2

    .line 40
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mBackend:Landroid/net/http/BidirectionalStream;

    invoke-virtual {v0}, Landroid/net/http/BidirectionalStream;->start()V

    .line 41
    return-void
.end method

.method public blacklist write(Ljava/nio/ByteBuffer;Z)V
    .registers 4
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "endOfStream"    # Z

    .line 50
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->mBackend:Landroid/net/http/BidirectionalStream;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/BidirectionalStream;->write(Ljava/nio/ByteBuffer;Z)V

    .line 51
    return-void
.end method
