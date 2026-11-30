.class public Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;
.super Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBase;
.source "AndroidHttpEngineWrapper.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "HttpEngineWrapper"

.field private static blacklist sGlobalMetricsUnsupportedLogged:Z

.field private static blacklist sNetlogUnsupportedLogged:Z


# instance fields
.field private final blacklist mBackend:Landroid/net/http/HttpEngine;

.field private final blacklist mFinishedListenerMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;",
            "Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$4RcyZTPHxjO9OWtGYd2uiINCNa8(Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/net/URL;)Ljava/net/URLConnection;
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->lambda$openConnection$0(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object p0

    return-object p0
.end method

.method public constructor blacklist <init>(Landroid/net/http/HttpEngine;)V
    .registers 3
    .param p1, "backend"    # Landroid/net/http/HttpEngine;

    .line 52
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBase;-><init>()V

    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 50
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mFinishedListenerMap:Ljava/util/Map;

    .line 53
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mBackend:Landroid/net/http/HttpEngine;

    .line 54
    return-void
.end method

.method private blacklist getNetwork(J)Landroid/net/Network;
    .registers 5
    .param p1, "networkHandle"    # J

    .line 278
    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_8

    .line 279
    const/4 v0, 0x0

    goto :goto_c

    .line 280
    :cond_8
    invoke-static {p1, p2}, Landroid/net/Network;->fromNetworkHandle(J)Landroid/net/Network;

    move-result-object v0

    .line 278
    :goto_c
    return-object v0
.end method

.method private synthetic blacklist lambda$openConnection$0(Ljava/net/URL;)Ljava/net/URLConnection;
    .registers 3
    .param p1, "url"    # Ljava/net/URL;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mBackend:Landroid/net/http/HttpEngine;

    invoke-virtual {v0, p1}, Landroid/net/http/HttpEngine;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$reportRequestFinished$1(Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;)V
    .registers 5
    .param p0, "listener"    # Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;
    .param p1, "requestInfo"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;

    .line 157
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;->onRequestFinished(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    .line 160
    goto :goto_c

    .line 158
    :catch_4
    move-exception v0

    .line 159
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "HttpEngineWrapper"

    const-string v2, "Exception thrown from observation task"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 161
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_c
    return-void
.end method


# virtual methods
.method public blacklist addRequestFinishedListener(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)V
    .registers 4
    .param p1, "listener"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;

    .line 131
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mFinishedListenerMap:Ljava/util/Map;

    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    invoke-direct {v1, p1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;-><init>(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    return-void
.end method

.method public blacklist bindToNetwork(J)V
    .registers 5
    .param p1, "networkHandle"    # J

    .line 95
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mBackend:Landroid/net/http/HttpEngine;

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->getNetwork(J)Landroid/net/Network;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/http/HttpEngine;->bindToNetwork(Landroid/net/Network;)V

    .line 96
    return-void
.end method

.method public blacklist createBidirectionalStream(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;Ljava/lang/String;Ljava/util/List;IZLjava/util/Collection;ZIZIJ)Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream;
    .registers 23
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "httpMethod"    # Ljava/lang/String;
    .param p6, "priority"    # I
    .param p7, "delayRequestHeadersUntilFirstFlush"    # Z
    .param p9, "trafficStatsTagSet"    # Z
    .param p10, "trafficStatsTag"    # I
    .param p11, "trafficStatsUidSet"    # Z
    .param p12, "trafficStatsUid"    # I
    .param p13, "networkHandle"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;IZ",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;ZIZIJ)",
            "Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream;"
        }
    .end annotation

    .line 183
    .local p5, "requestHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    .local p8, "requestAnnotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;

    invoke-direct {v0, p2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;-><init>(Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;)V

    .line 186
    .local v0, "wrappedCallback":Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mBackend:Landroid/net/http/HttpEngine;

    .line 187
    invoke-virtual {v1, p1, p3, v0}, Landroid/net/http/HttpEngine;->newBidirectionalStreamBuilder(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/http/BidirectionalStream$Callback;)Landroid/net/http/BidirectionalStream$Builder;

    move-result-object v1

    .line 188
    .local v1, "streamBuilder":Landroid/net/http/BidirectionalStream$Builder;
    invoke-virtual {v1, p4}, Landroid/net/http/BidirectionalStream$Builder;->setHttpMethod(Ljava/lang/String;)Landroid/net/http/BidirectionalStream$Builder;

    .line 189
    invoke-interface {p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 190
    .local v3, "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v1, v4, v5}, Landroid/net/http/BidirectionalStream$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/BidirectionalStream$Builder;

    .line 191
    .end local v3    # "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_12

    .line 192
    :cond_2e
    invoke-virtual {v1, p6}, Landroid/net/http/BidirectionalStream$Builder;->setPriority(I)Landroid/net/http/BidirectionalStream$Builder;

    .line 193
    invoke-virtual {v1, p7}, Landroid/net/http/BidirectionalStream$Builder;->setDelayRequestHeadersUntilFirstFlushEnabled(Z)Landroid/net/http/BidirectionalStream$Builder;

    .line 195
    if-eqz p9, :cond_3c

    .line 196
    move/from16 v4, p10

    invoke-virtual {v1, v4}, Landroid/net/http/BidirectionalStream$Builder;->setTrafficStatsTag(I)Landroid/net/http/BidirectionalStream$Builder;

    goto :goto_3e

    .line 195
    :cond_3c
    move/from16 v4, p10

    .line 198
    :goto_3e
    if-eqz p11, :cond_46

    .line 199
    move/from16 v5, p12

    invoke-virtual {v1, v5}, Landroid/net/http/BidirectionalStream$Builder;->setTrafficStatsUid(I)Landroid/net/http/BidirectionalStream$Builder;

    goto :goto_48

    .line 198
    :cond_46
    move/from16 v5, p12

    .line 202
    :goto_48
    nop

    .line 203
    invoke-virtual {v1}, Landroid/net/http/BidirectionalStream$Builder;->build()Landroid/net/http/BidirectionalStream;

    move-result-object v6

    .line 202
    move-object/from16 v7, p8

    invoke-static {v6, v0, p0, p1, v7}, Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;->createAndAddToCallback(Landroid/net/http/BidirectionalStream;Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamCallbackWrapper;Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/lang/String;Ljava/util/Collection;)Landroid/net/http/internal/org/chromium/net/impl/AndroidBidirectionalStreamWrapper;

    move-result-object v6

    return-object v6
.end method

.method public blacklist createRequest(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;Ljava/util/concurrent/Executor;ILjava/util/Collection;ZZZZIZILandroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;IJLjava/lang/String;Ljava/util/ArrayList;Landroid/net/http/internal/org/chromium/net/UploadDataProvider;Ljava/util/concurrent/Executor;[BLjava/nio/ByteBuffer;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ExperimentalUrlRequest;
    .registers 44
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "priority"    # I
    .param p6, "disableCache"    # Z
    .param p7, "disableConnectionMigration"    # Z
    .param p8, "allowDirectExecutor"    # Z
    .param p9, "trafficStatsTagSet"    # Z
    .param p10, "trafficStatsTag"    # I
    .param p11, "trafficStatsUidSet"    # Z
    .param p12, "trafficStatsUid"    # I
    .param p13, "requestFinishedListener"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;
    .param p14, "idempotency"    # I
    .param p15, "networkHandle"    # J
    .param p17, "method"    # Ljava/lang/String;
    .param p19, "uploadDataProvider"    # Landroid/net/http/internal/org/chromium/net/UploadDataProvider;
    .param p20, "uploadDataProviderExecutor"    # Ljava/util/concurrent/Executor;
    .param p21, "dictionarySha256Hash"    # [B
    .param p22, "sharedDictionary"    # Ljava/nio/ByteBuffer;
    .param p23, "sharedDictionaryId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;",
            "Ljava/util/concurrent/Executor;",
            "I",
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
            ")",
            "Landroid/net/http/internal/org/chromium/net/ExperimentalUrlRequest;"
        }
    .end annotation

    .line 230
    .local p5, "requestAnnotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .local p18, "requestHeaders":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    move-object/from16 v2, p0

    move/from16 v6, p6

    move/from16 v7, p8

    move-object/from16 v8, p19

    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;

    move-object/from16 v9, p2

    invoke-direct {v1, v9}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;-><init>(Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;)V

    .line 232
    .local v1, "wrappedCallback":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;
    iget-object v0, v2, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mBackend:Landroid/net/http/HttpEngine;

    .line 233
    move-object/from16 v3, p1

    move-object/from16 v10, p3

    invoke-virtual {v0, v3, v10, v1}, Landroid/net/http/HttpEngine;->newUrlRequestBuilder(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/http/UrlRequest$Callback;)Landroid/net/http/UrlRequest$Builder;

    move-result-object v11

    .line 235
    .local v11, "requestBuilder":Landroid/net/http/UrlRequest$Builder;
    move/from16 v12, p4

    invoke-virtual {v11, v12}, Landroid/net/http/UrlRequest$Builder;->setPriority(I)Landroid/net/http/UrlRequest$Builder;

    .line 239
    if-eqz v6, :cond_23

    .line 240
    invoke-virtual {v11, v6}, Landroid/net/http/UrlRequest$Builder;->setCacheDisabled(Z)Landroid/net/http/UrlRequest$Builder;

    .line 245
    :cond_23
    if-eqz v7, :cond_28

    .line 246
    invoke-virtual {v11, v7}, Landroid/net/http/UrlRequest$Builder;->setDirectExecutorAllowed(Z)Landroid/net/http/UrlRequest$Builder;

    .line 248
    :cond_28
    if-eqz p9, :cond_30

    .line 249
    move/from16 v13, p10

    invoke-virtual {v11, v13}, Landroid/net/http/UrlRequest$Builder;->setTrafficStatsTag(I)Landroid/net/http/UrlRequest$Builder;

    goto :goto_32

    .line 248
    :cond_30
    move/from16 v13, p10

    .line 251
    :goto_32
    if-eqz p11, :cond_3a

    .line 252
    move/from16 v14, p12

    invoke-virtual {v11, v14}, Landroid/net/http/UrlRequest$Builder;->setTrafficStatsTag(I)Landroid/net/http/UrlRequest$Builder;

    goto :goto_3c

    .line 251
    :cond_3a
    move/from16 v14, p12

    .line 254
    :goto_3c
    move-wide/from16 v4, p15

    invoke-direct {v2, v4, v5}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->getNetwork(J)Landroid/net/Network;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/net/http/UrlRequest$Builder;->bindToNetwork(Landroid/net/Network;)Landroid/net/http/UrlRequest$Builder;

    .line 255
    move-object/from16 v15, p17

    invoke-virtual {v11, v15}, Landroid/net/http/UrlRequest$Builder;->setHttpMethod(Ljava/lang/String;)Landroid/net/http/UrlRequest$Builder;

    .line 256
    invoke-virtual/range {p18 .. p18}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_76

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/util/Map$Entry;

    .line 257
    .local v16, "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v18, v0

    move-object/from16 v0, v17

    check-cast v0, Ljava/lang/String;

    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v19, v1

    .end local v1    # "wrappedCallback":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;
    .local v19, "wrappedCallback":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;
    move-object/from16 v1, v17

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v11, v0, v1}, Landroid/net/http/UrlRequest$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/UrlRequest$Builder;

    .line 258
    .end local v16    # "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    move-object/from16 v0, v18

    move-object/from16 v1, v19

    goto :goto_4e

    .line 259
    .end local v19    # "wrappedCallback":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;
    .restart local v1    # "wrappedCallback":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;
    :cond_76
    move-object/from16 v19, v1

    .end local v1    # "wrappedCallback":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;
    .restart local v19    # "wrappedCallback":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;
    if-eqz v8, :cond_85

    .line 260
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataProviderWrapper;

    invoke-direct {v0, v8}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUploadDataProviderWrapper;-><init>(Landroid/net/http/internal/org/chromium/net/UploadDataProvider;)V

    move-object/from16 v1, p20

    invoke-virtual {v11, v0, v1}, Landroid/net/http/UrlRequest$Builder;->setUploadDataProvider(Landroid/net/http/UploadDataProvider;Ljava/util/concurrent/Executor;)Landroid/net/http/UrlRequest$Builder;

    goto :goto_87

    .line 259
    :cond_85
    move-object/from16 v1, p20

    .line 265
    :goto_87
    nop

    .line 266
    invoke-virtual {v11}, Landroid/net/http/UrlRequest$Builder;->build()Landroid/net/http/UrlRequest;

    move-result-object v0

    .line 265
    move-object/from16 v4, p5

    move-object/from16 v5, p13

    move-object/from16 v1, v19

    .end local v19    # "wrappedCallback":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;
    .restart local v1    # "wrappedCallback":Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;
    invoke-static/range {v0 .. v5}, Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;->createAndAddToCallback(Landroid/net/http/UrlRequest;Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestCallbackWrapper;Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/lang/String;Ljava/util/Collection;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)Landroid/net/http/internal/org/chromium/net/impl/AndroidUrlRequestWrapper;

    move-result-object v0

    return-object v0
.end method

.method public blacklist createURLStreamHandlerFactory()Ljava/net/URLStreamHandlerFactory;
    .registers 2

    .line 120
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mBackend:Landroid/net/http/HttpEngine;

    invoke-virtual {v0}, Landroid/net/http/HttpEngine;->createUrlStreamHandlerFactory()Ljava/net/URLStreamHandlerFactory;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getGlobalMetricsDeltas()[B
    .registers 3

    .line 83
    sget-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->sGlobalMetricsUnsupportedLogged:Z

    if-nez v0, :cond_e

    .line 84
    const-string v0, "HttpEngineWrapper"

    const-string v1, "GlobalMetricsDelta is unsupported when HttpEngineNativeProvider is used. An empty protobuf is returned."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->sGlobalMetricsUnsupportedLogged:Z

    .line 90
    :cond_e
    const/4 v0, 0x0

    new-array v0, v0, [B

    return-object v0
.end method

.method public blacklist getVersionString()Ljava/lang/String;
    .registers 2

    .line 58
    invoke-static {}, Landroid/net/http/HttpEngine;->getVersionString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic blacklist newBidirectionalStreamBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 40
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->newBidirectionalStreamBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newBidirectionalStreamBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream$Builder;
    .registers 5
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;

    .line 126
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/BidirectionalStreamBuilderImpl;

    invoke-direct {v0, p1, p2, p3, p0}, Landroid/net/http/internal/org/chromium/net/impl/BidirectionalStreamBuilderImpl;-><init>(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBase;)V

    return-object v0
.end method

.method public blacklist openConnection(Ljava/net/URL;)Ljava/net/URLConnection;
    .registers 4
    .param p1, "url"    # Ljava/net/URL;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/net/URL;)V

    const-class v1, Ljava/io/IOException;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->executeTranslatingCronetExceptions(Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils$CronetWork;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/URLConnection;

    return-object v0
.end method

.method public blacklist openConnection(Ljava/net/URL;Ljava/net/Proxy;)Ljava/net/URLConnection;
    .registers 7
    .param p1, "url"    # Ljava/net/URL;
    .param p2, "proxy"    # Ljava/net/Proxy;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    invoke-virtual {p2}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v0

    sget-object v1, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;

    if-ne v0, v1, :cond_3b

    .line 111
    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    .line 112
    .local v0, "protocol":Ljava/lang/String;
    const-string v1, "http"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, "https"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_36

    .line 115
    :cond_1d
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected protocol:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 113
    :cond_36
    :goto_36
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->openConnection(Ljava/net/URL;)Ljava/net/URLConnection;

    move-result-object v1

    return-object v1

    .line 109
    .end local v0    # "protocol":Ljava/lang/String;
    :cond_3b
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist removeRequestFinishedListener(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)V
    .registers 3
    .param p1, "listener"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;

    .line 137
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mFinishedListenerMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    return-void
.end method

.method blacklist reportRequestFinished(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;)V
    .registers 9
    .param p1, "requestInfo"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;
    .param p2, "extraRequestListener"    # Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    .line 143
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 145
    .local v0, "currentListeners":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;>;"
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mFinishedListenerMap:Ljava/util/Map;

    monitor-enter v1

    .line 146
    :try_start_8
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mFinishedListenerMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 147
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_3e

    .line 148
    if-eqz p2, :cond_17

    .line 149
    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 151
    :cond_17
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    .line 153
    .local v2, "listener":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;
    :try_start_27
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2, p1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;)V

    .line 154
    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_33
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_27 .. :try_end_33} :catch_34

    .line 164
    goto :goto_3c

    .line 162
    :catch_34
    move-exception v3

    .line 163
    .local v3, "failException":Ljava/util/concurrent/RejectedExecutionException;
    const-string v4, "HttpEngineWrapper"

    const-string v5, "Exception posting task to executor"

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 165
    .end local v2    # "listener":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;
    .end local v3    # "failException":Ljava/util/concurrent/RejectedExecutionException;
    :goto_3c
    goto :goto_1b

    .line 166
    :cond_3d
    return-void

    .line 147
    :catchall_3e
    move-exception v2

    :try_start_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

    throw v2
.end method

.method public blacklist shutdown()V
    .registers 2

    .line 63
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->mBackend:Landroid/net/http/HttpEngine;

    invoke-virtual {v0}, Landroid/net/http/HttpEngine;->shutdown()V

    .line 64
    return-void
.end method

.method public blacklist startNetLogToFile(Ljava/lang/String;Z)V
    .registers 5
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "logAll"    # Z

    .line 69
    sget-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->sNetlogUnsupportedLogged:Z

    if-nez v0, :cond_e

    .line 70
    const-string v0, "HttpEngineWrapper"

    const-string v1, "Netlog is unsupported when HttpEngineNativeProvider is used."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->sNetlogUnsupportedLogged:Z

    .line 73
    :cond_e
    return-void
.end method

.method public blacklist stopNetLog()V
    .registers 1

    .line 78
    return-void
.end method
