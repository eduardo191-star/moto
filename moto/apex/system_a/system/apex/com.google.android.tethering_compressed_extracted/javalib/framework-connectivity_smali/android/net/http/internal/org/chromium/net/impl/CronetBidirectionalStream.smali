.class public Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
.super Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream;
.source "CronetBidirectionalStream.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "cronet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$State;,
        Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;,
        Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;,
        Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnWriteCompletedRunnable;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private final blacklist mCallback:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;

.field private final blacklist mDelayRequestHeadersUntilFirstFlush:Z

.field private blacklist mEndOfStreamWritten:Z

.field private blacklist mException:Landroid/net/http/internal/org/chromium/net/CronetException;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field private blacklist mFinalUserCallbackThrew:Z

.field private blacklist mFlushCount:I

.field private final blacklist mFlushData:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mInflightDoneCallbackCount:Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;

.field private final blacklist mInitialMethod:Ljava/lang/String;

.field private final blacklist mInitialPriority:I

.field private final blacklist mInitialUrl:Ljava/lang/String;

.field private final blacklist mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

.field private blacklist mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

.field private blacklist mNativeStream:J

.field private final blacklist mNativeStreamLock:Ljava/lang/Object;

.field private final blacklist mNetworkHandle:J

.field private blacklist mNonfinalUserCallbackExceptionCount:I

.field private blacklist mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

.field private blacklist mOnReadCompletedTask:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;

.field private final blacklist mPendingData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mQuicConnectionMigrationAttempted:Z

.field private blacklist mQuicConnectionMigrationSuccessful:Z

.field private blacklist mReadCount:I

.field private blacklist mReadState:I

.field private final blacklist mRequestAnnotations:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

