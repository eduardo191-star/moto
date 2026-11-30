.class public final Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
.super Landroid/net/http/internal/org/chromium/net/ExperimentalUrlRequest;
.source "CronetUrlRequest.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "cronet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;,
        Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$OnReadCompletedRunnable;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private final blacklist mAllowDirectExecutor:Z

.field private final blacklist mCallback:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestCallback;

.field private final blacklist mDictionary:Ljava/nio/ByteBuffer;

.field private final blacklist mDictionaryId:Ljava/lang/String;

.field private final blacklist mDictionarySha256Hash:[B

.field private final blacklist mDisableCache:Z

.field private final blacklist mDisableConnectionMigration:Z

.field private blacklist mException:Landroid/net/http/internal/org/chromium/net/CronetException;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field private blacklist mFinalUserCallbackThrew:Z

.field private blacklist mFinishedReason:I

.field private final blacklist mIdempotency:I

.field private final blacklist mInitialMethod:Ljava/lang/String;

.field private final blacklist mInitialUrl:Ljava/lang/String;

.field private final blacklist mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

.field private blacklist mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

.field private final blacklist mNetworkHandle:J

.field private blacklist mNonfinalUserCallbackExceptionCount:I

.field private blacklist mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

.field private blacklist mOnReadCompletedTask:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$OnReadCompletedRunnable;

.field private final blacklist mPriority:I

.field private blacklist mQuicConnectionMigrationAttempted:Z

.field private blacklist mQuicConnectionMigrationSuccessful:Z

.field private blacklist mReadCount:I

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

.field private final blacklist mRequestFinishedListener:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

.field private final blacklist mRequestHeaders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

.field private blacklist mStarted:Z

.field private final blacklist mTrafficStatsTag:I

.field private final blacklist mTrafficStatsTagSet:Z

.field private final blacklist mTrafficStatsUid:I

.field private final blacklist mTrafficStatsUidSet:Z

.field private final blacklist mUploadDataStream:Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;

.field private final blacklist mUrlChain:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mUrlRequestAdapter:J

.field private final blacklist mUrlRequestAdapterLock:Ljava/lang/Object;

.field private blacklist mWaitingOnRead:Z

.field private blacklist mWaitingOnRedirect:Z


# direct methods
.method public static synthetic blacklist $r8$lambda$efeqtEO0pzgSaxIqOVrlwfctVY8(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->lambda$maybeReportMetrics$1()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCallback(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestCallback;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mCallback:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestCallback;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmException(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)Landroid/net/http/internal/org/chromium/net/CronetException;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmResponseInfo(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUploadDataStream(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUploadDataStream:Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUrlRequestAdapter(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUrlRequestAdapterLock(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWaitingOnRead(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mWaitingOnRead:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWaitingOnRedirect(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mWaitingOnRedirect:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mdestroyRequestAdapterLocked(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->destroyRequestAdapterLocked(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$misDoneLocked(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)Z
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->isDoneLocked()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mmaybeReportMetrics(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->maybeReportMetrics()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monFinalCallbackException(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->onFinalCallbackException(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monNonfinalCallbackException(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;Ljava/lang/Exception;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->onNonfinalCallbackException(Ljava/lang/Exception;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mstartInternalLocked(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->startInternalLocked()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 58
    return-void
.end method

.method constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;Ljava/lang/String;ILandroid/net/http/internal/org/chromium/net/UrlRequest$Callback;Ljava/util/concurrent/Executor;Ljava/util/Collection;ZZZZIZILandroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;IJLjava/lang/String;Ljava/util/ArrayList;Landroid/net/http/internal/org/chromium/net/UploadDataProvider;Ljava/util/concurrent/Executor;[BLjava/nio/ByteBuffer;Ljava/lang/String;)V
    .registers 42
    .param p1, "requestContext"    # Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "priority"    # I
    .param p4, "callback"    # Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;
    .param p5, "executor"    # Ljava/util/concurrent/Executor;
    .param p7, "disableCache"    # Z
    .param p8, "disableConnectionMigration"    # Z
    .param p9, "allowDirectExecutor"    # Z
    .param p10, "trafficStatsTagSet"    # Z
    .param p11, "trafficStatsTag"    # I
    .param p12, "trafficStatsUidSet"    # Z
    .param p13, "trafficStatsUid"    # I
    .param p14, "requestFinishedListener"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;
    .param p15, "idempotency"    # I
    .param p16, "networkHandle"    # J
    .param p18, "method"    # Ljava/lang/String;
    .param p20, "uploadDataProvider"    # Landroid/net/http/internal/org/chromium/net/UploadDataProvider;
    .param p21, "uploadDataProviderExecutor"    # Ljava/util/concurrent/Executor;
    .param p22, "dictionarySha256Hash"    # [B
    .param p23, "dictionary"    # Ljava/nio/ByteBuffer;
    .param p24, "dictionaryId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;",
            "Ljava/lang/String;",
            "I",
            "Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;ZZZZIZI",
            "Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;",
            "IJ",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/net/http/internal/org/chromium/net/UploadDataProvider;",
            "Ljava/util/concurrent/Executor;",
            "[B",
            "Ljava/nio/ByteBuffer;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 184
    .local p6, "requestAnnotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .local p19, "requestHeaders":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p14

    move-object/from16 v5, p20

    move-object/from16 v6, p24

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/ExperimentalUrlRequest;-><init>()V

    .line 80
    new-instance v7, Ljava/lang/Object;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    iput-object v7, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    .line 89
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlChain:Ljava/util/List;

    .line 185
    const-string v7, "URL is required"

    invoke-static {v1, v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 186
    const-string v7, "Listener is required"

    invoke-static {v2, v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 187
    const-string v7, "Executor is required"

    invoke-static {v3, v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 188
    const-string v7, "Dictionary ID is expect to be an empty string if not specified"

    invoke-static {v6, v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 191
    move/from16 v7, p9

    iput-boolean v7, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mAllowDirectExecutor:Z

    .line 192
    move-object/from16 v8, p1

    iput-object v8, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    .line 193
    invoke-virtual {v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->getCronetLogger()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    move-result-object v9

    iput-object v9, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    .line 194
    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mInitialUrl:Ljava/lang/String;

    .line 195
    iget-object v9, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlChain:Ljava/util/List;

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    invoke-static/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->convertRequestPriority(I)I

    move-result v9

    iput v9, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mPriority:I

    .line 197
    new-instance v9, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestCallback;

    invoke-direct {v9, v2}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestCallback;-><init>(Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;)V

    iput-object v9, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mCallback:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestCallback;

    .line 198
    iput-object v3, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mExecutor:Ljava/util/concurrent/Executor;

    .line 199
    move-object/from16 v9, p6

    iput-object v9, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestAnnotations:Ljava/util/Collection;

    .line 200
    move/from16 v10, p7

    iput-boolean v10, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDisableCache:Z

    .line 201
    move/from16 v11, p8

    iput-boolean v11, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDisableConnectionMigration:Z

    .line 202
    move/from16 v12, p10

    iput-boolean v12, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mTrafficStatsTagSet:Z

    .line 203
    move/from16 v13, p11

    iput v13, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mTrafficStatsTag:I

    .line 204
    move/from16 v14, p12

    iput-boolean v14, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mTrafficStatsUidSet:Z

    .line 205
    move/from16 v15, p13

    iput v15, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mTrafficStatsUid:I

    .line 206
    nop

    .line 207
    const/16 v16, 0x0

    if-eqz v4, :cond_7e

    .line 208
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    invoke-direct {v1, v4}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;-><init>(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)V

    goto :goto_80

    .line 210
    :cond_7e
    move-object/from16 v1, v16

    :goto_80
    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestFinishedListener:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    .line 211
    move-object/from16 v1, p22

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDictionarySha256Hash:[B

    .line 212
    move-object/from16 v1, p23

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDictionary:Ljava/nio/ByteBuffer;

    .line 213
    iput-object v6, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDictionaryId:Ljava/lang/String;

    .line 214
    invoke-static/range {p15 .. p15}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->convertIdempotency(I)I

    move-result v1

    iput v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mIdempotency:I

    .line 215
    move-wide/from16 v1, p16

    iput-wide v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mNetworkHandle:J

    .line 216
    move-object/from16 v1, p18

    iput-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mInitialMethod:Ljava/lang/String;

    .line 217
    new-instance v2, Ljava/util/ArrayList;

    move-object/from16 v1, p19

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestHeaders:Ljava/util/List;

    .line 218
    nop

    .line 219
    if-nez v5, :cond_af

    .line 220
    move-object/from16 v1, p21

    move-object/from16 v2, v16

    goto :goto_b6

    .line 221
    :cond_af
    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;

    move-object/from16 v1, p21

    invoke-direct {v2, v5, v1, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;-><init>(Landroid/net/http/internal/org/chromium/net/UploadDataProvider;Ljava/util/concurrent/Executor;Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V

    :goto_b6
    iput-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUploadDataStream:Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;

    .line 223
    return-void
.end method

.method private blacklist buildCronetTrafficInfo()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;
    .registers 51

    .line 1001
    move-object/from16 v0, p0

    .line 1002
    nop

    .line 1010
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    if-eqz v1, :cond_24

    .line 1011
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->getAllHeaders()Ljava/util/Map;

    move-result-object v1

    .line 1012
    .local v1, "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->getNegotiatedProtocol()Ljava/lang/String;

    move-result-object v2

    .line 1013
    .local v2, "negotiatedProtocol":Ljava/lang/String;
    iget-object v3, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->getHttpStatusCode()I

    move-result v3

    .line 1014
    .local v3, "httpStatusCode":I
    iget-object v4, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v4}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->wasCached()Z

    move-result v4

    move-object v14, v2

    move v11, v3

    move/from16 v39, v4

    .local v4, "wasCached":Z
    goto :goto_30

    .line 1016
    .end local v1    # "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v2    # "negotiatedProtocol":Ljava/lang/String;
    .end local v3    # "httpStatusCode":I
    .end local v4    # "wasCached":Z
    :cond_24
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    .line 1017
    .restart local v1    # "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const-string v2, ""

    .line 1018
    .restart local v2    # "negotiatedProtocol":Ljava/lang/String;
    const/4 v3, 0x0

    .line 1019
    .restart local v3    # "httpStatusCode":I
    const/4 v4, 0x0

    move-object v14, v2

    move v11, v3

    move/from16 v39, v4

    .line 1024
    .end local v2    # "negotiatedProtocol":Ljava/lang/String;
    .end local v3    # "httpStatusCode":I
    .local v11, "httpStatusCode":I
    .local v14, "negotiatedProtocol":Ljava/lang/String;
    .local v39, "wasCached":Z
    :goto_30
    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getSentByteCount()Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v40

    .line 1029
    .local v40, "requestTotalSizeInBytes":J
    const-wide/16 v2, 0x0

    if-eqz v39, :cond_47

    cmp-long v4, v40, v2

    if-nez v4, :cond_47

    .line 1031
    const-wide/16 v4, 0x0

    .line 1032
    .local v4, "requestHeaderSizeInBytes":J
    const-wide/16 v6, 0x0

    .local v6, "requestBodySizeInBytes":J
    goto :goto_53

    .line 1035
    .end local v4    # "requestHeaderSizeInBytes":J
    .end local v6    # "requestBodySizeInBytes":J
    :cond_47
    iget-object v4, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestHeaders:Ljava/util/List;

    .line 1036
    invoke-static {v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetRequestCommon;->estimateHeadersSizeInBytes(Ljava/util/Collection;)J

    move-result-wide v4

    .line 1037
    .restart local v4    # "requestHeaderSizeInBytes":J
    sub-long v6, v40, v4

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 1040
    .restart local v6    # "requestBodySizeInBytes":J
    :goto_53
    iget-object v8, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getReceivedByteCount()Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v42

    .line 1045
    .local v42, "responseTotalSizeInBytes":J
    if-eqz v39, :cond_69

    cmp-long v8, v42, v2

    if-nez v8, :cond_69

    .line 1047
    const-wide/16 v8, 0x0

    .line 1048
    .local v8, "responseBodySizeInBytes":J
    const-wide/16 v12, 0x0

    move-wide v9, v8

    .local v12, "responseHeaderSizeInBytes":J
    goto :goto_75

    .line 1051
    .end local v8    # "responseBodySizeInBytes":J
    .end local v12    # "responseHeaderSizeInBytes":J
    :cond_69
    nop

    .line 1052
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetRequestCommon;->estimateHeadersSizeInBytes(Ljava/util/Map;)J

    move-result-wide v12

    .line 1053
    .restart local v12    # "responseHeaderSizeInBytes":J
    sub-long v8, v42, v12

    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    move-wide v9, v8

    .line 1057
    .local v9, "responseBodySizeInBytes":J
    :goto_75
    iget-object v8, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestStart()Ljava/util/Date;

    move-result-object v8

    if-eqz v8, :cond_a0

    iget-object v8, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getResponseStart()Ljava/util/Date;

    move-result-object v8

    if-eqz v8, :cond_a0

    .line 1058
    iget-object v8, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1060
    invoke-virtual {v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getResponseStart()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v15

    iget-object v8, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1061
    invoke-virtual {v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestStart()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v17

    sub-long v15, v15, v17

    .line 1059
    invoke-static/range {v15 .. v16}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v8

    .local v8, "headersLatency":Ljava/time/Duration;
    goto :goto_a4

    .line 1063
    .end local v8    # "headersLatency":Ljava/time/Duration;
    :cond_a0
    invoke-static {v2, v3}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v8

    .line 1067
    .restart local v8    # "headersLatency":Ljava/time/Duration;
    :goto_a4
    iget-object v15, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v15}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestStart()Ljava/util/Date;

    move-result-object v15

    if-eqz v15, :cond_ce

    iget-object v15, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v15}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestEnd()Ljava/util/Date;

    move-result-object v15

    if-eqz v15, :cond_ce

    .line 1068
    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1070
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestEnd()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    iget-object v15, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1071
    invoke-virtual {v15}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestStart()Ljava/util/Date;

    move-result-object v15

    invoke-virtual {v15}, Ljava/util/Date;->getTime()J

    move-result-wide v15

    sub-long/2addr v2, v15

    .line 1069
    invoke-static {v2, v3}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v2

    .local v2, "totalLatency":Ljava/time/Duration;
    goto :goto_d2

    .line 1073
    .end local v2    # "totalLatency":Ljava/time/Duration;
    :cond_ce
    invoke-static {v2, v3}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    .line 1076
    .restart local v2    # "totalLatency":Ljava/time/Duration;
    :goto_d2
    const/4 v3, 0x0

    .line 1077
    .local v3, "networkInternalErrorCode":I
    const/4 v15, 0x0

    .line 1078
    .local v15, "quicNetworkErrorCode":I
    const/16 v16, 0x0

    .line 1079
    .local v16, "source":I
    sget-object v17, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;->UNKNOWN:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;

    .line 1088
    .local v17, "failureReason":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;
    move-object/from16 v44, v1

    .end local v1    # "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .local v44, "responseHeaders":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    move-object/from16 v18, v2

    .end local v2    # "totalLatency":Ljava/time/Duration;
    .local v18, "totalLatency":Ljava/time/Duration;
    instance-of v2, v1, Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;

    if-eqz v2, :cond_f3

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;

    .line 1089
    .local v1, "networkException":Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;->getCronetInternalErrorCode()I

    move-result v3

    .line 1090
    sget-object v17, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;->NETWORK:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;

    move/from16 v24, v3

    move/from16 v25, v15

    move/from16 v26, v16

    move-object/from16 v27, v17

    goto :goto_129

    .line 1091
    .end local v1    # "networkException":Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;
    :cond_f3
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    instance-of v2, v1, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;

    if-eqz v2, :cond_112

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;

    .line 1092
    .local v1, "quicException":Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;->getCronetInternalErrorCode()I

    move-result v3

    .line 1093
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;->getQuicDetailedErrorCode()I

    move-result v15

    .line 1094
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;->getConnectionCloseSource()I

    move-result v16

    .line 1095
    sget-object v17, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;->NETWORK:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;

    move/from16 v24, v3

    move/from16 v25, v15

    move/from16 v26, v16

    move-object/from16 v27, v17

    goto :goto_129

    .line 1096
    .end local v1    # "quicException":Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;
    :cond_112
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    if-eqz v1, :cond_121

    .line 1097
    sget-object v17, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;->OTHER:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;

    move/from16 v24, v3

    move/from16 v25, v15

    move/from16 v26, v16

    move-object/from16 v27, v17

    goto :goto_129

    .line 1096
    :cond_121
    move/from16 v24, v3

    move/from16 v25, v15

    move/from16 v26, v16

    move-object/from16 v27, v17

    .line 1100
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

    iget-boolean v15, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mQuicConnectionMigrationAttempted:Z

    iget-boolean v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mQuicConnectionMigrationSuccessful:Z

    iget v3, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mFinishedReason:I

    .line 1111
    invoke-static {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetRequestCommon;->finishedReasonToCronetTrafficInfoRequestTerminalState(I)Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestTerminalState;

    move-result-object v17

    iget v3, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mNonfinalUserCallbackExceptionCount:I

    move/from16 v16, v1

    iget v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mReadCount:I

    .line 1115
    move/from16 v19, v1

    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUploadDataStream:Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;

    if-nez v1, :cond_143

    const/4 v1, 0x0

    goto :goto_149

    :cond_143
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUploadDataStream:Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->getReadCount()I

    move-result v1

    :goto_149
    move/from16 v20, v1

    iget-boolean v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mFinalUserCallbackThrew:Z

    .line 1118
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v23

    move/from16 v22, v1

    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1123
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getSocketReused()Z

    move-result v28

    .line 1124
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/ImplVersion;->getCronetVersion()Ljava/lang/String;

    move-result-object v29

    .line 1125
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->getCronetSource()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    move-result-object v30

    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1127
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDnsStart()Ljava/util/Date;

    move-result-object v1

    move-object/from16 v21, v2

    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDnsEnd()Ljava/util/Date;

    move-result-object v2

    .line 1126
    move-wide/from16 v31, v4

    move v5, v3

    .end local v4    # "requestHeaderSizeInBytes":J
    .local v31, "requestHeaderSizeInBytes":J
    const-wide/16 v3, -0x1

    invoke-static {v1, v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDateDeltaMillisOrDefault(Ljava/util/Date;Ljava/util/Date;J)J

    move-result-wide v1

    iget-object v3, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1129
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getSslStart()Ljava/util/Date;

    move-result-object v3

    iget-object v4, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    invoke-virtual {v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getSslEnd()Ljava/util/Date;

    move-result-object v4

    .line 1128
    move-wide/from16 v35, v1

    const-wide/16 v1, -0x1

    invoke-static {v3, v4, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDateDeltaMillisOrDefault(Ljava/util/Date;Ljava/util/Date;J)J

    move-result-wide v33

    iget-object v3, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1131
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getConnectStart()Ljava/util/Date;

    move-result-object v3

    iget-object v4, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1132
    invoke-virtual {v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getConnectEnd()Ljava/util/Date;

    move-result-object v4

    .line 1130
    invoke-static {v3, v4, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDateDeltaMillisOrDefault(Ljava/util/Date;Ljava/util/Date;J)J

    move-result-wide v3

    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1135
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getRequestStart()Ljava/util/Date;

    move-result-object v1

    iget-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 1136
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getSendingStart()Ljava/util/Date;

    move-result-object v2

    .line 1134
    move-wide/from16 v45, v3

    const-wide/16 v3, -0x1

    invoke-static {v1, v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->getDateDeltaMillisOrDefault(Ljava/util/Date;Ljava/util/Date;J)J

    move-result-wide v37

    move-object/from16 v2, v21

    const/16 v21, 0x0

    move-wide/from16 v3, v31

    move-wide/from16 v31, v35

    move-wide/from16 v35, v45

    move-object/from16 v47, v18

    move/from16 v18, v5

    move-wide v5, v6

    move-wide/from16 v48, v12

    move-object v12, v8

    move-wide/from16 v7, v48

    move-object/from16 v13, v47

    .end local v6    # "requestBodySizeInBytes":J
    .end local v8    # "headersLatency":Ljava/time/Duration;
    .end local v18    # "totalLatency":Ljava/time/Duration;
    .end local v31    # "requestHeaderSizeInBytes":J
    .local v3, "requestHeaderSizeInBytes":J
    .local v5, "requestBodySizeInBytes":J
    .local v7, "responseHeaderSizeInBytes":J
    .local v12, "headersLatency":Ljava/time/Duration;
    .local v13, "totalLatency":Ljava/time/Duration;
    invoke-direct/range {v2 .. v38}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;-><init>(JJJJILjava/time/Duration;Ljava/time/Duration;Ljava/lang/String;ZZLandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestTerminalState;IIIZZIIIILandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;ZLjava/lang/String;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;JJJJ)V

    .line 1100
    move-wide/from16 v31, v3

    move-object/from16 v18, v13

    .end local v3    # "requestHeaderSizeInBytes":J
    .end local v13    # "totalLatency":Ljava/time/Duration;
    .restart local v18    # "totalLatency":Ljava/time/Duration;
    .restart local v31    # "requestHeaderSizeInBytes":J
    return-object v2
.end method

.method private blacklist checkNotStarted()V
    .registers 4

    .line 519
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    .line 520
    :try_start_3
    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mStarted:Z

    if-nez v1, :cond_f

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->isDoneLocked()Z

    move-result v1

    if-nez v1, :cond_f

    .line 523
    monitor-exit v0

    .line 524
    return-void

    .line 521
    :cond_f
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Request is already started."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    throw v1

    .line 523
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw v1
.end method

.method private static blacklist convertIdempotency(I)I
    .registers 2
    .param p0, "idempotency"    # I

    .line 483
    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_a

    .line 491
    return v0

    .line 489
    :pswitch_5
    const/4 v0, 0x2

    return v0

    .line 487
    :pswitch_7
    const/4 v0, 0x1

    return v0

    .line 485
    :pswitch_9
    return v0

    :pswitch_data_a
    .packed-switch 0x0
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private static blacklist convertRequestPriority(I)I
    .registers 2
    .param p0, "priority"    # I

    .line 466
    const/4 v0, 0x4

    packed-switch p0, :pswitch_data_e

    .line 478
    return v0

    .line 476
    :pswitch_5
    const/4 v0, 0x5

    return v0

    .line 474
    :pswitch_7
    return v0

    .line 472
    :pswitch_8
    const/4 v0, 0x3

    return v0

    .line 470
    :pswitch_a
    const/4 v0, 0x2

    return v0

    .line 468
    :pswitch_c
    const/4 v0, 0x1

    return v0

    :pswitch_data_e
    .packed-switch 0x0
        :pswitch_c
        :pswitch_a
        :pswitch_8
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private blacklist destroyRequestAdapterLocked(I)V
    .registers 8
    .param p1, "finishedReason"    # I

    .line 538
    nop

    .line 539
    iput p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mFinishedReason:I

    .line 540
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_c

    .line 541
    return-void

    .line 543
    :cond_c
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->onRequestDestroyed()V

    .line 545
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;

    move-result-object v0

    iget-wide v4, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1c

    const/4 v1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v1, 0x0

    .line 546
    :goto_1d
    invoke-interface {v0, v4, v5, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;->destroy(JZ)V

    .line 548
    iput-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    .line 549
    return-void
.end method

.method private blacklist failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V
    .registers 4
    .param p1, "exception"    # Landroid/net/http/internal/org/chromium/net/CronetException;

    .line 578
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    .line 579
    :try_start_3
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->isDoneLocked()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 580
    monitor-exit v0

    return-void

    .line 582
    :cond_b
    nop

    .line 583
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    .line 584
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->destroyRequestAdapterLocked(I)V

    .line 585
    monitor-exit v0

    .line 587
    return-void

    .line 585
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method private blacklist isDoneLocked()Z
    .registers 5

    .line 384
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mStarted:Z

    if-eqz v0, :cond_e

    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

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

.method private synthetic blacklist lambda$maybeReportMetrics$1()V
    .registers 2

    .line 1144
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->onRequestFinished()V

    return-void
.end method

.method static synthetic blacklist lambda$postTaskToExecutor$0(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 5
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 438
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CronetUrlRequest#postTaskToExecutor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " running callback"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 439
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 443
    .local v0, "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_1d
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_26

    .line 444
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 445
    .end local v0    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_25
    return-void

    .line 438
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

.method private blacklist mapUrlRequestErrorToApiErrorCode(I)I
    .registers 5
    .param p1, "errorCode"    # I

    .line 963
    packed-switch p1, :pswitch_data_36

    .line 987
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown error code: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 988
    return p1

    .line 985
    :pswitch_1c
    const/16 v0, 0xb

    return v0

    .line 983
    :pswitch_1f
    const/16 v0, 0xa

    return v0

    .line 981
    :pswitch_22
    const/16 v0, 0x9

    return v0

    .line 979
    :pswitch_25
    const/16 v0, 0x8

    return v0

    .line 977
    :pswitch_28
    const/4 v0, 0x7

    return v0

    .line 975
    :pswitch_2a
    const/4 v0, 0x6

    return v0

    .line 973
    :pswitch_2c
    const/4 v0, 0x5

    return v0

    .line 971
    :pswitch_2e
    const/4 v0, 0x4

    return v0

    .line 969
    :pswitch_30
    const/4 v0, 0x3

    return v0

    .line 967
    :pswitch_32
    const/4 v0, 0x2

    return v0

    .line 965
    :pswitch_34
    const/4 v0, 0x1

    return v0

    :pswitch_data_36
    .packed-switch 0x1
        :pswitch_34
        :pswitch_32
        :pswitch_30
        :pswitch_2e
        :pswitch_2c
        :pswitch_2a
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
    .end packed-switch
.end method

.method private blacklist maybeReportMetrics()V
    .registers 12

    .line 1143
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;

    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;-><init>(Ljava/lang/Runnable;)V

    move-object v1, v0

    .line 1146
    .local v1, "inflightCallbackCount":Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;
    :try_start_b
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;
    :try_end_d
    .catchall {:try_start_b .. :try_end_d} :catchall_4d

    if-eqz v0, :cond_45

    .line 1150
    nop

    .line 1152
    :try_start_10
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    .line 1153
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->getLogId()J

    move-result-wide v2

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->buildCronetTrafficInfo()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;

    move-result-object v4

    .line 1152
    invoke-virtual {v0, v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;->logCronetTrafficInfo(JLandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;)V
    :try_end_1f
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_1f} :catch_20
    .catchall {:try_start_10 .. :try_end_1f} :catchall_4d

    .line 1161
    goto :goto_28

    .line 1154
    :catch_20
    move-exception v0

    .line 1157
    .local v0, "e":Ljava/lang/RuntimeException;
    :try_start_21
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Error while trying to log CronetTrafficInfo: "

    invoke-static {v2, v3, v0}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1164
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_28
    new-instance v4, Landroid/net/http/internal/org/chromium/net/impl/RequestFinishedInfoImpl;

    iget-object v5, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mInitialUrl:Ljava/lang/String;

    iget-object v6, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestAnnotations:Ljava/util/Collection;

    iget-object v7, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    iget v8, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mFinishedReason:I

    iget-object v9, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    iget-object v10, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    invoke-direct/range {v4 .. v10}, Landroid/net/http/internal/org/chromium/net/impl/RequestFinishedInfoImpl;-><init>(Ljava/lang/String;Ljava/util/Collection;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Metrics;ILandroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 1172
    .local v4, "requestInfo":Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestFinishedListener:Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    invoke-virtual {v0, v4, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->reportRequestFinished(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;)V
    :try_end_40
    .catchall {:try_start_21 .. :try_end_40} :catchall_4d

    .line 1175
    .end local v4    # "requestInfo":Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;->decrement()V

    .line 1176
    nop

    .line 1177
    return-void

    .line 1147
    :cond_45
    :try_start_45
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "The metrics should have been initialized."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v1    # "inflightCallbackCount":Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    throw v0
    :try_end_4d
    .catchall {:try_start_45 .. :try_end_4d} :catchall_4d

    .line 1175
    .restart local v1    # "inflightCallbackCount":Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :catchall_4d
    move-exception v0

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;->decrement()V

    .line 1176
    throw v0
.end method

.method private blacklist onCanceled()V
    .registers 3

    .line 810
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    if-nez v0, :cond_a

    .line 817
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->empty()Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 819
    :cond_a
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$6;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$6;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V

    .line 831
    .local v0, "task":Ljava/lang/Runnable;
    const-string v1, "onCanceled"

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 832
    return-void
.end method

.method private blacklist onError(IIIILjava/lang/String;J)V
    .registers 19
    .param p1, "errorCode"    # I
    .param p2, "nativeError"    # I
    .param p3, "nativeQuicError"    # I
    .param p4, "source"    # I
    .param p5, "errorString"    # Ljava/lang/String;
    .param p6, "receivedByteCount"    # J

    .line 785
    move-object/from16 v0, p5

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    if-eqz v1, :cond_e

    .line 786
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    move-wide/from16 v2, p6

    invoke-virtual {v1, v2, v3}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->setReceivedByteCount(J)V

    goto :goto_10

    .line 785
    :cond_e
    move-wide/from16 v2, p6

    .line 788
    :goto_10
    const/16 v1, 0xa

    const-string v4, "Exception in CronetUrlRequest: "

    if-eq p1, v1, :cond_37

    if-eqz p3, :cond_19

    goto :goto_37

    .line 797
    :cond_19
    invoke-direct/range {p0 .. p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mapUrlRequestErrorToApiErrorCode(I)I

    move-result v1

    .line 798
    .local v1, "javaError":I
    new-instance v5, Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4, v1, p2}, Landroid/net/http/internal/org/chromium/net/impl/NetworkExceptionImpl;-><init>(Ljava/lang/String;II)V

    invoke-direct {p0, v5}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    goto :goto_54

    .line 789
    .end local v1    # "javaError":I
    :cond_37
    :goto_37
    new-instance v5, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move v7, p1

    move v8, p2

    move v9, p3

    move v10, p4

    invoke-direct/range {v5 .. v10}, Landroid/net/http/internal/org/chromium/net/impl/QuicExceptionImpl;-><init>(Ljava/lang/String;IIII)V

    invoke-direct {p0, v5}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 804
    :goto_54
    return-void
.end method

.method private blacklist onFinalCallbackException(Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 6
    .param p1, "method"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/lang/Exception;

    .line 564
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mFinalUserCallbackThrew:Z

    .line 565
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

    .line 566
    return-void
.end method

.method private blacklist onMetricsCollected(JJJJJJJJJJJJJZJJZZ)V
    .registers 68
    .param p1, "requestStartMs"    # J
    .param p3, "dnsStartMs"    # J
    .param p5, "dnsEndMs"    # J
    .param p7, "connectStartMs"    # J
    .param p9, "connectEndMs"    # J
    .param p11, "sslStartMs"    # J
    .param p13, "sslEndMs"    # J
    .param p15, "sendingStartMs"    # J
    .param p17, "sendingEndMs"    # J
    .param p19, "pushStartMs"    # J
    .param p21, "pushEndMs"    # J
    .param p23, "responseStartMs"    # J
    .param p25, "requestEndMs"    # J
    .param p27, "socketReused"    # Z
    .param p28, "sentByteCount"    # J
    .param p30, "receivedByteCount"    # J
    .param p32, "quicConnectionMigrationAttempted"    # Z
    .param p33, "quicConnectionMigrationSuccessful"    # Z

    .line 874
    move-object/from16 v0, p0

    iget-object v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    if-nez v1, :cond_36

    .line 877
    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    move-wide/from16 v3, p1

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    move-wide/from16 v11, p9

    move-wide/from16 v13, p11

    move-wide/from16 v15, p13

    move-wide/from16 v17, p15

    move-wide/from16 v19, p17

    move-wide/from16 v21, p19

    move-wide/from16 v23, p21

    move-wide/from16 v25, p23

    move-wide/from16 v27, p25

    move/from16 v29, p27

    move-wide/from16 v30, p28

    move-wide/from16 v32, p30

    invoke-direct/range {v2 .. v33}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;-><init>(JJJJJJJJJJJJJZJJ)V

    iput-object v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 895
    move/from16 v1, p32

    iput-boolean v1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mQuicConnectionMigrationAttempted:Z

    .line 896
    move/from16 v2, p33

    iput-boolean v2, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mQuicConnectionMigrationSuccessful:Z

    .line 899
    return-void

    .line 875
    :cond_36
    move/from16 v1, p32

    move/from16 v2, p33

    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Metrics collection should only happen once."

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private blacklist onNativeAdapterDestroyed()V
    .registers 7

    .line 905
    const-string v0, "CronetUrlRequest#onNativeAdapterDestroyed"

    .line 906
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 907
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_5c

    .line 908
    :try_start_9
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

    if-eqz v2, :cond_12

    .line 909
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 913
    :cond_12
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mException:Landroid/net/http/internal/org/chromium/net/CronetException;

    if-nez v2, :cond_1d

    .line 914
    monitor-exit v1
    :try_end_17
    .catchall {:try_start_9 .. :try_end_17} :catchall_59

    .line 952
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 914
    :cond_1c
    return-void

    .line 916
    :cond_1d
    :try_start_1d
    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_59

    .line 917
    :try_start_1e
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    if-nez v1, :cond_28

    .line 923
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->empty()Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    move-result-object v1

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    .line 925
    :cond_28
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$8;

    invoke-direct {v1, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$8;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V

    .line 943
    .local v1, "task":Ljava/lang/Runnable;
    const-string v2, "CronetUrlRequest#onNativeAdapterDestroyed scheduling callback"

    .line 944
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v2
    :try_end_33
    .catchall {:try_start_1e .. :try_end_33} :catchall_5c

    .line 947
    .local v2, "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_33
    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-interface {v3, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_38
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_33 .. :try_end_38} :catch_3b
    .catchall {:try_start_33 .. :try_end_38} :catchall_39

    .line 950
    goto :goto_43

    .line 943
    :catchall_39
    move-exception v3

    goto :goto_4e

    .line 948
    :catch_3b
    move-exception v3

    .line 949
    .local v3, "e":Ljava/util/concurrent/RejectedExecutionException;
    :try_start_3c
    sget-object v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Exception posting task to executor"

    invoke-static {v4, v5, v3}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_43
    .catchall {:try_start_3c .. :try_end_43} :catchall_39

    .line 951
    .end local v3    # "e":Ljava/util/concurrent/RejectedExecutionException;
    :goto_43
    if-eqz v2, :cond_48

    :try_start_45
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_5c

    .line 952
    .end local v1    # "task":Ljava/lang/Runnable;
    .end local v2    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_48
    if-eqz v0, :cond_4d

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 953
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_4d
    return-void

    .line 943
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v1    # "task":Ljava/lang/Runnable;
    .restart local v2    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :goto_4e
    if-eqz v2, :cond_58

    :try_start_50
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_54

    goto :goto_58

    :catchall_54
    move-exception v4

    :try_start_55
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :cond_58
    :goto_58
    throw v3
    :try_end_59
    .catchall {:try_start_55 .. :try_end_59} :catchall_5c

    .line 916
    .end local v1    # "task":Ljava/lang/Runnable;
    .end local v2    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :catchall_59
    move-exception v2

    :try_start_5a
    monitor-exit v1
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_59

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :try_start_5b
    throw v2
    :try_end_5c
    .catchall {:try_start_5b .. :try_end_5c} :catchall_5c

    .line 905
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :catchall_5c
    move-exception v1

    if-eqz v0, :cond_67

    :try_start_5f
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_63

    goto :goto_67

    :catchall_63
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_67
    :goto_67
    throw v1
.end method

.method private blacklist onNonfinalCallbackException(Ljava/lang/Exception;)V
    .registers 5
    .param p1, "e"    # Ljava/lang/Exception;

    .line 556
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mNonfinalUserCallbackExceptionCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mNonfinalUserCallbackExceptionCount:I

    .line 557
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CallbackExceptionImpl;

    const-string v1, "Exception received from UrlRequest.Callback"

    invoke-direct {v0, v1, p1}, Landroid/net/http/internal/org/chromium/net/impl/CallbackExceptionImpl;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 559
    .local v0, "requestError":Landroid/net/http/internal/org/chromium/net/CallbackException;
    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Exception in CalledByNative method"

    invoke-static {v1, v2, p1}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 560
    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 561
    return-void
.end method

.method private blacklist onReadCompleted(Ljava/nio/ByteBuffer;IIIJ)V
    .registers 10
    .param p1, "byteBuffer"    # Ljava/nio/ByteBuffer;
    .param p2, "bytesRead"    # I
    .param p3, "initialPosition"    # I
    .param p4, "initialLimit"    # I
    .param p5, "receivedByteCount"    # J

    .line 720
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v0, p5, p6}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->setReceivedByteCount(J)V

    .line 721
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    const/4 v1, 0x0

    if-ne v0, p3, :cond_2f

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    if-eq v0, p4, :cond_13

    goto :goto_2f

    .line 726
    :cond_13
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mOnReadCompletedTask:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$OnReadCompletedRunnable;

    if-nez v0, :cond_1e

    .line 727
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$OnReadCompletedRunnable;

    invoke-direct {v0, p0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$OnReadCompletedRunnable;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest-IA;)V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mOnReadCompletedTask:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$OnReadCompletedRunnable;

    .line 729
    :cond_1e
    add-int v0, p3, p2

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 730
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mOnReadCompletedTask:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$OnReadCompletedRunnable;

    iput-object p1, v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$OnReadCompletedRunnable;->mByteBuffer:Ljava/nio/ByteBuffer;

    .line 731
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mOnReadCompletedTask:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$OnReadCompletedRunnable;

    const-string v1, "onReadCompleted"

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 732
    return-void

    .line 722
    :cond_2f
    :goto_2f
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;

    const-string v2, "ByteBuffer modified externally during read"

    invoke-direct {v0, v2, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 724
    return-void
.end method

.method private blacklist onRedirectReceived(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;J)V
    .registers 20
    .param p1, "newLocation"    # Ljava/lang/String;
    .param p2, "httpStatusCode"    # I
    .param p3, "httpStatusText"    # Ljava/lang/String;
    .param p4, "headers"    # [Ljava/lang/String;
    .param p5, "wasCached"    # Z
    .param p6, "negotiatedProtocol"    # Ljava/lang/String;
    .param p7, "proxyServer"    # Ljava/lang/String;
    .param p8, "receivedByteCount"    # J

    .line 616
    nop

    .line 617
    move-object v0, p0

    move v1, p2

    move-object v2, p3

    move-object v3, p4

    move v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-wide/from16 v7, p8

    invoke-direct/range {v0 .. v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->prepareResponseInfoOnNetworkThread(ILjava/lang/String;[Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;J)Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    move-result-object v9

    .line 627
    .local v9, "responseInfo":Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlChain:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 629
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$3;

    invoke-direct {v1, p0, v9, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$3;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;Ljava/lang/String;)V

    .line 649
    .local v1, "task":Ljava/lang/Runnable;
    const-string v2, "onRedirectReceived"

    invoke-direct {p0, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 650
    return-void
.end method

.method private blacklist onResponseStarted(ILjava/lang/String;[Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;J)V
    .registers 11
    .param p1, "httpStatusCode"    # I
    .param p2, "httpStatusText"    # Ljava/lang/String;
    .param p3, "headers"    # [Ljava/lang/String;
    .param p4, "wasCached"    # Z
    .param p5, "negotiatedProtocol"    # Ljava/lang/String;
    .param p6, "proxyServer"    # Ljava/lang/String;
    .param p7, "receivedByteCount"    # J

    .line 666
    nop

    .line 667
    invoke-direct/range {p0 .. p8}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->prepareResponseInfoOnNetworkThread(ILjava/lang/String;[Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;J)Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    .line 675
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$4;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V

    .line 694
    .local v0, "task":Ljava/lang/Runnable;
    const-string v1, "onResponseStarted"

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 695
    return-void
.end method

.method private blacklist onStatus(Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestStatusListener;I)V
    .registers 5
    .param p1, "listener"    # Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestStatusListener;
    .param p2, "loadState"    # I

    .line 839
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$7;

    invoke-direct {v0, p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$7;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestStatusListener;I)V

    .line 846
    .local v0, "task":Ljava/lang/Runnable;
    const-string v1, "onStatus"

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 847
    return-void
.end method

.method private blacklist onSucceeded(J)V
    .registers 5
    .param p1, "receivedByteCount"    # J

    .line 742
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mResponseInfo:Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;->setReceivedByteCount(J)V

    .line 743
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$5;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$5;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V

    .line 763
    .local v0, "task":Ljava/lang/Runnable;
    const-string v1, "onSucceeded"

    invoke-direct {p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 764
    return-void
.end method

.method private blacklist postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 7
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "name"    # Ljava/lang/String;

    .line 433
    const-string v0, "Exception posting task to executor"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CronetUrlRequest#postTaskToExecutor "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 434
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v1

    .line 436
    .local v1, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_19
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$$ExternalSyntheticLambda0;

    invoke-direct {v3, p2, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_23
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_19 .. :try_end_23} :catch_26
    .catchall {:try_start_19 .. :try_end_23} :catchall_24

    .line 461
    goto :goto_34

    .line 433
    :catchall_24
    move-exception v0

    goto :goto_3a

    .line 446
    :catch_26
    move-exception v2

    .line 447
    .local v2, "failException":Ljava/util/concurrent/RejectedExecutionException;
    :try_start_27
    sget-object v3, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    invoke-static {v3, v0, v2}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 458
    new-instance v3, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;

    invoke-direct {v3, v0, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionImpl;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V
    :try_end_34
    .catchall {:try_start_27 .. :try_end_34} :catchall_24

    .line 462
    .end local v2    # "failException":Ljava/util/concurrent/RejectedExecutionException;
    :goto_34
    if-eqz v1, :cond_39

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 463
    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_39
    return-void

    .line 433
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :goto_3a
    if-eqz v1, :cond_44

    :try_start_3c
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_40

    goto :goto_44

    :catchall_40
    move-exception v2

    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_44
    :goto_44
    throw v0
.end method

.method private blacklist prepareResponseInfoOnNetworkThread(ILjava/lang/String;[Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;J)Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;
    .registers 20
    .param p1, "httpStatusCode"    # I
    .param p2, "httpStatusText"    # Ljava/lang/String;
    .param p3, "headers"    # [Ljava/lang/String;
    .param p4, "wasCached"    # Z
    .param p5, "negotiatedProtocol"    # Ljava/lang/String;
    .param p6, "proxyServer"    # Ljava/lang/String;
    .param p7, "receivedByteCount"    # J

    .line 503
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v5, v0

    .line 504
    .local v5, "headersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_7
    array-length v1, p3

    if-ge v0, v1, :cond_1b

    .line 505
    new-instance v1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    aget-object v2, p3, v0

    add-int/lit8 v3, v0, 0x1

    aget-object v3, p3, v3

    invoke-direct {v1, v2, v3}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 504
    add-int/lit8 v0, v0, 0x2

    goto :goto_7

    .line 507
    .end local v0    # "i":I
    :cond_1b
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;

    new-instance v2, Ljava/util/ArrayList;

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlChain:Ljava/util/List;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move v3, p1

    move-object v4, p2

    move v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-wide/from16 v9, p7

    invoke-direct/range {v1 .. v10}, Landroid/net/http/internal/org/chromium/net/impl/UrlResponseInfoImpl;-><init>(Ljava/util/List;ILjava/lang/String;Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;J)V

    return-object v1
.end method

.method private blacklist startInternalLocked()V
    .registers 4

    .line 314
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    invoke-interface {v0, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;->start(J)V

    .line 315
    return-void
.end method


# virtual methods
.method public blacklist cancel()V
    .registers 4

    .line 365
    const-string v0, "CronetUrlRequest#cancel"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 366
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_29

    .line 367
    :try_start_9
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->isDoneLocked()Z

    move-result v2

    if-nez v2, :cond_1f

    iget-boolean v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mStarted:Z

    if-nez v2, :cond_14

    goto :goto_1f

    .line 370
    :cond_14
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->destroyRequestAdapterLocked(I)V

    .line 371
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_9 .. :try_end_19} :catchall_26

    .line 372
    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 373
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_1e
    return-void

    .line 368
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_1f
    :goto_1f
    :try_start_1f
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_26

    .line 372
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 368
    :cond_25
    return-void

    .line 371
    :catchall_26
    move-exception v2

    :try_start_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :try_start_28
    throw v2
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_29

    .line 365
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :catchall_29
    move-exception v1

    if-eqz v0, :cond_34

    :try_start_2c
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_34

    :catchall_30
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_34
    :goto_34
    throw v1
.end method

.method blacklist checkCallingThread()V
    .registers 3

    .line 957
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mAllowDirectExecutor:Z

    if-nez v0, :cond_17

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->isNetworkThread(Ljava/lang/Thread;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_17

    .line 958
    :cond_11
    new-instance v0, Landroid/net/http/internal/org/chromium/net/InlineExecutionProhibitedException;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/InlineExecutionProhibitedException;-><init>()V

    throw v0

    .line 960
    :cond_17
    :goto_17
    return-void
.end method

.method public blacklist followRedirect()V
    .registers 6

    .line 319
    const-string v0, "CronetUrlRequest#followRedirect"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 320
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_38

    .line 321
    :try_start_9
    iget-boolean v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mWaitingOnRedirect:Z

    if-eqz v2, :cond_2d

    .line 324
    const/4 v2, 0x0

    iput-boolean v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mWaitingOnRedirect:Z

    .line 326
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->isDoneLocked()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 327
    monitor-exit v1
    :try_end_17
    .catchall {:try_start_9 .. :try_end_17} :catchall_35

    .line 332
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 327
    :cond_1c
    return-void

    .line 330
    :cond_1d
    :try_start_1d
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    invoke-interface {v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;->followDeferredRedirect(J)V

    .line 331
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_1d .. :try_end_27} :catchall_35

    .line 332
    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 333
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_2c
    return-void

    .line 322
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_2d
    :try_start_2d
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "No redirect to follow."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    throw v2

    .line 331
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :catchall_35
    move-exception v2

    monitor-exit v1
    :try_end_37
    .catchall {:try_start_2d .. :try_end_37} :catchall_35

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :try_start_37
    throw v2
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_38

    .line 319
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :catchall_38
    move-exception v1

    if-eqz v0, :cond_43

    :try_start_3b
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_3f

    goto :goto_43

    :catchall_3f
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_43
    :goto_43
    throw v1
.end method

.method public blacklist getFinishedRequestTimings()Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;
    .registers 2

    .line 528
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mMetrics:Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    return-object v0
.end method

.method public blacklist getStatus(Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;)V
    .registers 8
    .param p1, "unsafeListener"    # Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;

    .line 389
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestStatusListener;

    invoke-direct {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestStatusListener;-><init>(Landroid/net/http/internal/org/chromium/net/UrlRequest$StatusListener;)V

    .line 391
    .local v0, "listener":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestStatusListener;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v1

    .line 392
    :try_start_8
    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1b

    .line 393
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    invoke-interface {v2, v3, v4, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;->getStatus(JLandroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestStatusListener;)V

    .line 394
    monitor-exit v1

    return-void

    .line 396
    :cond_1b
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_27

    .line 397
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$2;

    invoke-direct {v1, p0, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$2;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$UrlRequestStatusListener;)V

    .line 408
    .local v1, "task":Ljava/lang/Runnable;
    const-string v2, "getStatus"

    invoke-direct {p0, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 409
    return-void

    .line 396
    .end local v1    # "task":Ljava/lang/Runnable;
    :catchall_27
    move-exception v2

    :try_start_28
    monitor-exit v1
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    throw v2
.end method

.method public blacklist getUrlRequestAdapterForTesting()J
    .registers 4

    .line 423
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    .line 424
    :try_start_3
    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    monitor-exit v0

    return-wide v1

    .line 425
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist isDone()Z
    .registers 3

    .line 377
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    .line 378
    :try_start_3
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->isDoneLocked()Z

    move-result v1

    monitor-exit v0

    return v1

    .line 379
    :catchall_9
    move-exception v1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw v1
.end method

.method blacklist onUploadException(Ljava/lang/Throwable;)V
    .registers 5
    .param p1, "e"    # Ljava/lang/Throwable;

    .line 570
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CallbackExceptionImpl;

    const-string v1, "Exception received from UploadDataProvider"

    invoke-direct {v0, v1, p1}, Landroid/net/http/internal/org/chromium/net/impl/CallbackExceptionImpl;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 572
    .local v0, "uploadError":Landroid/net/http/internal/org/chromium/net/CallbackException;
    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Exception in upload method"

    invoke-static {v1, v2, p1}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 573
    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->failWithException(Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 574
    return-void
.end method

.method public blacklist read(Ljava/nio/ByteBuffer;)V
    .registers 11
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;

    .line 337
    const-string v0, "CronetUrlRequest#read"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v1

    .line 338
    .local v1, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/Preconditions;->checkHasRemaining(Ljava/nio/ByteBuffer;)V

    .line 339
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/impl/Preconditions;->checkDirect(Ljava/nio/ByteBuffer;)V

    .line 340
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_64

    .line 341
    :try_start_f
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mWaitingOnRead:Z

    if-eqz v0, :cond_52

    .line 344
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mWaitingOnRead:Z

    .line 346
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->isDoneLocked()Z

    move-result v0
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_5b

    if-eqz v0, :cond_26

    .line 347
    :try_start_1c
    monitor-exit v2
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_23

    .line 360
    if-eqz v1, :cond_22

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 347
    :cond_22
    return-void

    .line 359
    :catchall_23
    move-exception v0

    move-object v6, p1

    goto :goto_5d

    .line 350
    :cond_26
    :try_start_26
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;

    move-result-object v3

    iget-wide v4, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    .line 351
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v7

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v8
    :try_end_34
    .catchall {:try_start_26 .. :try_end_34} :catchall_5b

    move-object v6, p1

    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .local v6, "buffer":Ljava/nio/ByteBuffer;
    :try_start_35
    invoke-interface/range {v3 .. v8}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;->readData(JLjava/nio/ByteBuffer;II)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_48

    .line 358
    iget p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mReadCount:I

    add-int/2addr p1, v0

    iput p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mReadCount:I

    .line 359
    monitor-exit v2
    :try_end_42
    .catchall {:try_start_35 .. :try_end_42} :catchall_62

    .line 360
    if-eqz v1, :cond_47

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 361
    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_47
    return-void

    .line 355
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_48
    :try_start_48
    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mWaitingOnRead:Z

    .line 356
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unable to call native read"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local v6    # "buffer":Ljava/nio/ByteBuffer;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    throw p1

    .line 342
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    .restart local p1    # "buffer":Ljava/nio/ByteBuffer;
    :cond_52
    move-object v6, p1

    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v6    # "buffer":Ljava/nio/ByteBuffer;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unexpected read attempt."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local v6    # "buffer":Ljava/nio/ByteBuffer;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    throw p1

    .line 359
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    .restart local p1    # "buffer":Ljava/nio/ByteBuffer;
    :catchall_5b
    move-exception v0

    move-object v6, p1

    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v6    # "buffer":Ljava/nio/ByteBuffer;
    :goto_5d
    monitor-exit v2
    :try_end_5e
    .catchall {:try_start_48 .. :try_end_5e} :catchall_62

    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local v6    # "buffer":Ljava/nio/ByteBuffer;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :try_start_5e
    throw v0
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_5f

    .line 337
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v6    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :catchall_5f
    move-exception v0

    move-object p1, v0

    goto :goto_67

    .line 359
    :catchall_62
    move-exception v0

    goto :goto_5d

    .line 337
    .end local v6    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p1    # "buffer":Ljava/nio/ByteBuffer;
    :catchall_64
    move-exception v0

    move-object v6, p1

    move-object p1, v0

    .end local p1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local v6    # "buffer":Ljava/nio/ByteBuffer;
    :goto_67
    if-eqz v1, :cond_71

    :try_start_69
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_6d

    goto :goto_71

    :catchall_6d
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_71
    :goto_71
    throw p1
.end method

.method public blacklist setOnDestroyedCallbackForTesting(Ljava/lang/Runnable;)V
    .registers 4
    .param p1, "onDestroyedCallbackForTesting"    # Ljava/lang/Runnable;

    .line 412
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v0

    .line 413
    :try_start_3
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mOnDestroyedCallbackForTesting:Ljava/lang/Runnable;

    .line 414
    monitor-exit v0

    .line 415
    return-void

    .line 414
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public blacklist setOnDestroyedUploadCallbackForTesting(Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "onDestroyedUploadCallbackForTesting"    # Ljava/lang/Runnable;

    .line 419
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUploadDataStream:Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->setOnDestroyedCallbackForTesting(Ljava/lang/Runnable;)V

    .line 420
    return-void
.end method

.method public blacklist start()V
    .registers 27

    .line 227
    move-object/from16 v4, p0

    const-string v0, "CronetUrlRequest#start"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v1

    .line 228
    .local v1, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_8
    iget-object v2, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapterLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_193

    .line 229
    :try_start_b
    invoke-direct {v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->checkNotStarted()V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_189

    .line 232
    nop

    .line 233
    const/4 v3, 0x1

    move v5, v3

    :try_start_11
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;

    move-result-object v3

    iget-object v0, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    .line 236
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->getUrlRequestContextAdapter()J

    move-result-wide v6
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_1b} :catch_17b
    .catchall {:try_start_11 .. :try_end_1b} :catchall_189

    move v8, v5

    move-wide v5, v6

    :try_start_1d
    iget-object v7, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mInitialUrl:Ljava/lang/String;
    :try_end_1f
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_1f} :catch_176
    .catchall {:try_start_1d .. :try_end_1f} :catchall_189

    move v9, v8

    :try_start_20
    iget v8, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mPriority:I
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_22} :catch_171
    .catchall {:try_start_20 .. :try_end_22} :catchall_189

    move v10, v9

    :try_start_23
    iget-boolean v9, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDisableCache:Z
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_25} :catch_16c
    .catchall {:try_start_23 .. :try_end_25} :catchall_189

    move v11, v10

    :try_start_26
    iget-boolean v10, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDisableConnectionMigration:Z
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_26 .. :try_end_28} :catch_167
    .catchall {:try_start_26 .. :try_end_28} :catchall_189

    move v12, v11

    :try_start_29
    iget-boolean v11, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mTrafficStatsTagSet:Z
    :try_end_2b
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_2b} :catch_162
    .catchall {:try_start_29 .. :try_end_2b} :catchall_189

    move v13, v12

    :try_start_2c
    iget v12, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mTrafficStatsTag:I
    :try_end_2e
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_2e} :catch_15d
    .catchall {:try_start_2c .. :try_end_2e} :catchall_189

    move v14, v13

    :try_start_2f
    iget-boolean v13, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mTrafficStatsUidSet:Z
    :try_end_31
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_31} :catch_158
    .catchall {:try_start_2f .. :try_end_31} :catchall_189

    move v15, v14

    :try_start_32
    iget v14, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mTrafficStatsUid:I
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_34} :catch_153
    .catchall {:try_start_32 .. :try_end_34} :catchall_189

    move/from16 v16, v15

    :try_start_36
    iget v15, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mIdempotency:I

    iget-object v0, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDictionarySha256Hash:[B

    move-object/from16 v17, v0

    iget-object v0, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDictionary:Ljava/nio/ByteBuffer;

    .line 248
    move-object/from16 v18, v0

    iget-object v0, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDictionary:Ljava/nio/ByteBuffer;
    :try_end_42
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_42} :catch_14d
    .catchall {:try_start_36 .. :try_end_42} :catchall_189

    const/16 v19, 0x0

    if-eqz v0, :cond_59

    :try_start_46
    iget-object v0, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDictionary:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0
    :try_end_4c
    .catch Ljava/lang/RuntimeException; {:try_start_46 .. :try_end_4c} :catch_52
    .catchall {:try_start_46 .. :try_end_4c} :catchall_4d

    goto :goto_5b

    .line 304
    :catchall_4d
    move-exception v0

    move-object/from16 v23, v1

    goto/16 :goto_18c

    .line 295
    :catch_52
    move-exception v0

    move-object/from16 v23, v1

    move/from16 v1, v16

    goto/16 :goto_17f

    .line 248
    :cond_59
    move/from16 v0, v19

    .line 249
    :goto_5b
    move/from16 v20, v0

    :try_start_5d
    iget-object v0, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDictionary:Ljava/nio/ByteBuffer;
    :try_end_5f
    .catch Ljava/lang/RuntimeException; {:try_start_5d .. :try_end_5f} :catch_14d
    .catchall {:try_start_5d .. :try_end_5f} :catchall_189

    if-eqz v0, :cond_67

    :try_start_61
    iget-object v0, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDictionary:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v19
    :try_end_67
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_67} :catch_52
    .catchall {:try_start_61 .. :try_end_67} :catchall_4d

    :cond_67
    :try_start_67
    iget-object v0, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mDictionaryId:Ljava/lang/String;
    :try_end_69
    .catch Ljava/lang/RuntimeException; {:try_start_67 .. :try_end_69} :catch_14d
    .catchall {:try_start_67 .. :try_end_69} :catchall_189

    move-object/from16 v21, v0

    move-object/from16 v23, v1

    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .local v23, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6d
    iget-wide v0, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mNetworkHandle:J
    :try_end_6f
    .catch Ljava/lang/RuntimeException; {:try_start_6d .. :try_end_6f} :catch_149
    .catchall {:try_start_6d .. :try_end_6f} :catchall_191

    .line 234
    move-wide/from16 v24, v0

    move/from16 v1, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v18

    move/from16 v18, v20

    move-object/from16 v20, v21

    move-wide/from16 v21, v24

    :try_start_7d
    invoke-interface/range {v3 .. v22}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;->createRequestAdapter(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;JLjava/lang/String;IZZZIZII[BLjava/nio/ByteBuffer;IILjava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    .line 252
    iget-object v0, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->onRequestStarted()V

    .line 253
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;

    move-result-object v0

    iget-wide v5, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    iget-object v3, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mInitialMethod:Ljava/lang/String;

    .line 254
    invoke-interface {v0, v5, v6, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;->setHttpMethod(JLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12c

    .line 258
    const/4 v0, 0x0

    .line 259
    .local v0, "hasContentType":Z
    iget-object v3, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestHeaders:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_fc

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 260
    .local v5, "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v7, "Content-Type"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c4

    .line 261
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_c4

    .line 262
    const/4 v0, 0x1

    .line 264
    :cond_c4
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;

    move-result-object v6

    iget-wide v7, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUrlRequestAdapter:J

    .line 266
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 265
    invoke-interface {v6, v7, v8, v9, v10}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$Natives;->addRequestHeader(JLjava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_dd

    .line 270
    .end local v5    # "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_9d

    .line 267
    .restart local v5    # "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_dd
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid header with headername: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 268
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    throw v3

    .line 271
    .end local v5    # "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :cond_fc
    iget-object v3, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUploadDataStream:Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;

    if-eqz v3, :cond_11f

    .line 272
    if-eqz v0, :cond_117

    .line 276
    iput-boolean v1, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mStarted:Z

    .line 277
    iget-object v3, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mUploadDataStream:Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;

    new-instance v5, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$1;

    invoke-direct {v5, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest$1;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;)V

    const-string v6, "CronetUrlRequest#start"

    invoke-virtual {v3, v5, v6}, Landroid/net/http/internal/org/chromium/net/impl/CronetUploadDataStream;->postTaskToExecutor(Ljava/lang/Runnable;Ljava/lang/String;)V
    :try_end_110
    .catch Ljava/lang/RuntimeException; {:try_start_7d .. :try_end_110} :catch_147
    .catchall {:try_start_7d .. :try_end_110} :catchall_191

    .line 293
    :try_start_110
    monitor-exit v2
    :try_end_111
    .catchall {:try_start_110 .. :try_end_111} :catchall_191

    .line 305
    if-eqz v23, :cond_116

    invoke-virtual/range {v23 .. v23}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 293
    :cond_116
    return-void

    .line 273
    :cond_117
    :try_start_117
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v5, "Requests with upload data must have a Content-Type."

    invoke-direct {v3, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    throw v3
    :try_end_11f
    .catch Ljava/lang/RuntimeException; {:try_start_117 .. :try_end_11f} :catch_147
    .catchall {:try_start_117 .. :try_end_11f} :catchall_191

    .line 301
    .end local v0    # "hasContentType":Z
    .restart local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :cond_11f
    nop

    .line 302
    :try_start_120
    iput-boolean v1, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mStarted:Z

    .line 303
    invoke-direct {v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->startInternalLocked()V

    .line 304
    monitor-exit v2
    :try_end_126
    .catchall {:try_start_120 .. :try_end_126} :catchall_191

    .line 305
    if-eqz v23, :cond_12b

    invoke-virtual/range {v23 .. v23}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 306
    .end local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_12b
    return-void

    .line 255
    .restart local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_12c
    :try_start_12c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid http method "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mInitialMethod:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    throw v0
    :try_end_147
    .catch Ljava/lang/RuntimeException; {:try_start_12c .. :try_end_147} :catch_147
    .catchall {:try_start_12c .. :try_end_147} :catchall_191

    .line 295
    .restart local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :catch_147
    move-exception v0

    goto :goto_17f

    :catch_149
    move-exception v0

    move/from16 v1, v16

    goto :goto_17f

    .end local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catch_14d
    move-exception v0

    move-object/from16 v23, v1

    move/from16 v1, v16

    goto :goto_17f

    :catch_153
    move-exception v0

    move-object/from16 v23, v1

    move v1, v15

    goto :goto_17f

    :catch_158
    move-exception v0

    move-object/from16 v23, v1

    move v1, v14

    goto :goto_17f

    :catch_15d
    move-exception v0

    move-object/from16 v23, v1

    move v1, v13

    goto :goto_17f

    :catch_162
    move-exception v0

    move-object/from16 v23, v1

    move v1, v12

    goto :goto_17f

    :catch_167
    move-exception v0

    move-object/from16 v23, v1

    move v1, v11

    goto :goto_17f

    :catch_16c
    move-exception v0

    move-object/from16 v23, v1

    move v1, v10

    goto :goto_17f

    :catch_171
    move-exception v0

    move-object/from16 v23, v1

    move v1, v9

    goto :goto_17f

    :catch_176
    move-exception v0

    move-object/from16 v23, v1

    move v1, v8

    goto :goto_17f

    :catch_17b
    move-exception v0

    move-object/from16 v23, v1

    move v1, v5

    .line 298
    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .local v0, "e":Ljava/lang/RuntimeException;
    .restart local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :goto_17f
    :try_start_17f
    invoke-direct {v4, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->destroyRequestAdapterLocked(I)V

    .line 299
    iget-object v1, v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;->mRequestContext:Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->onRequestFinished()V

    .line 300
    nop

    .end local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    throw v0

    .line 304
    .end local v0    # "e":Ljava/lang/RuntimeException;
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :catchall_189
    move-exception v0

    move-object/from16 v23, v1

    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :goto_18c
    monitor-exit v2
    :try_end_18d
    .catchall {:try_start_17f .. :try_end_18d} :catchall_191

    .end local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :try_start_18d
    throw v0
    :try_end_18e
    .catchall {:try_start_18d .. :try_end_18e} :catchall_18e

    .line 227
    .restart local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :catchall_18e
    move-exception v0

    move-object v1, v0

    goto :goto_197

    .line 304
    :catchall_191
    move-exception v0

    goto :goto_18c

    .line 227
    .end local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_193
    move-exception v0

    move-object/from16 v23, v1

    move-object v1, v0

    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v23    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :goto_197
    if-eqz v23, :cond_1a1

    :try_start_199
    invoke-virtual/range {v23 .. v23}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_19c
    .catchall {:try_start_199 .. :try_end_19c} :catchall_19d

    goto :goto_1a1

    :catchall_19d
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1a1
    :goto_1a1
    throw v1
.end method