.field private final blacklist mRequestHeaders:[Ljava/lang/String;

.field private blacklist mRequestHeadersSent:Z

.field private blacklist mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

.field private blacklist mTerminalRunnable:Ljava/lang/Runnable;

.field private final blacklist mTrafficStatsTag:I

.field private final blacklist mTrafficStatsTagSet:Z

.field private final blacklist mTrafficStatsUid:I

.field private final blacklist mTrafficStatsUidSet:Z

.field private blacklist mWriteState:I


# direct methods
.method public static synthetic blacklist $r8$lambda$5mF73D6_6bRqxNltswbM2rAW_xM(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->lambda$maybeOnSucceededOnExecutor$1()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$8sj81GnkbSkioUuXxJxoO-Brv4s(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->lambda$onNativeStreamAdapterDestroyed$2()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$TjmrxxyJ4UORo2Zc6h79MJkdcpI(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->lambda$failWithExceptionOnExecutor$4()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$bhzXJ8FJtuVUv-Ijo3xmslYopDI(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->lambda$cancel$0()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$drCyxdEEcQz0uaeFOeYXF3vjiz0(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->onRequestFinished()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCallback(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mCallback:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmInitialMethod(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialMethod:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNativeStreamLock(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmReadState(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)I
    .registers 1

    iget p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRequestHeadersSent(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestHeadersSent:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmResponseInfo(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmWriteState(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)I
    .registers 1

    iget p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmReadState(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;I)V
    .registers 2

    iput p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmRequestHeadersSent(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestHeadersSent:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWriteState(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;I)V
    .registers 2

    iput p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mfailWithExceptionOnExecutor(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Landroid/net/http/internal/org/chromium/net/CronetException;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->failWithExceptionOnExecutor(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$misDoneLocked(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)Z
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->isDoneLocked()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mmaybeOnSucceededOnExecutor(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->maybeOnSucceededOnExecutor()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monNonfinalCallbackException(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Ljava/lang/Exception;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->onNonfinalCallbackException(Ljava/lang/Exception;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smdoesMethodAllowWriteData(Ljava/lang/String;)Z
    .registers 1

    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->doesMethodAllowWriteData(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 58
    return-void
.end method

.method constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;Ljava/lang/String;ILandroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;Ljava/lang/String;Ljava/util/List;ZLjava/util/Collection;ZIZIJ)V
    .registers 29
    .param p1, "requestContext"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "priority"    # I
    .param p4, "callback"    # Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;
    .param p5, "executor"    # Ljava/util/concurrent/Executor;
    .param p6, "httpMethod"    # Ljava/lang/String;
    .param p8, "delayRequestHeadersUntilNextFlush"    # Z
    .param p10, "trafficStatsTagSet"    # Z
    .param p11, "trafficStatsTag"    # I
    .param p12, "trafficStatsUidSet"    # Z
    .param p13, "trafficStatsUid"    # I
    .param p14, "networkHandle"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;",
            "Ljava/lang/String;",
            "I",
            "Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;Z",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;ZIZIJ)V"
        }
    .end annotation

    .line 304
    .local p7, "requestHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    .local p9, "requestAnnotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream;-><init>()V

    .line 157
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    .line 192
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    .line 202
    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    .line 305
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    .line 306
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialUrl:Ljava/lang/String;

    .line 307
    invoke-static/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->convertStreamPriority(I)I

    move-result v1

    iput v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialPriority:I

    .line 308
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;

    move-object/from16 v2, p4

    invoke-direct {v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;-><init>(Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;)V

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mCallback:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;

    .line 309
    move-object/from16 v1, p5

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mExecutor:Ljava/util/concurrent/Executor;

    .line 310
    move-object/from16 v3, p6

    iput-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialMethod:Ljava/lang/String;

    .line 311
    invoke-static/range {p7 .. p7}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->stringsFromHeaderList(Ljava/util/List;)[Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestHeaders:[Ljava/lang/String;

    .line 312
    move/from16 v4, p8

    iput-boolean v4, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mDelayRequestHeadersUntilFirstFlush:Z

    .line 313
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mPendingData:Ljava/util/ArrayList;

    .line 314
    new-instance v5, Ljava/util/ArrayDeque;

    invoke-direct {v5}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFlushData:Ljava/util/ArrayDeque;

    .line 315
    move-object/from16 v5, p9

    iput-object v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestAnnotations:Ljava/util/Collection;

    .line 316
    move/from16 v6, p10

    iput-boolean v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTrafficStatsTagSet:Z

    .line 317
    move/from16 v7, p11

    iput v7, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTrafficStatsTag:I

    .line 318
    move/from16 v8, p12

    iput-boolean v8, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTrafficStatsUidSet:Z

    .line 319
    move/from16 v9, p13

    iput v9, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTrafficStatsUid:I

    .line 320
    move-wide/from16 v10, p14

    iput-wide v10, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNetworkHandle:J

    .line 321
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->getCronetLogger()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    move-result-object v12

    iput-object v12, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    .line 322
    return-void
.end method

.method private blacklist buildCronetTrafficInfo(IZZ)Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;
    .registers 52
    .param p1, "finishedReason"    # I
    .param p2, "quicConnectionMigrationAttempted"    # Z
    .param p3, "quicConnectionMigrationSuccessful"    # Z

    .line 942
    move-object/from16 v0, p0

    .line 943
    nop

    .line 951
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    if-eqz v1, :cond_24

    .line 952
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->getAllHeaders()Ljava/util/Map;

    move-result-object v1

    .line 953
    .local v1, "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->getNegotiatedProtocol()Ljava/lang/String;

    move-result-object v2

    .line 954
    .local v2, "negotiatedProtocol":Ljava/lang/String;
    iget-object v3, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->getHttpStatusCode()I

    move-result v3

    .line 955
    .local v3, "httpStatusCode":I
    iget-object v4, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v4}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->wasCached()Z

    move-result v4

    move-object v14, v2

    move v11, v3

    move/from16 v39, v4

    .local v4, "wasCached":Z
    goto :goto_30

    .line 957
    .end local v1    # "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v2    # "negotiatedProtocol":Ljava/lang/String;
    .end local v3    # "httpStatusCode":I
    .end local v4    # "wasCached":Z
    :cond_24
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    .line 958
    .restart local v1    # "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const-string v2, ""

    .line 959
    .restart local v2    # "negotiatedProtocol":Ljava/lang/String;
    const/4 v3, 0x0

    .line 960
    .restart local v3    # "httpStatusCode":I
    const/4 v4, 0x0

    move-object v14, v2

    move v11, v3

    move/from16 v39, v4

    .line 965
    .end local v2    # "negotiatedProtocol":Ljava/lang/String;
    .end local v3    # "httpStatusCode":I
    .local v11, "httpStatusCode":I
    .local v14, "negotiatedProtocol":Ljava/lang/String;
    .local v39, "wasCached":Z
    :goto_30
    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getSentByteCount()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v40

    .line 970
    .local v40, "requestTotalSizeInBytes":J
    const-wide/16 v2, 0x0

    if-eqz v39, :cond_47

    cmp-long v4, v40, v2

    if-nez v4, :cond_47

    .line 972
    const-wide/16 v4, 0x0

    .line 973
    .local v4, "requestHeaderSizeInBytes":J
    const-wide/16 v6, 0x0

    .local v6, "requestBodySizeInBytes":J
    goto :goto_53

    .line 976
    .end local v4    # "requestHeaderSizeInBytes":J
    .end local v6    # "requestBodySizeInBytes":J
    :cond_47
    iget-object v4, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestHeaders:[Ljava/lang/String;

    .line 977
    invoke-static {v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetRequestCommon;->estimateHeadersSizeInBytes([Ljava/lang/String;)J

    move-result-wide v4

    .line 978
    .restart local v4    # "requestHeaderSizeInBytes":J
    sub-long v6, v40, v4

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 981
    .restart local v6    # "requestBodySizeInBytes":J
    :goto_53
    iget-object v8, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getReceivedByteCount()Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v42

    .line 986
    .local v42, "responseTotalSizeInBytes":J
    if-eqz v39, :cond_69

    cmp-long v8, v42, v2

    if-nez v8, :cond_69

    .line 988
    const-wide/16 v8, 0x0

    .line 989
    .local v8, "responseBodySizeInBytes":J
    const-wide/16 v12, 0x0

    move-wide v9, v8

    .local v12, "responseHeaderSizeInBytes":J
    goto :goto_75

    .line 992
    .end local v8    # "responseBodySizeInBytes":J
    .end local v12    # "responseHeaderSizeInBytes":J
    :cond_69
    nop

    .line 993
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetRequestCommon;->estimateHeadersSizeInBytes(Ljava/util/Map;)J

    move-result-wide v12

    .line 994
    .restart local v12    # "responseHeaderSizeInBytes":J
    sub-long v8, v42, v12

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    move-wide v9, v8

    .line 998
    .local v9, "responseBodySizeInBytes":J
    :goto_75
    iget-object v8, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestStart()Ljava/util/Date;

    move-result-object v8

    if-eqz v8, :cond_a0

    iget-object v8, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getResponseStart()Ljava/util/Date;

    move-result-object v8

    if-eqz v8, :cond_a0

    .line 999
    iget-object v8, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1001
    invoke-virtual {v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getResponseStart()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v15

    iget-object v8, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1002
    invoke-virtual {v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestStart()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v17

    sub-long v15, v15, v17

    .line 1000
    invoke-static/range {v15 .. v16}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v8

    .local v8, "headersLatency":Ljava/time/Duration;
    goto :goto_a4

    .line 1004
    .end local v8    # "headersLatency":Ljava/time/Duration;
    :cond_a0
    invoke-static {v2, v3}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v8

    .line 1008
    .restart local v8    # "headersLatency":Ljava/time/Duration;
    :goto_a4
    iget-object v15, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v15}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestStart()Ljava/util/Date;

    move-result-object v15

    if-eqz v15, :cond_ce

    iget-object v15, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v15}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestEnd()Ljava/util/Date;

    move-result-object v15

    if-eqz v15, :cond_ce

    .line 1009
    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1011
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestEnd()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    iget-object v15, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1012
    invoke-virtual {v15}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestStart()Ljava/util/Date;

    move-result-object v15

    invoke-virtual {v15}, Ljava/util/Date;->getTime()J

    move-result-wide v15

    sub-long/2addr v2, v15

    .line 1010
    invoke-static {v2, v3}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v2

    .local v2, "totalLatency":Ljava/time/Duration;
    goto :goto_d2

    .line 1014
    .end local v2    # "totalLatency":Ljava/time/Duration;
    :cond_ce
    invoke-static {v2, v3}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    .line 1017
    .restart local v2    # "totalLatency":Ljava/time/Duration;
    :goto_d2
    const/4 v3, 0x0

    .line 1018
    .local v3, "networkInternalErrorCode":I
    const/4 v15, 0x0

    .line 1019
    .local v15, "quicNetworkErrorCode":I
    const/16 v16, 0x0

    .line 1020
    .local v16, "source":I
    sget-object v17, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;->UNKNOWN:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;

    .line 1029
    .local v17, "failureReason":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;
    move-object/from16 v44, v1

    .end local v1    # "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .local v44, "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    move-object/from16 v18, v2

    .end local v2    # "totalLatency":Ljava/time/Duration;
    .local v18, "totalLatency":Ljava/time/Duration;
    instance-of v2, v1, Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;

    if-eqz v2, :cond_f3

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;

    .line 1030
    .local v1, "networkException":Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;->getCronetInternalErrorCode()I

    move-result v3

    .line 1031
    sget-object v17, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;->NETWORK:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;

    move/from16 v24, v3

    move/from16 v25, v15

    move/from16 v26, v16

    move-object/from16 v27, v17

    goto :goto_129

    .line 1032
    .end local v1    # "networkException":Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;
    :cond_f3
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    instance-of v2, v1, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;

    if-eqz v2, :cond_112

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;

    .line 1033
    .local v1, "quicException":Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;->getCronetInternalErrorCode()I

    move-result v3

    .line 1034
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;->getQuicDetailedErrorCode()I

    move-result v15

    .line 1035
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;->getConnectionCloseSource()I

    move-result v16

    .line 1036
    sget-object v17, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;->NETWORK:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;

    move/from16 v24, v3

    move/from16 v25, v15

    move/from16 v26, v16

    move-object/from16 v27, v17

    goto :goto_129

    .line 1037
    .end local v1    # "quicException":Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;
    :cond_112
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    if-eqz v1, :cond_121

    .line 1038
    sget-object v17, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;->OTHER:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;

    move/from16 v24, v3

    move/from16 v25, v15

    move/from16 v26, v16

    move-object/from16 v27, v17

    goto :goto_129

    .line 1037
    :cond_121
    move/from16 v24, v3

    move/from16 v25, v15

    move/from16 v26, v16

    move-object/from16 v27, v17

    .line 1041
    .end local v3    # "networkInternalErrorCode":I
    .end local v15    # "quicNetworkErrorCode":I
    .end local v16    # "source":I
    .end local v17    # "failureReason":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;
    .local v24, "networkInternalErrorCode":I
    .local v25, "quicNetworkErrorCode":I
    .local v26, "source":I
    .local v27, "failureReason":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;
    :goto_129
    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;

    .line 1052
    invoke-static/range {p1 .. p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetRequestCommon;->finishedReasonToCronetTrafficInfoRequestTerminalState(I)Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestTerminalState;

    move-result-object v17

    iget v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNonfinalUserCallbackExceptionCount:I

    iget v3, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadCount:I

    iget v15, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFlushCount:I

    move/from16 v16, v1

    iget-boolean v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFinalUserCallbackThrew:Z

    .line 1059
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v23

    move/from16 v22, v1

    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1064
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getSocketReused()Z

    move-result v28

    .line 1065
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/ImplVersion;->getCronetVersion()Ljava/lang/String;

    move-result-object v29

    .line 1066
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->getCronetSource()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    move-result-object v30

    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1068
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDnsStart()Ljava/util/Date;

    move-result-object v1

    move-object/from16 v19, v2

    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDnsEnd()Ljava/util/Date;

    move-result-object v2

    .line 1067
    move-wide/from16 v20, v4

    move v5, v3

    .end local v4    # "requestHeaderSizeInBytes":J
    .local v20, "requestHeaderSizeInBytes":J
    const-wide/16 v3, -0x1

    invoke-static {v1, v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDateDeltaMillisOrDefault(Ljava/util/Date;Ljava/util/Date;J)J

    move-result-wide v31

    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1070
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getSslStart()Ljava/util/Date;

    move-result-object v1

    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getSslEnd()Ljava/util/Date;

    move-result-object v2

    .line 1069
    invoke-static {v1, v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDateDeltaMillisOrDefault(Ljava/util/Date;Ljava/util/Date;J)J

    move-result-wide v33

    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1072
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getConnectStart()Ljava/util/Date;

    move-result-object v1

    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1073
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getConnectEnd()Ljava/util/Date;

    move-result-object v2

    .line 1071
    invoke-static {v1, v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDateDeltaMillisOrDefault(Ljava/util/Date;Ljava/util/Date;J)J

    move-result-wide v35

    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1076
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestStart()Ljava/util/Date;

    move-result-object v1

    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1077
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getSendingStart()Ljava/util/Date;

    move-result-object v2

    .line 1075
    invoke-static {v1, v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDateDeltaMillisOrDefault(Ljava/util/Date;Ljava/util/Date;J)J

    move-result-wide v37

    move-wide/from16 v3, v20

    .end local v20    # "requestHeaderSizeInBytes":J
    .local v3, "requestHeaderSizeInBytes":J
    const/16 v21, 0x1

    move/from16 v20, v15

    move-object/from16 v2, v19

    move/from16 v15, p2

    move/from16 v19, v5

    move-wide v5, v6

    move/from16 v45, v16

    move/from16 v16, p3

    move-wide/from16 v46, v12

    move-object v12, v8

    move-wide/from16 v7, v46

    move-object/from16 v13, v18

    move/from16 v18, v45

    .end local v6    # "requestBodySizeInBytes":J
    .end local v8    # "headersLatency":Ljava/time/Duration;
    .end local v18    # "totalLatency":Ljava/time/Duration;
    .local v5, "requestBodySizeInBytes":J
    .local v7, "responseHeaderSizeInBytes":J
    .local v12, "headersLatency":Ljava/time/Duration;
    .local v13, "totalLatency":Ljava/time/Duration;
    invoke-direct/range {v2 .. v38}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;-><init>(JJJJILjava/time/Duration;Ljava/time/Duration;Ljava/lang/String;ZZLandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestTerminalState;IIIZZIIIILandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;ZLjava/lang/String;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;JJJJ)V

    .line 1041
    return-object v2
.end method

.method private static blacklist convertStreamPriority(I)I
    .registers 3
    .param p0, "priority"    # I

    .line 1108
    packed-switch p0, :pswitch_data_16

    .line 1120
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid stream priority."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1118
    :pswitch_b
    const/4 v0, 0x5

    return v0

    .line 1116
    :pswitch_d
    const/4 v0, 0x4

    return v0

    .line 1114
    :pswitch_f
    const/4 v0, 0x3

    return v0

    .line 1112
    :pswitch_11
    const/4 v0, 0x2

    return v0

    .line 1110
    :pswitch_13
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
        :pswitch_b
    .end packed-switch
.end method

.method private blacklist destroyNativeStreamLocked()V
    .registers 8

    .line 1178
    nop

    .line 1179
    const-string v0, "CronetBidirectionalStream#destroyNativeStreamLocked"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1180
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "destroyNativeStreamLocked "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/base/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1181
    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStream:J
    :try_end_25
    .catchall {:try_start_7 .. :try_end_25} :catchall_62

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_31

    .line 1195
    if-eqz v0, :cond_30

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1182
    :cond_30
    return-void

    .line 1184
    :cond_31
    :try_start_31
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;

    move-result-object v1

    iget-wide v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStream:J

    invoke-interface {v1, v5, v6}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;->destroy(J)V

    .line 1185
    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    const/4 v2, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_42

    move v1, v2

    goto :goto_43

    :cond_42
    move v1, v5

    .line 1186
    .local v1, "readStarted":Z
    :goto_43
    iget v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    if-eqz v6, :cond_48

    goto :goto_49

    :cond_48
    move v2, v5

    .line 1187
    .local v2, "writeStarted":Z
    :goto_49
    nop

    .line 1188
    if-eqz v1, :cond_51

    .line 1189
    iget-object v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    invoke-virtual {v5}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->onRequestDestroyed()V

    .line 1191
    :cond_51
    iput-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStream:J

    .line 1192
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

    if-eqz v3, :cond_5c

    .line 1193
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

    invoke-interface {v3}, Ljava/lang/Runnable;->run()V
    :try_end_5c
    .catchall {:try_start_31 .. :try_end_5c} :catchall_62

    .line 1195
    .end local v1    # "readStarted":Z
    .end local v2    # "writeStarted":Z
    :cond_5c
    if-eqz v0, :cond_61

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1196
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_61
    return-void

    .line 1178
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_62
    move-exception v1

    if-eqz v0, :cond_6d

    :try_start_65
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_69

    goto :goto_6d

    :catchall_69
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6d
    :goto_6d
    throw v1
.end method

.method private static blacklist doesMethodAllowWriteData(Ljava/lang/String;)Z
    .registers 2
    .param p0, "methodName"    # Ljava/lang/String;

    .line 1086
    const-string v0, "GET"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "HEAD"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method private blacklist failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V
    .registers 4
    .param p1, "exception"    # Landroid/net/http/internal/org/chromium/net/CronetException;

    .line 1230
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$4;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$4;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    const-string v1, "failWithException"

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1238
    return-void
.end method

.method private blacklist failWithExceptionOnExecutor(Landroid/net/http/internal/org/chromium/net/CronetException;)V
    .registers 4
    .param p1, "e"    # Landroid/net/http/internal/org/chromium/net/CronetException;

    .line 1200
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    .line 1202
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1203
    :try_start_5
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->isDoneLocked()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1204
    monitor-exit v0

    return-void

    .line 1206
    :cond_d
    const/4 v1, 0x6

    iput v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    iput v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    .line 1207
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda3;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTerminalRunnable:Ljava/lang/Runnable;

    .line 1212
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->destroyNativeStreamLocked()V

    .line 1213
    monitor-exit v0

    .line 1214
    return-void

    .line 1213
    :catchall_1e
    move-exception v1

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_1e

    throw v1
.end method

.method private blacklist getFinishedReason()I
    .registers 4

    .line 904
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->throwIfNotInTerminalState()V

    .line 905
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    packed-switch v0, :pswitch_data_30

    .line 914
    :pswitch_8
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cronet bidirectional stream read state is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " which is not a valid finished state!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 907
    :pswitch_29
    const/4 v0, 0x0

    return v0

    .line 912
    :pswitch_2b
    const/4 v0, 0x1

    return v0

    .line 909
    :pswitch_2d
    const/4 v0, 0x2

    return v0

    nop

    :pswitch_data_30
    .packed-switch 0x5
        :pswitch_2d
        :pswitch_2b
        :pswitch_29
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_2b
    .end packed-switch
.end method

.method private blacklist getTerminalStateAsString()Ljava/lang/String;
    .registers 4

    .line 770
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->throwIfNotInTerminalState()V

    .line 771
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    packed-switch v0, :pswitch_data_2a

    .line 781
    :pswitch_8
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    .line 782
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Unknown callback type to execute: %d"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 777
    :pswitch_1e
    const-string v0, "ERROR_POSTING_TO_EXECUTOR"

    return-object v0

    .line 773
    :pswitch_21
    const-string v0, "SUCCESS"

    return-object v0

    .line 775
    :pswitch_24
    const-string v0, "ERROR"

    return-object v0

    .line 779
    :pswitch_27
    const-string v0, "CANCELED"

    return-object v0

    :pswitch_data_2a
    .packed-switch 0x5
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_1e
    .end packed-switch
.end method

.method private static blacklist headersListFromStrings([Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 6
    .param p0, "headers"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1090
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    div-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1091
    .local v0, "headersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_9
    array-length v2, p0

    if-ge v1, v2, :cond_1d

    .line 1092
    new-instance v2, Ljava/util/AbstractMap$SimpleImmutableEntry;

    aget-object v3, p0, v1

    add-int/lit8 v4, v1, 0x1

    aget-object v4, p0, v4

    invoke-direct {v2, v3, v4}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1091
    add-int/lit8 v1, v1, 0x2

    goto :goto_9

    .line 1094
    .end local v1    # "i":I
    :cond_1d
    return-object v0
.end method

.method private blacklist isDoneLocked()Z
    .registers 5

    .line 552
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    if-eqz v0, :cond_e

    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStream:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private blacklist isInTerminalState()Z
    .registers 4

    .line 805
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    const/4 v2, 0x0

    if-eq v0, v1, :cond_8

    .line 806
    return v2

    .line 808
    :cond_8
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    packed-switch v0, :pswitch_data_10

    .line 815
    :pswitch_d
    return v2

    .line 813
    :pswitch_e
    const/4 v0, 0x1

    return v0

    :pswitch_data_10
    .packed-switch 0x5
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_d
        :pswitch_d
        :pswitch_e
    .end packed-switch
.end method

.method private synthetic blacklist lambda$cancel$0()V
    .registers 3

    .line 536
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mCallback:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v0, p0, v1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;->onCanceled(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V

    .line 537
    return-void
.end method

.method private synthetic blacklist lambda$failWithExceptionOnExecutor$4()V
    .registers 4

    .line 1209
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mCallback:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    invoke-virtual {v0, p0, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;->onFailed(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 1211
    return-void
.end method

.method private synthetic blacklist lambda$maybeOnSucceededOnExecutor$1()V
    .registers 3

    .line 574
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mCallback:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v0, p0, v1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$BidirectionalStreamCallback;->onSucceeded(Landroid/net/http/internal/org/chromium/net/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;)V

    .line 575
    return-void
.end method

.method private synthetic blacklist lambda$onNativeStreamAdapterDestroyed$2()V
    .registers 3

    .line 873
    :try_start_0
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTerminalRunnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_d
    .catchall {:try_start_0 .. :try_end_5} :catchall_b

    .line 877
    :goto_5
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInflightDoneCallbackCount:Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;->decrement()V

    .line 878
    goto :goto_16

    .line 877
    :catchall_b
    move-exception v0

    goto :goto_17

    .line 874
    :catch_d
    move-exception v0

    .line 875
    .local v0, "e":Ljava/lang/Exception;
    :try_start_e
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->getTerminalStateAsString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->onFinalCallbackException(Ljava/lang/String;Ljava/lang/Exception;)V
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_b

    .end local v0    # "e":Ljava/lang/Exception;
    goto :goto_5

    .line 879
    :goto_16
    return-void

    .line 877
    :goto_17
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInflightDoneCallbackCount:Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;->decrement()V

    .line 878
    throw v0
.end method

.method static synthetic blacklist lambda$postTaskToExecutor$3(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 5
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 1135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CronetBidirectionalStream#postTaskToExecutor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " running callback"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1136
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1140
    .local v0, "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_1d
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_26

    .line 1141
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1142
    .end local v0    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_25
    return-void

    .line 1135
    .restart local v0    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_26
    move-exception v1

    if-eqz v0, :cond_31

    :try_start_29
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    goto :goto_31

    :catchall_2d
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_31
    :goto_31
    throw v1
.end method

.method private blacklist maybeOnSucceededOnExecutor()V
    .registers 5

    .line 559
    const-string v0, "CronetBidirectionalStream#maybeOnSucceededOnExecutor"

    .line 560
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 562
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_42

    .line 563
    :try_start_9
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->isDoneLocked()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 564
    monitor-exit v1
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_3f

    .line 578
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 564
    :cond_15
    return-void

    .line 566
    :cond_16
    :try_start_16
    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    const/16 v3, 0xa

    if-ne v2, v3, :cond_38

    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    const/4 v3, 0x4

    if-eq v2, v3, :cond_22

    goto :goto_38

    .line 569
    :cond_22
    const/4 v2, 0x7

    iput v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    iput v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    .line 572
    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda5;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V

    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTerminalRunnable:Ljava/lang/Runnable;

    .line 576
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->destroyNativeStreamLocked()V

    .line 577
    monitor-exit v1
    :try_end_32
    .catchall {:try_start_16 .. :try_end_32} :catchall_3f

    .line 578
    if-eqz v0, :cond_37

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 579
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_37
    return-void

    .line 567
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_38
    :goto_38
    :try_start_38
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_3f

    .line 578
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 567
    :cond_3e
    return-void

    .line 577
    :catchall_3f
    move-exception v2

    :try_start_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :try_start_41
    throw v2
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_42

    .line 559
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :catchall_42
    move-exception v1

    if-eqz v0, :cond_4d

    :try_start_45
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_49

    goto :goto_4d

    :catchall_49
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4d
    :goto_4d
    throw v1
.end method

.method private blacklist onError(IIIILjava/lang/String;J)V
    .registers 16
    .param p1, "errorCode"    # I
    .param p2, "nativeError"    # I
    .param p3, "nativeQuicError"    # I
    .param p4, "source"    # I
    .param p5, "errorString"    # Ljava/lang/String;
    .param p6, "receivedByteCount"    # J

    .line 747
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    if-eqz v0, :cond_9

    .line 748
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v0, p6, p7}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->setReceivedByteCount(J)V

    .line 750
    :cond_9
    const/16 v0, 0xa

    const-string v1, "Exception in BidirectionalStream: "

    if-eq p1, v0, :cond_30

    if-eqz p3, :cond_12

    goto :goto_30

    .line 759
    :cond_12
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/BidirectionalStreamNetworkException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/BidirectionalStreamNetworkException;-><init>(Ljava/lang/String;II)V

    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    goto :goto_4d

    .line 751
    :cond_30
    :goto_30
    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    .end local p1    # "errorCode":I
    .end local p2    # "nativeError":I
    .end local p3    # "nativeQuicError":I
    .end local p4    # "source":I
    .local v4, "errorCode":I
    .local v5, "nativeError":I
    .local v6, "nativeQuicError":I
    .local v7, "source":I
    invoke-direct/range {v2 .. v7}, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;-><init>(Ljava/lang/String;IIII)V

    invoke-direct {p0, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 765
    :goto_4d
    return-void
.end method

.method private blacklist onFinalCallbackException(Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 6
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/lang/Exception;

    .line 1241
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFinalUserCallbackThrew:Z

    .line 1242
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " method"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1243
    return-void
.end method

.method private blacklist onNativeStreamAdapterDestroyed(Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;ZZ)V
    .registers 13
    .param p1, "metrics"    # Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;
    .param p2, "quicConnectionMigrationAttempted"    # Z
    .param p3, "quicConnectionMigrationSuccessful"    # Z

    .line 842
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    if-nez v0, :cond_6

    .line 844
    nop

    .line 845
    return-void

    .line 847
    :cond_6
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->throwIfNotInTerminalState()V

    .line 848
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTerminalRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_1c

    .line 849
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_14

    .line 858
    return-void

    .line 852
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Expected a terminal runnable, but found none."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 860
    :cond_1c
    nop

    .line 861
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 862
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    if-nez v0, :cond_29

    .line 866
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->empty()Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 868
    :cond_29
    iput-boolean p2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mQuicConnectionMigrationAttempted:Z

    .line 869
    iput-boolean p3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mQuicConnectionMigrationSuccessful:Z

    .line 870
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V

    .line 880
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->getTerminalStateAsString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "executeTerminalCallback[%s]"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 870
    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 882
    :try_start_43
    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/RequestFinishedInfoImpl;

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialUrl:Ljava/lang/String;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestAnnotations:Ljava/util/Collection;

    iget-object v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 887
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->getFinishedReason()I

    move-result v6

    iget-object v7, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    iget-object v8, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    invoke-direct/range {v2 .. v8}, Landroid/net/http/internal/org/chromium/net/impl/RequestFinishedInfoImpl;-><init>(Ljava/lang/String;Ljava/util/Collection;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Metrics;ILandroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 890
    .local v2, "requestFinishedInfo":Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInflightDoneCallbackCount:Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->reportRequestFinished(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;)V
    :try_end_5e
    .catchall {:try_start_43 .. :try_end_5e} :catchall_65

    .line 893
    .end local v2    # "requestFinishedInfo":Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInflightDoneCallbackCount:Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;->decrement()V

    .line 894
    nop

    .line 895
    return-void

    .line 893
    :catchall_65
    move-exception v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInflightDoneCallbackCount:Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;->decrement()V

    .line 894
    throw v0
.end method

.method private blacklist onNonfinalCallbackException(Ljava/lang/Exception;)V
    .registers 5
    .param p1, "e"    # Ljava/lang/Exception;

    .line 1221
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNonfinalUserCallbackExceptionCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNonfinalUserCallbackExceptionCount:I

    .line 1222
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CallbackExceptionImpl;

    const-string v1, "CalledByNative method has thrown an exception"

    invoke-direct {v0, v1, p1}, Landroid/net/http/internal/org/chromium/net/impl/CallbackExceptionImpl;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1224
    .local v0, "streamError":Landroid/net/http/internal/org/chromium/net/CallbackException;
    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Exception in CalledByNative method"

    invoke-static {v1, v2, p1}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1225
    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->failWithExceptionOnExecutor(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 1226
    return-void
.end method

.method private blacklist onReadCompleted(Ljava/nio/ByteBuffer;IIIJ)V
    .registers 10
    .param p1, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .param p2, "bytesRead"    # I
    .param p3, "initialPosition"    # I
    .param p4, "initialLimit"    # I
    .param p5, "receivedByteCount"    # J

    .line 660
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v0, p5, p6}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->setReceivedByteCount(J)V

    .line 661
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    const/4 v1, 0x0

    if-ne v0, p3, :cond_40

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    if-eq v0, p4, :cond_13

    goto :goto_40

    .line 666
    :cond_13
    if-ltz p2, :cond_35

    add-int v0, p3, p2

    if-le v0, p4, :cond_1a

    goto :goto_35

    .line 670
    :cond_1a
    add-int v0, p3, p2

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 671
    nop

    .line 672
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mOnReadCompletedTask:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;

    iput-object p1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->mByteBuffer:Ljava/nio/ByteBuffer;

    .line 673
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mOnReadCompletedTask:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;

    if-nez p2, :cond_2a

    const/4 v1, 0x1

    goto :goto_2b

    :cond_2a
    const/4 v1, 0x0

    :goto_2b
    iput-boolean v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;->mEndOfStream:Z

    .line 674
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mOnReadCompletedTask:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;

    const-string v1, "onReadCompleted"

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 675
    return-void

    .line 667
    :cond_35
    :goto_35
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;

    const-string v2, "Invalid number of bytes read"

    invoke-direct {v0, v2, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 668
    return-void

    .line 662
    :cond_40
    :goto_40
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;

    const-string v2, "ByteBuffer modified externally during read"

    invoke-direct {v0, v2, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 664
    return-void
.end method

.method private blacklist onRequestFinished()V
    .registers 7

    .line 927
    nop

    .line 928
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    .line 929
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->getLogId()J

    move-result-wide v1

    .line 931
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->getFinishedReason()I

    move-result v3

    iget-boolean v4, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mQuicConnectionMigrationAttempted:Z

    iget-boolean v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mQuicConnectionMigrationSuccessful:Z

    .line 930
    invoke-direct {p0, v3, v4, v5}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->buildCronetTrafficInfo(IZZ)Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;

    move-result-object v3

    .line 928
    invoke-virtual {v0, v1, v2, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;->logCronetTrafficInfo(JLandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;)V

    .line 935
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->onRequestFinished()V

    .line 936
    return-void
.end method

.method private blacklist onResponseHeadersReceived(ILjava/lang/String;[Ljava/lang/String;J)V
    .registers 10
    .param p1, "httpStatusCode"    # I
    .param p2, "negotiatedProtocol"    # Ljava/lang/String;
    .param p3, "headers"    # [Ljava/lang/String;
    .param p4, "receivedByteCount"    # J

    .line 623
    nop

    .line 624
    :try_start_1
    invoke-direct/range {p0 .. p5}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->prepareResponseInfoOnNetworkThread(ILjava/lang/String;[Ljava/lang/String;J)Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_7} :catch_13

    .line 629
    nop

    .line 630
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$2;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$2;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V

    const-string v1, "onResponseHeadersReceived"

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 650
    return-void

    .line 626
    :catch_13
    move-exception v0

    .line 627
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;

    const-string v2, "Cannot prepare ResponseInfo"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 628
    return-void
.end method

.method private blacklist onResponseTrailersReceived([Ljava/lang/String;)V
    .registers 5
    .param p1, "trailers"    # [Ljava/lang/String;

    .line 716
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl$HeaderBlockImpl;

    .line 717
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->headersListFromStrings([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl$HeaderBlockImpl;-><init>(Ljava/util/List;)V

    .line 718
    .local v0, "trailersBlock":Landroid/net/http/internal/org/chromium/net/UrlResponseInfo$HeaderBlock;
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$3;

    invoke-direct {v1, p0, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$3;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Landroid/net/http/internal/org/chromium/net/UrlResponseInfo$HeaderBlock;)V

    const-string v2, "onResponseTrailersReceived"

    invoke-direct {p0, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 736
    return-void
.end method

.method private blacklist onStreamReady(Z)V
    .registers 4
    .param p1, "requestHeadersSent"    # Z

    .line 584
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$1;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$1;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Z)V

    const-string v1, "onStreamReady"

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 609
    return-void
.end method

.method private blacklist onWritevCompleted([Ljava/nio/ByteBuffer;[I[IZ)V
    .registers 10
    .param p1, "byteBuffers"    # [Ljava/nio/ByteBuffer;
    .param p2, "initialPositions"    # [I
    .param p3, "initialLimits"    # [I
    .param p4, "endOfStream"    # Z

    .line 684
    nop

    .line 685
    nop

    .line 686
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v0

    .line 687
    :try_start_5
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->isDoneLocked()Z

    move-result v1

    if-eqz v1, :cond_d

    monitor-exit v0

    return-void

    .line 688
    :cond_d
    const/16 v1, 0x8

    iput v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    .line 690
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFlushData:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1c

    .line 691
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->sendFlushDataLocked()V

    .line 693
    :cond_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_5e

    .line 694
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1e
    array-length v1, p1

    if-ge v0, v1, :cond_5d

    .line 695
    aget-object v1, p1, v0

    .line 696
    .local v1, "buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    aget v3, p2, v0

    if-ne v2, v3, :cond_51

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    aget v3, p3, v0

    if-eq v2, v3, :cond_34

    goto :goto_51

    .line 703
    :cond_34
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 704
    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnWriteCompletedRunnable;

    if-eqz p4, :cond_45

    array-length v3, p1

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    if-ne v0, v3, :cond_45

    goto :goto_46

    :cond_45
    const/4 v4, 0x0

    :goto_46
    invoke-direct {v2, p0, v1, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnWriteCompletedRunnable;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Ljava/nio/ByteBuffer;Z)V

    const-string v3, "onWritevCompleted"

    invoke-direct {p0, v2, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 694
    .end local v1    # "buffer":Ljava/nio/ByteBuffer;
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 697
    .restart local v1    # "buffer":Ljava/nio/ByteBuffer;
    :cond_51
    :goto_51
    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;

    const-string v3, "ByteBuffer modified externally during write"

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 700
    return-void

    .line 711
    .end local v0    # "i":I
    .end local v1    # "buffer":Ljava/nio/ByteBuffer;
    :cond_5d
    return-void

    .line 693
    :catchall_5e
    move-exception v1

    :try_start_5f
    monitor-exit v0
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_5e

    throw v1
.end method

.method private blacklist postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 7
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "name"    # Ljava/lang/String;

    .line 1129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CronetBidirectionalStream#postTaskToExecutor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1130
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1133
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_17
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda4;

    invoke-direct {v2, p2, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_21
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_17 .. :try_end_21} :catch_24
    .catchall {:try_start_17 .. :try_end_21} :catchall_22

    .line 1154
    goto :goto_39

    .line 1129
    :catchall_22
    move-exception v1

    goto :goto_42

    .line 1143
    :catch_24
    move-exception v1

    .line 1144
    .local v1, "failException":Ljava/util/concurrent/RejectedExecutionException;
    :try_start_25
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Exception posting task to executor"

    invoke-static {v2, v3, v1}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1150
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_2f
    .catchall {:try_start_25 .. :try_end_2f} :catchall_22

    .line 1151
    const/16 v3, 0xb

    :try_start_31
    iput v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    iput v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    .line 1152
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->destroyNativeStreamLocked()V

    .line 1153
    monitor-exit v2
    :try_end_39
    .catchall {:try_start_31 .. :try_end_39} :catchall_3f

    .line 1155
    .end local v1    # "failException":Ljava/util/concurrent/RejectedExecutionException;
    :goto_39
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1156
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_3e
    return-void

    .line 1153
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v1    # "failException":Ljava/util/concurrent/RejectedExecutionException;
    :catchall_3f
    move-exception v3

    :try_start_40
    monitor-exit v2
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .end local p1    # "task":Ljava/lang/Runnable;
    .end local p2    # "name":Ljava/lang/String;
    :try_start_41
    throw v3
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_22

    .line 1129
    .end local v1    # "failException":Ljava/util/concurrent/RejectedExecutionException;
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .restart local p1    # "task":Ljava/lang/Runnable;
    .restart local p2    # "name":Ljava/lang/String;
    :goto_42
    if-eqz v0, :cond_4c

    :try_start_44
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    goto :goto_4c

    :catchall_48
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4c
    :goto_4c
    throw v1
.end method

.method private blacklist prepareResponseInfoOnNetworkThread(ILjava/lang/String;[Ljava/lang/String;J)Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;
    .registers 16
    .param p1, "httpStatusCode"    # I
    .param p2, "negotiatedProtocol"    # Ljava/lang/String;
    .param p3, "headers"    # [Ljava/lang/String;
    .param p4, "receivedByteCount"    # J

    .line 1163
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialUrl:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 1165
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 1168
    invoke-static {p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->headersListFromStrings([Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    const-string v3, ""

    move v2, p1

    move-object v6, p2

    move-wide v8, p4

    .end local p1    # "httpStatusCode":I
    .end local p2    # "negotiatedProtocol":Ljava/lang/String;
    .end local p4    # "receivedByteCount":J
    .local v2, "httpStatusCode":I
    .local v6, "negotiatedProtocol":Ljava/lang/String;
    .local v8, "receivedByteCount":J
    invoke-direct/range {v0 .. v9}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;-><init>(Ljava/util/List;ILjava/lang/String;Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;J)V

    .line 1173
    .local v0, "responseInfo":Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;
    return-object v0
.end method

.method private blacklist sendFlushDataLocked()V
    .registers 10

    .line 475
    nop

    .line 476
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFlushData:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    .line 477
    .local v0, "size":I
    new-array v4, v0, [Ljava/nio/ByteBuffer;

    .line 478
    .local v4, "buffers":[Ljava/nio/ByteBuffer;
    new-array v5, v0, [I

    .line 479
    .local v5, "positions":[I
    new-array v6, v0, [I

    .line 480
    .local v6, "limits":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_e
    if-ge v1, v0, :cond_29

    .line 481
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFlushData:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    .line 482
    .local v2, "buffer":Ljava/nio/ByteBuffer;
    aput-object v2, v4, v1

    .line 483
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    aput v3, v5, v1

    .line 484
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    aput v3, v6, v1

    .line 480
    .end local v2    # "buffer":Ljava/nio/ByteBuffer;
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 486
    .end local v1    # "i":I
    :cond_29
    nop

    .line 487
    nop

    .line 488
    const/16 v1, 0x9

    iput v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    .line 489
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestHeadersSent:Z

    .line 490
    move v2, v1

    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;

    move-result-object v1

    move v7, v2

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStream:J

    iget-boolean v8, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mEndOfStreamWritten:Z

    if-eqz v8, :cond_47

    iget-object v8, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mPendingData:Ljava/util/ArrayList;

    .line 496
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_47

    goto :goto_48

    :cond_47
    const/4 v7, 0x0

    .line 491
    :goto_48
    invoke-interface/range {v1 .. v7}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;->writevData(J[Ljava/nio/ByteBuffer;[I[IZ)Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 502
    return-void

    .line 499
    :cond_4f
    const/16 v1, 0x8

    iput v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    .line 500
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unable to call native writev."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static blacklist stringsFromHeaderList(Ljava/util/List;)[Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1098
    .local p0, "headersList":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 1099
    .local v0, "headersArray":[Ljava/lang/String;
    const/4 v1, 0x0

    .line 1100
    .local v1, "i":I
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1101
    .local v3, "requestHeader":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    add-int/lit8 v4, v1, 0x1

    .end local v1    # "i":I
    .local v4, "i":I
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    aput-object v5, v0, v1

    .line 1102
    add-int/lit8 v1, v4, 0x1

    .end local v4    # "i":I
    .restart local v1    # "i":I
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    aput-object v5, v0, v4

    .line 1103
    .end local v3    # "requestHeader":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_d

    .line 1104
    :cond_2e
    return-object v0
.end method

.method private blacklist throwIfNotInTerminalState()V
    .registers 4

    .line 822
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->isInTerminalState()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 829
    return-void

    .line 823
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    .line 827
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 824
    const-string v2, "Expected the bidirectional stream to be in a terminal state! readState = %d, writeState = %d"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist cancel()V
    .registers 4

    .line 528
    const-string v0, "CronetBidirectionalStream#cancel"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 529
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_34

    .line 530
    :try_start_9
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->isDoneLocked()Z

    move-result v2

    if-nez v2, :cond_2a

    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    if-nez v2, :cond_14

    goto :goto_2a

    .line 533
    :cond_14
    const/4 v2, 0x5

    iput v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    iput v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    .line 534
    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V

    iput-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTerminalRunnable:Ljava/lang/Runnable;

    .line 538
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->destroyNativeStreamLocked()V

    .line 539
    monitor-exit v1
    :try_end_24
    .catchall {:try_start_9 .. :try_end_24} :catchall_31

    .line 540
    if-eqz v0, :cond_29

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 541
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_29
    return-void

    .line 531
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_2a
    :goto_2a
    :try_start_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_31

    .line 540
    if-eqz v0, :cond_30

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 531
    :cond_30
    return-void

    .line 539
    :catchall_31
    move-exception v2

    :try_start_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :try_start_33
    throw v2
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_34

    .line 528
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :catchall_34
    move-exception v1

    if-eqz v0, :cond_3f

    :try_start_37
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3b

    goto :goto_3f

    :catchall_3b
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3f
    :goto_3f
    throw v1
.end method

.method public blacklist flush()V
    .registers 7

    .line 431
    const-string v0, "CronetBidirectionalStream#flush"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 432
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_88

    .line 433
    :try_start_9
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->isDoneLocked()Z

    move-result v2

    if-nez v2, :cond_7e

    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    const/16 v3, 0x8

    const/16 v4, 0x9

    if-eq v2, v3, :cond_1c

    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    if-eq v2, v4, :cond_1c

    goto :goto_7e

    .line 438
    :cond_1c
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mPendingData:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4f

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFlushData:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 441
    iget-boolean v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestHeadersSent:Z

    if-nez v2, :cond_48

    .line 442
    iput-boolean v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestHeadersSent:Z

    .line 443
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStream:J

    invoke-interface {v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;->sendRequestHeaders(J)V

    .line 444
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialMethod:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->doesMethodAllowWriteData(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_48

    .line 445
    const/16 v2, 0xa

    iput v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    .line 448
    :cond_48
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_9 .. :try_end_49} :catchall_85

    .line 467
    if-eqz v0, :cond_4e

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 448
    :cond_4e
    return-void

    .line 451
    :cond_4f
    nop

    .line 454
    :try_start_50
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mPendingData:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_64

    .line 455
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFlushData:Ljava/util/ArrayDeque;

    iget-object v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mPendingData:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayDeque;->addAll(Ljava/util/Collection;)Z

    .line 456
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mPendingData:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 459
    :cond_64
    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    if-ne v2, v4, :cond_6f

    .line 462
    monitor-exit v1
    :try_end_69
    .catchall {:try_start_50 .. :try_end_69} :catchall_85

    .line 467
    if-eqz v0, :cond_6e

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 462
    :cond_6e
    return-void

    .line 464
    :cond_6f
    :try_start_6f
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->sendFlushDataLocked()V

    .line 465
    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFlushCount:I

    add-int/2addr v2, v3

    iput v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFlushCount:I

    .line 466
    monitor-exit v1
    :try_end_78
    .catchall {:try_start_6f .. :try_end_78} :catchall_85

    .line 467
    if-eqz v0, :cond_7d

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 468
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_7d
    return-void

    .line 436
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_7e
    :goto_7e
    :try_start_7e
    monitor-exit v1
    :try_end_7f
    .catchall {:try_start_7e .. :try_end_7f} :catchall_85

    .line 467
    if-eqz v0, :cond_84

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 436
    :cond_84
    return-void

    .line 466
    :catchall_85
    move-exception v2

    :try_start_86
    monitor-exit v1
    :try_end_87
    .catchall {:try_start_86 .. :try_end_87} :catchall_85

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :try_start_87
    throw v2
    :try_end_88
    .catchall {:try_start_87 .. :try_end_88} :catchall_88

    .line 431
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :catchall_88
    move-exception v1

    if-eqz v0, :cond_93

    :try_start_8b
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_93

    :catchall_8f
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_93
    :goto_93
    throw v1
.end method

.method public blacklist getFinishedRequestTimings()Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;
    .registers 4

    .line 788
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->isInTerminalState()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 792
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    if-eqz v0, :cond_d

    .line 799
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    return-object v0

    .line 793
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 797
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->getTerminalStateAsString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 794
    const-string v2, "Metrics should not be null as the request has reached the terminal state of: %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 789
    :cond_21
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "getFinishedRequestTimings can be only called when the request has finished."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getFlushDataForTesting()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation

    .line 517
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v0

    .line 518
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 519
    .local v1, "flushData":Ljava/util/List;, "Ljava/util/List<Ljava/nio/ByteBuffer;>;"
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mFlushData:Ljava/util/ArrayDeque;

    invoke-virtual {v2}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    .line 520
    .local v3, "buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 521
    nop

    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    goto :goto_e

    .line 522
    :cond_23
    monitor-exit v0

    return-object v1

    .line 523
    .end local v1    # "flushData":Ljava/util/List;, "Ljava/util/List<Ljava/nio/ByteBuffer;>;"
    :catchall_25
    move-exception v1

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_25

    throw v1
.end method

.method public blacklist getPendingDataForTesting()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation

    .line 506
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v0

    .line 507
    :try_start_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 508
    .local v1, "pendingData":Ljava/util/List;, "Ljava/util/List<Ljava/nio/ByteBuffer;>;"
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mPendingData:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    .line 509
    .local v3, "buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 510
    nop

    .end local v3    # "buffer":Ljava/nio/ByteBuffer;
    goto :goto_e

    .line 511
    :cond_23
    monitor-exit v0

    return-object v1

    .line 512
    .end local v1    # "pendingData":Ljava/util/List;, "Ljava/util/List<Ljava/nio/ByteBuffer;>;"
    :catchall_25
    move-exception v1

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_25

    throw v1
.end method

.method public blacklist isDone()Z
    .registers 3

    .line 545
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v0

    .line 546
    :try_start_3
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->isDoneLocked()Z

    move-result v1

    monitor-exit v0

    return v1

    .line 547
    :catchall_9
    move-exception v1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw v1
.end method

.method public blacklist read(Ljava/nio/ByteBuffer;)V
    .registers 12
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    .line 380
    const-string v0, "CronetBidirectionalStream#read"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v1

    .line 381
    .local v1, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_71

    .line 382
    :try_start_9
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/Preconditions;->checkHasRemaining(Ljava/nio/ByteBuffer;)V

    .line 383
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/Preconditions;->checkDirect(Ljava/nio/ByteBuffer;)V

    .line 384
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_5f

    .line 387
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->isDoneLocked()Z

    move-result v0
    :try_end_18
    .catchall {:try_start_9 .. :try_end_18} :catchall_68

    if-eqz v0, :cond_24

    .line 388
    :try_start_1a
    monitor-exit v2
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_21

    .line 404
    if-eqz v1, :cond_20

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 388
    :cond_20
    return-void

    .line 403
    :catchall_21
    move-exception v0

    move-object v7, p1

    goto :goto_6a

    .line 390
    :cond_24
    :try_start_24
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mOnReadCompletedTask:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;
    :try_end_26
    .catchall {:try_start_24 .. :try_end_26} :catchall_68

    if-nez v0, :cond_30

    .line 391
    :try_start_28
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;

    const/4 v4, 0x0

    invoke-direct {v0, p0, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream-IA;)V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mOnReadCompletedTask:Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$OnReadCompletedRunnable;
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_21

    .line 393
    :cond_30
    const/4 v0, 0x3

    :try_start_31
    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    .line 394
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;

    move-result-object v4

    iget-wide v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStream:J

    .line 395
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v8

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v9
    :try_end_41
    .catchall {:try_start_31 .. :try_end_41} :catchall_68

    move-object v7, p1

    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .local v7, "buffer":Ljava/nio/ByteBuffer;
    :try_start_42
    invoke-interface/range {v4 .. v9}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;->readData(JLjava/nio/ByteBuffer;II)Z

    move-result p1

    if-eqz p1, :cond_55

    .line 402
    iget p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadCount:I

    .line 403
    monitor-exit v2
    :try_end_4f
    .catchall {:try_start_42 .. :try_end_4f} :catchall_6f

    .line 404
    if-eqz v1, :cond_54

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 405
    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_54
    return-void

    .line 399
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_55
    :try_start_55
    iput v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I

    .line 400
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unable to call native read"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local v7    # "buffer":Ljava/nio/ByteBuffer;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    throw p1

    .line 385
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .restart local p1    # "buffer":Ljava/nio/ByteBuffer;
    :cond_5f
    move-object v7, p1

    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v7    # "buffer":Ljava/nio/ByteBuffer;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unexpected read attempt."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local v7    # "buffer":Ljava/nio/ByteBuffer;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    throw p1

    .line 403
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .restart local p1    # "buffer":Ljava/nio/ByteBuffer;
    :catchall_68
    move-exception v0

    move-object v7, p1

    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v7    # "buffer":Ljava/nio/ByteBuffer;
    :goto_6a
    monitor-exit v2
    :try_end_6b
    .catchall {:try_start_55 .. :try_end_6b} :catchall_6f

    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local v7    # "buffer":Ljava/nio/ByteBuffer;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :try_start_6b
    throw v0
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_6c

    .line 380
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v7    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :catchall_6c
    move-exception v0

    move-object p1, v0

    goto :goto_74

    .line 403
    :catchall_6f
    move-exception v0

    goto :goto_6a

    .line 380
    .end local v7    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p1    # "buffer":Ljava/nio/ByteBuffer;
    :catchall_71
    move-exception v0

    move-object v7, p1

    move-object p1, v0

    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v7    # "buffer":Ljava/nio/ByteBuffer;
    :goto_74
    if-eqz v1, :cond_7e

    :try_start_76
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_79
    .catchall {:try_start_76 .. :try_end_79} :catchall_7a

    goto :goto_7e

    :catchall_7a
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7e
    :goto_7e
    throw p1
.end method

.method public blacklist setOnDestroyedCallbackForTesting(Ljava/lang/Runnable;)V
    .registers 2
    .param p1, "onDestroyedCallbackForTesting"    # Ljava/lang/Runnable;

    .line 1082
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

    .line 1083
    return-void
.end method

.method public blacklist start()V
    .registers 24

    .line 326
    move-object/from16 v1, p0

    const-string v0, "CronetBidirectionalStream#start"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v11

    .line 327
    .local v11, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_8
    iget-object v12, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v12
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_ce

    .line 328
    :try_start_b
    iget v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I
    :try_end_d
    .catchall {:try_start_b .. :try_end_d} :catchall_cb

    if-nez v0, :cond_c3

    .line 332
    nop

    .line 333
    :try_start_10
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;

    move-result-object v0

    iget-object v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    .line 336
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->getUrlRequestContextAdapter()J

    move-result-wide v2

    iget-boolean v4, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mDelayRequestHeadersUntilFirstFlush:Z

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-nez v4, :cond_22

    move v4, v14

    goto :goto_23

    :cond_22
    move v4, v13

    :goto_23
    iget-boolean v5, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTrafficStatsTagSet:Z

    iget v6, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTrafficStatsTag:I

    iget-boolean v7, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTrafficStatsUidSet:Z

    iget v8, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mTrafficStatsUid:I

    iget-wide v9, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNetworkHandle:J

    .line 334
    invoke-interface/range {v0 .. v10}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;->createBidirectionalStream(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;JZZIZIJ)J

    move-result-wide v2

    iput-wide v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStream:J

    .line 345
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStreamJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;

    move-result-object v15

    iget-wide v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStream:J

    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialUrl:Ljava/lang/String;

    iget v4, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialPriority:I

    iget-object v5, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialMethod:Ljava/lang/String;

    iget-object v6, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestHeaders:[Ljava/lang/String;

    iget-object v7, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialMethod:Ljava/lang/String;

    .line 352
    invoke-static {v7}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->doesMethodAllowWriteData(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_4c

    move/from16 v22, v14

    goto :goto_4e

    :cond_4c
    move/from16 v22, v13

    .line 346
    :goto_4e
    move-object/from16 v18, v0

    move-wide/from16 v16, v2

    move/from16 v19, v4

    move-object/from16 v20, v5

    move-object/from16 v21, v6

    invoke-interface/range {v15 .. v22}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$Natives;->start(JLjava/lang/String;ILjava/lang/String;[Ljava/lang/String;Z)I

    move-result v0

    .line 353
    .local v0, "startResult":I
    const/4 v2, -0x1

    if-eq v0, v2, :cond_a2

    .line 356
    if-gtz v0, :cond_83

    .line 362
    iget-object v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->onRequestStarted()V

    .line 363
    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;

    new-instance v3, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream$$ExternalSyntheticLambda2;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;)V

    invoke-direct {v2, v3}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;-><init>(Ljava/lang/Runnable;)V

    iput-object v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInflightDoneCallbackCount:Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;

    .line 366
    iget-object v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInflightDoneCallbackCount:Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;->increment()V

    .line 367
    iput v14, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mWriteState:I

    iput v14, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mReadState:I
    :try_end_7b
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_7b} :catch_bd
    .catchall {:try_start_10 .. :try_end_7b} :catchall_cb

    .line 373
    .end local v0    # "startResult":I
    nop

    .line 374
    :try_start_7c
    monitor-exit v12
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_cb

    .line 375
    if-eqz v11, :cond_82

    invoke-virtual {v11}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 376
    .end local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_82
    return-void

    .line 357
    .restart local v0    # "startResult":I
    .restart local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_83
    add-int/lit8 v2, v0, -0x1

    .line 358
    .local v2, "headerPos":I
    :try_start_85
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid header with headername: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mRequestHeaders:[Ljava/lang/String;

    aget-object v5, v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    throw v3

    .line 354
    .end local v2    # "headerPos":I
    .restart local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :cond_a2
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid http method "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mInitialMethod:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    throw v2
    :try_end_bd
    .catch Ljava/lang/RuntimeException; {:try_start_85 .. :try_end_bd} :catch_bd
    .catchall {:try_start_85 .. :try_end_bd} :catchall_cb

    .line 368
    .end local v0    # "startResult":I
    .restart local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :catch_bd
    move-exception v0

    .line 371
    .local v0, "e":Ljava/lang/RuntimeException;
    :try_start_be
    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->destroyNativeStreamLocked()V

    .line 372
    nop

    .end local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    throw v0

    .line 329
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .restart local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :cond_c3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Stream is already started."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    throw v0

    .line 374
    .restart local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :catchall_cb
    move-exception v0

    monitor-exit v12
    :try_end_cd
    .catchall {:try_start_be .. :try_end_cd} :catchall_cb

    .end local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :try_start_cd
    throw v0
    :try_end_ce
    .catchall {:try_start_cd .. :try_end_ce} :catchall_ce

    .line 326
    .restart local v11    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :catchall_ce
    move-exception v0

    move-object v2, v0

    if-eqz v11, :cond_da

    :try_start_d2
    invoke-virtual {v11}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_d5
    .catchall {:try_start_d2 .. :try_end_d5} :catchall_d6

    goto :goto_da

    :catchall_d6
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_da
    :goto_da
    throw v2
.end method

.method public blacklist write(Ljava/nio/ByteBuffer;Z)V
    .registers 7
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "endOfStream"    # Z

    .line 409
    const-string v0, "CronetBidirectionalStream#write"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 410
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mNativeStreamLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_4a

    .line 411
    :try_start_9
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/Preconditions;->checkDirect(Ljava/nio/ByteBuffer;)V

    .line 412
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-nez v2, :cond_1d

    if-eqz p2, :cond_15

    goto :goto_1d

    .line 413
    :cond_15
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Empty buffer before end of stream."

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .end local p2    # "endOfStream":Z
    throw v2

    .line 415
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .restart local p1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p2    # "endOfStream":Z
    :cond_1d
    :goto_1d
    iget-boolean v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mEndOfStreamWritten:Z

    if-nez v2, :cond_3f

    .line 418
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->isDoneLocked()Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 419
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_9 .. :try_end_28} :catchall_47

    .line 426
    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 419
    :cond_2d
    return-void

    .line 421
    :cond_2e
    :try_start_2e
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mPendingData:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 422
    if-eqz p2, :cond_38

    .line 423
    const/4 v2, 0x1

    iput-boolean v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;->mEndOfStreamWritten:Z

    .line 425
    :cond_38
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_2e .. :try_end_39} :catchall_47

    .line 426
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 427
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_3e
    return-void

    .line 416
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_3f
    :try_start_3f
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Write after writing end of stream."

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .end local p2    # "endOfStream":Z
    throw v2

    .line 425
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .restart local p1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p2    # "endOfStream":Z
    :catchall_47
    move-exception v2

    monitor-exit v1
    :try_end_49
    .catchall {:try_start_3f .. :try_end_49} :catchall_47

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .end local p2    # "endOfStream":Z
    :try_start_49
    throw v2
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_4a

    .line 409
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    .restart local p1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p2    # "endOfStream":Z
    :catchall_4a
    move-exception v1

    if-eqz v0, :cond_55

    :try_start_4d
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_51

    goto :goto_55

    :catchall_51
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_55
    :goto_55
    throw v1
.end method
