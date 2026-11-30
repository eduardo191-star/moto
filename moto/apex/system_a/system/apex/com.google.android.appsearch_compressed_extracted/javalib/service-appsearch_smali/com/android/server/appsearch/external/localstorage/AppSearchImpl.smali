.class public final Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field static final CHECK_OPTIMIZE_INTERVAL:I = 0x64

.field public static final GET_RESULT_SPEC_NO_PROPERTIES:Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

.field static final PRUNE_PACKAGE_USING_FULL_SET_SCHEMA_THRESHOLD:I = 0x14


# instance fields
.field public final mBlobFilesDir:Ljava/io/File;

.field final mBlobVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

.field public mClosedLocked:Z

.field public final mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

.field public volatile mDocumentLimiterLocked:Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;

.field final mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

.field mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

.field public mIsIcingSchemaDatabaseEnabled:Z

.field public mIsVMEnabled:Z

.field public mLastReadOrWriteOperationLatencyMillisLocked:I

.field public mLastReadOrWriteOperationLocked:I

.field public mLastWriteOperationLatencyMillisLocked:I

.field public mLastWriteOperationLocked:I

.field public final mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

.field public final mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

.field public final mNextPageTokensLocked:Ljava/util/Map;

.field public final mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

.field public mOptimizeIntervalCountLocked:I

.field public final mOptimizeStrategy:Lcom/android/server/appsearch/ServiceOptimizeStrategy;

.field public final mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

.field public mResetVisibilityStore:Z

.field public final mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

.field public final mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

.field public final mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetResultSpecProto$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;->newBuilder()Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const-string v2, "*"

    .line 10
    .line 11
    invoke-virtual {v1, v2}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;->setSchemaType$3(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 15
    .line 16
    .line 17
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 18
    .line 19
    check-cast v2, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 20
    .line 21
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 26
    .line 27
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->-$$Nest$maddTypePropertyMasks(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;Lcom/android/server/appsearch/icing/proto/TypePropertyMask;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    check-cast v0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 35
    .line 36
    sput-object v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->GET_RESULT_SPEC_NO_PROPERTIES:Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 37
    .line 38
    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lcom/android/server/appsearch/ServiceAppSearchConfig;Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;Lcom/android/server/appsearch/ServiceOptimizeStrategy;)V
    .registers 24

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p6

    .line 1
    sget-object v4, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->NOT_FOUND:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    sget-object v5, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->OK:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v6, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-direct {v6}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    iput-object v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 3
    new-instance v7, Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 4
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v8, Landroid/util/ArrayMap;

    invoke-direct {v8}, Landroid/util/ArrayMap;-><init>()V

    iput-object v8, v7, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 6
    new-instance v8, Landroid/util/ArrayMap;

    invoke-direct {v8}, Landroid/util/ArrayMap;-><init>()V

    iput-object v8, v7, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaParentToChildrenMap:Ljava/util/Map;

    .line 7
    new-instance v8, Landroid/util/ArrayMap;

    invoke-direct {v8}, Landroid/util/ArrayMap;-><init>()V

    iput-object v8, v7, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaChildToTransitiveUnprefixedParentsMap:Ljava/util/Map;

    .line 8
    new-instance v8, Landroid/util/ArrayMap;

    invoke-direct {v8}, Landroid/util/ArrayMap;-><init>()V

    .line 9
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 10
    new-instance v7, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 11
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v8, Landroid/util/ArrayMap;

    invoke-direct {v8}, Landroid/util/ArrayMap;-><init>()V

    iput-object v8, v7, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 13
    new-instance v8, Landroid/util/ArrayMap;

    invoke-direct {v8}, Landroid/util/ArrayMap;-><init>()V

    iput-object v8, v7, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mBlobNamespaceMap:Ljava/util/Map;

    .line 14
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 15
    new-instance v7, Landroid/util/ArrayMap;

    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    iput-object v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 16
    new-instance v7, Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 17
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v8, Ljava/lang/Object;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    iput-object v8, v7, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mLock:Ljava/lang/Object;

    .line 19
    new-instance v8, Landroid/util/ArrayMap;

    invoke-direct {v8}, Landroid/util/ArrayMap;-><init>()V

    iput-object v8, v7, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mObserversLocked:Ljava/util/Map;

    const/4 v8, 0x0

    .line 20
    iput-boolean v8, v7, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mHasNotifications:Z

    .line 21
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 22
    iput v8, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mOptimizeIntervalCountLocked:I

    .line 23
    iput-boolean v8, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mClosedLocked:Z

    .line 24
    new-instance v7, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v7}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 25
    new-instance v9, Ljava/io/File;

    const-string v10, "blob_dir/blob_files"

    move-object/from16 v11, p1

    invoke-direct {v9, v11, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v9, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 26
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    move-object/from16 v9, p7

    .line 27
    iput-object v9, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mOptimizeStrategy:Lcom/android/server/appsearch/ServiceOptimizeStrategy;

    move-object/from16 v9, p4

    .line 28
    iput-object v9, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    move-object/from16 v9, p5

    .line 29
    iput-object v9, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 30
    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v7, v9}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 31
    new-instance v7, Landroid/util/ArrayMap;

    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    .line 32
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 33
    invoke-virtual {v6}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v6, 0x1

    .line 34
    :try_start_b1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12
    :try_end_b5
    .catchall {:try_start_b1 .. :try_end_b5} :catchall_3c7

    .line 35
    const-string v14, "AppSearchImpl"

    if-nez v3, :cond_e9

    .line 36
    :try_start_b9
    iput-boolean v8, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 37
    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    .line 38
    invoke-interface {v0, v3}, Lcom/android/server/appsearch/ServiceAppSearchConfig;->toIcingSearchEngineOptions(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    move-result-object v0

    .line 39
    const-string v3, "Constructing IcingSearchEngine, request"

    invoke-static {v14, v3, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 40
    new-instance v3, Lcom/google/android/icing/IcingSearchEngine;

    invoke-direct {v3, v0}, Lcom/google/android/icing/IcingSearchEngine;-><init>(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    iput-object v3, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 41
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->getEnableSchemaDatabase()Z

    move-result v0

    iput-boolean v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsIcingSchemaDatabaseEnabled:Z

    .line 42
    const-string v0, "Constructing IcingSearchEngine, response"

    iget-object v3, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 43
    invoke-static {v3}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 44
    invoke-static {v14, v0, v3}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_e4
    .catchall {:try_start_b9 .. :try_end_e4} :catchall_e5

    goto :goto_ef

    :catchall_e5
    move-exception v0

    move v2, v6

    goto/16 :goto_3cc

    .line 45
    :cond_e9
    :try_start_e9
    iput-object v3, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 46
    iput-boolean v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 47
    iput-boolean v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsIcingSchemaDatabaseEnabled:Z

    .line 48
    :goto_ef
    iput-boolean v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mResetVisibilityStore:Z
    :try_end_f1
    .catchall {:try_start_e9 .. :try_end_f1} :catchall_140

    .line 49
    :try_start_f1
    const-string v0, "icingSearchEngine.initialize, request"

    invoke-static {v14, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    invoke-interface {v0}, Lcom/google/android/icing/IcingSearchEngineInterface;->initialize()Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    move-result-object v0

    const/4 v3, 0x2

    :goto_fd
    if-lez v3, :cond_147

    .line 51
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v11

    .line 52
    filled-new-array {v5}, [Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v15

    invoke-static {v11, v15}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->isCodeOneOf(Lcom/android/server/appsearch/icing/proto/StatusProto;[Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)Z

    move-result v11

    if-nez v11, :cond_147

    .line 53
    const-string v11, "INIT: Initialize failed with status (%d:%s). %d retries left!"

    .line 54
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v15

    invoke-virtual {v15}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v15

    invoke-virtual {v15}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 55
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 56
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v15, v0, v6}, [Ljava/lang/Object;

    move-result-object v0

    .line 57
    invoke-static {v11, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 58
    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v3, v3, -0x1

    .line 59
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    invoke-interface {v0}, Lcom/google/android/icing/IcingSearchEngineInterface;->initialize()Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    move-result-object v0

    const/4 v6, 0x1

    goto :goto_fd

    :catchall_140
    move-exception v0

    :goto_141
    const/4 v2, 0x1

    goto/16 :goto_3cc

    :catch_144
    move-exception v0

    goto/16 :goto_372

    .line 60
    :cond_147
    const-string v6, "icingSearchEngine.initialize, response"

    .line 61
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v11

    .line 62
    invoke-static {v14, v6, v11, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    sub-long v9, v12, v9

    long-to-int v6, v9

    .line 63
    invoke-virtual {v2, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v6

    check-cast v6, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;

    .line 64
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v9

    invoke-static {v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->statusProtoToResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto;)I

    move-result v9

    .line 65
    iput v9, v6, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mStatusCode:I

    .line 66
    iget-boolean v9, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 67
    invoke-virtual {v6, v9}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v6

    check-cast v6, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;

    .line 68
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getGetVmLatencyMs()I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 69
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getInitializeStats()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    move-result-object v6

    .line 70
    invoke-static {v6, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchLoggerHelper;->copyNativeStats(Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)V

    .line 71
    iget-boolean v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    if-eqz v6, :cond_18d

    .line 72
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getInitializeStats()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    move-result-object v6

    .line 73
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getFailureStage()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;

    move-result-object v6

    .line 74
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$FailureStage$Code;->getNumber()I

    move-result v6

    add-int/lit8 v6, v6, 0x64

    .line 75
    iput v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mNativeInitializeIcuDataStatusCode:I

    .line 76
    :cond_18d
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 77
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->hasDatabaseStateChangedAfterInit(Lcom/android/server/appsearch/icing/proto/InitializeResultProto;)Z

    move-result v0

    if-eqz v0, :cond_1a1

    .line 78
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 79
    :cond_1a1
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 80
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1d0

    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 81
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_1b2

    goto :goto_1d0

    .line 82
    :cond_1b2
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot create the blob file directory: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 83
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    invoke-direct {v0, v4, v3}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 84
    :cond_1d0
    :goto_1d0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 85
    const-string v0, "getSchema, request"

    invoke-static {v14, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    invoke-interface {v0}, Lcom/google/android/icing/IcingSearchEngineInterface;->getSchema()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    move-result-object v0

    :goto_1df
    if-lez v3, :cond_221

    .line 87
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v6

    filled-new-array {v5, v4}, [Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v11

    .line 88
    invoke-static {v6, v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->isCodeOneOf(Lcom/android/server/appsearch/icing/proto/StatusProto;[Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)Z

    move-result v6

    if-nez v6, :cond_221

    .line 89
    const-string v6, "INIT: GetSchema failed with status (%d:%s). %d retries left!"

    .line 90
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 91
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 92
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v11, v0, v15}, [Ljava/lang/Object;

    move-result-object v0

    .line 93
    invoke-static {v6, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v3, v3, -0x1

    .line 95
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    invoke-interface {v0}, Lcom/google/android/icing/IcingSearchEngineInterface;->getSchema()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    move-result-object v0

    goto :goto_1df

    .line 96
    :cond_221
    const-string v6, "getSchema, response"

    .line 97
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v11

    .line 98
    invoke-static {v14, v6, v11, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 99
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v6

    filled-new-array {v5, v4}, [Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v4

    .line 100
    invoke-static {v6, v4}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkCodeOneOf(Lcom/android/server/appsearch/icing/proto/StatusProto;[Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 101
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getSchema()Lcom/android/server/appsearch/icing/proto/SchemaProto;

    move-result-object v0

    .line 102
    const-string v4, "getStorageInfo, request"

    invoke-static {v14, v4}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 104
    invoke-interface {v4}, Lcom/google/android/icing/IcingSearchEngineInterface;->getStorageInfo()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    move-result-object v4

    :goto_244
    if-lez v3, :cond_286

    .line 105
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v6

    .line 106
    filled-new-array {v5}, [Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v11

    invoke-static {v6, v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->isCodeOneOf(Lcom/android/server/appsearch/icing/proto/StatusProto;[Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)Z

    move-result v6

    if-nez v6, :cond_286

    .line 107
    const-string v6, "INIT: GetStorageInfo failed with status (%d:%s). %d retries left!"

    .line 108
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->getNumber()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 109
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getMessage()Ljava/lang/String;

    move-result-object v4

    .line 110
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v11, v4, v15}, [Ljava/lang/Object;

    move-result-object v4

    .line 111
    invoke-static {v6, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 112
    invoke-static {v14, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v3, v3, -0x1

    .line 113
    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    invoke-interface {v4}, Lcom/google/android/icing/IcingSearchEngineInterface;->getStorageInfo()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    move-result-object v4

    goto :goto_244

    .line 114
    :cond_286
    const-string v3, "getStorageInfo, response"

    .line 115
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v5

    .line 116
    invoke-static {v14, v3, v5, v4}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 117
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 118
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->getStorageInfo()Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    move-result-object v3

    .line 119
    iput v8, v2, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mStatusCode:I

    .line 120
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v4, v9

    long-to-int v4, v4

    .line 121
    iput v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mPrepareSchemaAndNamespacesLatencyMillis:I

    .line 122
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesList()Ljava/util/List;

    move-result-object v0

    move v4, v8

    .line 123
    :goto_2a9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_2c5

    .line 124
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 125
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    move-result-object v6

    .line 126
    iget-object v11, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    invoke-static {v6}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v11, v5, v6}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->addToSchemaMap(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2a9

    .line 127
    :cond_2c5
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    invoke-virtual {v0}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->rebuildCache()V

    .line 128
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getDocumentStorageInfo()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNamespaceStorageInfoList()Ljava/util/List;

    move-result-object v0

    move v4, v8

    .line 129
    :goto_2d3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_303

    .line 130
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNamespace()Ljava/lang/String;

    move-result-object v5

    .line 131
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 132
    invoke-static {v5}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 133
    iget-object v6, v6, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 134
    check-cast v6, Landroid/util/ArrayMap;

    invoke-virtual {v6, v11}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/Set;

    if-nez v15, :cond_2fd

    .line 135
    new-instance v15, Landroid/util/ArraySet;

    invoke-direct {v15}, Landroid/util/ArraySet;-><init>()V

    .line 136
    invoke-virtual {v6, v11, v15}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    :cond_2fd
    invoke-interface {v15, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2d3

    .line 138
    :cond_303
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    if-eqz v0, :cond_33b

    .line 139
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getNamespaceBlobStorageInfoList()Ljava/util/List;

    move-result-object v0

    .line 140
    :goto_30b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v8, v4, :cond_33b

    .line 141
    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/appsearch/icing/proto/NamespaceBlobStorageInfoProto;

    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/NamespaceBlobStorageInfoProto;->getNamespace()Ljava/lang/String;

    move-result-object v4

    .line 142
    iget-object v5, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 143
    invoke-static {v4}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 144
    iget-object v5, v5, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mBlobNamespaceMap:Ljava/util/Map;

    .line 145
    check-cast v5, Landroid/util/ArrayMap;

    invoke-virtual {v5, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Set;

    if-nez v11, :cond_335

    .line 146
    new-instance v11, Landroid/util/ArraySet;

    invoke-direct {v11}, Landroid/util/ArraySet;-><init>()V

    .line 147
    invoke-virtual {v5, v6, v11}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    :cond_335
    invoke-interface {v11, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_30b

    .line 149
    :cond_33b
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;

    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 150
    check-cast v4, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    invoke-virtual {v4}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getDocumentCountLimitStartThreshold()I

    move-result v4

    iget-object v5, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 151
    check-cast v5, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    invoke-virtual {v5}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getPerPackageDocumentCountLimit()I

    move-result v5

    .line 152
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getDocumentStorageInfo()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    move-result-object v3

    .line 153
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNamespaceStorageInfoList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v0, v4, v5, v3}, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;-><init>(IILjava/util/List;)V

    iput-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentLimiterLocked:Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;

    .line 154
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v9

    long-to-int v0, v3

    .line 155
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mPrepareSchemaAndNamespacesLatencyMillis:I

    .line 156
    iget-boolean v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mResetVisibilityStore:Z

    if-eqz v0, :cond_36c

    .line 157
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 158
    invoke-virtual {v1, v0, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->initializeVisibilityStore(Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)Ljava/util/Map;

    move-result-object v7

    .line 159
    :cond_36c
    const-string v0, "Init completed successfully"

    invoke-static {v14, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_371
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_f1 .. :try_end_371} :catch_144
    .catchall {:try_start_f1 .. :try_end_371} :catchall_140

    goto :goto_38a

    .line 160
    :goto_372
    :try_start_372
    const-string v3, "Error initializing, attempting to reset IcingSearchEngine."

    invoke-static {v14, v3, v0}, Landroid/app/appsearch/util/LogUtil;->criticalError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 161
    invoke-virtual {v0}, Landroid/app/appsearch/exceptions/AppSearchException;->getResultCode()I

    move-result v0

    .line 162
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mStatusCode:I

    .line 163
    invoke-virtual {v1, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->resetLocked(Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)V

    .line 164
    iget-boolean v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mResetVisibilityStore:Z

    if-eqz v0, :cond_38a

    .line 165
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 166
    invoke-virtual {v1, v0, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->initializeVisibilityStore(Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)Ljava/util/Map;

    move-result-object v7

    .line 167
    :cond_38a
    :goto_38a
    iget-boolean v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mResetVisibilityStore:Z

    if-nez v0, :cond_394

    .line 168
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 169
    invoke-virtual {v1, v0, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->initializeVisibilityStore(Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)Ljava/util/Map;

    move-result-object v7

    .line 170
    :cond_394
    const-string v0, "VS#Db"

    .line 171
    check-cast v7, Landroid/util/ArrayMap;

    invoke-virtual {v7, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    iput-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 172
    const-string v0, "VSBlob#Db"

    .line 173
    invoke-virtual {v7, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    iput-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;
    :try_end_3aa
    .catchall {:try_start_372 .. :try_end_3aa} :catchall_140

    const/4 v2, 0x1

    .line 174
    iput v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 175
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v12

    long-to-int v0, v2

    iput v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 176
    iget v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    iput v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 177
    iput v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 178
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_3c7
    move-exception v0

    const-wide/16 v12, 0x0

    goto/16 :goto_141

    .line 179
    :goto_3cc
    iput v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 180
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v12

    long-to-int v2, v2

    iput v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 181
    iget v3, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    iput v3, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 182
    iput v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 183
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 184
    throw v0
.end method

.method public static addUnprefixedTypeNames(Ljava/util/List;Ljava/util/Set;)V
    .registers 5

    .line 1
    const/4 v0, 0x0

    .line 2
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 3
    .line 4
    .line 5
    move-result v1

    .line 6
    if-ge v0, v1, :cond_1a

    .line 7
    .line 8
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    check-cast v1, Ljava/lang/String;

    .line 13
    .line 14
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    move-object v2, p1

    .line 19
    check-cast v2, Landroid/util/ArraySet;

    .line 20
    .line 21
    invoke-virtual {v2, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    add-int/lit8 v0, v0, 0x1

    .line 25
    .line 26
    goto :goto_1

    .line 27
    :cond_1a
    return-void
.end method

.method public static varargs checkCodeOneOf(Lcom/android/server/appsearch/icing/proto/StatusProto;[Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V
    .registers 3

    .line 1
    invoke-static {p0, p1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->isCodeOneOf(Lcom/android/server/appsearch/icing/proto/StatusProto;[Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/converter/ResultCodeToProtoConverter;->toResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getMessage()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-direct {p1, v0, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 23
    .line 24
    .line 25
    throw p1
.end method

.method public static checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    .registers 2

    .line 1
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->OK:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 2
    .line 3
    filled-new-array {v0}, [Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {p0, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkCodeOneOf(Lcom/android/server/appsearch/icing/proto/StatusProto;[Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public static createGetResultSpecProto(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;)Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;
    .registers 8

    .line 1
    invoke-static {p0, p1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p3}, Lcom/android/server/appsearch/external/localstorage/converter/TypePropertyPathToProtoConverter;->toTypePropertyMaskBuilderList(Ljava/util/Map;)Ljava/util/List;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    new-instance p3, Ljava/util/ArrayList;

    .line 10
    .line 11
    check-cast p1, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 18
    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    :goto_14
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-ge v0, v1, :cond_49

    .line 26
    .line 27
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    check-cast v1, Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;

    .line 32
    .line 33
    iget-object v1, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 34
    .line 35
    check-cast v1, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 36
    .line 37
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;->getSchemaType()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    const-string v2, "*"

    .line 42
    .line 43
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    if-nez v2, :cond_34

    .line 48
    .line 49
    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    :cond_34
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    check-cast v2, Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;

    .line 58
    .line 59
    invoke-virtual {v2, v1}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;->setSchemaType$3(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    check-cast v1, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 67
    .line 68
    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    .line 70
    .line 71
    add-int/lit8 v0, v0, 0x1

    .line 72
    .line 73
    goto :goto_14

    .line 74
    :cond_49
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetResultSpecProto$Builder;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 79
    .line 80
    .line 81
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 82
    .line 83
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 84
    .line 85
    invoke-static {p1, p2}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->-$$Nest$msetNamespaceRequested(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 89
    .line 90
    .line 91
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 92
    .line 93
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 94
    .line 95
    invoke-static {p1, p3}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->-$$Nest$maddAllTypePropertyMasks(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;Ljava/lang/Iterable;)V

    .line 96
    .line 97
    .line 98
    if-eqz p4, :cond_73

    .line 99
    .line 100
    invoke-interface {p4}, Ljava/util/Set;->isEmpty()Z

    .line 101
    .line 102
    .line 103
    move-result p1

    .line 104
    if-nez p1, :cond_73

    .line 105
    .line 106
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 107
    .line 108
    .line 109
    iget-object p1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 110
    .line 111
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 112
    .line 113
    invoke-static {p1, p4}, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;->-$$Nest$maddAllIds(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;Ljava/lang/Iterable;)V

    .line 114
    .line 115
    .line 116
    :cond_73
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 121
    .line 122
    return-object p0
.end method

.method public static getDocumentStorageInfoForNamespaces(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;Ljava/util/Set;Landroid/app/appsearch/StorageInfo$Builder;)V
    .registers 12

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->hasDocumentStorageInfo()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_7

    .line 6
    .line 7
    goto :goto_6a

    .line 8
    :cond_7
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getTotalStorageSize()J

    .line 9
    .line 10
    .line 11
    move-result-wide v0

    .line 12
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getDocumentStorageInfo()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNumAliveDocuments()I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNumExpiredDocuments()I

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    add-int/2addr v3, v2

    .line 25
    const-wide/16 v4, 0x0

    .line 26
    .line 27
    cmp-long v2, v0, v4

    .line 28
    .line 29
    if-eqz v2, :cond_6a

    .line 30
    .line 31
    if-nez v3, :cond_21

    .line 32
    .line 33
    goto :goto_6a

    .line 34
    :cond_21
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNamespaceStorageInfoList()Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    const/4 v2, 0x0

    .line 39
    move v4, v2

    .line 40
    move v5, v4

    .line 41
    move v6, v5

    .line 42
    :goto_29
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 43
    .line 44
    .line 45
    move-result v7

    .line 46
    if-ge v2, v7, :cond_55

    .line 47
    .line 48
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v7

    .line 52
    check-cast v7, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 53
    .line 54
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNamespace()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v8

    .line 58
    invoke-interface {p1, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v8

    .line 62
    if-eqz v8, :cond_52

    .line 63
    .line 64
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNumAliveDocuments()I

    .line 65
    .line 66
    .line 67
    move-result v8

    .line 68
    if-lez v8, :cond_4c

    .line 69
    .line 70
    add-int/lit8 v6, v6, 0x1

    .line 71
    .line 72
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNumAliveDocuments()I

    .line 73
    .line 74
    .line 75
    move-result v8

    .line 76
    add-int/2addr v4, v8

    .line 77
    :cond_4c
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNumExpiredDocuments()I

    .line 78
    .line 79
    .line 80
    move-result v7

    .line 81
    add-int/2addr v7, v5

    .line 82
    move v5, v7

    .line 83
    :cond_52
    add-int/lit8 v2, v2, 0x1

    .line 84
    .line 85
    goto :goto_29

    .line 86
    :cond_55
    add-int/2addr v5, v4

    .line 87
    int-to-double p0, v5

    .line 88
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    .line 89
    .line 90
    mul-double/2addr p0, v7

    .line 91
    int-to-double v2, v3

    .line 92
    div-double/2addr p0, v2

    .line 93
    long-to-double v0, v0

    .line 94
    mul-double/2addr p0, v0

    .line 95
    double-to-long p0, p0

    .line 96
    invoke-virtual {p2, p0, p1}, Landroid/app/appsearch/StorageInfo$Builder;->setSizeBytes(J)Landroid/app/appsearch/StorageInfo$Builder;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    invoke-virtual {p0, v4}, Landroid/app/appsearch/StorageInfo$Builder;->setAliveDocumentsCount(I)Landroid/app/appsearch/StorageInfo$Builder;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    invoke-virtual {p0, v6}, Landroid/app/appsearch/StorageInfo$Builder;->setAliveNamespacesCount(I)Landroid/app/appsearch/StorageInfo$Builder;

    .line 105
    .line 106
    .line 107
    :cond_6a
    :goto_6a
    return-void
.end method

.method public static getRewrittenPrefixedTypes(Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/SchemaProto;Z)Ljava/util/Map;
    .registers 12

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    move v2, v1

    .line 8
    :goto_7
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesCount()I

    .line 9
    .line 10
    .line 11
    move-result v3

    .line 12
    if-ge v2, v3, :cond_d7

    .line 13
    .line 14
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypes(I)Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;

    .line 23
    .line 24
    new-instance v4, Ljava/lang/StringBuilder;

    .line 25
    .line 26
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;->getSchemaType()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 44
    .line 45
    .line 46
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 47
    .line 48
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 49
    .line 50
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetSchemaType(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    if-eqz p2, :cond_40

    .line 54
    .line 55
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 56
    .line 57
    .line 58
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 59
    .line 60
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 61
    .line 62
    invoke-static {v5, p0}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetDatabase(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    :cond_40
    move v5, v1

    .line 66
    :goto_41
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 67
    .line 68
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 69
    .line 70
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getPropertiesCount()I

    .line 71
    .line 72
    .line 73
    move-result v6

    .line 74
    if-ge v5, v6, :cond_9b

    .line 75
    .line 76
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 77
    .line 78
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 79
    .line 80
    invoke-virtual {v6, v5}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 81
    .line 82
    .line 83
    move-result-object v6

    .line 84
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 85
    .line 86
    .line 87
    move-result-object v6

    .line 88
    check-cast v6, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Builder;

    .line 89
    .line 90
    iget-object v7, v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 91
    .line 92
    check-cast v7, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 93
    .line 94
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getSchemaType()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v7

    .line 98
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    .line 99
    .line 100
    .line 101
    move-result v7

    .line 102
    if-nez v7, :cond_98

    .line 103
    .line 104
    new-instance v7, Ljava/lang/StringBuilder;

    .line 105
    .line 106
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 107
    .line 108
    .line 109
    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    iget-object v8, v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 113
    .line 114
    check-cast v8, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 115
    .line 116
    invoke-virtual {v8}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getSchemaType()Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v8

    .line 120
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v7

    .line 127
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 128
    .line 129
    .line 130
    iget-object v8, v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 131
    .line 132
    check-cast v8, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 133
    .line 134
    invoke-static {v8, v7}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetSchemaType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 138
    .line 139
    .line 140
    iget-object v7, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 141
    .line 142
    check-cast v7, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 143
    .line 144
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 145
    .line 146
    .line 147
    move-result-object v6

    .line 148
    check-cast v6, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 149
    .line 150
    invoke-static {v7, v5, v6}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetProperties(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;ILcom/android/server/appsearch/icing/proto/PropertyConfigProto;)V

    .line 151
    .line 152
    .line 153
    :cond_98
    add-int/lit8 v5, v5, 0x1

    .line 154
    .line 155
    goto :goto_41

    .line 156
    :cond_9b
    move v5, v1

    .line 157
    :goto_9c
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 158
    .line 159
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 160
    .line 161
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypesCount()I

    .line 162
    .line 163
    .line 164
    move-result v6

    .line 165
    if-ge v5, v6, :cond_ca

    .line 166
    .line 167
    new-instance v6, Ljava/lang/StringBuilder;

    .line 168
    .line 169
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    .line 174
    .line 175
    iget-object v7, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 176
    .line 177
    check-cast v7, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 178
    .line 179
    invoke-virtual {v7, v5}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypes(I)Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v7

    .line 183
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    .line 185
    .line 186
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v6

    .line 190
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 191
    .line 192
    .line 193
    iget-object v7, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 194
    .line 195
    check-cast v7, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 196
    .line 197
    invoke-static {v7, v5, v6}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetParentTypes(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;ILjava/lang/String;)V

    .line 198
    .line 199
    .line 200
    add-int/lit8 v5, v5, 0x1

    .line 201
    .line 202
    goto :goto_9c

    .line 203
    :cond_ca
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 204
    .line 205
    .line 206
    move-result-object v3

    .line 207
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 208
    .line 209
    invoke-virtual {v0, v4, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    add-int/lit8 v2, v2, 0x1

    .line 213
    .line 214
    goto/16 :goto_7

    .line 215
    .line 216
    :cond_d7
    return-object v0
.end method

.method public static hasDatabaseStateChangedAfterInit(Lcom/android/server/appsearch/icing/proto/InitializeResultProto;)Z
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->getInitializeStats()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getDocumentStoreDataStatus()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sget-object v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;->NO_DATA_LOSS:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$DocumentStoreDataStatus;

    .line 10
    .line 11
    if-ne v0, v1, :cond_35

    .line 12
    .line 13
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getSchemaStoreRecoveryCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sget-object v1, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;->NONE:Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 18
    .line 19
    if-ne v0, v1, :cond_35

    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getDocumentStoreRecoveryCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    if-ne v0, v1, :cond_35

    .line 26
    .line 27
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    if-ne v0, v1, :cond_35

    .line 32
    .line 33
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getIntegerIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    if-ne v0, v1, :cond_35

    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getQualifiedIdJoinIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    if-ne v0, v1, :cond_35

    .line 44
    .line 45
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/InitializeStatsProto;->getEmbeddingIndexRestorationCause()Lcom/android/server/appsearch/icing/proto/InitializeStatsProto$RecoveryCause;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    if-eq p0, v1, :cond_33

    .line 50
    .line 51
    goto :goto_35

    .line 52
    :cond_33
    const/4 p0, 0x0

    .line 53
    return p0

    .line 54
    :cond_35
    :goto_35
    const/4 p0, 0x1

    .line 55
    return p0
.end method

.method public static varargs isCodeOneOf(Lcom/android/server/appsearch/icing/proto/StatusProto;[Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)Z
    .registers 7

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_2
    array-length v2, p1

    .line 4
    const/4 v3, 0x1

    .line 5
    if-ge v1, v2, :cond_12

    .line 6
    .line 7
    aget-object v2, p1, v1

    .line 8
    .line 9
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    if-ne v2, v4, :cond_f

    .line 14
    .line 15
    return v3

    .line 16
    :cond_f
    add-int/lit8 v1, v1, 0x1

    .line 17
    .line 18
    goto :goto_2

    .line 19
    :cond_12
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    sget-object v1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->WARNING_DATA_LOSS:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 24
    .line 25
    if-ne p1, v1, :cond_32

    .line 26
    .line 27
    new-instance p1, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    const-string v0, "Encountered WARNING_DATA_LOSS: "

    .line 30
    .line 31
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getMessage()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    const-string p1, "AppSearchImpl"

    .line 46
    .line 47
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    .line 49
    .line 50
    return v3

    .line 51
    :cond_32
    return v0
.end method

.method public static rewriteSchema(Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/SchemaProto$Builder;Lcom/android/server/appsearch/icing/proto/SchemaProto;Z)Lcom/android/server/appsearch/external/localstorage/AppSearchImpl$RewrittenSchemaResults;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/app/appsearch/exceptions/AppSearchException;
        }
    .end annotation

    .line 1
    invoke-static {p0, p2, p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getRewrittenPrefixedTypes(Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/SchemaProto;Z)Ljava/util/Map;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    new-instance p3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl$RewrittenSchemaResults;

    .line 6
    .line 7
    invoke-direct {p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl$RewrittenSchemaResults;-><init>()V

    .line 8
    .line 9
    .line 10
    iget-object v0, p3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl$RewrittenSchemaResults;->mRewrittenPrefixedTypes:Ljava/util/Map;

    .line 11
    .line 12
    check-cast v0, Landroid/util/ArrayMap;

    .line 13
    .line 14
    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    .line 15
    .line 16
    .line 17
    const/4 v0, 0x0

    .line 18
    :goto_11
    iget-object v1, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 19
    .line 20
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 21
    .line 22
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesCount()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-ge v0, v1, :cond_5d

    .line 27
    .line 28
    iget-object v1, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 29
    .line 30
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 31
    .line 32
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypes(I)Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    move-object v2, p2

    .line 41
    check-cast v2, Landroid/util/ArrayMap;

    .line 42
    .line 43
    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 48
    .line 49
    if-eqz v2, :cond_3d

    .line 50
    .line 51
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 52
    .line 53
    .line 54
    iget-object v1, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 55
    .line 56
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 57
    .line 58
    invoke-static {v1, v0, v2}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->-$$Nest$msetTypes(Lcom/android/server/appsearch/icing/proto/SchemaProto;ILcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;)V

    .line 59
    .line 60
    .line 61
    goto :goto_5a

    .line 62
    :cond_3d
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    move-result v2

    .line 70
    if-eqz v2, :cond_5a

    .line 71
    .line 72
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 73
    .line 74
    .line 75
    iget-object v2, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 76
    .line 77
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 78
    .line 79
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->-$$Nest$mremoveTypes(Lcom/android/server/appsearch/icing/proto/SchemaProto;I)V

    .line 80
    .line 81
    .line 82
    add-int/lit8 v0, v0, -0x1

    .line 83
    .line 84
    iget-object v2, p3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl$RewrittenSchemaResults;->mDeletedPrefixedTypes:Ljava/util/Set;

    .line 85
    .line 86
    check-cast v2, Landroid/util/ArraySet;

    .line 87
    .line 88
    invoke-virtual {v2, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    :cond_5a
    :goto_5a
    add-int/lit8 v0, v0, 0x1

    .line 92
    .line 93
    goto :goto_11

    .line 94
    :cond_5d
    check-cast p2, Landroid/util/ArrayMap;

    .line 95
    .line 96
    invoke-virtual {p2}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 101
    .line 102
    .line 103
    iget-object p1, p1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 104
    .line 105
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 106
    .line 107
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->-$$Nest$maddAllTypes(Lcom/android/server/appsearch/icing/proto/SchemaProto;Ljava/lang/Iterable;)V

    .line 108
    .line 109
    .line 110
    return-object p3
.end method

.method public static rewriteVisibilityConfigs(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)Ljava/util/List;
    .registers 8

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    :goto_a
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-ge v1, v2, :cond_42

    .line 16
    .line 17
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    check-cast v2, Landroid/app/appsearch/InternalVisibilityConfig;

    .line 22
    .line 23
    invoke-virtual {v2}, Landroid/app/appsearch/InternalVisibilityConfig;->getSchemaType()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    new-instance v4, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    new-instance v4, Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 43
    .line 44
    invoke-direct {v4, v2}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;-><init>(Landroid/app/appsearch/InternalVisibilityConfig;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v4, v3}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->setSchemaType(Ljava/lang/String;)Landroid/app/appsearch/InternalVisibilityConfig$Builder;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-virtual {v2}, Landroid/app/appsearch/InternalVisibilityConfig$Builder;->build()Landroid/app/appsearch/InternalVisibilityConfig;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-object v2, p2

    .line 59
    check-cast v2, Landroid/util/ArraySet;

    .line 60
    .line 61
    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    add-int/lit8 v1, v1, 0x1

    .line 65
    .line 66
    goto :goto_a

    .line 67
    :cond_42
    return-object v0
.end method

.method public static statusProtoToResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto;)I
    .registers 1

    .line 1
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p0}, Lcom/android/server/appsearch/external/localstorage/converter/ResultCodeToProtoConverter;->toResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public static verifyCallingBlobHandle(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;)V
    .registers 6

    .line 1
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchBlobHandle;->getPackageName()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x3

    .line 10
    if-eqz v0, :cond_36

    .line 11
    .line 12
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchBlobHandle;->getDatabaseName()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    if-eqz p0, :cond_16

    .line 21
    .line 22
    return-void

    .line 23
    :cond_16
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 24
    .line 25
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchBlobHandle;->getDatabaseName()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p2

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    .line 30
    .line 31
    const-string v2, "Blob database doesn\'t match calling database, calling database: "

    .line 32
    .line 33
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    const-string p1, ", blob database: "

    .line 40
    .line 41
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    invoke-direct {p0, v1, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 52
    .line 53
    .line 54
    throw p0

    .line 55
    :cond_36
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 56
    .line 57
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchBlobHandle;->getPackageName()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p2

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    .line 62
    .line 63
    const-string v2, "Blob package doesn\'t match calling package, calling package: "

    .line 64
    .line 65
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    const-string p0, ", blob package: "

    .line 72
    .line 73
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    invoke-direct {p1, v1, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 84
    .line 85
    .line 86
    throw p1
.end method


# virtual methods
.method public final addNextPageToken(Ljava/lang/String;J)V
    .registers 6

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v0, p2, v0

    .line 4
    .line 5
    if-nez v0, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 9
    .line 10
    monitor-enter v0

    .line 11
    :try_start_a
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 12
    .line 13
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, Ljava/util/Set;

    .line 18
    .line 19
    if-nez v1, :cond_21

    .line 20
    .line 21
    new-instance v1, Landroid/util/ArraySet;

    .line 22
    .line 23
    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 27
    .line 28
    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    goto :goto_21

    .line 32
    :catchall_1f
    move-exception p0

    .line 33
    goto :goto_2a

    .line 34
    :cond_21
    :goto_21
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    monitor-exit v0

    .line 42
    return-void

    .line 43
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_a .. :try_end_2b} :catchall_1f

    .line 44
    throw p0
.end method

.method public final batchGetDocumentProtoByIdLocked(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GetByDocumentIdRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;
    .registers 7

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {p1, p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p3}, Landroid/app/appsearch/GetByDocumentIdRequest;->getNamespace()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-virtual {p3}, Landroid/app/appsearch/GetByDocumentIdRequest;->getProjections()Ljava/util/Map;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {p3}, Landroid/app/appsearch/GetByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 29
    .line 30
    .line 31
    move-result-object p3

    .line 32
    invoke-static {p1, p2, v0, v1, p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->createGetResultSpecProto(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;)Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    const-string p2, "getDocument, request"

    .line 37
    .line 38
    const-string p3, "AppSearchImpl"

    .line 39
    .line 40
    invoke-static {p3, p2, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 44
    .line 45
    invoke-interface {p0, p1}, Lcom/google/android/icing/IcingSearchEngineInterface;->batchGet(Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->getGetVmLatencyMs()I

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    invoke-virtual {p4, p1}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 54
    .line 55
    .line 56
    const-string p1, "getDocument, response"

    .line 57
    .line 58
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 59
    .line 60
    .line 61
    move-result-object p2

    .line 62
    invoke-static {p3, p1, p2, p0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    return-object p0
.end method

.method public final batchGetDocuments(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GetByDocumentIdRequest;Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/AppSearchBatchResult;
    .registers 25

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    move-object/from16 v3, p4

    .line 6
    .line 7
    move-object/from16 v9, p5

    .line 8
    .line 9
    new-instance v4, Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 10
    .line 11
    invoke-direct {v4}, Landroid/app/appsearch/AppSearchBatchResult$Builder;-><init>()V

    .line 12
    .line 13
    .line 14
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/GetByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_1c

    .line 23
    .line 24
    invoke-virtual {v4}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    return-object v0

    .line 29
    :cond_1c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 30
    .line 31
    .line 32
    move-result-wide v5

    .line 33
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 34
    .line 35
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 36
    .line 37
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 42
    .line 43
    .line 44
    :try_start_2b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 45
    .line 46
    .line 47
    move-result-wide v7
    :try_end_2f
    .catchall {:try_start_2b .. :try_end_2f} :catchall_114

    .line 48
    :try_start_2f
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 49
    .line 50
    .line 51
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 52
    .line 53
    invoke-virtual {v9, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 58
    .line 59
    iget v10, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 60
    .line 61
    invoke-virtual {v0, v10}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 62
    .line 63
    .line 64
    move-object/from16 v10, p2

    .line 65
    .line 66
    move-object/from16 v11, p3

    .line 67
    .line 68
    invoke-virtual {v1, v2, v10, v11, v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->batchGetDocumentProtoByIdLocked(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GetByDocumentIdRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;

    .line 69
    .line 70
    .line 71
    move-result-object v12

    .line 72
    const/4 v0, 0x0

    .line 73
    move v13, v0

    .line 74
    :goto_49
    invoke-virtual {v12}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->getGetResultProtosCount()I

    .line 75
    .line 76
    .line 77
    move-result v0
    :try_end_4d
    .catchall {:try_start_2f .. :try_end_4d} :catchall_110

    .line 78
    if-ge v13, v0, :cond_f3

    .line 79
    .line 80
    :try_start_4f
    invoke-virtual {v12, v13}, Lcom/android/server/appsearch/icing/proto/BatchGetResultProto;->getGetResultProtos(I)Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getUri()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v14
    :try_end_57
    .catchall {:try_start_4f .. :try_end_57} :catchall_ef

    .line 88
    :try_start_57
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 89
    .line 90
    .line 91
    move-result-object v16

    .line 92
    invoke-static/range {v16 .. v16}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 93
    .line 94
    .line 95
    if-eqz v3, :cond_84

    .line 96
    .line 97
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getDocument()Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 98
    .line 99
    .line 100
    move-result-object v16

    .line 101
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getSchema()Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v15

    .line 105
    move-object/from16 v16, v0

    .line 106
    .line 107
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;
    :try_end_6c
    .catchall {:try_start_57 .. :try_end_6c} :catchall_80

    .line 108
    .line 109
    move-wide/from16 v17, v5

    .line 110
    .line 111
    :try_start_6e
    iget-object v5, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 112
    .line 113
    invoke-static {v3, v2, v15, v0, v5}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityUtil;->isSchemaSearchableByCaller(Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Z

    .line 114
    .line 115
    .line 116
    move-result v0

    .line 117
    if-eqz v0, :cond_77

    .line 118
    .line 119
    goto :goto_88

    .line 120
    :cond_77
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 121
    .line 122
    const/4 v5, 0x6

    .line 123
    invoke-direct {v0, v5}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(I)V

    .line 124
    .line 125
    .line 126
    throw v0

    .line 127
    :catchall_7e
    move-exception v0

    .line 128
    goto :goto_ab

    .line 129
    :catchall_80
    move-exception v0

    .line 130
    move-wide/from16 v17, v5

    .line 131
    .line 132
    goto :goto_ab

    .line 133
    :cond_84
    move-object/from16 v16, v0

    .line 134
    .line 135
    move-wide/from16 v17, v5

    .line 136
    .line 137
    :goto_88
    invoke-virtual/range {v16 .. v16}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getDocument()Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;

    .line 146
    .line 147
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefixesFromDocument(Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;)Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    invoke-static/range {p1 .. p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v5

    .line 154
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 155
    .line 156
    .line 157
    move-result-object v0

    .line 158
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;

    .line 159
    .line 160
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 161
    .line 162
    iget-object v15, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 163
    .line 164
    invoke-static {v0, v5, v6, v15}, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->toGenericDocument(Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)Landroid/app/appsearch/GenericDocument;

    .line 165
    .line 166
    .line 167
    move-result-object v0

    .line 168
    invoke-virtual {v4, v14, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setSuccess(Ljava/lang/Object;Ljava/lang/Object;)Landroid/app/appsearch/AppSearchBatchResult$Builder;
    :try_end_aa
    .catchall {:try_start_6e .. :try_end_aa} :catchall_7e

    .line 169
    .line 170
    .line 171
    goto :goto_e9

    .line 172
    :goto_ab
    if-eqz v3, :cond_e2

    .line 173
    .line 174
    :try_start_ad
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 175
    .line 176
    new-instance v5, Ljava/lang/StringBuilder;

    .line 177
    .line 178
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 179
    .line 180
    .line 181
    const-string v6, "Document ("

    .line 182
    .line 183
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    .line 185
    .line 186
    invoke-virtual {v11}, Landroid/app/appsearch/GetByDocumentIdRequest;->getNamespace()Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v6

    .line 190
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    .line 192
    .line 193
    const-string v6, ", "

    .line 194
    .line 195
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    const-string v6, ") not found."

    .line 202
    .line 203
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    .line 205
    .line 206
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v5

    .line 210
    const/4 v6, 0x6

    .line 211
    invoke-direct {v0, v6, v5}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v0}, Landroid/app/appsearch/exceptions/AppSearchException;->toAppSearchResult()Landroid/app/appsearch/AppSearchResult;

    .line 215
    .line 216
    .line 217
    move-result-object v0

    .line 218
    invoke-virtual {v4, v14, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setResult(Ljava/lang/Object;Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 219
    .line 220
    .line 221
    goto :goto_e9

    .line 222
    :catchall_dd
    move-exception v0

    .line 223
    :goto_de
    move-wide v4, v7

    .line 224
    move-wide/from16 v2, v17

    .line 225
    .line 226
    goto :goto_119

    .line 227
    :cond_e2
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 228
    .line 229
    .line 230
    move-result-object v0

    .line 231
    invoke-virtual {v4, v14, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setResult(Ljava/lang/Object;Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 232
    .line 233
    .line 234
    :goto_e9
    add-int/lit8 v13, v13, 0x1

    .line 235
    .line 236
    move-wide/from16 v5, v17

    .line 237
    .line 238
    goto/16 :goto_49

    .line 239
    .line 240
    :catchall_ef
    move-exception v0

    .line 241
    move-wide/from16 v17, v5

    .line 242
    .line 243
    goto :goto_de

    .line 244
    :cond_f3
    move-wide/from16 v17, v5

    .line 245
    .line 246
    invoke-virtual {v4}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    .line 247
    .line 248
    .line 249
    move-result-object v0
    :try_end_f9
    .catchall {:try_start_ad .. :try_end_f9} :catchall_dd

    .line 250
    move-wide v4, v7

    .line 251
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 252
    .line 253
    .line 254
    move-result-wide v6

    .line 255
    const/4 v8, 0x4

    .line 256
    move-wide/from16 v2, v17

    .line 257
    .line 258
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 259
    .line 260
    .line 261
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 262
    .line 263
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 264
    .line 265
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 266
    .line 267
    .line 268
    move-result-object v1

    .line 269
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 270
    .line 271
    .line 272
    return-object v0

    .line 273
    :catchall_110
    move-exception v0

    .line 274
    move-wide v2, v5

    .line 275
    :goto_112
    move-wide v4, v7

    .line 276
    goto :goto_119

    .line 277
    :catchall_114
    move-exception v0

    .line 278
    move-wide v2, v5

    .line 279
    const-wide/16 v7, 0x0

    .line 280
    .line 281
    goto :goto_112

    .line 282
    :goto_119
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 283
    .line 284
    .line 285
    move-result-wide v6

    .line 286
    const/4 v8, 0x4

    .line 287
    move-object/from16 v9, p5

    .line 288
    .line 289
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 290
    .line 291
    .line 292
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 293
    .line 294
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 295
    .line 296
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 297
    .line 298
    .line 299
    move-result-object v1

    .line 300
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 301
    .line 302
    .line 303
    throw v0
.end method

.method public final batchPutDocuments(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/app/appsearch/AppSearchBatchResult$Builder;ZLcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 30

    move-object/from16 v1, p0

    .line 809
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 810
    iget-object v2, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 811
    monitor-enter v2

    .line 812
    :try_start_9
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 813
    iget-object v0, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    const-string v3, "limit_config_max_byte_limit_batch_put"

    const/high16 v4, 0x80000

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v11

    monitor-exit v2
    :try_end_17
    .catchall {:try_start_9 .. :try_end_17} :catchall_c1

    .line 814
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 815
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 816
    invoke-static/range {p1 .. p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v13, 0x0

    .line 817
    :goto_26
    move-object/from16 v2, p3

    check-cast v2, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v13, v3, :cond_af

    .line 818
    new-instance v14, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;

    move-object/from16 v3, p1

    move-object/from16 v6, p2

    invoke-direct {v14, v3, v6}, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 819
    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/appsearch/GenericDocument;

    .line 820
    invoke-static/range {p1 .. p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 821
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 822
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->toDocumentProto(Landroid/app/appsearch/GenericDocument;)Lcom/android/server/appsearch/icing/proto/DocumentProto;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    move-result-object v2

    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;

    .line 823
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15

    .line 824
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v17

    .line 825
    invoke-static {v2, v7}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->addPrefixToDocument(Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;Ljava/lang/String;)V

    .line 826
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v19

    .line 827
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    move-result-object v2

    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    sub-long v7, v15, v8

    long-to-int v7, v7

    .line 828
    iput v7, v14, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mGenerateDocumentProtoLatencyMillis:I

    sub-long v7, v19, v17

    long-to-int v7, v7

    .line 829
    iput v7, v14, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mRewriteDocumentTypesLatencyMillis:I

    .line 830
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->getSerializedSize()I

    move-result v15

    sub-int v7, v11, v0

    if-le v15, v7, :cond_a1

    .line 831
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_a1

    .line 832
    :try_start_7e
    sget-object v9, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/PersistType$Code;
    :try_end_80
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_7e .. :try_end_80} :catch_90

    const/4 v7, 0x1

    move-object/from16 v8, p6

    move-object/from16 v10, p8

    move-object v12, v2

    move-object v2, v3

    move-object v3, v6

    move-object/from16 v6, p4

    :try_start_8a
    invoke-virtual/range {v1 .. v10}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->batchPutDocuments(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Landroid/app/appsearch/AppSearchBatchResult$Builder;ZLcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_8d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_8a .. :try_end_8d} :catch_8e

    goto :goto_99

    :catch_8e
    move-exception v0

    goto :goto_92

    :catch_90
    move-exception v0

    move-object v12, v2

    .line 833
    :goto_92
    const-string v1, "AppSearchImpl"

    const-string v2, "BatchPut failed."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 834
    :goto_99
    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 835
    invoke-interface {v5}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    goto :goto_a2

    :cond_a1
    move-object v12, v2

    :goto_a2
    add-int/2addr v0, v15

    .line 836
    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 837
    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p0

    goto/16 :goto_26

    :cond_af
    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    .line 838
    invoke-virtual/range {v1 .. v10}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->batchPutDocuments(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Landroid/app/appsearch/AppSearchBatchResult$Builder;ZLcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    return-void

    :catchall_c1
    move-exception v0

    .line 839
    :try_start_c2
    monitor-exit v2
    :try_end_c3
    .catchall {:try_start_c2 .. :try_end_c3} :catchall_c1

    throw v0
.end method

.method public final batchPutDocuments(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Landroid/app/appsearch/AppSearchBatchResult$Builder;ZLcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 37

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v3, p1

    .line 4
    .line 5
    move-object/from16 v10, p5

    .line 6
    .line 7
    move-object/from16 v11, p9

    .line 8
    .line 9
    const-string v12, "batchPutDocument"

    .line 10
    .line 11
    const-string v13, "AppSearchImpl"

    .line 12
    .line 13
    move-object/from16 v2, p3

    .line 14
    .line 15
    check-cast v2, Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    move-object/from16 v14, p4

    .line 22
    .line 23
    check-cast v14, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 26
    .line 27
    .line 28
    move-result v4

    .line 29
    const/16 v16, 0x1

    .line 30
    .line 31
    if-ne v0, v4, :cond_23

    .line 32
    .line 33
    move/from16 v0, v16

    .line 34
    .line 35
    goto :goto_24

    .line 36
    :cond_23
    const/4 v0, 0x0

    .line 37
    :goto_24
    if-eqz v0, :cond_320

    .line 38
    .line 39
    new-instance v4, Ljava/util/ArrayList;

    .line 40
    .line 41
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 42
    .line 43
    .line 44
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 45
    .line 46
    .line 47
    move-result-wide v17

    .line 48
    invoke-static/range {p1 .. p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v5

    .line 52
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 53
    .line 54
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 55
    .line 56
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 61
    .line 62
    .line 63
    :try_start_3e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 64
    .line 65
    .line 66
    move-result-wide v19
    :try_end_42
    .catchall {:try_start_3e .. :try_end_42} :catchall_2cd

    .line 67
    if-eqz v11, :cond_5c

    .line 68
    .line 69
    :try_start_44
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 70
    .line 71
    invoke-virtual {v11, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 76
    .line 77
    iget v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 78
    .line 79
    invoke-virtual {v0, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 80
    .line 81
    .line 82
    goto :goto_5c

    .line 83
    :catchall_52
    move-exception v0

    .line 84
    move-object v10, v14

    .line 85
    move-wide/from16 v2, v17

    .line 86
    .line 87
    move-wide/from16 v4, v19

    .line 88
    .line 89
    const/16 p3, 0x0

    .line 90
    .line 91
    goto/16 :goto_2d7

    .line 92
    .line 93
    :cond_5c
    :goto_5c
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 94
    .line 95
    .line 96
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;->newBuilder()Lcom/android/server/appsearch/icing/proto/PutDocumentRequest$Builder;

    .line 97
    .line 98
    .line 99
    move-result-object v6

    .line 100
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 101
    .line 102
    .line 103
    iget-object v0, v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 104
    .line 105
    check-cast v0, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;

    .line 106
    .line 107
    move-object/from16 v7, p8

    .line 108
    .line 109
    invoke-static {v0, v7}, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;->-$$Nest$msetPersistType(Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;Lcom/android/server/appsearch/icing/proto/PersistType$Code;)V

    .line 110
    .line 111
    .line 112
    const/4 v7, 0x0

    .line 113
    :goto_70
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 114
    .line 115
    .line 116
    move-result v0
    :try_end_74
    .catchall {:try_start_44 .. :try_end_74} :catchall_52

    .line 117
    if-ge v7, v0, :cond_e3

    .line 118
    .line 119
    :try_start_76
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 124
    .line 125
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getUri()Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v8

    .line 129
    invoke-virtual {v14, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object v9

    .line 133
    check-cast v9, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;
    :try_end_86
    .catchall {:try_start_76 .. :try_end_86} :catchall_dd

    .line 134
    .line 135
    const/16 p3, 0x0

    .line 136
    .line 137
    :try_start_88
    iget-boolean v15, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 138
    .line 139
    invoke-virtual {v9, v15}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 140
    .line 141
    .line 142
    move-result-object v9

    .line 143
    check-cast v9, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;
    :try_end_90
    .catchall {:try_start_88 .. :try_end_90} :catchall_d9

    .line 144
    .line 145
    move-object/from16 v21, v14

    .line 146
    .line 147
    sub-long v14, v19, v17

    .line 148
    .line 149
    long-to-int v14, v14

    .line 150
    :try_start_95
    invoke-virtual {v9, v14}, Landroid/app/appsearch/stats/BaseStats$Builder;->setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 151
    .line 152
    .line 153
    move-result-object v9

    .line 154
    check-cast v9, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;

    .line 155
    .line 156
    iget v14, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 157
    .line 158
    invoke-virtual {v9, v14}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 159
    .line 160
    .line 161
    move-result-object v9

    .line 162
    check-cast v9, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;

    .line 163
    .line 164
    iget v14, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 165
    .line 166
    invoke-virtual {v9, v14}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 167
    .line 168
    .line 169
    move-result-object v9

    .line 170
    check-cast v9, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;
    :try_end_ab
    .catchall {:try_start_95 .. :try_end_ab} :catchall_cb

    .line 171
    .line 172
    :try_start_ab
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->getSerializedSize()I

    .line 173
    .line 174
    .line 175
    move-result v14

    .line 176
    invoke-virtual {v1, v3, v8, v14}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->enforceLimitConfigLocked(Ljava/lang/String;Ljava/lang/String;I)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 180
    .line 181
    .line 182
    iget-object v14, v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 183
    .line 184
    check-cast v14, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;

    .line 185
    .line 186
    invoke-static {v14, v0}, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;->-$$Nest$maddDocuments(Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;Lcom/android/server/appsearch/icing/proto/DocumentProto;)V

    .line 187
    .line 188
    .line 189
    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_bf
    .catchall {:try_start_ab .. :try_end_bf} :catchall_c0

    .line 190
    .line 191
    .line 192
    goto :goto_d4

    .line 193
    :catchall_c0
    move-exception v0

    .line 194
    if-eqz v10, :cond_d4

    .line 195
    .line 196
    :try_start_c3
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 197
    .line 198
    .line 199
    move-result-object v0

    .line 200
    invoke-virtual {v10, v8, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setResult(Ljava/lang/Object;Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 201
    .line 202
    .line 203
    goto :goto_d4

    .line 204
    :catchall_cb
    move-exception v0

    .line 205
    :goto_cc
    move-wide/from16 v2, v17

    .line 206
    .line 207
    move-wide/from16 v4, v19

    .line 208
    .line 209
    move-object/from16 v10, v21

    .line 210
    .line 211
    goto/16 :goto_2d7

    .line 212
    .line 213
    :cond_d4
    :goto_d4
    add-int/lit8 v7, v7, 0x1

    .line 214
    .line 215
    move-object/from16 v14, v21

    .line 216
    .line 217
    goto :goto_70

    .line 218
    :catchall_d9
    move-exception v0

    .line 219
    move-object/from16 v21, v14

    .line 220
    .line 221
    goto :goto_cc

    .line 222
    :catchall_dd
    move-exception v0

    .line 223
    move-object/from16 v21, v14

    .line 224
    .line 225
    const/16 p3, 0x0

    .line 226
    .line 227
    goto :goto_cc

    .line 228
    :cond_e3
    move-object/from16 v21, v14

    .line 229
    .line 230
    const/16 p3, 0x0

    .line 231
    .line 232
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 233
    .line 234
    .line 235
    move-result-object v0

    .line 236
    move-object v14, v0

    .line 237
    check-cast v14, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;

    .line 238
    .line 239
    const-string v0, "batchPutDocument, request"

    .line 240
    .line 241
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;->getDocumentsCount()I

    .line 242
    .line 243
    .line 244
    move-result v2

    .line 245
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 246
    .line 247
    .line 248
    move-result-object v2

    .line 249
    invoke-static {v13, v0, v2, v14}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 250
    .line 251
    .line 252
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 253
    .line 254
    invoke-interface {v0, v14}, Lcom/google/android/icing/IcingSearchEngineInterface;->batchPut(Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;)Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 255
    .line 256
    .line 257
    move-result-object v15

    .line 258
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 259
    .line 260
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 261
    .line 262
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 263
    .line 264
    .line 265
    if-eqz v11, :cond_111

    .line 266
    .line 267
    invoke-virtual {v15}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->getGetVmLatencyMs()I

    .line 268
    .line 269
    .line 270
    move-result v0

    .line 271
    invoke-virtual {v11, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 272
    .line 273
    .line 274
    :cond_111
    const/4 v2, 0x0

    .line 275
    invoke-static {v13, v12, v2, v15}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 276
    .line 277
    .line 278
    invoke-virtual {v15}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->getPutResultProtosList()Ljava/util/List;

    .line 279
    .line 280
    .line 281
    move-result-object v6

    .line 282
    move/from16 v7, p3

    .line 283
    .line 284
    :goto_11b
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 285
    .line 286
    .line 287
    move-result v0
    :try_end_11f
    .catchall {:try_start_c3 .. :try_end_11f} :catchall_cb

    .line 288
    if-ge v7, v0, :cond_26a

    .line 289
    .line 290
    :try_start_121
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 291
    .line 292
    .line 293
    move-result-object v0

    .line 294
    check-cast v0, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 295
    .line 296
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getUri()Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v8
    :try_end_12b
    .catchall {:try_start_121 .. :try_end_12b} :catchall_264

    .line 300
    :try_start_12b
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 301
    .line 302
    .line 303
    move-result v9
    :try_end_12f
    .catchall {:try_start_12b .. :try_end_12f} :catchall_171

    .line 304
    if-ge v7, v9, :cond_15e

    .line 305
    .line 306
    :try_start_131
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 307
    .line 308
    .line 309
    move-result-object v9

    .line 310
    check-cast v9, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;

    .line 311
    .line 312
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 313
    .line 314
    .line 315
    move-result-object v22

    .line 316
    invoke-static/range {v22 .. v22}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->statusProtoToResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto;)I

    .line 317
    .line 318
    .line 319
    move-result v2

    .line 320
    iput v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mStatusCode:I

    .line 321
    .line 322
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getGetVmLatencyMs()I

    .line 323
    .line 324
    .line 325
    move-result v2

    .line 326
    invoke-virtual {v9, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 327
    .line 328
    .line 329
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getPutDocumentStats()Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;

    .line 330
    .line 331
    .line 332
    move-result-object v2

    .line 333
    invoke-static {v2, v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchLoggerHelper;->copyNativeStats(Lcom/android/server/appsearch/icing/proto/PutDocumentStatsProto;Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;)V

    .line 334
    .line 335
    .line 336
    goto :goto_163

    .line 337
    :catchall_150
    move-exception v0

    .line 338
    move-object/from16 v24, v4

    .line 339
    .line 340
    :goto_153
    move-object/from16 v22, v5

    .line 341
    .line 342
    move-object/from16 v23, v6

    .line 343
    .line 344
    move/from16 v25, v7

    .line 345
    .line 346
    move-object v1, v8

    .line 347
    const/16 v26, 0x0

    .line 348
    .line 349
    goto/16 :goto_24b

    .line 350
    .line 351
    :cond_15e
    const-string v2, "index out of boundary for stats"

    .line 352
    .line 353
    invoke-static {v13, v12, v2, v4}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 354
    .line 355
    .line 356
    :goto_163
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 357
    .line 358
    .line 359
    move-result-object v2

    .line 360
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    :try_end_16a
    .catchall {:try_start_131 .. :try_end_16a} :catchall_150

    .line 361
    .line 362
    .line 363
    if-eqz v10, :cond_17f

    .line 364
    .line 365
    const/4 v2, 0x0

    .line 366
    :try_start_16d
    invoke-virtual {v10, v8, v2}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setSuccess(Ljava/lang/Object;Ljava/lang/Object;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 367
    .line 368
    .line 369
    goto :goto_180

    .line 370
    :catchall_171
    move-exception v0

    .line 371
    move-object/from16 v26, v2

    .line 372
    .line 373
    move-object/from16 v24, v4

    .line 374
    .line 375
    move-object/from16 v22, v5

    .line 376
    .line 377
    move-object/from16 v23, v6

    .line 378
    .line 379
    move/from16 v25, v7

    .line 380
    .line 381
    move-object v1, v8

    .line 382
    goto/16 :goto_24b

    .line 383
    .line 384
    :cond_17f
    const/4 v2, 0x0

    .line 385
    :goto_180
    invoke-virtual {v14, v7}, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;->getDocuments(I)Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 386
    .line 387
    .line 388
    move-result-object v9
    :try_end_184
    .catchall {:try_start_16d .. :try_end_184} :catchall_171

    .line 389
    :try_start_184
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getUri()Ljava/lang/String;

    .line 390
    .line 391
    .line 392
    move-result-object v2

    .line 393
    invoke-virtual {v8, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 394
    .line 395
    .line 396
    move-result v2

    .line 397
    if-nez v2, :cond_19f

    .line 398
    .line 399
    const-string v0, "id mismatch between request and response for batchPut"

    .line 400
    .line 401
    invoke-static {v13, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    .line 403
    .line 404
    move-object/from16 v24, v4

    .line 405
    .line 406
    :cond_195
    move-object/from16 v22, v5

    .line 407
    .line 408
    move-object/from16 v23, v6

    .line 409
    .line 410
    move/from16 v25, v7

    .line 411
    .line 412
    const/16 v26, 0x0

    .line 413
    .line 414
    goto/16 :goto_254

    .line 415
    .line 416
    :cond_19f
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 417
    .line 418
    move-object/from16 v22, v0

    .line 419
    .line 420
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getNamespace()Ljava/lang/String;

    .line 421
    .line 422
    .line 423
    move-result-object v0

    .line 424
    iget-object v2, v2, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 425
    .line 426
    check-cast v2, Landroid/util/ArrayMap;

    .line 427
    .line 428
    invoke-virtual {v2, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    .line 430
    .line 431
    move-result-object v23

    .line 432
    check-cast v23, Ljava/util/Set;
    :try_end_1b1
    .catchall {:try_start_184 .. :try_end_1b1} :catchall_150

    .line 433
    .line 434
    if-nez v23, :cond_1be

    .line 435
    .line 436
    move-object/from16 v24, v4

    .line 437
    .line 438
    :try_start_1b5
    new-instance v4, Landroid/util/ArraySet;

    .line 439
    .line 440
    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    .line 441
    .line 442
    .line 443
    invoke-virtual {v2, v5, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 444
    .line 445
    .line 446
    goto :goto_1c2

    .line 447
    :cond_1be
    move-object/from16 v24, v4

    .line 448
    .line 449
    move-object/from16 v4, v23

    .line 450
    .line 451
    :goto_1c2
    invoke-interface {v4, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 452
    .line 453
    .line 454
    invoke-virtual/range {v22 .. v22}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getWasReplacement()Z

    .line 455
    .line 456
    .line 457
    move-result v0

    .line 458
    if-nez v0, :cond_1ff

    .line 459
    .line 460
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentLimiterLocked:Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;

    .line 461
    .line 462
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 463
    .line 464
    .line 465
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 466
    .line 467
    .line 468
    iget v2, v0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 469
    .line 470
    add-int/lit8 v2, v2, 0x1

    .line 471
    .line 472
    iput v2, v0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 473
    .line 474
    iget-object v2, v0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentCountMap:Ljava/util/Map;

    .line 475
    .line 476
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 477
    .line 478
    .line 479
    move-result-object v4

    .line 480
    check-cast v2, Landroid/util/ArrayMap;

    .line 481
    .line 482
    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 483
    .line 484
    .line 485
    move-result-object v2

    .line 486
    if-eqz v2, :cond_1e8

    .line 487
    .line 488
    move-object v4, v2

    .line 489
    :cond_1e8
    check-cast v4, Ljava/lang/Integer;

    .line 490
    .line 491
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 492
    .line 493
    .line 494
    move-result v2

    .line 495
    add-int/lit8 v2, v2, 0x1

    .line 496
    .line 497
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 498
    .line 499
    .line 500
    move-result-object v2

    .line 501
    iget-object v0, v0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentCountMap:Ljava/util/Map;

    .line 502
    .line 503
    check-cast v0, Landroid/util/ArrayMap;

    .line 504
    .line 505
    invoke-virtual {v0, v3, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 506
    .line 507
    .line 508
    goto :goto_1ff

    .line 509
    :catchall_1fc
    move-exception v0

    .line 510
    goto/16 :goto_153

    .line 511
    .line 512
    :cond_1ff
    :goto_1ff
    if-eqz p6, :cond_195

    .line 513
    .line 514
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 515
    .line 516
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getNamespace()Ljava/lang/String;

    .line 517
    .line 518
    .line 519
    move-result-object v0

    .line 520
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 521
    .line 522
    .line 523
    move-result-object v0

    .line 524
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getSchema()Ljava/lang/String;

    .line 525
    .line 526
    .line 527
    move-result-object v4

    .line 528
    invoke-static {v4}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 529
    .line 530
    .line 531
    move-result-object v4

    .line 532
    invoke-virtual {v9}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getUri()Ljava/lang/String;

    .line 533
    .line 534
    .line 535
    move-result-object v9
    :try_end_217
    .catchall {:try_start_1b5 .. :try_end_217} :catchall_1fc

    .line 536
    move-object/from16 v22, v8

    .line 537
    .line 538
    :try_start_219
    iget-object v8, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;
    :try_end_21b
    .catchall {:try_start_219 .. :try_end_21b} :catchall_240

    .line 539
    .line 540
    move/from16 v23, v7

    .line 541
    .line 542
    move-object v7, v9

    .line 543
    :try_start_21e
    iget-object v9, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;
    :try_end_220
    .catchall {:try_start_21e .. :try_end_220} :catchall_234

    .line 544
    .line 545
    move-object/from16 v1, v22

    .line 546
    .line 547
    move/from16 v25, v23

    .line 548
    .line 549
    const/16 v26, 0x0

    .line 550
    .line 551
    move-object/from16 v22, v5

    .line 552
    .line 553
    move-object/from16 v23, v6

    .line 554
    .line 555
    move-object v5, v0

    .line 556
    move-object v6, v4

    .line 557
    move-object/from16 v4, p2

    .line 558
    .line 559
    :try_start_22e
    invoke-virtual/range {v2 .. v9}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->onDocumentChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)V
    :try_end_231
    .catchall {:try_start_22e .. :try_end_231} :catchall_232

    .line 560
    .line 561
    .line 562
    goto :goto_254

    .line 563
    :catchall_232
    move-exception v0

    .line 564
    goto :goto_24b

    .line 565
    :catchall_234
    move-exception v0

    .line 566
    move-object/from16 v1, v22

    .line 567
    .line 568
    move/from16 v25, v23

    .line 569
    .line 570
    const/16 v26, 0x0

    .line 571
    .line 572
    move-object/from16 v22, v5

    .line 573
    .line 574
    move-object/from16 v23, v6

    .line 575
    .line 576
    goto :goto_24b

    .line 577
    :catchall_240
    move-exception v0

    .line 578
    move-object/from16 v23, v6

    .line 579
    .line 580
    move/from16 v25, v7

    .line 581
    .line 582
    move-object/from16 v1, v22

    .line 583
    .line 584
    const/16 v26, 0x0

    .line 585
    .line 586
    move-object/from16 v22, v5

    .line 587
    .line 588
    :goto_24b
    if-eqz v10, :cond_269

    .line 589
    .line 590
    :try_start_24d
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 591
    .line 592
    .line 593
    move-result-object v0

    .line 594
    invoke-virtual {v10, v1, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setResult(Ljava/lang/Object;Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 595
    .line 596
    .line 597
    :goto_254
    add-int/lit8 v7, v25, 0x1

    .line 598
    .line 599
    move-object/from16 v1, p0

    .line 600
    .line 601
    move-object/from16 v3, p1

    .line 602
    .line 603
    move-object/from16 v5, v22

    .line 604
    .line 605
    move-object/from16 v6, v23

    .line 606
    .line 607
    move-object/from16 v4, v24

    .line 608
    .line 609
    move-object/from16 v2, v26

    .line 610
    .line 611
    goto/16 :goto_11b

    .line 612
    .line 613
    :catchall_264
    move-exception v0

    .line 614
    move-object/from16 v1, p0

    .line 615
    .line 616
    goto/16 :goto_cc

    .line 617
    .line 618
    :cond_269
    throw v0

    .line 619
    :cond_26a
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/PutDocumentRequest;->getPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 620
    .line 621
    .line 622
    move-result-object v0

    .line 623
    sget-object v1, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 624
    .line 625
    if-eq v0, v1, :cond_27d

    .line 626
    .line 627
    invoke-virtual {v15}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->getPersistToDiskResultProto()Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 628
    .line 629
    .line 630
    move-result-object v0

    .line 631
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 632
    .line 633
    .line 634
    move-result-object v0

    .line 635
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V
    :try_end_27d
    .catchall {:try_start_24d .. :try_end_27d} :catchall_264

    .line 636
    .line 637
    .line 638
    :cond_27d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 639
    .line 640
    .line 641
    move-result-wide v6

    .line 642
    const/4 v8, 0x3

    .line 643
    move-object/from16 v1, p0

    .line 644
    .line 645
    move-object v9, v11

    .line 646
    move-wide/from16 v2, v17

    .line 647
    .line 648
    move-wide/from16 v4, v19

    .line 649
    .line 650
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 651
    .line 652
    .line 653
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 654
    .line 655
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 656
    .line 657
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 658
    .line 659
    .line 660
    move-result-object v0

    .line 661
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 662
    .line 663
    .line 664
    if-eqz p7, :cond_2cc

    .line 665
    .line 666
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->isEmpty()Z

    .line 667
    .line 668
    .line 669
    move-result v0

    .line 670
    if-nez v0, :cond_2cc

    .line 671
    .line 672
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 673
    .line 674
    .line 675
    move-result-wide v0

    .line 676
    sub-long/2addr v0, v2

    .line 677
    invoke-virtual/range {v21 .. v21}, Ljava/util/ArrayList;->size()I

    .line 678
    .line 679
    .line 680
    move-result v2

    .line 681
    int-to-long v2, v2

    .line 682
    div-long/2addr v0, v2

    .line 683
    long-to-int v0, v0

    .line 684
    move/from16 v15, p3

    .line 685
    .line 686
    :goto_2ad
    invoke-virtual/range {v21 .. v21}, Ljava/util/ArrayList;->size()I

    .line 687
    .line 688
    .line 689
    move-result v1

    .line 690
    if-ge v15, v1, :cond_2cc

    .line 691
    .line 692
    move-object/from16 v10, v21

    .line 693
    .line 694
    invoke-virtual {v10, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 695
    .line 696
    .line 697
    move-result-object v1

    .line 698
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;

    .line 699
    .line 700
    iput v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mTotalLatencyMillis:I

    .line 701
    .line 702
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;

    .line 703
    .line 704
    invoke-direct {v2, v1}, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;)V

    .line 705
    .line 706
    .line 707
    move-object/from16 v1, p7

    .line 708
    .line 709
    check-cast v1, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 710
    .line 711
    invoke-virtual {v1, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;)V

    .line 712
    .line 713
    .line 714
    add-int/lit8 v15, v15, 0x1

    .line 715
    .line 716
    goto :goto_2ad

    .line 717
    :cond_2cc
    return-void

    .line 718
    :catchall_2cd
    move-exception v0

    .line 719
    move-object v10, v14

    .line 720
    move-wide/from16 v2, v17

    .line 721
    .line 722
    const/16 p3, 0x0

    .line 723
    .line 724
    const-wide/16 v19, 0x0

    .line 725
    .line 726
    move-wide/from16 v4, v19

    .line 727
    .line 728
    :goto_2d7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 729
    .line 730
    .line 731
    move-result-wide v6

    .line 732
    const/4 v8, 0x3

    .line 733
    move-object/from16 v9, p9

    .line 734
    .line 735
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 736
    .line 737
    .line 738
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 739
    .line 740
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 741
    .line 742
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 743
    .line 744
    .line 745
    move-result-object v1

    .line 746
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 747
    .line 748
    .line 749
    if-eqz p7, :cond_31f

    .line 750
    .line 751
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->isEmpty()Z

    .line 752
    .line 753
    .line 754
    move-result v1

    .line 755
    if-nez v1, :cond_31f

    .line 756
    .line 757
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 758
    .line 759
    .line 760
    move-result-wide v4

    .line 761
    sub-long/2addr v4, v2

    .line 762
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 763
    .line 764
    .line 765
    move-result v1

    .line 766
    int-to-long v1, v1

    .line 767
    div-long/2addr v4, v1

    .line 768
    long-to-int v1, v4

    .line 769
    move/from16 v15, p3

    .line 770
    .line 771
    :goto_302
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 772
    .line 773
    .line 774
    move-result v2

    .line 775
    if-ge v15, v2, :cond_31f

    .line 776
    .line 777
    invoke-virtual {v10, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 778
    .line 779
    .line 780
    move-result-object v2

    .line 781
    check-cast v2, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;

    .line 782
    .line 783
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;->mTotalLatencyMillis:I

    .line 784
    .line 785
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;

    .line 786
    .line 787
    invoke-direct {v3, v2}, Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats$Builder;)V

    .line 788
    .line 789
    .line 790
    move-object/from16 v2, p7

    .line 791
    .line 792
    check-cast v2, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 793
    .line 794
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/PutDocumentStats;)V

    .line 795
    .line 796
    .line 797
    add-int/lit8 v15, v15, 0x1

    .line 798
    .line 799
    goto :goto_302

    .line 800
    :cond_31f
    throw v0

    .line 801
    :cond_320
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 802
    .line 803
    const-string v1, "documents and statsBuilders should have same size"

    .line 804
    .line 805
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 806
    .line 807
    .line 808
    throw v0
.end method

.method public final checkForOptimize(ILcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 14

    .line 110
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 111
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 112
    :try_start_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_45

    sub-long v0, v4, v2

    long-to-int v0, v0

    .line 113
    :try_start_16
    invoke-virtual {p2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 114
    iget v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mOptimizeIntervalCountLocked:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mOptimizeIntervalCountLocked:I
    :try_end_1e
    .catchall {:try_start_16 .. :try_end_1e} :catchall_41

    const/16 p1, 0x64

    if-lt v0, p1, :cond_2a

    .line 115
    :try_start_22
    invoke-virtual {p0, p2, p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkForOptimize(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_26

    goto :goto_2a

    :catchall_26
    move-exception v0

    move-object p1, v0

    move-object v1, p0

    goto :goto_4a

    .line 116
    :cond_2a
    :goto_2a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const/16 v8, 0xa

    const/4 v9, 0x0

    move-object v1, p0

    .line 117
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 118
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_41
    move-exception v0

    move-object v1, p0

    move-object p1, v0

    goto :goto_4a

    :catchall_45
    move-exception v0

    move-object v1, p0

    move-object p1, v0

    const-wide/16 v4, 0x0

    .line 119
    :goto_4a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const/16 v8, 0xa

    const/4 v9, 0x0

    .line 120
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 121
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 122
    throw p1
.end method

.method public final checkForOptimize(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 13

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v2

    .line 5
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 6
    .line 7
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 14
    .line 15
    .line 16
    :try_start_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 17
    .line 18
    .line 19
    move-result-wide v4
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_52

    .line 20
    sub-long v0, v4, v2

    .line 21
    .line 22
    long-to-int v0, v0

    .line 23
    :try_start_16
    invoke-virtual {p1, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getOptimizeInfoResultLocked(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 35
    .line 36
    .line 37
    const/4 v1, 0x0

    .line 38
    iput v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mOptimizeIntervalCountLocked:I

    .line 39
    .line 40
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mOptimizeStrategy:Lcom/android/server/appsearch/ServiceOptimizeStrategy;

    .line 41
    .line 42
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->shouldOptimize(Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;)Z

    .line 43
    .line 44
    .line 45
    move-result v0
    :try_end_2d
    .catchall {:try_start_16 .. :try_end_2d} :catchall_4e

    .line 46
    if-eqz v0, :cond_37

    .line 47
    .line 48
    :try_start_2f
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->optimize(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    .line 49
    .line 50
    .line 51
    goto :goto_37

    .line 52
    :catchall_33
    move-exception v0

    .line 53
    move-object p1, v0

    .line 54
    move-object v1, p0

    .line 55
    goto :goto_57

    .line 56
    :cond_37
    :goto_37
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 57
    .line 58
    .line 59
    move-result-wide v6

    .line 60
    const/16 v8, 0xa

    .line 61
    .line 62
    const/4 v9, 0x0

    .line 63
    move-object v1, p0

    .line 64
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 65
    .line 66
    .line 67
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 68
    .line 69
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 70
    .line 71
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :catchall_4e
    move-exception v0

    .line 80
    move-object v1, p0

    .line 81
    move-object p1, v0

    .line 82
    goto :goto_57

    .line 83
    :catchall_52
    move-exception v0

    .line 84
    move-object v1, p0

    .line 85
    move-object p1, v0

    .line 86
    const-wide/16 v4, 0x0

    .line 87
    .line 88
    :goto_57
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 89
    .line 90
    .line 91
    move-result-wide v6

    .line 92
    const/16 v8, 0xa

    .line 93
    .line 94
    const/4 v9, 0x0

    .line 95
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 96
    .line 97
    .line 98
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 99
    .line 100
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 101
    .line 102
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 107
    .line 108
    .line 109
    throw p1
.end method

.method public final checkNextPageToken(Ljava/lang/String;J)V
    .registers 7

    .line 1
    const-string v0, "Package \""

    .line 2
    .line 3
    const-wide/16 v1, 0x0

    .line 4
    .line 5
    cmp-long v1, p2, v1

    .line 6
    .line 7
    if-nez v1, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 11
    .line 12
    monitor-enter v1

    .line 13
    :try_start_c
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 14
    .line 15
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Ljava/util/Set;

    .line 20
    .line 21
    if-eqz p0, :cond_24

    .line 22
    .line 23
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-interface {p0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    if-eqz p0, :cond_24

    .line 32
    .line 33
    monitor-exit v1

    .line 34
    return-void

    .line 35
    :catchall_22
    move-exception p0

    .line 36
    goto :goto_40

    .line 37
    :cond_24
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 38
    .line 39
    new-instance v2, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    const-string p1, "\" cannot use nextPageToken: "

    .line 48
    .line 49
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    const/16 p2, 0x8

    .line 60
    .line 61
    invoke-direct {p0, p2, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 62
    .line 63
    .line 64
    throw p0

    .line 65
    :goto_40
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_c .. :try_end_41} :catchall_22

    .line 66
    throw p0
.end method

.method public final clearAndDestroy()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 10
    .line 11
    .line 12
    :try_start_b
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 13
    .line 14
    .line 15
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 16
    .line 17
    if-eqz v0, :cond_1a

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->revokeAll()V

    .line 20
    .line 21
    .line 22
    goto :goto_1a

    .line 23
    :catchall_16
    move-exception v0

    .line 24
    goto :goto_3d

    .line 25
    :catch_18
    move-exception v0

    .line 26
    goto :goto_35

    .line 27
    :cond_1a
    :goto_1a
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 28
    .line 29
    invoke-interface {v0}, Lcom/google/android/icing/IcingSearchEngineInterface;->clearAndDestroy()Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 30
    .line 31
    .line 32
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 33
    .line 34
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 35
    .line 36
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    const/4 v0, 0x1

    .line 40
    iput-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mClosedLocked:Z
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_29} :catch_18
    .catchall {:try_start_b .. :try_end_29} :catchall_16

    .line 41
    .line 42
    :goto_29
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 43
    .line 44
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 45
    .line 46
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :goto_35
    :try_start_35
    const-string v1, "AppSearchImpl"

    .line 55
    .line 56
    const-string v2, "Error when clearAndDestroy AppSearchImpl."

    .line 57
    .line 58
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3c
    .catchall {:try_start_35 .. :try_end_3c} :catchall_16

    .line 59
    .line 60
    .line 61
    goto :goto_29

    .line 62
    :goto_3d
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 63
    .line 64
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 65
    .line 66
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 71
    .line 72
    .line 73
    throw v0
.end method

.method public final clearPackageData(Ljava/lang/String;)V
    .registers 12

    .line 1
    const-string v0, "Clear data for package: "

    .line 2
    .line 3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 4
    .line 5
    .line 6
    move-result-wide v2

    .line 7
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 8
    .line 9
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 16
    .line 17
    .line 18
    :try_start_11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 19
    .line 20
    .line 21
    move-result-wide v4
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_6f

    .line 22
    :try_start_15
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 23
    .line 24
    .line 25
    sget-boolean v1, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z
    :try_end_1a
    .catchall {:try_start_15 .. :try_end_1a} :catchall_66

    .line 26
    .line 27
    if-eqz v1, :cond_32

    .line 28
    .line 29
    :try_start_1c
    const-string v1, "AppSearchImpl"

    .line 30
    .line 31
    new-instance v6, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2d
    .catchall {:try_start_1c .. :try_end_2d} :catchall_2e

    .line 44
    .line 45
    .line 46
    goto :goto_32

    .line 47
    :catchall_2e
    move-exception v0

    .line 48
    move-object p1, v0

    .line 49
    move-object v1, p0

    .line 50
    goto :goto_74

    .line 51
    :cond_32
    :goto_32
    :try_start_32
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getPackageToDatabases()Ljava/util/Map;

    .line 52
    .line 53
    .line 54
    move-result-object v0
    :try_end_36
    .catchall {:try_start_32 .. :try_end_36} :catchall_66

    .line 55
    :try_start_36
    check-cast v0, Landroid/util/ArrayMap;

    .line 56
    .line 57
    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 58
    .line 59
    .line 60
    move-result-object v0
    :try_end_3c
    .catchall {:try_start_36 .. :try_end_3c} :catchall_6a

    .line 61
    :try_start_3c
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v1
    :try_end_40
    .catchall {:try_start_3c .. :try_end_40} :catchall_66

    .line 65
    if-eqz v1, :cond_48

    .line 66
    .line 67
    :try_start_42
    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->prunePackageData(Ljava/util/Set;)V
    :try_end_48
    .catchall {:try_start_42 .. :try_end_48} :catchall_2e

    .line 71
    .line 72
    .line 73
    :cond_48
    :try_start_48
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;
    :try_end_4a
    .catchall {:try_start_48 .. :try_end_4a} :catchall_66

    .line 74
    .line 75
    if-eqz v0, :cond_4f

    .line 76
    .line 77
    :try_start_4c
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->revokeForPackage(Ljava/lang/String;)V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_2e

    .line 78
    .line 79
    .line 80
    :cond_4f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 81
    .line 82
    .line 83
    move-result-wide v6

    .line 84
    const/16 v8, 0x28

    .line 85
    .line 86
    const/4 v9, 0x0

    .line 87
    move-object v1, p0

    .line 88
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 89
    .line 90
    .line 91
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 92
    .line 93
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 94
    .line 95
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 100
    .line 101
    .line 102
    return-void

    .line 103
    :catchall_66
    move-exception v0

    .line 104
    move-object v1, p0

    .line 105
    move-object p1, v0

    .line 106
    goto :goto_74

    .line 107
    :catchall_6a
    move-exception v0

    .line 108
    move-object v1, p0

    .line 109
    move-object p0, v0

    .line 110
    move-object p1, p0

    .line 111
    goto :goto_74

    .line 112
    :catchall_6f
    move-exception v0

    .line 113
    move-object v1, p0

    .line 114
    move-object p1, v0

    .line 115
    const-wide/16 v4, 0x0

    .line 116
    .line 117
    :goto_74
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 118
    .line 119
    .line 120
    move-result-wide v6

    .line 121
    const/16 v8, 0x28

    .line 122
    .line 123
    const/4 v9, 0x0

    .line 124
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 125
    .line 126
    .line 127
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 128
    .line 129
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 130
    .line 131
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 132
    .line 133
    .line 134
    move-result-object p0

    .line 135
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 136
    .line 137
    .line 138
    throw p1
.end method

.method public final close()V
    .registers 9

    .line 1
    const-string v1, "AppSearchImpl"

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 4
    .line 5
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 12
    .line 13
    .line 14
    :try_start_d
    iget-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mClosedLocked:Z
    :try_end_f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_d .. :try_end_f} :catch_4e
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_f} :catch_4e
    .catchall {:try_start_d .. :try_end_f} :catchall_4b

    .line 15
    .line 16
    if-eqz v0, :cond_1d

    .line 17
    .line 18
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 19
    .line 20
    :goto_13
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_1d
    :try_start_1d
    sget-object v5, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->FULL:Lcom/android/server/appsearch/icing/proto/PersistType$Code;
    :try_end_1f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1d .. :try_end_1f} :catch_4e
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_1f} :catch_4e
    .catchall {:try_start_1d .. :try_end_1f} :catchall_4b

    .line 31
    .line 32
    const/4 v6, 0x0

    .line 33
    const/4 v7, 0x0

    .line 34
    const/4 v3, 0x0

    .line 35
    const/16 v4, 0x29

    .line 36
    .line 37
    move-object v2, p0

    .line 38
    :try_start_25
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->persistToDisk(Ljava/lang/String;ILcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 39
    .line 40
    .line 41
    const-string p0, "icingSearchEngine.close, request"

    .line 42
    .line 43
    invoke-static {v1, p0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    iget-object p0, v2, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 47
    .line 48
    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    .line 49
    .line 50
    .line 51
    const-string p0, "icingSearchEngine.close, response"

    .line 52
    .line 53
    invoke-static {v1, p0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    iget-object p0, v2, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 57
    .line 58
    if-eqz p0, :cond_45

    .line 59
    .line 60
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->revokeAll()V

    .line 61
    .line 62
    .line 63
    goto :goto_45

    .line 64
    :catchall_3f
    move-exception v0

    .line 65
    :goto_40
    move-object p0, v0

    .line 66
    goto :goto_57

    .line 67
    :catch_42
    move-exception v0

    .line 68
    :goto_43
    move-object p0, v0

    .line 69
    goto :goto_51

    .line 70
    :cond_45
    :goto_45
    const/4 p0, 0x1

    .line 71
    iput-boolean p0, v2, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mClosedLocked:Z
    :try_end_48
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_25 .. :try_end_48} :catch_42
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_48} :catch_42
    .catchall {:try_start_25 .. :try_end_48} :catchall_3f

    .line 72
    .line 73
    :goto_48
    iget-object p0, v2, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 74
    .line 75
    goto :goto_13

    .line 76
    :catchall_4b
    move-exception v0

    .line 77
    move-object v2, p0

    .line 78
    goto :goto_40

    .line 79
    :catch_4e
    move-exception v0

    .line 80
    move-object v2, p0

    .line 81
    goto :goto_43

    .line 82
    :goto_51
    :try_start_51
    const-string v0, "Error when closing AppSearchImpl."

    .line 83
    .line 84
    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_56
    .catchall {:try_start_51 .. :try_end_56} :catchall_3f

    .line 85
    .line 86
    .line 87
    goto :goto_48

    .line 88
    :goto_57
    iget-object v0, v2, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 89
    .line 90
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 91
    .line 92
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 97
    .line 98
    .line 99
    throw p0
.end method

.method public final commitBlob(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 15

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 2
    .line 3
    if-eqz v0, :cond_85

    .line 4
    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 10
    .line 11
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 18
    .line 19
    .line 20
    :try_start_13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 21
    .line 22
    .line 23
    move-result-wide v4
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_6a

    .line 24
    :try_start_17
    iget v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 25
    .line 26
    invoke-virtual {p4, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 31
    .line 32
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 33
    .line 34
    invoke-virtual {v0, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 35
    .line 36
    .line 37
    invoke-static {p1, p2, p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->verifyCallingBlobHandle(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0, p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->verifyBlobIntegrityLocked(Landroid/app/appsearch/AppSearchBlobHandle;)V

    .line 41
    .line 42
    .line 43
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 44
    .line 45
    invoke-static {p3}, Lcom/android/server/appsearch/external/localstorage/converter/BlobHandleToProtoConverter;->toBlobHandleProto(Landroid/app/appsearch/AppSearchBlobHandle;)Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-interface {p2, v0}, Lcom/google/android/icing/IcingSearchEngineInterface;->commitBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 50
    .line 51
    .line 52
    move-result-object p2

    .line 53
    invoke-virtual {p2}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getGetVmLatencyMs()I

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    invoke-virtual {p4, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {p2}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 61
    .line 62
    .line 63
    move-result-object p2

    .line 64
    invoke-static {p2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 65
    .line 66
    .line 67
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 68
    .line 69
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 70
    .line 71
    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 75
    .line 76
    invoke-virtual {p2, p1, p3}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->revokeFdForWrite(Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;)V
    :try_end_4e
    .catchall {:try_start_17 .. :try_end_4e} :catchall_65

    .line 77
    .line 78
    .line 79
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 80
    .line 81
    .line 82
    move-result-wide v6

    .line 83
    const/16 v8, 0x21

    .line 84
    .line 85
    move-object v1, p0

    .line 86
    move-object v9, p4

    .line 87
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 88
    .line 89
    .line 90
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 91
    .line 92
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 93
    .line 94
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 99
    .line 100
    .line 101
    return-void

    .line 102
    :catchall_65
    move-exception v0

    .line 103
    move-object v1, p0

    .line 104
    move-object v9, p4

    .line 105
    move-object p0, v0

    .line 106
    goto :goto_70

    .line 107
    :catchall_6a
    move-exception v0

    .line 108
    move-object v1, p0

    .line 109
    move-object v9, p4

    .line 110
    move-object p0, v0

    .line 111
    const-wide/16 v4, 0x0

    .line 112
    .line 113
    :goto_70
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 114
    .line 115
    .line 116
    move-result-wide v6

    .line 117
    const/16 v8, 0x21

    .line 118
    .line 119
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 120
    .line 121
    .line 122
    iget-object p1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 123
    .line 124
    check-cast p1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 125
    .line 126
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 127
    .line 128
    .line 129
    move-result-object p1

    .line 130
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 131
    .line 132
    .line 133
    throw p0

    .line 134
    :cond_85
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 135
    .line 136
    const-string p1, "BLOB_STORAGE is not available on this AppSearch implementation."

    .line 137
    .line 138
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 139
    .line 140
    .line 141
    throw p0
.end method

.method public final doQueryLocked(Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;
    .registers 15

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    iget-boolean v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 6
    .line 7
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->toSearchSpecProto(Z)Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    iget-object v3, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 12
    .line 13
    iget-object v4, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 14
    .line 15
    iget-boolean v5, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 16
    .line 17
    invoke-virtual {p1, v3, v4, v5}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->toResultSpecProto(Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Z)Lcom/android/server/appsearch/icing/proto/ResultSpecProto;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    invoke-virtual {p1}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->toScoringSpecProto()Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    if-eqz p2, :cond_22

    .line 26
    .line 27
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 28
    .line 29
    .line 30
    move-result-wide v4

    .line 31
    sub-long/2addr v4, v0

    .line 32
    long-to-int v0, v4

    .line 33
    iput v0, p2, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mRewriteSearchSpecLatencyMillis:I

    .line 34
    .line 35
    :cond_22
    invoke-static {}, Landroid/app/appsearch/util/LogUtil;->isPiiTraceEnabled()Z

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    const-string v1, "AppSearchImpl"

    .line 40
    .line 41
    if-eqz v0, :cond_4d

    .line 42
    .line 43
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->getQuery()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    new-instance v4, Ljava/lang/StringBuilder;

    .line 48
    .line 49
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    const-string v5, ", "

    .line 56
    .line 57
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    const-string v5, "search, request"

    .line 74
    .line 75
    invoke-static {v1, v5, v0, v4}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    :cond_4d
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 79
    .line 80
    invoke-interface {v0, v2, p1, v3}, Lcom/google/android/icing/IcingSearchEngineInterface;->search(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    if-eqz p3, :cond_5c

    .line 85
    .line 86
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getGetVmLatencyMs()I

    .line 87
    .line 88
    .line 89
    move-result v0

    .line 90
    invoke-virtual {p3, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 91
    .line 92
    .line 93
    :cond_5c
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 94
    .line 95
    .line 96
    move-result v0

    .line 97
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    const-string v4, "search, response"

    .line 102
    .line 103
    invoke-static {v1, v4, v0, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 111
    .line 112
    .line 113
    if-eqz p2, :cond_7c

    .line 114
    .line 115
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getQueryStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getLatencyMs()I

    .line 120
    .line 121
    .line 122
    move-result v0

    .line 123
    iput v0, p2, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mFirstNativeCallLatencyMillis:I

    .line 124
    .line 125
    :cond_7c
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getNextPageToken()J

    .line 126
    .line 127
    .line 128
    move-result-wide v5

    .line 129
    const-wide/16 v0, 0x0

    .line 130
    .line 131
    cmp-long v0, v5, v0

    .line 132
    .line 133
    if-eqz v0, :cond_b2

    .line 134
    .line 135
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 136
    .line 137
    .line 138
    move-result v0

    .line 139
    if-lez v0, :cond_b2

    .line 140
    .line 141
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 142
    .line 143
    .line 144
    move-result v0

    .line 145
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->getNumPerPage()I

    .line 146
    .line 147
    .line 148
    move-result v1

    .line 149
    if-ge v0, v1, :cond_b2

    .line 150
    .line 151
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder(Lcom/android/server/appsearch/icing/proto/SearchResultProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 152
    .line 153
    .line 154
    move-result-object v8

    .line 155
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/ResultSpecProto;->getNumPerPage()I

    .line 156
    .line 157
    .line 158
    move-result v0

    .line 159
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 160
    .line 161
    .line 162
    move-result p1

    .line 163
    sub-int v7, v0, p1

    .line 164
    .line 165
    move-object v4, p0

    .line 166
    move-object v9, p2

    .line 167
    move-object v10, p3

    .line 168
    invoke-virtual/range {v4 .. v10}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->retrieveMoreResultsLocked(JILcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 169
    .line 170
    .line 171
    invoke-virtual {v8}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 172
    .line 173
    .line 174
    move-result-object p0

    .line 175
    move-object p1, p0

    .line 176
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 177
    .line 178
    goto :goto_b4

    .line 179
    :cond_b2
    move-object v4, p0

    .line 180
    move-object v9, p2

    .line 181
    :goto_b4
    if-eqz v9, :cond_d0

    .line 182
    .line 183
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 184
    .line 185
    .line 186
    move-result-object p0

    .line 187
    invoke-static {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->statusProtoToResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto;)I

    .line 188
    .line 189
    .line 190
    move-result p0

    .line 191
    iput p0, v9, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mStatusCode:I

    .line 192
    .line 193
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->hasJoinSpec()Z

    .line 194
    .line 195
    .line 196
    move-result p0

    .line 197
    if-eqz p0, :cond_c9

    .line 198
    .line 199
    const/4 p0, 0x1

    .line 200
    iput p0, v9, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mJoinType:I

    .line 201
    .line 202
    :cond_c9
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getQueryStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 203
    .line 204
    .line 205
    move-result-object p0

    .line 206
    invoke-static {p0, v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchLoggerHelper;->copyNativeStats(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;)V

    .line 207
    .line 208
    .line 209
    :cond_d0
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 210
    .line 211
    .line 212
    move-result-object p0

    .line 213
    invoke-static {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 214
    .line 215
    .line 216
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 217
    .line 218
    .line 219
    move-result-wide p2

    .line 220
    iget-object p0, v4, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 221
    .line 222
    iget-object v0, v4, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 223
    .line 224
    invoke-static {p1, p0, v0}, Lcom/android/server/appsearch/external/localstorage/converter/SearchResultToProtoConverter;->toSearchResultPage(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)Landroid/app/appsearch/SearchResultPage;

    .line 225
    .line 226
    .line 227
    move-result-object p0

    .line 228
    if-eqz v9, :cond_f4

    .line 229
    .line 230
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 231
    .line 232
    .line 233
    move-result-wide v0

    .line 234
    sub-long/2addr v0, p2

    .line 235
    long-to-int p2, v0

    .line 236
    iput p2, v9, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mRewriteSearchResultLatencyMillis:I

    .line 237
    .line 238
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getGetVmLatencyMs()I

    .line 239
    .line 240
    .line 241
    move-result p1

    .line 242
    invoke-virtual {v9, p1}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 243
    .line 244
    .line 245
    :cond_f4
    return-object p0
.end method

.method public final doRemoveByQueryLocked(Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/util/Set;Ljava/util/Map;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 20

    .line 1
    move-object/from16 v0, p2

    .line 2
    .line 3
    move-object/from16 v1, p4

    .line 4
    .line 5
    move-object/from16 v2, p5

    .line 6
    .line 7
    const-string v3, "removeByQuery, request"

    .line 8
    .line 9
    const-string v4, "AppSearchImpl"

    .line 10
    .line 11
    invoke-static {v4, v3, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    if-eqz p3, :cond_1a

    .line 16
    .line 17
    move-object/from16 v5, p3

    .line 18
    .line 19
    check-cast v5, Landroid/util/ArraySet;

    .line 20
    .line 21
    invoke-virtual {v5}, Landroid/util/ArraySet;->isEmpty()Z

    .line 22
    .line 23
    .line 24
    move-result v5

    .line 25
    if-eqz v5, :cond_1c

    .line 26
    .line 27
    :cond_1a
    if-eqz v1, :cond_1e

    .line 28
    .line 29
    :cond_1c
    const/4 v5, 0x1

    .line 30
    goto :goto_1f

    .line 31
    :cond_1e
    move v5, v3

    .line 32
    :goto_1f
    iget-object v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 33
    .line 34
    invoke-interface {v6, v0, v5}, Lcom/google/android/icing/IcingSearchEngineInterface;->deleteByQuery(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Z)Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    if-eqz v2, :cond_2e

    .line 39
    .line 40
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->getGetVmLatencyMs()I

    .line 41
    .line 42
    .line 43
    move-result v6

    .line 44
    invoke-virtual {v2, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 45
    .line 46
    .line 47
    :cond_2e
    const-string v2, "removeByQuery, response"

    .line 48
    .line 49
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 50
    .line 51
    .line 52
    move-result-object v6

    .line 53
    invoke-static {v4, v2, v6, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    sget-object v4, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->OK:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 61
    .line 62
    sget-object v6, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->NOT_FOUND:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 63
    .line 64
    filled-new-array {v4, v6}, [Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 65
    .line 66
    .line 67
    move-result-object v4

    .line 68
    invoke-static {v2, v4}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkCodeOneOf(Lcom/android/server/appsearch/icing/proto/StatusProto;[Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 69
    .line 70
    .line 71
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 72
    .line 73
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 74
    .line 75
    invoke-virtual {v2, v4}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->getDeleteByQueryStats()Lcom/android/server/appsearch/icing/proto/DeleteByQueryStatsProto;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryStatsProto;->getNumDocumentsDeleted()I

    .line 83
    .line 84
    .line 85
    move-result v2

    .line 86
    iget-object v4, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentLimiterLocked:Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;

    .line 87
    .line 88
    invoke-virtual {v4, p1, v2}, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->reportDocumentsRemoved(Ljava/lang/String;I)V

    .line 89
    .line 90
    .line 91
    if-eqz v5, :cond_c5

    .line 92
    .line 93
    move v2, v3

    .line 94
    :goto_5d
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->getDeletedDocumentsCount()I

    .line 95
    .line 96
    .line 97
    move-result v4

    .line 98
    if-ge v2, v4, :cond_c5

    .line 99
    .line 100
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->getDeletedDocuments(I)Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$DocumentGroupInfo;

    .line 101
    .line 102
    .line 103
    move-result-object v4

    .line 104
    if-eqz v1, :cond_7e

    .line 105
    .line 106
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$DocumentGroupInfo;->getNamespace()Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v5

    .line 110
    invoke-static {v5}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v5

    .line 114
    new-instance v6, Landroid/util/ArraySet;

    .line 115
    .line 116
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$DocumentGroupInfo;->getUrisList()Ljava/util/List;

    .line 117
    .line 118
    .line 119
    move-result-object v7

    .line 120
    invoke-direct {v6, v7}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 121
    .line 122
    .line 123
    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    goto :goto_7f

    .line 127
    :cond_7e
    const/4 v5, 0x0

    .line 128
    :goto_7f
    if-eqz p3, :cond_c2

    .line 129
    .line 130
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$DocumentGroupInfo;->getSchema()Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object v6

    .line 134
    move-object/from16 v7, p3

    .line 135
    .line 136
    check-cast v7, Landroid/util/ArraySet;

    .line 137
    .line 138
    invoke-virtual {v7, v6}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    move-result v6

    .line 142
    if-eqz v6, :cond_c2

    .line 143
    .line 144
    if-nez v5, :cond_99

    .line 145
    .line 146
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$DocumentGroupInfo;->getNamespace()Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v5

    .line 150
    invoke-static {v5}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v5

    .line 154
    :cond_99
    move-object v9, v5

    .line 155
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$DocumentGroupInfo;->getNamespace()Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v5

    .line 159
    invoke-static {v5}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getDatabaseName(Ljava/lang/String;)Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v8

    .line 163
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$DocumentGroupInfo;->getSchema()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v5

    .line 167
    invoke-static {v5}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v10

    .line 171
    move v5, v3

    .line 172
    :goto_ab
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$DocumentGroupInfo;->getUrisCount()I

    .line 173
    .line 174
    .line 175
    move-result v6

    .line 176
    if-ge v5, v6, :cond_c2

    .line 177
    .line 178
    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$DocumentGroupInfo;->getUris(I)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v11

    .line 182
    iget-object v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 183
    .line 184
    iget-object v12, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 185
    .line 186
    iget-object v13, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 187
    .line 188
    move-object v7, p1

    .line 189
    invoke-virtual/range {v6 .. v13}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->onDocumentChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)V

    .line 190
    .line 191
    .line 192
    add-int/lit8 v5, v5, 0x1

    .line 193
    .line 194
    goto :goto_ab

    .line 195
    :cond_c2
    add-int/lit8 v2, v2, 0x1

    .line 196
    .line 197
    goto :goto_5d

    .line 198
    :cond_c5
    return-void
.end method

.method public final doSetSchemaNoChangeNotificationLocked(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/util/Pair;
    .registers 31

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p6

    .line 4
    .line 5
    move-object/from16 v2, p8

    .line 6
    .line 7
    move-object/from16 v3, p9

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v4

    .line 13
    invoke-static/range {p1 .. p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v6

    .line 17
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SchemaProto$Builder;

    .line 18
    .line 19
    .line 20
    move-result-object v7

    .line 21
    const/4 v9, 0x0

    .line 22
    :goto_15
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    .line 23
    .line 24
    .line 25
    move-result v10

    .line 26
    if-ge v9, v10, :cond_b1

    .line 27
    .line 28
    move-object/from16 v10, p3

    .line 29
    .line 30
    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v11

    .line 34
    check-cast v11, Landroid/app/appsearch/AppSearchSchema;

    .line 35
    .line 36
    invoke-virtual {v11}, Landroid/app/appsearch/AppSearchSchema;->getSchemaType()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v12

    .line 40
    move-object/from16 v13, p5

    .line 41
    .line 42
    invoke-interface {v13, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v12

    .line 46
    check-cast v12, Ljava/util/Set;

    .line 47
    .line 48
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;

    .line 49
    .line 50
    .line 51
    move-result-object v14

    .line 52
    invoke-virtual {v11}, Landroid/app/appsearch/AppSearchSchema;->getSchemaType()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v15

    .line 56
    invoke-virtual {v14}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 57
    .line 58
    .line 59
    iget-object v8, v14, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 60
    .line 61
    check-cast v8, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 62
    .line 63
    invoke-static {v8, v15}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetSchemaType(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v11}, Landroid/app/appsearch/AppSearchSchema;->getDescription()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v8

    .line 70
    invoke-virtual {v14}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 71
    .line 72
    .line 73
    iget-object v15, v14, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 74
    .line 75
    check-cast v15, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 76
    .line 77
    invoke-static {v15, v8}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetDescription(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v14}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 81
    .line 82
    .line 83
    iget-object v8, v14, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 84
    .line 85
    check-cast v8, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 86
    .line 87
    move/from16 v15, p7

    .line 88
    .line 89
    invoke-static {v8, v15}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetVersion(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;I)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v11}, Landroid/app/appsearch/AppSearchSchema;->getProperties()Ljava/util/List;

    .line 93
    .line 94
    .line 95
    move-result-object v8

    .line 96
    move-wide/from16 v16, v4

    .line 97
    .line 98
    const/4 v4, 0x0

    .line 99
    :goto_62
    invoke-interface {v8}, Ljava/util/List;->size()I

    .line 100
    .line 101
    .line 102
    move-result v5

    .line 103
    if-ge v4, v5, :cond_81

    .line 104
    .line 105
    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object v5

    .line 109
    check-cast v5, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;

    .line 110
    .line 111
    invoke-static {v5}, Lcom/android/server/appsearch/external/localstorage/converter/SchemaToProtoConverter;->toPropertyConfigProto(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 112
    .line 113
    .line 114
    move-result-object v5

    .line 115
    invoke-virtual {v14}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 116
    .line 117
    .line 118
    move/from16 p2, v4

    .line 119
    .line 120
    iget-object v4, v14, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 121
    .line 122
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 123
    .line 124
    invoke-static {v4, v5}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$maddProperties(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;)V

    .line 125
    .line 126
    .line 127
    add-int/lit8 v4, p2, 0x1

    .line 128
    .line 129
    goto :goto_62

    .line 130
    :cond_81
    invoke-virtual {v11}, Landroid/app/appsearch/AppSearchSchema;->getParentTypes()Ljava/util/List;

    .line 131
    .line 132
    .line 133
    move-result-object v4

    .line 134
    invoke-virtual {v14}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 135
    .line 136
    .line 137
    iget-object v5, v14, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 138
    .line 139
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 140
    .line 141
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$maddAllParentTypes(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/Iterable;)V

    .line 142
    .line 143
    .line 144
    if-eqz v12, :cond_9b

    .line 145
    .line 146
    invoke-virtual {v14}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 147
    .line 148
    .line 149
    iget-object v4, v14, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 150
    .line 151
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 152
    .line 153
    invoke-static {v4, v12}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$maddAllAccountProperties(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/Iterable;)V

    .line 154
    .line 155
    .line 156
    :cond_9b
    invoke-virtual {v14}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 157
    .line 158
    .line 159
    move-result-object v4

    .line 160
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 161
    .line 162
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 163
    .line 164
    .line 165
    iget-object v5, v7, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 166
    .line 167
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 168
    .line 169
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->-$$Nest$maddTypes(Lcom/android/server/appsearch/icing/proto/SchemaProto;Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;)V

    .line 170
    .line 171
    .line 172
    add-int/lit8 v9, v9, 0x1

    .line 173
    .line 174
    move-wide/from16 v4, v16

    .line 175
    .line 176
    goto/16 :goto_15

    .line 177
    .line 178
    :cond_b1
    move-wide/from16 v16, v4

    .line 179
    .line 180
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 181
    .line 182
    .line 183
    move-result-wide v4

    .line 184
    iget-boolean v8, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsIcingSchemaDatabaseEnabled:Z

    .line 185
    .line 186
    const-string v9, "setSchema, request"

    .line 187
    .line 188
    const-string v10, "AppSearchImpl"

    .line 189
    .line 190
    const/4 v11, 0x1

    .line 191
    if-eqz v8, :cond_1b4

    .line 192
    .line 193
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 194
    .line 195
    .line 196
    move-result-object v7

    .line 197
    check-cast v7, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 198
    .line 199
    invoke-static {v6, v7, v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getRewrittenPrefixedTypes(Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/SchemaProto;Z)Ljava/util/Map;

    .line 200
    .line 201
    .line 202
    move-result-object v7

    .line 203
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 204
    .line 205
    .line 206
    move-result-wide v12

    .line 207
    iget-object v8, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 208
    .line 209
    invoke-virtual {v8, v6}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->getSchemaMapForPrefix(Ljava/lang/String;)Ljava/util/Map;

    .line 210
    .line 211
    .line 212
    move-result-object v8

    .line 213
    invoke-interface {v8}, Ljava/util/Map;->size()I

    .line 214
    .line 215
    .line 216
    move-result v14

    .line 217
    move-object v15, v7

    .line 218
    check-cast v15, Landroid/util/ArrayMap;

    .line 219
    .line 220
    move/from16 p2, v11

    .line 221
    .line 222
    invoke-virtual {v15}, Landroid/util/ArrayMap;->size()I

    .line 223
    .line 224
    .line 225
    move-result v11

    .line 226
    if-eq v14, v11, :cond_e8

    .line 227
    .line 228
    move-wide/from16 v19, v4

    .line 229
    .line 230
    :cond_e5
    :goto_e5
    move/from16 v4, p2

    .line 231
    .line 232
    goto :goto_12e

    .line 233
    :cond_e8
    new-instance v11, Landroid/util/ArraySet;

    .line 234
    .line 235
    invoke-interface {v8}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 236
    .line 237
    .line 238
    move-result-object v14

    .line 239
    invoke-direct {v11, v14}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 240
    .line 241
    .line 242
    invoke-virtual {v15}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    .line 243
    .line 244
    .line 245
    move-result-object v14

    .line 246
    invoke-interface {v14}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 247
    .line 248
    .line 249
    move-result-object v14

    .line 250
    :goto_f9
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    .line 251
    .line 252
    .line 253
    move-result v18

    .line 254
    if-eqz v18, :cond_126

    .line 255
    .line 256
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 257
    .line 258
    .line 259
    move-result-object v18

    .line 260
    move-wide/from16 v19, v4

    .line 261
    .line 262
    move-object/from16 v4, v18

    .line 263
    .line 264
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 265
    .line 266
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    .line 267
    .line 268
    .line 269
    move-result-object v5

    .line 270
    invoke-interface {v8, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    .line 272
    .line 273
    move-result-object v5

    .line 274
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 275
    .line 276
    if-eqz v5, :cond_e5

    .line 277
    .line 278
    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->equals(Ljava/lang/Object;)Z

    .line 279
    .line 280
    .line 281
    move-result v5

    .line 282
    if-nez v5, :cond_11c

    .line 283
    .line 284
    goto :goto_e5

    .line 285
    :cond_11c
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    .line 286
    .line 287
    .line 288
    move-result-object v4

    .line 289
    invoke-virtual {v11, v4}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 290
    .line 291
    .line 292
    move-wide/from16 v4, v19

    .line 293
    .line 294
    goto :goto_f9

    .line 295
    :cond_126
    move-wide/from16 v19, v4

    .line 296
    .line 297
    invoke-virtual {v11}, Landroid/util/ArraySet;->isEmpty()Z

    .line 298
    .line 299
    .line 300
    move-result v4

    .line 301
    xor-int/lit8 v4, v4, 0x1

    .line 302
    .line 303
    :goto_12e
    if-eqz v4, :cond_18e

    .line 304
    .line 305
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SchemaProto$Builder;

    .line 306
    .line 307
    .line 308
    move-result-object v5

    .line 309
    invoke-virtual {v15}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    .line 310
    .line 311
    .line 312
    move-result-object v8

    .line 313
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 314
    .line 315
    .line 316
    iget-object v11, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 317
    .line 318
    check-cast v11, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 319
    .line 320
    invoke-static {v11, v8}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->-$$Nest$maddAllTypes(Lcom/android/server/appsearch/icing/proto/SchemaProto;Ljava/lang/Iterable;)V

    .line 321
    .line 322
    .line 323
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 324
    .line 325
    .line 326
    move-result-object v5

    .line 327
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 328
    .line 329
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto$Builder;

    .line 330
    .line 331
    .line 332
    move-result-object v8

    .line 333
    invoke-virtual {v8}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 334
    .line 335
    .line 336
    iget-object v11, v8, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 337
    .line 338
    check-cast v11, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 339
    .line 340
    invoke-static {v11, v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->-$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;Lcom/android/server/appsearch/icing/proto/SchemaProto;)V

    .line 341
    .line 342
    .line 343
    invoke-virtual {v8}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 344
    .line 345
    .line 346
    iget-object v11, v8, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 347
    .line 348
    check-cast v11, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 349
    .line 350
    invoke-static {v11, v6}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->-$$Nest$msetDatabase(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;Ljava/lang/String;)V

    .line 351
    .line 352
    .line 353
    invoke-virtual {v8}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 354
    .line 355
    .line 356
    iget-object v11, v8, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 357
    .line 358
    check-cast v11, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 359
    .line 360
    invoke-static {v11, v1}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->-$$Nest$msetIgnoreErrorsAndDeleteDocuments(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;Z)V

    .line 361
    .line 362
    .line 363
    invoke-virtual {v8}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 364
    .line 365
    .line 366
    move-result-object v8

    .line 367
    check-cast v8, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 368
    .line 369
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesCount()I

    .line 370
    .line 371
    .line 372
    move-result v5

    .line 373
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 374
    .line 375
    .line 376
    move-result-object v5

    .line 377
    invoke-static {v10, v9, v5, v8}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 378
    .line 379
    .line 380
    iget-object v5, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 381
    .line 382
    invoke-interface {v5, v8}, Lcom/google/android/icing/IcingSearchEngineInterface;->setSchemaWithRequestProto(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 383
    .line 384
    .line 385
    move-result-object v5

    .line 386
    new-instance v8, Landroid/util/ArraySet;

    .line 387
    .line 388
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getDeletedSchemaTypesList()Ljava/util/List;

    .line 389
    .line 390
    .line 391
    move-result-object v9

    .line 392
    invoke-direct {v8, v9}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 393
    .line 394
    .line 395
    :goto_18a
    move-object v9, v8

    .line 396
    move-object v8, v7

    .line 397
    const/4 v7, 0x0

    .line 398
    goto :goto_1f1

    .line 399
    :cond_18e
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 400
    .line 401
    .line 402
    move-result-object v5

    .line 403
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 404
    .line 405
    .line 406
    move-result-object v8

    .line 407
    sget-object v9, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->OK:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 408
    .line 409
    invoke-virtual {v8, v9}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 410
    .line 411
    .line 412
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 413
    .line 414
    .line 415
    iget-object v9, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 416
    .line 417
    check-cast v9, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 418
    .line 419
    invoke-virtual {v8}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 420
    .line 421
    .line 422
    move-result-object v8

    .line 423
    check-cast v8, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 424
    .line 425
    invoke-static {v9, v8}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 426
    .line 427
    .line 428
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 429
    .line 430
    .line 431
    move-result-object v5

    .line 432
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 433
    .line 434
    sget-object v8, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 435
    .line 436
    goto :goto_18a

    .line 437
    :cond_1b4
    move-wide/from16 v19, v4

    .line 438
    .line 439
    move/from16 p2, v11

    .line 440
    .line 441
    invoke-virtual {v0, v3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getSchemaProtoLocked(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 442
    .line 443
    .line 444
    move-result-object v4

    .line 445
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 446
    .line 447
    .line 448
    move-result-object v4

    .line 449
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaProto$Builder;

    .line 450
    .line 451
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 452
    .line 453
    .line 454
    move-result-object v5

    .line 455
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 456
    .line 457
    const/4 v7, 0x0

    .line 458
    invoke-static {v6, v4, v5, v7}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->rewriteSchema(Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/SchemaProto$Builder;Lcom/android/server/appsearch/icing/proto/SchemaProto;Z)Lcom/android/server/appsearch/external/localstorage/AppSearchImpl$RewrittenSchemaResults;

    .line 459
    .line 460
    .line 461
    move-result-object v5

    .line 462
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 463
    .line 464
    .line 465
    move-result-wide v12

    .line 466
    iget-object v8, v5, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl$RewrittenSchemaResults;->mDeletedPrefixedTypes:Ljava/util/Set;

    .line 467
    .line 468
    iget-object v5, v5, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl$RewrittenSchemaResults;->mRewrittenPrefixedTypes:Ljava/util/Map;

    .line 469
    .line 470
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 471
    .line 472
    .line 473
    move-result-object v4

    .line 474
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 475
    .line 476
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesCount()I

    .line 477
    .line 478
    .line 479
    move-result v11

    .line 480
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 481
    .line 482
    .line 483
    move-result-object v11

    .line 484
    invoke-static {v10, v9, v11, v4}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 485
    .line 486
    .line 487
    iget-object v9, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 488
    .line 489
    invoke-interface {v9, v4, v1}, Lcom/google/android/icing/IcingSearchEngineInterface;->setSchema(Lcom/android/server/appsearch/icing/proto/SchemaProto;Z)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 490
    .line 491
    .line 492
    move-result-object v4

    .line 493
    move-object v9, v8

    .line 494
    move-object v8, v5

    .line 495
    move-object v5, v4

    .line 496
    move/from16 v4, p2

    .line 497
    .line 498
    :goto_1f1
    const-string v11, "setSchema, response"

    .line 499
    .line 500
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 501
    .line 502
    .line 503
    move-result-object v14

    .line 504
    invoke-static {v10, v11, v14, v5}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 505
    .line 506
    .line 507
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 508
    .line 509
    .line 510
    move-result-wide v10

    .line 511
    if-eqz v2, :cond_299

    .line 512
    .line 513
    sub-long v12, v12, v16

    .line 514
    .line 515
    long-to-int v12, v12

    .line 516
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mRewriteSchemaLatencyMillis:I

    .line 517
    .line 518
    sub-long v10, v10, v19

    .line 519
    .line 520
    long-to-int v10, v10

    .line 521
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mTotalNativeLatencyMillis:I

    .line 522
    .line 523
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 524
    .line 525
    .line 526
    move-result-object v10

    .line 527
    invoke-static {v10}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->statusProtoToResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto;)I

    .line 528
    .line 529
    .line 530
    move-result v10

    .line 531
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mStatusCode:I

    .line 532
    .line 533
    xor-int/lit8 v10, v4, 0x1

    .line 534
    .line 535
    iput-boolean v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mSkippedIcingInteraction:Z

    .line 536
    .line 537
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getNewSchemaTypesCount()I

    .line 538
    .line 539
    .line 540
    move-result v10

    .line 541
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNewTypeCount:I

    .line 542
    .line 543
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getDeletedSchemaTypesCount()I

    .line 544
    .line 545
    .line 546
    move-result v10

    .line 547
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mDeletedTypeCount:I

    .line 548
    .line 549
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getFullyCompatibleChangedSchemaTypesCount()I

    .line 550
    .line 551
    .line 552
    move-result v10

    .line 553
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mCompatibleTypeChangeCount:I

    .line 554
    .line 555
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getIndexIncompatibleChangedSchemaTypesCount()I

    .line 556
    .line 557
    .line 558
    move-result v10

    .line 559
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIndexIncompatibleTypeChangeCount:I

    .line 560
    .line 561
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getJoinIncompatibleChangedSchemaTypesCount()I

    .line 562
    .line 563
    .line 564
    move-result v10

    .line 565
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mJoinIndexIncompatibleTypeChangeCount:I

    .line 566
    .line 567
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getScorablePropertyIncompatibleChangedSchemaTypesCount()I

    .line 568
    .line 569
    .line 570
    move-result v10

    .line 571
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mScorablePropertyIncompatibleTypeChangeCount:I

    .line 572
    .line 573
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getIncompatibleSchemaTypesCount()I

    .line 574
    .line 575
    .line 576
    move-result v10

    .line 577
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mBackwardsIncompatibleTypeChangeCount:I

    .line 578
    .line 579
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getDeletedDocumentCount()I

    .line 580
    .line 581
    .line 582
    move-result v10

    .line 583
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mDeletedDocumentCount:I

    .line 584
    .line 585
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getHasTermIndexRestored()Z

    .line 586
    .line 587
    .line 588
    move-result v10

    .line 589
    iput-boolean v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIsTermIndexRestored:Z

    .line 590
    .line 591
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getHasIntegerIndexRestored()Z

    .line 592
    .line 593
    .line 594
    move-result v10

    .line 595
    iput-boolean v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIsIntegerIndexRestored:Z

    .line 596
    .line 597
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getHasEmbeddingIndexRestored()Z

    .line 598
    .line 599
    .line 600
    move-result v10

    .line 601
    iput-boolean v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIsEmbeddingIndexRestored:Z

    .line 602
    .line 603
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getHasQualifiedIdJoinIndexRestored()Z

    .line 604
    .line 605
    .line 606
    move-result v10

    .line 607
    iput-boolean v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIsQualifiedIdJoinIndexRestored:Z

    .line 608
    .line 609
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getSetSchemaStats()Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;

    .line 610
    .line 611
    .line 612
    move-result-object v10

    .line 613
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;->getSchemaStoreSetSchemaLatencyMs()I

    .line 614
    .line 615
    .line 616
    move-result v10

    .line 617
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNativeSchemaStoreSetSchemaLatencyMillis:I

    .line 618
    .line 619
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getSetSchemaStats()Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;

    .line 620
    .line 621
    .line 622
    move-result-object v10

    .line 623
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;->getDocumentStoreUpdateSchemaLatencyMs()I

    .line 624
    .line 625
    .line 626
    move-result v10

    .line 627
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNativeDocumentStoreUpdateSchemaLatencyMillis:I

    .line 628
    .line 629
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getSetSchemaStats()Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;

    .line 630
    .line 631
    .line 632
    move-result-object v10

    .line 633
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;->getDocumentStoreOptimizedUpdateSchemaLatencyMs()I

    .line 634
    .line 635
    .line 636
    move-result v10

    .line 637
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNativeDocumentStoreOptimizedUpdateSchemaLatencyMillis:I

    .line 638
    .line 639
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getSetSchemaStats()Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;

    .line 640
    .line 641
    .line 642
    move-result-object v10

    .line 643
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;->getIndexRestorationLatencyMs()I

    .line 644
    .line 645
    .line 646
    move-result v10

    .line 647
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNativeIndexRestorationLatencyMillis:I

    .line 648
    .line 649
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getSetSchemaStats()Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;

    .line 650
    .line 651
    .line 652
    move-result-object v10

    .line 653
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/SetSchemaStatsProto;->getScorablePropertyCacheRegenerationLatencyMs()I

    .line 654
    .line 655
    .line 656
    move-result v10

    .line 657
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mNativeScorablePropertyCacheRegenerationLatencyMillis:I

    .line 658
    .line 659
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getGetVmLatencyMs()I

    .line 660
    .line 661
    .line 662
    move-result v10

    .line 663
    invoke-virtual {v2, v10}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 664
    .line 665
    .line 666
    :cond_299
    if-eqz v3, :cond_2a2

    .line 667
    .line 668
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getGetVmLatencyMs()I

    .line 669
    .line 670
    .line 671
    move-result v10

    .line 672
    invoke-virtual {v3, v10}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 673
    .line 674
    .line 675
    :cond_2a2
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 676
    .line 677
    .line 678
    move-result-object v10

    .line 679
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 680
    .line 681
    .line 682
    move-result-object v10

    .line 683
    sget-object v11, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->FAILED_PRECONDITION:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 684
    .line 685
    if-ne v10, v11, :cond_2b1

    .line 686
    .line 687
    move/from16 v10, p2

    .line 688
    .line 689
    goto :goto_2b2

    .line 690
    :cond_2b1
    move v10, v7

    .line 691
    :goto_2b2
    :try_start_2b2
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 692
    .line 693
    .line 694
    move-result-object v11

    .line 695
    invoke-static {v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 696
    .line 697
    .line 698
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getNewSchemaTypesCount()I

    .line 699
    .line 700
    .line 701
    move-result v11

    .line 702
    if-gtz v11, :cond_2f3

    .line 703
    .line 704
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getDeletedSchemaTypesCount()I

    .line 705
    .line 706
    .line 707
    move-result v11

    .line 708
    if-gtz v11, :cond_2f3

    .line 709
    .line 710
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getIncompatibleSchemaTypesCount()I

    .line 711
    .line 712
    .line 713
    move-result v11

    .line 714
    if-gtz v11, :cond_2f3

    .line 715
    .line 716
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getDeletedDocumentCount()I

    .line 717
    .line 718
    .line 719
    move-result v11

    .line 720
    if-gtz v11, :cond_2f3

    .line 721
    .line 722
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getScorablePropertyIncompatibleChangedSchemaTypesCount()I

    .line 723
    .line 724
    .line 725
    move-result v11

    .line 726
    if-gtz v11, :cond_2f3

    .line 727
    .line 728
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getHasTermIndexRestored()Z

    .line 729
    .line 730
    .line 731
    move-result v11

    .line 732
    if-nez v11, :cond_2f3

    .line 733
    .line 734
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getHasIntegerIndexRestored()Z

    .line 735
    .line 736
    .line 737
    move-result v11

    .line 738
    if-nez v11, :cond_2f3

    .line 739
    .line 740
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getHasQualifiedIdJoinIndexRestored()Z

    .line 741
    .line 742
    .line 743
    move-result v11

    .line 744
    if-nez v11, :cond_2f3

    .line 745
    .line 746
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getHasEmbeddingIndexRestored()Z

    .line 747
    .line 748
    .line 749
    move-result v11

    .line 750
    if-eqz v11, :cond_2fa

    .line 751
    .line 752
    goto :goto_2f3

    .line 753
    :catch_2f0
    move-exception v0

    .line 754
    goto/16 :goto_392

    .line 755
    .line 756
    :cond_2f3
    :goto_2f3
    iget-object v11, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 757
    .line 758
    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 759
    .line 760
    invoke-virtual {v11, v12}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
    :try_end_2fa
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2b2 .. :try_end_2fa} :catch_2f0

    .line 761
    .line 762
    .line 763
    :cond_2fa
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 764
    .line 765
    .line 766
    move-result-wide v10

    .line 767
    if-eqz v4, :cond_34a

    .line 768
    .line 769
    move-object v1, v8

    .line 770
    check-cast v1, Landroid/util/ArrayMap;

    .line 771
    .line 772
    invoke-virtual {v1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    .line 773
    .line 774
    .line 775
    move-result-object v1

    .line 776
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 777
    .line 778
    .line 779
    move-result-object v1

    .line 780
    :goto_30b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 781
    .line 782
    .line 783
    move-result v4

    .line 784
    if-eqz v4, :cond_31d

    .line 785
    .line 786
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 787
    .line 788
    .line 789
    move-result-object v4

    .line 790
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 791
    .line 792
    iget-object v7, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 793
    .line 794
    invoke-virtual {v7, v4, v6}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->addToSchemaMap(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V

    .line 795
    .line 796
    .line 797
    goto :goto_30b

    .line 798
    :cond_31d
    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 799
    .line 800
    .line 801
    move-result-object v1

    .line 802
    :cond_321
    :goto_321
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 803
    .line 804
    .line 805
    move-result v4

    .line 806
    if-eqz v4, :cond_345

    .line 807
    .line 808
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 809
    .line 810
    .line 811
    move-result-object v4

    .line 812
    check-cast v4, Ljava/lang/String;

    .line 813
    .line 814
    iget-object v7, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 815
    .line 816
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 817
    .line 818
    .line 819
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 820
    .line 821
    .line 822
    iget-object v7, v7, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 823
    .line 824
    check-cast v7, Landroid/util/ArrayMap;

    .line 825
    .line 826
    invoke-virtual {v7, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 827
    .line 828
    .line 829
    move-result-object v7

    .line 830
    check-cast v7, Ljava/util/Map;

    .line 831
    .line 832
    if-eqz v7, :cond_321

    .line 833
    .line 834
    invoke-interface {v7, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 835
    .line 836
    .line 837
    goto :goto_321

    .line 838
    :cond_345
    iget-object v1, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 839
    .line 840
    invoke-virtual {v1, v6}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->rebuildCacheForPrefix(Ljava/lang/String;)V

    .line 841
    .line 842
    .line 843
    :cond_34a
    iget-object v1, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 844
    .line 845
    if-eqz v1, :cond_36c

    .line 846
    .line 847
    new-instance v1, Landroid/util/ArraySet;

    .line 848
    .line 849
    check-cast v8, Landroid/util/ArrayMap;

    .line 850
    .line 851
    invoke-virtual {v8}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 852
    .line 853
    .line 854
    move-result-object v4

    .line 855
    invoke-direct {v1, v4}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 856
    .line 857
    .line 858
    move-object/from16 v4, p4

    .line 859
    .line 860
    invoke-static {v6, v4, v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->rewriteVisibilityConfigs(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)Ljava/util/List;

    .line 861
    .line 862
    .line 863
    move-result-object v4

    .line 864
    invoke-virtual {v1, v9}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 865
    .line 866
    .line 867
    iget-object v7, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 868
    .line 869
    invoke-virtual {v7, v1, v3}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->removeVisibility(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 870
    .line 871
    .line 872
    iget-object v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 873
    .line 874
    invoke-virtual {v0, v4, v3}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->setVisibility(Ljava/util/List;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 875
    .line 876
    .line 877
    :cond_36c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 878
    .line 879
    .line 880
    move-result-wide v0

    .line 881
    if-eqz v2, :cond_376

    .line 882
    .line 883
    sub-long/2addr v0, v10

    .line 884
    long-to-int v0, v0

    .line 885
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mVisibilitySettingLatencyMillis:I

    .line 886
    .line 887
    :cond_376
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 888
    .line 889
    .line 890
    move-result-wide v0

    .line 891
    invoke-static {v5, v6}, Lcom/android/server/appsearch/external/localstorage/converter/SetSchemaResponseToProtoConverter;->toSetSchemaResponse(Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;Ljava/lang/String;)Landroid/app/appsearch/SetSchemaResponse;

    .line 892
    .line 893
    .line 894
    move-result-object v3

    .line 895
    invoke-static {v3}, Landroid/app/appsearch/InternalSetSchemaResponse;->newSuccessfulSetSchemaResponse(Landroid/app/appsearch/SetSchemaResponse;)Landroid/app/appsearch/InternalSetSchemaResponse;

    .line 896
    .line 897
    .line 898
    move-result-object v3

    .line 899
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 900
    .line 901
    .line 902
    move-result-wide v6

    .line 903
    if-eqz v2, :cond_38c

    .line 904
    .line 905
    sub-long/2addr v6, v0

    .line 906
    long-to-int v0, v6

    .line 907
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mConvertToResponseLatencyMillis:I

    .line 908
    .line 909
    :cond_38c
    new-instance v0, Landroid/util/Pair;

    .line 910
    .line 911
    invoke-direct {v0, v3, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 912
    .line 913
    .line 914
    return-object v0

    .line 915
    :goto_392
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getDeletedSchemaTypesCount()I

    .line 916
    .line 917
    .line 918
    move-result v2

    .line 919
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getIncompatibleSchemaTypesCount()I

    .line 920
    .line 921
    .line 922
    move-result v3

    .line 923
    if-gtz v2, :cond_3a1

    .line 924
    .line 925
    if-lez v3, :cond_39f

    .line 926
    .line 927
    goto :goto_3a1

    .line 928
    :cond_39f
    move v8, v7

    .line 929
    goto :goto_3a3

    .line 930
    :cond_3a1
    :goto_3a1
    move/from16 v8, p2

    .line 931
    .line 932
    :goto_3a3
    if-eqz v10, :cond_3d5

    .line 933
    .line 934
    if-nez v1, :cond_3d5

    .line 935
    .line 936
    if-eqz v8, :cond_3d5

    .line 937
    .line 938
    invoke-static {v5, v6}, Lcom/android/server/appsearch/external/localstorage/converter/SetSchemaResponseToProtoConverter;->toSetSchemaResponse(Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;Ljava/lang/String;)Landroid/app/appsearch/SetSchemaResponse;

    .line 939
    .line 940
    .line 941
    move-result-object v0

    .line 942
    new-instance v1, Ljava/lang/StringBuilder;

    .line 943
    .line 944
    const-string v2, "Schema is incompatible.\n  Deleted types: "

    .line 945
    .line 946
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 947
    .line 948
    .line 949
    invoke-virtual {v0}, Landroid/app/appsearch/SetSchemaResponse;->getDeletedTypes()Ljava/util/Set;

    .line 950
    .line 951
    .line 952
    move-result-object v2

    .line 953
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 954
    .line 955
    .line 956
    const-string v2, "\n  Incompatible types: "

    .line 957
    .line 958
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 959
    .line 960
    .line 961
    invoke-virtual {v0}, Landroid/app/appsearch/SetSchemaResponse;->getIncompatibleTypes()Ljava/util/Set;

    .line 962
    .line 963
    .line 964
    move-result-object v2

    .line 965
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 966
    .line 967
    .line 968
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 969
    .line 970
    .line 971
    move-result-object v1

    .line 972
    new-instance v2, Landroid/util/Pair;

    .line 973
    .line 974
    invoke-static {v0, v1}, Landroid/app/appsearch/InternalSetSchemaResponse;->newFailedSetSchemaResponse(Landroid/app/appsearch/SetSchemaResponse;Ljava/lang/String;)Landroid/app/appsearch/InternalSetSchemaResponse;

    .line 975
    .line 976
    .line 977
    move-result-object v0

    .line 978
    invoke-direct {v2, v0, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 979
    .line 980
    .line 981
    return-object v2

    .line 982
    :cond_3d5
    throw v0
.end method

.method public final doSetSchemaWithChangeNotificationLocked(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;
    .registers 30

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    move-object/from16 v3, p2

    .line 6
    .line 7
    move-object/from16 v7, p8

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v4

    .line 13
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;

    .line 14
    .line 15
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    move-object/from16 v8, p9

    .line 19
    .line 20
    invoke-virtual {v0, v2, v3, v1, v8}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getSchema(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/GetSchemaResponse;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 25
    .line 26
    .line 27
    move-result-wide v9

    .line 28
    const/4 v11, 0x1

    .line 29
    if-eqz v7, :cond_24

    .line 30
    .line 31
    iput-boolean v11, v7, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mIsPackageObserved:Z

    .line 32
    .line 33
    sub-long/2addr v9, v4

    .line 34
    long-to-int v4, v9

    .line 35
    iput v4, v7, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mGetOldSchemaLatencyMillis:I

    .line 36
    .line 37
    :cond_24
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 38
    .line 39
    .line 40
    move-result-wide v9

    .line 41
    invoke-virtual {v1}, Landroid/app/appsearch/GetSchemaResponse;->getSchemas()Ljava/util/Set;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    new-instance v12, Landroid/util/ArrayMap;

    .line 46
    .line 47
    invoke-interface {v1}, Ljava/util/Set;->size()I

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    invoke-direct {v12, v4}, Landroid/util/ArrayMap;-><init>(I)V

    .line 52
    .line 53
    .line 54
    new-instance v13, Landroid/util/ArrayMap;

    .line 55
    .line 56
    invoke-interface {v1}, Ljava/util/Set;->size()I

    .line 57
    .line 58
    .line 59
    move-result v4

    .line 60
    invoke-direct {v13, v4}, Landroid/util/ArrayMap;-><init>(I)V

    .line 61
    .line 62
    .line 63
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 64
    .line 65
    .line 66
    move-result-object v14

    .line 67
    :goto_42
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    .line 68
    .line 69
    .line 70
    move-result v1

    .line 71
    if-eqz v1, :cond_67

    .line 72
    .line 73
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    check-cast v1, Landroid/app/appsearch/AppSearchSchema;

    .line 78
    .line 79
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchSchema;->getSchemaType()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    invoke-virtual {v12, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    iget-object v1, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 87
    .line 88
    iget-object v5, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 89
    .line 90
    iget-object v6, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 91
    .line 92
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->getObserversForSchemaType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Ljava/util/Set;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    invoke-virtual {v13, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-object/from16 v2, p1

    .line 100
    .line 101
    move-object/from16 v3, p2

    .line 102
    .line 103
    goto :goto_42

    .line 104
    :cond_67
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 105
    .line 106
    .line 107
    move-result-wide v1

    .line 108
    sub-long/2addr v1, v9

    .line 109
    long-to-int v9, v1

    .line 110
    invoke-virtual/range {p0 .. p9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->doSetSchemaNoChangeNotificationLocked(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/util/Pair;

    .line 111
    .line 112
    .line 113
    move-result-object v1

    .line 114
    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 115
    .line 116
    move-object v8, v1

    .line 117
    check-cast v8, Landroid/app/appsearch/InternalSetSchemaResponse;

    .line 118
    .line 119
    invoke-virtual {v8}, Landroid/app/appsearch/InternalSetSchemaResponse;->isSuccess()Z

    .line 120
    .line 121
    .line 122
    move-result v1

    .line 123
    if-nez v1, :cond_7e

    .line 124
    .line 125
    goto/16 :goto_19c

    .line 126
    .line 127
    :cond_7e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 128
    .line 129
    .line 130
    move-result-wide v14

    .line 131
    new-instance v10, Landroid/util/ArrayMap;

    .line 132
    .line 133
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    .line 134
    .line 135
    .line 136
    move-result v1

    .line 137
    invoke-direct {v10, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 138
    .line 139
    .line 140
    new-instance v1, Landroid/util/ArrayMap;

    .line 141
    .line 142
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    .line 143
    .line 144
    .line 145
    move-result v2

    .line 146
    invoke-direct {v1, v2}, Landroid/util/ArrayMap;-><init>(I)V

    .line 147
    .line 148
    .line 149
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 150
    .line 151
    .line 152
    move-result-object v16

    .line 153
    :goto_98
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    .line 154
    .line 155
    .line 156
    move-result v2

    .line 157
    if-eqz v2, :cond_c1

    .line 158
    .line 159
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v2

    .line 163
    check-cast v2, Landroid/app/appsearch/AppSearchSchema;

    .line 164
    .line 165
    invoke-virtual {v2}, Landroid/app/appsearch/AppSearchSchema;->getSchemaType()Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v4

    .line 169
    invoke-virtual {v10, v4, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    .line 171
    .line 172
    move-object v2, v1

    .line 173
    iget-object v1, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 174
    .line 175
    iget-object v5, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 176
    .line 177
    iget-object v6, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 178
    .line 179
    move-object/from16 v3, p2

    .line 180
    .line 181
    move-object v11, v2

    .line 182
    move-object/from16 v2, p1

    .line 183
    .line 184
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->getObserversForSchemaType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Ljava/util/Set;

    .line 185
    .line 186
    .line 187
    move-result-object v1

    .line 188
    invoke-virtual {v11, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-object v1, v11

    .line 192
    const/4 v11, 0x1

    .line 193
    goto :goto_98

    .line 194
    :cond_c1
    move-object/from16 v2, p1

    .line 195
    .line 196
    move-object/from16 v3, p2

    .line 197
    .line 198
    move-object v11, v1

    .line 199
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 200
    .line 201
    .line 202
    move-result-wide v4

    .line 203
    if-eqz v7, :cond_d1

    .line 204
    .line 205
    sub-long/2addr v4, v14

    .line 206
    long-to-int v1, v4

    .line 207
    add-int/2addr v9, v1

    .line 208
    iput v9, v7, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mGetObserverLatencyMillis:I

    .line 209
    .line 210
    :cond_d1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 211
    .line 212
    .line 213
    move-result-wide v4

    .line 214
    new-instance v1, Landroid/util/ArraySet;

    .line 215
    .line 216
    invoke-virtual {v12}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 217
    .line 218
    .line 219
    move-result-object v6

    .line 220
    invoke-direct {v1, v6}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v10}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 224
    .line 225
    .line 226
    move-result-object v6

    .line 227
    invoke-virtual {v1, v6}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 228
    .line 229
    .line 230
    invoke-virtual {v1}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 231
    .line 232
    .line 233
    move-result-object v1

    .line 234
    :goto_e9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 235
    .line 236
    .line 237
    move-result v6

    .line 238
    if-eqz v6, :cond_18f

    .line 239
    .line 240
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 241
    .line 242
    .line 243
    move-result-object v6

    .line 244
    check-cast v6, Ljava/lang/String;

    .line 245
    .line 246
    invoke-virtual {v12, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    .line 248
    .line 249
    move-result-object v9

    .line 250
    check-cast v9, Landroid/app/appsearch/AppSearchSchema;

    .line 251
    .line 252
    invoke-virtual {v10, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    move-result-object v14

    .line 256
    check-cast v14, Landroid/app/appsearch/AppSearchSchema;

    .line 257
    .line 258
    if-eqz v9, :cond_106

    .line 259
    .line 260
    const/16 v16, 0x1

    .line 261
    .line 262
    goto :goto_108

    .line 263
    :cond_106
    const/16 v16, 0x0

    .line 264
    .line 265
    :goto_108
    if-eqz v14, :cond_10d

    .line 266
    .line 267
    const/16 v17, 0x1

    .line 268
    .line 269
    goto :goto_10f

    .line 270
    :cond_10d
    const/16 v17, 0x0

    .line 271
    .line 272
    :goto_10f
    if-nez v16, :cond_114

    .line 273
    .line 274
    if-nez v17, :cond_114

    .line 275
    .line 276
    goto :goto_e9

    .line 277
    :cond_114
    if-eqz v9, :cond_11e

    .line 278
    .line 279
    invoke-virtual {v9, v14}, Landroid/app/appsearch/AppSearchSchema;->equals(Ljava/lang/Object;)Z

    .line 280
    .line 281
    .line 282
    move-result v9

    .line 283
    if-eqz v9, :cond_11e

    .line 284
    .line 285
    const/4 v9, 0x0

    .line 286
    goto :goto_11f

    .line 287
    :cond_11e
    const/4 v9, 0x1

    .line 288
    :goto_11f
    invoke-virtual {v13, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    .line 290
    .line 291
    move-result-object v14

    .line 292
    check-cast v14, Ljava/util/Set;

    .line 293
    .line 294
    invoke-virtual {v11, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    .line 296
    .line 297
    move-result-object v18

    .line 298
    move-object/from16 v15, v18

    .line 299
    .line 300
    check-cast v15, Ljava/util/Set;

    .line 301
    .line 302
    move-object/from16 p4, v1

    .line 303
    .line 304
    new-instance v1, Landroid/util/ArraySet;

    .line 305
    .line 306
    invoke-direct {v1, v14}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 307
    .line 308
    .line 309
    if-eqz v15, :cond_139

    .line 310
    .line 311
    invoke-virtual {v1, v15}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 312
    .line 313
    .line 314
    :cond_139
    invoke-virtual {v1}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 315
    .line 316
    .line 317
    move-result-object v1

    .line 318
    :goto_13d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 319
    .line 320
    .line 321
    move-result v18

    .line 322
    if-eqz v18, :cond_18b

    .line 323
    .line 324
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 325
    .line 326
    .line 327
    move-result-object v18

    .line 328
    move-object/from16 p5, v1

    .line 329
    .line 330
    move-object/from16 v1, v18

    .line 331
    .line 332
    check-cast v1, Ljava/lang/String;

    .line 333
    .line 334
    if-eqz v16, :cond_15a

    .line 335
    .line 336
    if-eqz v14, :cond_15a

    .line 337
    .line 338
    invoke-interface {v14, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 339
    .line 340
    .line 341
    move-result v18

    .line 342
    if-eqz v18, :cond_15a

    .line 343
    .line 344
    const/16 v18, 0x1

    .line 345
    .line 346
    goto :goto_15c

    .line 347
    :cond_15a
    const/16 v18, 0x0

    .line 348
    .line 349
    :goto_15c
    if-eqz v17, :cond_169

    .line 350
    .line 351
    if-eqz v15, :cond_169

    .line 352
    .line 353
    invoke-interface {v15, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 354
    .line 355
    .line 356
    move-result v19

    .line 357
    if-eqz v19, :cond_169

    .line 358
    .line 359
    const/16 v19, 0x1

    .line 360
    .line 361
    goto :goto_16b

    .line 362
    :cond_169
    const/16 v19, 0x0

    .line 363
    .line 364
    :goto_16b
    if-eqz v18, :cond_174

    .line 365
    .line 366
    if-eqz v19, :cond_174

    .line 367
    .line 368
    if-eqz v9, :cond_174

    .line 369
    .line 370
    :goto_171
    move-wide/from16 p6, v4

    .line 371
    .line 372
    goto :goto_17e

    .line 373
    :cond_174
    if-nez v18, :cond_179

    .line 374
    .line 375
    if-eqz v19, :cond_179

    .line 376
    .line 377
    goto :goto_171

    .line 378
    :cond_179
    if-eqz v18, :cond_184

    .line 379
    .line 380
    if-nez v19, :cond_184

    .line 381
    .line 382
    goto :goto_171

    .line 383
    :goto_17e
    iget-object v4, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 384
    .line 385
    invoke-virtual {v4, v1, v2, v3, v6}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->onSchemaChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 386
    .line 387
    .line 388
    goto :goto_186

    .line 389
    :cond_184
    move-wide/from16 p6, v4

    .line 390
    .line 391
    :goto_186
    move-object/from16 v1, p5

    .line 392
    .line 393
    move-wide/from16 v4, p6

    .line 394
    .line 395
    goto :goto_13d

    .line 396
    :cond_18b
    move-object/from16 v1, p4

    .line 397
    .line 398
    goto/16 :goto_e9

    .line 399
    .line 400
    :cond_18f
    move-wide/from16 p6, v4

    .line 401
    .line 402
    if-eqz v7, :cond_19c

    .line 403
    .line 404
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 405
    .line 406
    .line 407
    move-result-wide v0

    .line 408
    sub-long v0, v0, p6

    .line 409
    .line 410
    long-to-int v0, v0

    .line 411
    iput v0, v7, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mPreparingChangeNotificationLatencyMillis:I

    .line 412
    .line 413
    :cond_19c
    :goto_19c
    return-object v8
.end method

.method public final doSetSchemaWithChangeNotificationNoGetSchemaLocked(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;
    .registers 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v7, p8

    .line 4
    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v8

    .line 9
    iget-object v1, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 10
    .line 11
    invoke-static/range {p1 .. p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    invoke-virtual {v1, v2}, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->getSchemaMapForPrefix(Ljava/lang/String;)Ljava/util/Map;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    new-instance v10, Landroid/util/ArrayMap;

    .line 24
    .line 25
    invoke-interface {v1}, Ljava/util/Set;->size()I

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    invoke-direct {v10, v2}, Landroid/util/ArrayMap;-><init>(I)V

    .line 30
    .line 31
    .line 32
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 33
    .line 34
    .line 35
    move-result-object v11

    .line 36
    :goto_23
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-eqz v1, :cond_45

    .line 41
    .line 42
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    check-cast v1, Ljava/lang/String;

    .line 47
    .line 48
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    iget-object v1, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 53
    .line 54
    iget-object v5, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 55
    .line 56
    iget-object v6, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 57
    .line 58
    move-object/from16 v2, p1

    .line 59
    .line 60
    move-object/from16 v3, p2

    .line 61
    .line 62
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->getObserversForSchemaType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Ljava/util/Set;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-virtual {v10, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    goto :goto_23

    .line 70
    :cond_45
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 71
    .line 72
    .line 73
    move-result-wide v1

    .line 74
    sub-long/2addr v1, v8

    .line 75
    long-to-int v8, v1

    .line 76
    invoke-virtual/range {p0 .. p9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->doSetSchemaNoChangeNotificationLocked(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/util/Pair;

    .line 77
    .line 78
    .line 79
    move-result-object v9

    .line 80
    iget-object v1, v9, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 81
    .line 82
    check-cast v1, Landroid/app/appsearch/InternalSetSchemaResponse;

    .line 83
    .line 84
    invoke-virtual {v1}, Landroid/app/appsearch/InternalSetSchemaResponse;->isSuccess()Z

    .line 85
    .line 86
    .line 87
    move-result v1

    .line 88
    if-nez v1, :cond_5e

    .line 89
    .line 90
    iget-object v0, v9, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 91
    .line 92
    check-cast v0, Landroid/app/appsearch/InternalSetSchemaResponse;

    .line 93
    .line 94
    return-object v0

    .line 95
    :cond_5e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 96
    .line 97
    .line 98
    move-result-wide v11

    .line 99
    new-instance v13, Landroid/util/ArrayMap;

    .line 100
    .line 101
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    .line 102
    .line 103
    .line 104
    move-result v1

    .line 105
    invoke-direct {v13, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 106
    .line 107
    .line 108
    new-instance v14, Landroid/util/ArraySet;

    .line 109
    .line 110
    invoke-direct {v14}, Landroid/util/ArraySet;-><init>()V

    .line 111
    .line 112
    .line 113
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 114
    .line 115
    .line 116
    move-result-object v15

    .line 117
    :goto_74
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    .line 118
    .line 119
    .line 120
    move-result v1

    .line 121
    if-eqz v1, :cond_99

    .line 122
    .line 123
    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object v1

    .line 127
    check-cast v1, Landroid/app/appsearch/AppSearchSchema;

    .line 128
    .line 129
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchSchema;->getSchemaType()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v4

    .line 133
    invoke-virtual {v14, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    iget-object v1, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 137
    .line 138
    iget-object v5, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 139
    .line 140
    iget-object v6, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 141
    .line 142
    move-object/from16 v2, p1

    .line 143
    .line 144
    move-object/from16 v3, p2

    .line 145
    .line 146
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->getObserversForSchemaType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Ljava/util/Set;

    .line 147
    .line 148
    .line 149
    move-result-object v1

    .line 150
    invoke-virtual {v13, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    goto :goto_74

    .line 154
    :cond_99
    move-object/from16 v2, p1

    .line 155
    .line 156
    move-object/from16 v3, p2

    .line 157
    .line 158
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 159
    .line 160
    .line 161
    move-result-wide v4

    .line 162
    if-eqz v7, :cond_a8

    .line 163
    .line 164
    sub-long/2addr v4, v11

    .line 165
    long-to-int v1, v4

    .line 166
    add-int/2addr v8, v1

    .line 167
    iput v8, v7, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mGetObserverLatencyMillis:I

    .line 168
    .line 169
    :cond_a8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 170
    .line 171
    .line 172
    move-result-wide v4

    .line 173
    iget-object v1, v9, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 174
    .line 175
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 176
    .line 177
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getDeletedSchemaTypesList()Ljava/util/List;

    .line 178
    .line 179
    .line 180
    move-result-object v6

    .line 181
    const/4 v8, 0x0

    .line 182
    :goto_b5
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 183
    .line 184
    .line 185
    move-result v11

    .line 186
    if-ge v8, v11, :cond_ee

    .line 187
    .line 188
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object v11

    .line 192
    check-cast v11, Ljava/lang/String;

    .line 193
    .line 194
    invoke-static {v11}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v11

    .line 198
    invoke-virtual {v10, v11}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object v12

    .line 202
    check-cast v12, Ljava/util/Set;

    .line 203
    .line 204
    if-eqz v12, :cond_e7

    .line 205
    .line 206
    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 207
    .line 208
    .line 209
    move-result-object v12

    .line 210
    :goto_d1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 211
    .line 212
    .line 213
    move-result v15

    .line 214
    if-eqz v15, :cond_e7

    .line 215
    .line 216
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v15

    .line 220
    check-cast v15, Ljava/lang/String;

    .line 221
    .line 222
    move-object/from16 p3, v1

    .line 223
    .line 224
    iget-object v1, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 225
    .line 226
    invoke-virtual {v1, v15, v2, v3, v11}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->onSchemaChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    .line 228
    .line 229
    move-object/from16 v1, p3

    .line 230
    .line 231
    goto :goto_d1

    .line 232
    :cond_e7
    move-object/from16 p3, v1

    .line 233
    .line 234
    add-int/lit8 v8, v8, 0x1

    .line 235
    .line 236
    move-object/from16 v1, p3

    .line 237
    .line 238
    goto :goto_b5

    .line 239
    :cond_ee
    move-object/from16 p3, v1

    .line 240
    .line 241
    new-instance v1, Landroid/util/ArraySet;

    .line 242
    .line 243
    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    .line 244
    .line 245
    .line 246
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getNewSchemaTypesList()Ljava/util/List;

    .line 247
    .line 248
    .line 249
    move-result-object v6

    .line 250
    invoke-static {v6, v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->addUnprefixedTypeNames(Ljava/util/List;Ljava/util/Set;)V

    .line 251
    .line 252
    .line 253
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getIncompatibleSchemaTypesList()Ljava/util/List;

    .line 254
    .line 255
    .line 256
    move-result-object v6

    .line 257
    invoke-static {v6, v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->addUnprefixedTypeNames(Ljava/util/List;Ljava/util/Set;)V

    .line 258
    .line 259
    .line 260
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getFullyCompatibleChangedSchemaTypesList()Ljava/util/List;

    .line 261
    .line 262
    .line 263
    move-result-object v6

    .line 264
    invoke-static {v6, v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->addUnprefixedTypeNames(Ljava/util/List;Ljava/util/Set;)V

    .line 265
    .line 266
    .line 267
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getIndexIncompatibleChangedSchemaTypesList()Ljava/util/List;

    .line 268
    .line 269
    .line 270
    move-result-object v6

    .line 271
    invoke-static {v6, v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->addUnprefixedTypeNames(Ljava/util/List;Ljava/util/Set;)V

    .line 272
    .line 273
    .line 274
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getJoinIncompatibleChangedSchemaTypesList()Ljava/util/List;

    .line 275
    .line 276
    .line 277
    move-result-object v6

    .line 278
    invoke-static {v6, v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->addUnprefixedTypeNames(Ljava/util/List;Ljava/util/Set;)V

    .line 279
    .line 280
    .line 281
    invoke-virtual {v14}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 282
    .line 283
    .line 284
    move-result-object v6

    .line 285
    :goto_11c
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 286
    .line 287
    .line 288
    move-result v8

    .line 289
    if-eqz v8, :cond_184

    .line 290
    .line 291
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 292
    .line 293
    .line 294
    move-result-object v8

    .line 295
    check-cast v8, Ljava/lang/String;

    .line 296
    .line 297
    invoke-virtual {v10, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    .line 299
    .line 300
    move-result-object v11

    .line 301
    check-cast v11, Ljava/util/Set;

    .line 302
    .line 303
    invoke-virtual {v13, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    .line 305
    .line 306
    move-result-object v12

    .line 307
    check-cast v12, Ljava/util/Set;

    .line 308
    .line 309
    if-eqz v11, :cond_15f

    .line 310
    .line 311
    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 312
    .line 313
    .line 314
    move-result-object v14

    .line 315
    :goto_13a
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    .line 316
    .line 317
    .line 318
    move-result v15

    .line 319
    if-eqz v15, :cond_15f

    .line 320
    .line 321
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 322
    .line 323
    .line 324
    move-result-object v15

    .line 325
    check-cast v15, Ljava/lang/String;

    .line 326
    .line 327
    if-eqz v12, :cond_155

    .line 328
    .line 329
    invoke-interface {v12, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 330
    .line 331
    .line 332
    move-result v16

    .line 333
    if-eqz v16, :cond_155

    .line 334
    .line 335
    invoke-virtual {v1, v8}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 336
    .line 337
    .line 338
    move-result v16

    .line 339
    if-nez v16, :cond_155

    .line 340
    .line 341
    goto :goto_13a

    .line 342
    :cond_155
    move-object/from16 p3, v1

    .line 343
    .line 344
    iget-object v1, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 345
    .line 346
    invoke-virtual {v1, v15, v2, v3, v8}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->onSchemaChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    .line 348
    .line 349
    move-object/from16 v1, p3

    .line 350
    .line 351
    goto :goto_13a

    .line 352
    :cond_15f
    move-object/from16 p3, v1

    .line 353
    .line 354
    if-eqz v12, :cond_181

    .line 355
    .line 356
    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 357
    .line 358
    .line 359
    move-result-object v1

    .line 360
    :cond_167
    :goto_167
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 361
    .line 362
    .line 363
    move-result v12

    .line 364
    if-eqz v12, :cond_181

    .line 365
    .line 366
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 367
    .line 368
    .line 369
    move-result-object v12

    .line 370
    check-cast v12, Ljava/lang/String;

    .line 371
    .line 372
    if-eqz v11, :cond_17b

    .line 373
    .line 374
    invoke-interface {v11, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 375
    .line 376
    .line 377
    move-result v14

    .line 378
    if-nez v14, :cond_167

    .line 379
    .line 380
    :cond_17b
    iget-object v14, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 381
    .line 382
    invoke-virtual {v14, v12, v2, v3, v8}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->onSchemaChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    .line 384
    .line 385
    goto :goto_167

    .line 386
    :cond_181
    move-object/from16 v1, p3

    .line 387
    .line 388
    goto :goto_11c

    .line 389
    :cond_184
    if-eqz v7, :cond_18e

    .line 390
    .line 391
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 392
    .line 393
    .line 394
    move-result-wide v0

    .line 395
    sub-long/2addr v0, v4

    .line 396
    long-to-int v0, v0

    .line 397
    iput v0, v7, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mPreparingChangeNotificationLatencyMillis:I

    .line 398
    .line 399
    :cond_18e
    iget-object v0, v9, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 400
    .line 401
    check-cast v0, Landroid/app/appsearch/InternalSetSchemaResponse;

    .line 402
    .line 403
    return-object v0
.end method

.method public final enforceLimitConfigLocked(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 2
    .line 3
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getMaxDocumentSizeBytes()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x5

    .line 10
    if-gt p3, v0, :cond_55

    .line 11
    .line 12
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentLimiterLocked:Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;

    .line 13
    .line 14
    iget p2, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mPerPackageDocumentCountLimit:I

    .line 15
    .line 16
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    iget p3, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 20
    .line 21
    iget v0, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentLimitStartThreshold:I

    .line 22
    .line 23
    if-ge p3, v0, :cond_19

    .line 24
    .line 25
    goto :goto_33

    .line 26
    :cond_19
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentCountMap:Ljava/util/Map;

    .line 27
    .line 28
    const/4 p3, 0x0

    .line 29
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 30
    .line 31
    .line 32
    move-result-object p3

    .line 33
    check-cast p0, Landroid/util/ArrayMap;

    .line 34
    .line 35
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    if-eqz p0, :cond_29

    .line 40
    .line 41
    move-object p3, p0

    .line 42
    :cond_29
    check-cast p3, Ljava/lang/Integer;

    .line 43
    .line 44
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 45
    .line 46
    .line 47
    move-result p0

    .line 48
    add-int/lit8 p0, p0, 0x1

    .line 49
    .line 50
    if-gt p0, p2, :cond_34

    .line 51
    .line 52
    :goto_33
    return-void

    .line 53
    :cond_34
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 54
    .line 55
    new-instance p3, Ljava/lang/StringBuilder;

    .line 56
    .line 57
    const-string v0, "Package \""

    .line 58
    .line 59
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string p1, "\" exceeded limit of "

    .line 66
    .line 67
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    const-string p1, " documents. Some documents must be removed to index additional ones."

    .line 74
    .line 75
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-direct {p0, v1, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 83
    .line 84
    .line 85
    throw p0

    .line 86
    :cond_55
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 87
    .line 88
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 89
    .line 90
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 91
    .line 92
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getMaxDocumentSizeBytes()I

    .line 93
    .line 94
    .line 95
    move-result p0

    .line 96
    new-instance v2, Ljava/lang/StringBuilder;

    .line 97
    .line 98
    const-string v3, "Document \""

    .line 99
    .line 100
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    .line 105
    .line 106
    const-string p2, "\" for package \""

    .line 107
    .line 108
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    const-string p1, "\" serialized to "

    .line 115
    .line 116
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    const-string p1, " bytes, which exceeds limit of "

    .line 123
    .line 124
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    const-string p0, " bytes"

    .line 131
    .line 132
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    .line 134
    .line 135
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    invoke-direct {v0, v1, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 140
    .line 141
    .line 142
    throw v0
.end method

.method public final getAndResetNeedPersistToDisk()Z
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    .line 3
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Ljava/lang/Boolean;

    .line 10
    .line 11
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0
.end method

.method public final getBlobStorageInfoForPrefix(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;Ljava/lang/String;Landroid/app/appsearch/StorageInfo$Builder;)V
    .registers 14

    .line 1
    new-instance v0, Landroid/util/ArraySet;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getNamespaceBlobStorageInfoList()Ljava/util/List;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const/4 v2, 0x0

    .line 11
    move v3, v2

    .line 12
    :goto_b
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 13
    .line 14
    .line 15
    move-result v4

    .line 16
    if-ge v3, v4, :cond_27

    .line 17
    .line 18
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    check-cast v4, Lcom/android/server/appsearch/icing/proto/NamespaceBlobStorageInfoProto;

    .line 23
    .line 24
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/NamespaceBlobStorageInfoProto;->getNamespace()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    invoke-virtual {v4, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    if-eqz v5, :cond_24

    .line 33
    .line 34
    invoke-virtual {v0, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    :cond_24
    add-int/lit8 v3, v3, 0x1

    .line 38
    .line 39
    goto :goto_b

    .line 40
    :cond_27
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getNamespaceBlobStorageInfoCount()I

    .line 41
    .line 42
    .line 43
    move-result p2

    .line 44
    if-nez p2, :cond_2e

    .line 45
    .line 46
    return-void

    .line 47
    :cond_2e
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getNamespaceBlobStorageInfoList()Ljava/util/List;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    const-wide/16 v3, 0x0

    .line 52
    .line 53
    move p2, v2

    .line 54
    move v1, p2

    .line 55
    :goto_36
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 56
    .line 57
    .line 58
    move-result v5

    .line 59
    if-ge p2, v5, :cond_74

    .line 60
    .line 61
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v5

    .line 65
    check-cast v5, Lcom/android/server/appsearch/icing/proto/NamespaceBlobStorageInfoProto;

    .line 66
    .line 67
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/NamespaceBlobStorageInfoProto;->getNamespace()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v6

    .line 71
    invoke-virtual {v0, v6}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result v6

    .line 75
    if-eqz v6, :cond_71

    .line 76
    .line 77
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/NamespaceBlobStorageInfoProto;->getBlobFileNamesList()Ljava/util/List;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    move v6, v2

    .line 82
    :goto_51
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 83
    .line 84
    .line 85
    move-result v7

    .line 86
    if-ge v6, v7, :cond_6c

    .line 87
    .line 88
    new-instance v7, Ljava/io/File;

    .line 89
    .line 90
    iget-object v8, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 91
    .line 92
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v9

    .line 96
    check-cast v9, Ljava/lang/String;

    .line 97
    .line 98
    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {v7}, Ljava/io/File;->length()J

    .line 102
    .line 103
    .line 104
    move-result-wide v7

    .line 105
    add-long/2addr v3, v7

    .line 106
    add-int/lit8 v6, v6, 0x1

    .line 107
    .line 108
    goto :goto_51

    .line 109
    :cond_6c
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 110
    .line 111
    .line 112
    move-result v5

    .line 113
    add-int/2addr v1, v5

    .line 114
    :cond_71
    add-int/lit8 p2, p2, 0x1

    .line 115
    .line 116
    goto :goto_36

    .line 117
    :cond_74
    invoke-virtual {p3, v1}, Landroid/app/appsearch/StorageInfo$Builder;->setBlobsCount(I)Landroid/app/appsearch/StorageInfo$Builder;

    .line 118
    .line 119
    .line 120
    move-result-object p0

    .line 121
    invoke-virtual {p0, v3, v4}, Landroid/app/appsearch/StorageInfo$Builder;->setBlobsSizeBytes(J)Landroid/app/appsearch/StorageInfo$Builder;

    .line 122
    .line 123
    .line 124
    return-void
.end method

.method public final getDocument(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument;
    .registers 14

    .line 1
    const-string v0, "VS#Pkg"

    .line 2
    .line 3
    const-string v1, "VS#Db"

    .line 4
    .line 5
    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 6
    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 8
    .line 9
    .line 10
    move-result-wide v4

    .line 11
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 12
    .line 13
    check-cast v2, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 14
    .line 15
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 20
    .line 21
    .line 22
    const/4 v11, 0x0

    .line 23
    :try_start_16
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 24
    .line 25
    .line 26
    move-result-wide v6
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_55

    .line 27
    :try_start_1a
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getDocumentProtoByIdLocked(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;

    .line 39
    .line 40
    invoke-static {p1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefixesFromDocument(Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    invoke-static {v0, v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;

    .line 52
    .line 53
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 54
    .line 55
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 56
    .line 57
    invoke-static {p1, v0, v1, v2}, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->toGenericDocument(Lcom/android/server/appsearch/icing/proto/DocumentProtoOrBuilder;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)Landroid/app/appsearch/GenericDocument;

    .line 58
    .line 59
    .line 60
    move-result-object p1
    :try_end_3c
    .catchall {:try_start_1a .. :try_end_3c} :catchall_51

    .line 61
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 62
    .line 63
    .line 64
    move-result-wide v8

    .line 65
    const/4 v10, 0x7

    .line 66
    move-object v3, p0

    .line 67
    invoke-virtual/range {v3 .. v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 68
    .line 69
    .line 70
    iget-object p0, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 71
    .line 72
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 73
    .line 74
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 79
    .line 80
    .line 81
    return-object p1

    .line 82
    :catchall_51
    move-exception v0

    .line 83
    move-object v3, p0

    .line 84
    move-object p0, v0

    .line 85
    goto :goto_5a

    .line 86
    :catchall_55
    move-exception v0

    .line 87
    move-object v3, p0

    .line 88
    move-object p0, v0

    .line 89
    const-wide/16 v6, 0x0

    .line 90
    .line 91
    :goto_5a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 92
    .line 93
    .line 94
    move-result-wide v8

    .line 95
    const/4 v10, 0x7

    .line 96
    invoke-virtual/range {v3 .. v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 97
    .line 98
    .line 99
    iget-object p1, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 100
    .line 101
    check-cast p1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 102
    .line 103
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 108
    .line 109
    .line 110
    throw p0
.end method

.method public final getDocumentProtoByIdLocked(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/DocumentProto;
    .registers 7

    .line 1
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 2
    .line 3
    const-string v1, "VS#Pkg"

    .line 4
    .line 5
    const-string v2, "VS#Db"

    .line 6
    .line 7
    invoke-static {v1, v2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    const-string v4, ""

    .line 12
    .line 13
    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    const/4 v4, 0x0

    .line 18
    invoke-static {v1, v2, v3, v0, v4}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->createGetResultSpecProto(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;)Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-static {}, Landroid/app/appsearch/util/LogUtil;->isPiiTraceEnabled()Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    const-string v2, "AppSearchImpl"

    .line 27
    .line 28
    if-eqz v1, :cond_3e

    .line 29
    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    const-string v4, ", "

    .line 39
    .line 40
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    const-string v4, ","

    .line 47
    .line 48
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v1

    .line 58
    const-string v4, "getDocument, request"

    .line 59
    .line 60
    invoke-static {v2, v4, v1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    :cond_3e
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 64
    .line 65
    invoke-interface {p0, v3, p1, v0}, Lcom/google/android/icing/IcingSearchEngineInterface;->get(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    const-string p1, "getDocument, response"

    .line 70
    .line 71
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-static {v2, p1, v0, p0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-static {p1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getDocument()Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    return-object p0
.end method

.method public final getNamespaces(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Ljava/util/List;
    .registers 14

    .line 1
    const-string v0, "AppSearchImpl"

    .line 2
    .line 3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 4
    .line 5
    .line 6
    move-result-wide v2

    .line 7
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 8
    .line 9
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 16
    .line 17
    .line 18
    :try_start_11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 19
    .line 20
    .line 21
    move-result-wide v4
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_95

    .line 22
    :try_start_15
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 23
    .line 24
    invoke-virtual {p3, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 29
    .line 30
    iget v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 31
    .line 32
    invoke-virtual {v1, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 36
    .line 37
    .line 38
    const-string v1, "getAllNamespaces, request"

    .line 39
    .line 40
    invoke-static {v0, v1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 44
    .line 45
    invoke-interface {v1}, Lcom/google/android/icing/IcingSearchEngineInterface;->getAllNamespaces()Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->getGetVmLatencyMs()I

    .line 50
    .line 51
    .line 52
    move-result v6

    .line 53
    invoke-virtual {p3, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 54
    .line 55
    .line 56
    const-string v6, "getAllNamespaces, response"

    .line 57
    .line 58
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->getNamespacesCount()I

    .line 59
    .line 60
    .line 61
    move-result v7

    .line 62
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 63
    .line 64
    .line 65
    move-result-object v7

    .line 66
    invoke-static {v0, v6, v7, v1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 74
    .line 75
    .line 76
    invoke-static {p1, p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    new-instance p2, Ljava/util/ArrayList;

    .line 81
    .line 82
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 83
    .line 84
    .line 85
    const/4 v0, 0x0

    .line 86
    :goto_55
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->getNamespacesCount()I

    .line 87
    .line 88
    .line 89
    move-result v6
    :try_end_59
    .catchall {:try_start_15 .. :try_end_59} :catchall_90

    .line 90
    if-ge v0, v6, :cond_79

    .line 91
    .line 92
    :try_start_5b
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->getNamespaces(I)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v6

    .line 96
    invoke-virtual {v6, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 97
    .line 98
    .line 99
    move-result v7

    .line 100
    if-eqz v7, :cond_76

    .line 101
    .line 102
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 103
    .line 104
    .line 105
    move-result v7

    .line 106
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v6

    .line 110
    invoke-interface {p2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_70
    .catchall {:try_start_5b .. :try_end_70} :catchall_71

    .line 111
    .line 112
    .line 113
    goto :goto_76

    .line 114
    :catchall_71
    move-exception v0

    .line 115
    move-object p1, v0

    .line 116
    move-object v1, p0

    .line 117
    move-object v9, p3

    .line 118
    goto :goto_9b

    .line 119
    :cond_76
    :goto_76
    add-int/lit8 v0, v0, 0x1

    .line 120
    .line 121
    goto :goto_55

    .line 122
    :cond_79
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 123
    .line 124
    .line 125
    move-result-wide v6

    .line 126
    const/16 v8, 0x13

    .line 127
    .line 128
    move-object v1, p0

    .line 129
    move-object v9, p3

    .line 130
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 131
    .line 132
    .line 133
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 134
    .line 135
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 136
    .line 137
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 142
    .line 143
    .line 144
    return-object p2

    .line 145
    :catchall_90
    move-exception v0

    .line 146
    move-object v1, p0

    .line 147
    move-object v9, p3

    .line 148
    move-object p1, v0

    .line 149
    goto :goto_9b

    .line 150
    :catchall_95
    move-exception v0

    .line 151
    move-object v1, p0

    .line 152
    move-object v9, p3

    .line 153
    move-object p1, v0

    .line 154
    const-wide/16 v4, 0x0

    .line 155
    .line 156
    :goto_9b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 157
    .line 158
    .line 159
    move-result-wide v6

    .line 160
    const/16 v8, 0x13

    .line 161
    .line 162
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 163
    .line 164
    .line 165
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 166
    .line 167
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 168
    .line 169
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 170
    .line 171
    .line 172
    move-result-object p0

    .line 173
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 174
    .line 175
    .line 176
    throw p1
.end method

.method public final getNextPage(Ljava/lang/String;JLcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;
    .registers 22

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-wide/from16 v8, p2

    .line 4
    .line 5
    move-object/from16 v6, p4

    .line 6
    .line 7
    move-object/from16 v7, p5

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v10

    .line 13
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 14
    .line 15
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 22
    .line 23
    .line 24
    const-wide/16 v12, 0x0

    .line 25
    .line 26
    :try_start_19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 27
    .line 28
    .line 29
    move-result-wide v14
    :try_end_1d
    .catchall {:try_start_19 .. :try_end_1d} :catchall_169

    .line 30
    :try_start_1d
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 31
    .line 32
    .line 33
    if-eqz v7, :cond_36

    .line 34
    .line 35
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 36
    .line 37
    invoke-virtual {v7, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 42
    .line 43
    iget v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 44
    .line 45
    invoke-virtual {v0, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 46
    .line 47
    .line 48
    goto :goto_36

    .line 49
    :catchall_30
    move-exception v0

    .line 50
    move-wide v2, v10

    .line 51
    move-wide v4, v14

    .line 52
    move-object v10, v6

    .line 53
    goto/16 :goto_16d

    .line 54
    .line 55
    :cond_36
    :goto_36
    if-eqz v6, :cond_56

    .line 56
    .line 57
    sub-long v2, v14, v10

    .line 58
    .line 59
    long-to-int v0, v2

    .line 60
    invoke-virtual {v6, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 65
    .line 66
    iget-boolean v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 67
    .line 68
    invoke-virtual {v0, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 73
    .line 74
    iget v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 75
    .line 76
    invoke-virtual {v0, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 81
    .line 82
    iget v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 83
    .line 84
    invoke-virtual {v0, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 85
    .line 86
    .line 87
    :cond_56
    const-string v0, "AppSearchImpl"

    .line 88
    .line 89
    const-string v2, "getNextPage, request"

    .line 90
    .line 91
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 92
    .line 93
    .line 94
    move-result-object v3

    .line 95
    invoke-static {v0, v2, v3}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual/range {p0 .. p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkNextPageToken(Ljava/lang/String;J)V

    .line 99
    .line 100
    .line 101
    cmp-long v0, v8, v12

    .line 102
    .line 103
    if-eqz v0, :cond_6f

    .line 104
    .line 105
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 106
    .line 107
    invoke-interface {v2, v8, v9}, Lcom/google/android/icing/IcingSearchEngineInterface;->getNextPage(J)Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 108
    .line 109
    .line 110
    move-result-object v2

    .line 111
    goto :goto_95

    .line 112
    :cond_6f
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 113
    .line 114
    .line 115
    move-result-object v2

    .line 116
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StatusProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;

    .line 117
    .line 118
    .line 119
    move-result-object v3

    .line 120
    sget-object v4, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->OK:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 121
    .line 122
    invoke-virtual {v3, v4}, Lcom/android/server/appsearch/icing/proto/StatusProto$Builder;->setCode$1(Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 126
    .line 127
    .line 128
    move-result-object v3

    .line 129
    check-cast v3, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 130
    .line 131
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 135
    .line 136
    .line 137
    iget-object v3, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 138
    .line 139
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 140
    .line 141
    invoke-static {v3, v12, v13}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->-$$Nest$msetNextPageToken(Lcom/android/server/appsearch/icing/proto/SearchResultProto;J)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 145
    .line 146
    .line 147
    move-result-object v2

    .line 148
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 149
    .line 150
    :goto_95
    if-eqz v7, :cond_9e

    .line 151
    .line 152
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getGetVmLatencyMs()I

    .line 153
    .line 154
    .line 155
    move-result v3

    .line 156
    invoke-virtual {v7, v3}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 157
    .line 158
    .line 159
    :cond_9e
    const-string v3, "AppSearchImpl"

    .line 160
    .line 161
    const-string v4, "getNextPage, response"

    .line 162
    .line 163
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 164
    .line 165
    .line 166
    move-result v5

    .line 167
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 168
    .line 169
    .line 170
    move-result-object v5

    .line 171
    invoke-static {v3, v4, v5, v2}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 175
    .line 176
    .line 177
    move-result-object v3

    .line 178
    invoke-static {v3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getQueryStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 182
    .line 183
    .line 184
    move-result-object v3

    .line 185
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getRequestedPageSize()I

    .line 186
    .line 187
    .line 188
    move-result v3

    .line 189
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 190
    .line 191
    .line 192
    move-result v4
    :try_end_c0
    .catchall {:try_start_1d .. :try_end_c0} :catchall_30

    .line 193
    sub-int v4, v3, v4

    .line 194
    .line 195
    if-eqz v0, :cond_e9

    .line 196
    .line 197
    :try_start_c4
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 198
    .line 199
    .line 200
    move-result v3

    .line 201
    if-lez v3, :cond_e9

    .line 202
    .line 203
    if-lez v4, :cond_e9

    .line 204
    .line 205
    invoke-static {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder(Lcom/android/server/appsearch/icing/proto/SearchResultProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 206
    .line 207
    .line 208
    move-result-object v5

    .line 209
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getNextPageToken()J

    .line 210
    .line 211
    .line 212
    move-result-wide v2

    .line 213
    invoke-virtual/range {v1 .. v7}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->retrieveMoreResultsLocked(JILcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_d7
    .catchall {:try_start_c4 .. :try_end_d7} :catchall_e6

    .line 214
    .line 215
    .line 216
    move-object v3, v6

    .line 217
    :try_start_d8
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 218
    .line 219
    .line 220
    move-result-object v2

    .line 221
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 222
    .line 223
    goto :goto_ea

    .line 224
    :catchall_df
    move-exception v0

    .line 225
    :goto_e0
    move-wide v4, v10

    .line 226
    move-object v10, v3

    .line 227
    move-wide v2, v4

    .line 228
    move-wide v4, v14

    .line 229
    goto/16 :goto_16d

    .line 230
    .line 231
    :catchall_e6
    move-exception v0

    .line 232
    move-object v3, v6

    .line 233
    goto :goto_e0

    .line 234
    :cond_e9
    move-object v3, v6

    .line 235
    :goto_ea
    if-eqz v3, :cond_ff

    .line 236
    .line 237
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 238
    .line 239
    .line 240
    move-result-object v4

    .line 241
    invoke-static {v4}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->statusProtoToResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto;)I

    .line 242
    .line 243
    .line 244
    move-result v4

    .line 245
    iput v4, v3, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mStatusCode:I

    .line 246
    .line 247
    if-eqz v0, :cond_ff

    .line 248
    .line 249
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getQueryStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 250
    .line 251
    .line 252
    move-result-object v4

    .line 253
    invoke-static {v4, v3}, Lcom/android/server/appsearch/external/localstorage/AppSearchLoggerHelper;->copyNativeStats(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;)V

    .line 254
    .line 255
    .line 256
    :cond_ff
    if-eqz v0, :cond_127

    .line 257
    .line 258
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getNextPageToken()J

    .line 259
    .line 260
    .line 261
    move-result-wide v4

    .line 262
    cmp-long v0, v4, v12

    .line 263
    .line 264
    if-nez v0, :cond_127

    .line 265
    .line 266
    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 267
    .line 268
    monitor-enter v4
    :try_end_10c
    .catchall {:try_start_d8 .. :try_end_10c} :catchall_df

    .line 269
    :try_start_10c
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 270
    .line 271
    check-cast v0, Landroid/util/ArrayMap;

    .line 272
    .line 273
    move-object/from16 v5, p1

    .line 274
    .line 275
    invoke-virtual {v0, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-result-object v0

    .line 279
    check-cast v0, Ljava/util/Set;

    .line 280
    .line 281
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 285
    .line 286
    .line 287
    move-result-object v5

    .line 288
    invoke-interface {v0, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 289
    .line 290
    .line 291
    monitor-exit v4

    .line 292
    goto :goto_127

    .line 293
    :catchall_124
    move-exception v0

    .line 294
    monitor-exit v4
    :try_end_126
    .catchall {:try_start_10c .. :try_end_126} :catchall_124

    .line 295
    :try_start_126
    throw v0

    .line 296
    :cond_127
    :goto_127
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 297
    .line 298
    .line 299
    move-result-wide v4

    .line 300
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 301
    .line 302
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 303
    .line 304
    invoke-static {v2, v0, v6}, Lcom/android/server/appsearch/external/localstorage/converter/SearchResultToProtoConverter;->toSearchResultPage(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)Landroid/app/appsearch/SearchResultPage;

    .line 305
    .line 306
    .line 307
    move-result-object v0

    .line 308
    if-eqz v3, :cond_144

    .line 309
    .line 310
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 311
    .line 312
    .line 313
    move-result-wide v6

    .line 314
    sub-long/2addr v6, v4

    .line 315
    long-to-int v4, v6

    .line 316
    iput v4, v3, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mRewriteSearchResultLatencyMillis:I

    .line 317
    .line 318
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getGetVmLatencyMs()I

    .line 319
    .line 320
    .line 321
    move-result v2

    .line 322
    invoke-virtual {v3, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;
    :try_end_144
    .catchall {:try_start_126 .. :try_end_144} :catchall_df

    .line 323
    .line 324
    .line 325
    :cond_144
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 326
    .line 327
    .line 328
    move-result-wide v6

    .line 329
    const/16 v8, 0x14

    .line 330
    .line 331
    move-wide v4, v10

    .line 332
    move-object v10, v3

    .line 333
    move-wide v2, v4

    .line 334
    move-object/from16 v9, p5

    .line 335
    .line 336
    move-wide v4, v14

    .line 337
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 338
    .line 339
    .line 340
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 341
    .line 342
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 343
    .line 344
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 345
    .line 346
    .line 347
    move-result-object v1

    .line 348
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 349
    .line 350
    .line 351
    if-eqz v10, :cond_168

    .line 352
    .line 353
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 354
    .line 355
    .line 356
    move-result-wide v4

    .line 357
    sub-long/2addr v4, v2

    .line 358
    long-to-int v1, v4

    .line 359
    iput v1, v10, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mTotalLatencyMillis:I

    .line 360
    .line 361
    :cond_168
    return-object v0

    .line 362
    :catchall_169
    move-exception v0

    .line 363
    move-wide v2, v10

    .line 364
    move-object v10, v6

    .line 365
    move-wide v4, v12

    .line 366
    :goto_16d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 367
    .line 368
    .line 369
    move-result-wide v6

    .line 370
    const/16 v8, 0x14

    .line 371
    .line 372
    move-object/from16 v9, p5

    .line 373
    .line 374
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 375
    .line 376
    .line 377
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 378
    .line 379
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 380
    .line 381
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 382
    .line 383
    .line 384
    move-result-object v1

    .line 385
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 386
    .line 387
    .line 388
    if-eqz v10, :cond_18d

    .line 389
    .line 390
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 391
    .line 392
    .line 393
    move-result-wide v4

    .line 394
    sub-long/2addr v4, v2

    .line 395
    long-to-int v1, v4

    .line 396
    iput v1, v10, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mTotalLatencyMillis:I

    .line 397
    .line 398
    :cond_18d
    throw v0
.end method

.method public getOptimizeInfoResultLocked(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;
    .registers 5

    .line 1
    const-string v0, "getOptimizeInfo, request"

    .line 2
    .line 3
    const-string v1, "AppSearchImpl"

    .line 4
    .line 5
    invoke-static {v1, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 9
    .line 10
    invoke-interface {p0}, Lcom/google/android/icing/IcingSearchEngineInterface;->getOptimizeInfo()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    const-string v0, "getOptimizeInfo, response"

    .line 15
    .line 16
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-static {v1, v0, v2, p0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    if-eqz p1, :cond_1f

    .line 24
    .line 25
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getGetVmLatencyMs()I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    invoke-virtual {p1, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 30
    .line 31
    .line 32
    :cond_1f
    return-object p0
.end method

.method public final getPackageToDatabases()Ljava/util/Map;
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 10
    .line 11
    .line 12
    :try_start_b
    new-instance v0, Landroid/util/ArrayMap;

    .line 13
    .line 14
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 18
    .line 19
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 20
    .line 21
    check-cast v1, Landroid/util/ArrayMap;

    .line 22
    .line 23
    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    :goto_22
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-eqz v2, :cond_4d

    .line 40
    .line 41
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    check-cast v2, Ljava/lang/String;

    .line 46
    .line 47
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    check-cast v4, Ljava/util/Set;

    .line 56
    .line 57
    if-nez v4, :cond_45

    .line 58
    .line 59
    new-instance v4, Landroid/util/ArraySet;

    .line 60
    .line 61
    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0, v3, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    goto :goto_45

    .line 68
    :catchall_43
    move-exception v0

    .line 69
    goto :goto_59

    .line 70
    :cond_45
    :goto_45
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getDatabaseName(Ljava/lang/String;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_4c
    .catchall {:try_start_b .. :try_end_4c} :catchall_43

    .line 75
    .line 76
    .line 77
    goto :goto_22

    .line 78
    :cond_4d
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 79
    .line 80
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 81
    .line 82
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 87
    .line 88
    .line 89
    return-object v0

    .line 90
    :goto_59
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 91
    .line 92
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 93
    .line 94
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 99
    .line 100
    .line 101
    throw v0
.end method

.method public final getRawDebugInfoProto(Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;)Lcom/android/server/appsearch/icing/proto/DebugInfoProto;
    .registers 5

    .line 1
    const-string v0, "AppSearchImpl"

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 4
    .line 5
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 12
    .line 13
    .line 14
    :try_start_d
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 15
    .line 16
    .line 17
    const-string v1, "getDebugInfo, request"

    .line 18
    .line 19
    invoke-static {v0, v1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 23
    .line 24
    invoke-interface {v1, p1}, Lcom/google/android/icing/IcingSearchEngineInterface;->getDebugInfo(Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;)Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    const-string v1, "getDebugInfo, response"

    .line 29
    .line 30
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-static {v0, v1, v2, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoResultProto;->getDebugInfo()Lcom/android/server/appsearch/icing/proto/DebugInfoProto;

    .line 45
    .line 46
    .line 47
    move-result-object p1
    :try_end_2f
    .catchall {:try_start_d .. :try_end_2f} :catchall_3b

    .line 48
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 49
    .line 50
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 51
    .line 52
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 57
    .line 58
    .line 59
    return-object p1

    .line 60
    :catchall_3b
    move-exception p1

    .line 61
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 62
    .line 63
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 64
    .line 65
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 70
    .line 71
    .line 72
    throw p1
.end method

.method public final getRawStorageInfoProto(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/StorageInfoProto;
    .registers 5

    .line 1
    const-string v0, "AppSearchImpl"

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 4
    .line 5
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 12
    .line 13
    .line 14
    :try_start_d
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 15
    .line 16
    .line 17
    const-string v1, "getStorageInfo, request"

    .line 18
    .line 19
    invoke-static {v0, v1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 23
    .line 24
    invoke-interface {v1}, Lcom/google/android/icing/IcingSearchEngineInterface;->getStorageInfo()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    if-eqz p1, :cond_27

    .line 29
    .line 30
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->getGetVmLatencyMs()I

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    invoke-virtual {p1, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 35
    .line 36
    .line 37
    goto :goto_27

    .line 38
    :catchall_25
    move-exception p1

    .line 39
    goto :goto_47

    .line 40
    :cond_27
    :goto_27
    const-string p1, "getStorageInfo, response"

    .line 41
    .line 42
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    invoke-static {v0, p1, v2, v1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    invoke-static {p1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->getStorageInfo()Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 57
    .line 58
    .line 59
    move-result-object p1
    :try_end_3b
    .catchall {:try_start_d .. :try_end_3b} :catchall_25

    .line 60
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 61
    .line 62
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 63
    .line 64
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 69
    .line 70
    .line 71
    return-object p1

    .line 72
    :goto_47
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 73
    .line 74
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 75
    .line 76
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 81
    .line 82
    .line 83
    throw p1
.end method

.method public final getSchema(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/GetSchemaResponse;
    .registers 21

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v9, p4

    .line 4
    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 10
    .line 11
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 18
    .line 19
    .line 20
    :try_start_13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 21
    .line 22
    .line 23
    move-result-wide v4
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_136

    .line 24
    if-eqz v9, :cond_2a

    .line 25
    .line 26
    :try_start_19
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 27
    .line 28
    invoke-virtual {v9, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 33
    .line 34
    iget v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 35
    .line 36
    invoke-virtual {v0, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 37
    .line 38
    .line 39
    goto :goto_2a

    .line 40
    :catchall_27
    move-exception v0

    .line 41
    goto/16 :goto_139

    .line 42
    .line 43
    :cond_2a
    :goto_2a
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 44
    .line 45
    .line 46
    invoke-static/range {p1 .. p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    iget-boolean v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsIcingSchemaDatabaseEnabled:Z

    .line 51
    .line 52
    if-eqz v6, :cond_3a

    .line 53
    .line 54
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getSchemaProtoForPrefixLocked(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 55
    .line 56
    .line 57
    move-result-object v6

    .line 58
    goto :goto_3e

    .line 59
    :cond_3a
    invoke-virtual {v1, v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getSchemaProtoLocked(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 60
    .line 61
    .line 62
    move-result-object v6

    .line 63
    :goto_3e
    new-instance v7, Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 64
    .line 65
    invoke-direct {v7}, Landroid/app/appsearch/GetSchemaResponse$Builder;-><init>()V

    .line 66
    .line 67
    .line 68
    const/4 v8, 0x0

    .line 69
    :goto_44
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesCount()I

    .line 70
    .line 71
    .line 72
    move-result v10

    .line 73
    if-ge v8, v10, :cond_11d

    .line 74
    .line 75
    invoke-virtual {v6, v8}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypes(I)Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 76
    .line 77
    .line 78
    move-result-object v10

    .line 79
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v11

    .line 83
    invoke-static {v11}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v12

    .line 87
    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v13

    .line 91
    if-nez v13, :cond_62

    .line 92
    .line 93
    move-object/from16 v15, p1

    .line 94
    .line 95
    move-object/from16 p2, v0

    .line 96
    .line 97
    goto/16 :goto_117

    .line 98
    .line 99
    :cond_62
    iget-object v13, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 100
    .line 101
    iget-object v14, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 102
    .line 103
    move-object/from16 v15, p1

    .line 104
    .line 105
    move-object/from16 p2, v0

    .line 106
    .line 107
    move-object/from16 v0, p3

    .line 108
    .line 109
    invoke-static {v0, v15, v11, v13, v14}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityUtil;->isSchemaSearchableByCaller(Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Z

    .line 110
    .line 111
    .line 112
    move-result v13

    .line 113
    if-nez v13, :cond_74

    .line 114
    .line 115
    goto/16 :goto_117

    .line 116
    .line 117
    :cond_74
    invoke-virtual {v10}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 118
    .line 119
    .line 120
    move-result-object v13

    .line 121
    check-cast v13, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;

    .line 122
    .line 123
    invoke-static {v13}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefixesFromSchemaType(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;)V

    .line 124
    .line 125
    .line 126
    invoke-static {v13}, Lcom/android/server/appsearch/external/localstorage/converter/SchemaToProtoConverter;->toAppSearchSchema(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;)Landroid/app/appsearch/AppSearchSchema;

    .line 127
    .line 128
    .line 129
    move-result-object v13

    .line 130
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getVersion()I

    .line 131
    .line 132
    .line 133
    move-result v14

    .line 134
    invoke-virtual {v7, v14}, Landroid/app/appsearch/GetSchemaResponse$Builder;->setVersion(I)Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v7, v13}, Landroid/app/appsearch/GetSchemaResponse$Builder;->addSchema(Landroid/app/appsearch/AppSearchSchema;)Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 138
    .line 139
    .line 140
    iget-object v13, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 141
    .line 142
    if-eqz v13, :cond_117

    .line 143
    .line 144
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v10

    .line 148
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    .line 149
    .line 150
    .line 151
    move-result v12

    .line 152
    invoke-virtual {v10, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v10

    .line 156
    iget-object v12, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 157
    .line 158
    iget-object v12, v12, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->mVisibilityConfigMap:Ljava/util/Map;

    .line 159
    .line 160
    check-cast v12, Landroid/util/ArrayMap;

    .line 161
    .line 162
    invoke-virtual {v12, v11}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    move-result-object v11

    .line 166
    check-cast v11, Landroid/app/appsearch/InternalVisibilityConfig;

    .line 167
    .line 168
    if-eqz v11, :cond_117

    .line 169
    .line 170
    invoke-virtual {v11}, Landroid/app/appsearch/InternalVisibilityConfig;->isNotDisplayedBySystem()Z

    .line 171
    .line 172
    .line 173
    move-result v12

    .line 174
    if-eqz v12, :cond_b2

    .line 175
    .line 176
    invoke-virtual {v7, v10}, Landroid/app/appsearch/GetSchemaResponse$Builder;->addSchemaTypeNotDisplayedBySystem(Ljava/lang/String;)Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 177
    .line 178
    .line 179
    :cond_b2
    invoke-virtual {v11}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibilityConfig()Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 180
    .line 181
    .line 182
    move-result-object v12

    .line 183
    invoke-virtual {v12}, Landroid/app/appsearch/SchemaVisibilityConfig;->getAllowedPackages()Ljava/util/List;

    .line 184
    .line 185
    .line 186
    move-result-object v12

    .line 187
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    .line 188
    .line 189
    .line 190
    move-result v13

    .line 191
    if-nez v13, :cond_c8

    .line 192
    .line 193
    new-instance v13, Landroid/util/ArraySet;

    .line 194
    .line 195
    invoke-direct {v13, v12}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 196
    .line 197
    .line 198
    invoke-virtual {v7, v10, v13}, Landroid/app/appsearch/GetSchemaResponse$Builder;->setSchemaTypeVisibleToPackages(Ljava/lang/String;Ljava/util/Set;)Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 199
    .line 200
    .line 201
    :cond_c8
    invoke-virtual {v11}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibilityConfig()Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 202
    .line 203
    .line 204
    move-result-object v12

    .line 205
    invoke-virtual {v12}, Landroid/app/appsearch/SchemaVisibilityConfig;->getRequiredPermissions()Ljava/util/Set;

    .line 206
    .line 207
    .line 208
    move-result-object v12

    .line 209
    invoke-interface {v12}, Ljava/util/Set;->isEmpty()Z

    .line 210
    .line 211
    .line 212
    move-result v13

    .line 213
    if-nez v13, :cond_fd

    .line 214
    .line 215
    new-instance v13, Landroid/util/ArraySet;

    .line 216
    .line 217
    invoke-interface {v12}, Ljava/util/Set;->size()I

    .line 218
    .line 219
    .line 220
    move-result v14

    .line 221
    invoke-direct {v13, v14}, Landroid/util/ArraySet;-><init>(I)V

    .line 222
    .line 223
    .line 224
    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 225
    .line 226
    .line 227
    move-result-object v12

    .line 228
    :goto_e3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 229
    .line 230
    .line 231
    move-result v14

    .line 232
    if-eqz v14, :cond_fa

    .line 233
    .line 234
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 235
    .line 236
    .line 237
    move-result-object v14

    .line 238
    check-cast v14, Ljava/util/Set;

    .line 239
    .line 240
    new-instance v0, Landroid/util/ArraySet;

    .line 241
    .line 242
    invoke-direct {v0, v14}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 243
    .line 244
    .line 245
    invoke-virtual {v13, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 246
    .line 247
    .line 248
    move-object/from16 v0, p3

    .line 249
    .line 250
    goto :goto_e3

    .line 251
    :cond_fa
    invoke-virtual {v7, v10, v13}, Landroid/app/appsearch/GetSchemaResponse$Builder;->setRequiredPermissionsForSchemaTypeVisibility(Ljava/lang/String;Ljava/util/Set;)Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 252
    .line 253
    .line 254
    :cond_fd
    invoke-virtual {v11}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibilityConfig()Landroid/app/appsearch/SchemaVisibilityConfig;

    .line 255
    .line 256
    .line 257
    move-result-object v0

    .line 258
    invoke-virtual {v0}, Landroid/app/appsearch/SchemaVisibilityConfig;->getPubliclyVisibleTargetPackage()Landroid/app/appsearch/PackageIdentifier;

    .line 259
    .line 260
    .line 261
    move-result-object v0

    .line 262
    if-eqz v0, :cond_10a

    .line 263
    .line 264
    invoke-virtual {v7, v10, v0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->setPubliclyVisibleSchema(Ljava/lang/String;Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 265
    .line 266
    .line 267
    :cond_10a
    invoke-virtual {v11}, Landroid/app/appsearch/InternalVisibilityConfig;->getVisibleToConfigs()Ljava/util/Set;

    .line 268
    .line 269
    .line 270
    move-result-object v0

    .line 271
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 272
    .line 273
    .line 274
    move-result v11

    .line 275
    if-nez v11, :cond_117

    .line 276
    .line 277
    invoke-virtual {v7, v10, v0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->setSchemaTypeVisibleToConfigs(Ljava/lang/String;Ljava/util/Set;)Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 278
    .line 279
    .line 280
    :cond_117
    :goto_117
    add-int/lit8 v8, v8, 0x1

    .line 281
    .line 282
    move-object/from16 v0, p2

    .line 283
    .line 284
    goto/16 :goto_44

    .line 285
    .line 286
    :cond_11d
    invoke-virtual {v7}, Landroid/app/appsearch/GetSchemaResponse$Builder;->build()Landroid/app/appsearch/GetSchemaResponse;

    .line 287
    .line 288
    .line 289
    move-result-object v0
    :try_end_121
    .catchall {:try_start_19 .. :try_end_121} :catchall_27

    .line 290
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 291
    .line 292
    .line 293
    move-result-wide v6

    .line 294
    const/16 v8, 0x12

    .line 295
    .line 296
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 297
    .line 298
    .line 299
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 300
    .line 301
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 302
    .line 303
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 304
    .line 305
    .line 306
    move-result-object v1

    .line 307
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 308
    .line 309
    .line 310
    return-object v0

    .line 311
    :catchall_136
    move-exception v0

    .line 312
    const-wide/16 v4, 0x0

    .line 313
    .line 314
    :goto_139
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 315
    .line 316
    .line 317
    move-result-wide v6

    .line 318
    const/16 v8, 0x12

    .line 319
    .line 320
    move-object/from16 v9, p4

    .line 321
    .line 322
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 323
    .line 324
    .line 325
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 326
    .line 327
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 328
    .line 329
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 330
    .line 331
    .line 332
    move-result-object v1

    .line 333
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 334
    .line 335
    .line 336
    throw v0
.end method

.method public getSchemaProtoForPrefixLocked(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/SchemaProto;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/app/appsearch/exceptions/AppSearchException;
        }
    .end annotation

    .line 1
    const-string v0, "getSchemaForDatabase, request"

    .line 2
    .line 3
    const-string v1, "AppSearchImpl"

    .line 4
    .line 5
    invoke-static {v1, v0, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 9
    .line 10
    invoke-interface {p0, p1}, Lcom/google/android/icing/IcingSearchEngineInterface;->getSchemaForDatabase(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    const-string p1, "getSchemaForDatabase, response"

    .line 15
    .line 16
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-static {v1, p1, v0, p0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->OK:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 28
    .line 29
    sget-object v1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->NOT_FOUND:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 30
    .line 31
    filled-new-array {v0, v1}, [Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-static {p1, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkCodeOneOf(Lcom/android/server/appsearch/icing/proto/StatusProto;[Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getSchema()Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0
.end method

.method public getSchemaProtoLocked(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/SchemaProto;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/app/appsearch/exceptions/AppSearchException;
        }
    .end annotation

    .line 1
    const-string v0, "getSchema, request"

    .line 2
    .line 3
    const-string v1, "AppSearchImpl"

    .line 4
    .line 5
    invoke-static {v1, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 9
    .line 10
    invoke-interface {p0}, Lcom/google/android/icing/IcingSearchEngineInterface;->getSchema()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    const-string v0, "getSchema, response"

    .line 15
    .line 16
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-static {v1, v0, v2, p0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    if-eqz p1, :cond_1f

    .line 24
    .line 25
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getGetVmLatencyMs()I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    invoke-virtual {p1, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 30
    .line 31
    .line 32
    :cond_1f
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    sget-object v0, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->OK:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 37
    .line 38
    sget-object v1, Lcom/android/server/appsearch/icing/proto/StatusProto$Code;->NOT_FOUND:Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 39
    .line 40
    filled-new-array {v0, v1}, [Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-static {p1, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkCodeOneOf(Lcom/android/server/appsearch/icing/proto/StatusProto;[Lcom/android/server/appsearch/icing/proto/StatusProto$Code;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getSchema()Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    return-object p0
.end method

.method public final getStorageInfoForDatabase(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/StorageInfo;
    .registers 14

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v2

    .line 5
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 6
    .line 7
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 14
    .line 15
    .line 16
    :try_start_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 17
    .line 18
    .line 19
    move-result-wide v4
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_88

    .line 20
    :try_start_13
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 21
    .line 22
    .line 23
    iget v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 24
    .line 25
    invoke-virtual {p3, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 30
    .line 31
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 34
    .line 35
    .line 36
    new-instance v0, Landroid/app/appsearch/StorageInfo$Builder;

    .line 37
    .line 38
    invoke-direct {v0}, Landroid/app/appsearch/StorageInfo$Builder;-><init>()V

    .line 39
    .line 40
    .line 41
    invoke-static {p1, p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    invoke-virtual {p0, p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getRawStorageInfoProto(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 46
    .line 47
    .line 48
    move-result-object p2

    .line 49
    invoke-virtual {p0, p2, p1, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getBlobStorageInfoForPrefix(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;Ljava/lang/String;Landroid/app/appsearch/StorageInfo$Builder;)V

    .line 50
    .line 51
    .line 52
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 53
    .line 54
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 55
    .line 56
    check-cast v1, Landroid/util/ArrayMap;

    .line 57
    .line 58
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    check-cast p1, Ljava/util/Set;

    .line 63
    .line 64
    if-eqz p1, :cond_47

    .line 65
    .line 66
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    .line 67
    .line 68
    .line 69
    move-result v1

    .line 70
    if-eqz v1, :cond_4a

    .line 71
    .line 72
    :cond_47
    move-object v1, p0

    .line 73
    move-object v9, p3

    .line 74
    goto :goto_6d

    .line 75
    :cond_4a
    invoke-static {p2, p1, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getDocumentStorageInfoForNamespaces(Lcom/android/server/appsearch/icing/proto/StorageInfoProto;Ljava/util/Set;Landroid/app/appsearch/StorageInfo$Builder;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Landroid/app/appsearch/StorageInfo$Builder;->build()Landroid/app/appsearch/StorageInfo;

    .line 79
    .line 80
    .line 81
    move-result-object p1
    :try_end_51
    .catchall {:try_start_13 .. :try_end_51} :catchall_68

    .line 82
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 83
    .line 84
    .line 85
    move-result-wide v6

    .line 86
    const/16 v8, 0x1b

    .line 87
    .line 88
    move-object v1, p0

    .line 89
    move-object v9, p3

    .line 90
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 91
    .line 92
    .line 93
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 94
    .line 95
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 96
    .line 97
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 102
    .line 103
    .line 104
    return-object p1

    .line 105
    :catchall_68
    move-exception v0

    .line 106
    move-object v1, p0

    .line 107
    move-object v9, p3

    .line 108
    :goto_6b
    move-object p0, v0

    .line 109
    goto :goto_8e

    .line 110
    :goto_6d
    :try_start_6d
    invoke-virtual {v0}, Landroid/app/appsearch/StorageInfo$Builder;->build()Landroid/app/appsearch/StorageInfo;

    .line 111
    .line 112
    .line 113
    move-result-object p0
    :try_end_71
    .catchall {:try_start_6d .. :try_end_71} :catchall_86

    .line 114
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 115
    .line 116
    .line 117
    move-result-wide v6

    .line 118
    const/16 v8, 0x1b

    .line 119
    .line 120
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 121
    .line 122
    .line 123
    iget-object p1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 124
    .line 125
    check-cast p1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 126
    .line 127
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 128
    .line 129
    .line 130
    move-result-object p1

    .line 131
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 132
    .line 133
    .line 134
    return-object p0

    .line 135
    :catchall_86
    move-exception v0

    .line 136
    goto :goto_6b

    .line 137
    :catchall_88
    move-exception v0

    .line 138
    move-object v1, p0

    .line 139
    move-object v9, p3

    .line 140
    move-object p0, v0

    .line 141
    const-wide/16 v4, 0x0

    .line 142
    .line 143
    :goto_8e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 144
    .line 145
    .line 146
    move-result-wide v6

    .line 147
    const/16 v8, 0x1b

    .line 148
    .line 149
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 150
    .line 151
    .line 152
    iget-object p1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 153
    .line 154
    check-cast p1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 155
    .line 156
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 161
    .line 162
    .line 163
    throw p0
.end method

.method public final globalOpenReadBlob(Landroid/app/appsearch/AppSearchBlobHandle;Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/os/ParcelFileDescriptor;
    .registers 16

    .line 1
    iget-object v0, p2, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->mCallingPackageName:Ljava/lang/String;

    .line 2
    .line 3
    const-string v1, "Cannot find the blob for handle: "

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 6
    .line 7
    if-eqz v2, :cond_c7

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v4

    .line 13
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 14
    .line 15
    check-cast v2, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 16
    .line 17
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 22
    .line 23
    .line 24
    :try_start_17
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 25
    .line 26
    .line 27
    move-result-wide v6
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_ac

    .line 28
    :try_start_1b
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 29
    .line 30
    .line 31
    iget v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 32
    .line 33
    invoke-virtual {p3, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    check-cast v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 38
    .line 39
    iget v3, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 40
    .line 41
    invoke-virtual {v2, v3}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 42
    .line 43
    .line 44
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 45
    .line 46
    invoke-virtual {v2, v0}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->checkBlobStoreLimit(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    new-instance v2, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBlobHandle;->getPackageName()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBlobHandle;->getDatabaseName()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v8

    .line 62
    invoke-static {v3, v8}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBlobHandle;->getNamespace()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    invoke-static {p1}, Lcom/android/server/appsearch/external/localstorage/converter/BlobHandleToProtoConverter;->toBlobHandleProto(Landroid/app/appsearch/AppSearchBlobHandle;)Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 81
    .line 82
    .line 83
    move-result-object v3

    .line 84
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBlobHandle;->getPackageName()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    iget-object v8, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 89
    .line 90
    iget-object v9, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 91
    .line 92
    invoke-static {p2, p1, v2, v8, v9}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityUtil;->isSchemaSearchableByCaller(Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)Z

    .line 93
    .line 94
    .line 95
    move-result p1

    .line 96
    if-eqz p1, :cond_96

    .line 97
    .line 98
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 99
    .line 100
    invoke-interface {p1, v3}, Lcom/google/android/icing/IcingSearchEngineInterface;->openReadBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getGetVmLatencyMs()I

    .line 105
    .line 106
    .line 107
    move-result p2

    .line 108
    invoke-virtual {p3, p2}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 109
    .line 110
    .line 111
    const/high16 p2, 0x10000000

    .line 112
    .line 113
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->retrieveFileDescriptorLocked(Lcom/android/server/appsearch/icing/proto/BlobProto;I)Landroid/os/ParcelFileDescriptor;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 118
    .line 119
    const/4 v2, 0x0

    .line 120
    invoke-virtual {v1, v0, v2, p1, p2}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->wrapToRevocableFileDescriptor(Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Landroid/os/ParcelFileDescriptor;I)Landroid/os/ParcelFileDescriptor;

    .line 121
    .line 122
    .line 123
    move-result-object p1
    :try_end_7b
    .catchall {:try_start_1b .. :try_end_7b} :catchall_92

    .line 124
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 125
    .line 126
    .line 127
    move-result-wide v8

    .line 128
    const/16 v10, 0x23

    .line 129
    .line 130
    move-object v3, p0

    .line 131
    move-object v11, p3

    .line 132
    invoke-virtual/range {v3 .. v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 133
    .line 134
    .line 135
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 136
    .line 137
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 138
    .line 139
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 140
    .line 141
    .line 142
    move-result-object p0

    .line 143
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 144
    .line 145
    .line 146
    return-object p1

    .line 147
    :catchall_92
    move-exception v0

    .line 148
    move-object v11, p3

    .line 149
    :goto_94
    move-object p1, v0

    .line 150
    goto :goto_b1

    .line 151
    :cond_96
    move-object v11, p3

    .line 152
    :try_start_97
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 153
    .line 154
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;->getDigest()Lcom/android/server/appsearch/protobuf/ByteString;

    .line 155
    .line 156
    .line 157
    move-result-object p2

    .line 158
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object p2

    .line 162
    invoke-virtual {v1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object p2

    .line 166
    const/4 p3, 0x6

    .line 167
    invoke-direct {p1, p3, p2}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 168
    .line 169
    .line 170
    throw p1
    :try_end_aa
    .catchall {:try_start_97 .. :try_end_aa} :catchall_aa

    .line 171
    :catchall_aa
    move-exception v0

    .line 172
    goto :goto_94

    .line 173
    :catchall_ac
    move-exception v0

    .line 174
    move-object v11, p3

    .line 175
    move-object p1, v0

    .line 176
    const-wide/16 v6, 0x0

    .line 177
    .line 178
    :goto_b1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 179
    .line 180
    .line 181
    move-result-wide v8

    .line 182
    const/16 v10, 0x23

    .line 183
    .line 184
    move-object v3, p0

    .line 185
    invoke-virtual/range {v3 .. v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 186
    .line 187
    .line 188
    iget-object p0, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 189
    .line 190
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 191
    .line 192
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 193
    .line 194
    .line 195
    move-result-object p0

    .line 196
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 197
    .line 198
    .line 199
    throw p1

    .line 200
    :cond_c7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 201
    .line 202
    const-string p1, "BLOB_STORAGE is not available on this AppSearch implementation."

    .line 203
    .line 204
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 205
    .line 206
    .line 207
    throw p0
.end method

.method public final globalQuery(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Lcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;
    .registers 31

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v10, p4

    .line 4
    .line 5
    move-object/from16 v3, p3

    .line 6
    .line 7
    move-object/from16 v9, p5

    .line 8
    .line 9
    iget-object v0, v3, Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;->mCallingPackageName:Ljava/lang/String;

    .line 10
    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 12
    .line 13
    .line 14
    move-result-wide v11

    .line 15
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 16
    .line 17
    check-cast v2, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 18
    .line 19
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 24
    .line 25
    .line 26
    const/4 v2, 0x0

    .line 27
    :try_start_1a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 28
    .line 29
    .line 30
    move-result-wide v13
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_18c

    .line 31
    if-eqz v10, :cond_54

    .line 32
    .line 33
    :try_start_20
    new-instance v4, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 34
    .line 35
    const/4 v5, 0x2

    .line 36
    invoke-direct {v4, v0, v5}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;-><init>(Ljava/lang/String;I)V

    .line 37
    .line 38
    .line 39
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/SearchSpec;->getSearchSourceLogTag()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    iput-object v5, v4, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mSearchSourceLogTag:Ljava/lang/String;

    .line 44
    .line 45
    iget-boolean v5, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 46
    .line 47
    invoke-virtual {v4, v5}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    check-cast v4, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 52
    .line 53
    iget v5, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 54
    .line 55
    invoke-virtual {v4, v5}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    check-cast v4, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 60
    .line 61
    iget v5, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 62
    .line 63
    invoke-virtual {v4, v5}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 64
    .line 65
    .line 66
    move-result-object v4

    .line 67
    check-cast v4, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 68
    .line 69
    sub-long v5, v13, v11

    .line 70
    .line 71
    long-to-int v5, v5

    .line 72
    invoke-virtual {v4, v5}, Landroid/app/appsearch/stats/BaseStats$Builder;->setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 73
    .line 74
    .line 75
    move-result-object v4

    .line 76
    check-cast v4, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;
    :try_end_4d
    .catchall {:try_start_20 .. :try_end_4d} :catchall_4f

    .line 77
    .line 78
    move-object v15, v4

    .line 79
    goto :goto_55

    .line 80
    :catchall_4f
    move-exception v0

    .line 81
    move-object v15, v2

    .line 82
    :goto_51
    move-wide v3, v11

    .line 83
    goto/16 :goto_191

    .line 84
    .line 85
    :cond_54
    move-object v15, v2

    .line 86
    :goto_55
    if-eqz v9, :cond_67

    .line 87
    .line 88
    :try_start_57
    iget v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 89
    .line 90
    invoke-virtual {v9, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    check-cast v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 95
    .line 96
    iget v4, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 97
    .line 98
    invoke-virtual {v2, v4}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 99
    .line 100
    .line 101
    goto :goto_67

    .line 102
    :catchall_65
    move-exception v0

    .line 103
    goto :goto_51

    .line 104
    :cond_67
    :goto_67
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 105
    .line 106
    .line 107
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 108
    .line 109
    .line 110
    move-result-wide v16

    .line 111
    new-instance v2, Landroid/util/ArraySet;

    .line 112
    .line 113
    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    .line 114
    .line 115
    .line 116
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/SearchSpec;->getFilterPackageNames()Ljava/util/List;

    .line 117
    .line 118
    .line 119
    move-result-object v4

    .line 120
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 121
    .line 122
    .line 123
    move-result v4

    .line 124
    if-nez v4, :cond_ab

    .line 125
    .line 126
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/SearchSpec;->getJoinSpec()Landroid/app/appsearch/JoinSpec;

    .line 127
    .line 128
    .line 129
    move-result-object v4

    .line 130
    if-nez v4, :cond_8b

    .line 131
    .line 132
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/SearchSpec;->getFilterPackageNames()Ljava/util/List;

    .line 133
    .line 134
    .line 135
    move-result-object v4

    .line 136
    invoke-virtual {v2, v4}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 137
    .line 138
    .line 139
    goto :goto_ab

    .line 140
    :cond_8b
    invoke-virtual {v4}, Landroid/app/appsearch/JoinSpec;->getNestedSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 141
    .line 142
    .line 143
    move-result-object v5

    .line 144
    invoke-virtual {v5}, Landroid/app/appsearch/SearchSpec;->getFilterPackageNames()Ljava/util/List;

    .line 145
    .line 146
    .line 147
    move-result-object v5

    .line 148
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 149
    .line 150
    .line 151
    move-result v5

    .line 152
    if-nez v5, :cond_ab

    .line 153
    .line 154
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/SearchSpec;->getFilterPackageNames()Ljava/util/List;

    .line 155
    .line 156
    .line 157
    move-result-object v5

    .line 158
    invoke-virtual {v2, v5}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 159
    .line 160
    .line 161
    invoke-virtual {v4}, Landroid/app/appsearch/JoinSpec;->getNestedSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 162
    .line 163
    .line 164
    move-result-object v4

    .line 165
    invoke-virtual {v4}, Landroid/app/appsearch/SearchSpec;->getFilterPackageNames()Ljava/util/List;

    .line 166
    .line 167
    .line 168
    move-result-object v4

    .line 169
    invoke-virtual {v2, v4}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 170
    .line 171
    .line 172
    :cond_ab
    :goto_ab
    new-instance v4, Landroid/util/ArraySet;

    .line 173
    .line 174
    invoke-direct {v4}, Landroid/util/ArraySet;-><init>()V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v2}, Landroid/util/ArraySet;->isEmpty()Z

    .line 178
    .line 179
    .line 180
    move-result v5
    :try_end_b4
    .catchall {:try_start_57 .. :try_end_b4} :catchall_65

    .line 181
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 182
    .line 183
    if-eqz v5, :cond_c3

    .line 184
    .line 185
    :try_start_b8
    iget-object v2, v6, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 186
    .line 187
    check-cast v2, Landroid/util/ArrayMap;

    .line 188
    .line 189
    invoke-virtual {v2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 190
    .line 191
    .line 192
    move-result-object v4

    .line 193
    :cond_c0
    move-object/from16 v21, v4

    .line 194
    .line 195
    goto :goto_e9

    .line 196
    :cond_c3
    iget-object v5, v6, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 197
    .line 198
    check-cast v5, Landroid/util/ArrayMap;

    .line 199
    .line 200
    invoke-virtual {v5}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 201
    .line 202
    .line 203
    move-result-object v5

    .line 204
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 205
    .line 206
    .line 207
    move-result-object v5

    .line 208
    :cond_cf
    :goto_cf
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 209
    .line 210
    .line 211
    move-result v6

    .line 212
    if-eqz v6, :cond_c0

    .line 213
    .line 214
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 215
    .line 216
    .line 217
    move-result-object v6

    .line 218
    check-cast v6, Ljava/lang/String;

    .line 219
    .line 220
    invoke-static {v6}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v7

    .line 224
    invoke-virtual {v2, v7}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 225
    .line 226
    .line 227
    move-result v7

    .line 228
    if-eqz v7, :cond_cf

    .line 229
    .line 230
    invoke-virtual {v4, v6}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 231
    .line 232
    .line 233
    goto :goto_cf

    .line 234
    :goto_e9
    new-instance v18, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;

    .line 235
    .line 236
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 237
    .line 238
    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 239
    .line 240
    iget-object v5, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 241
    .line 242
    move-object/from16 v19, p1

    .line 243
    .line 244
    move-object/from16 v20, p2

    .line 245
    .line 246
    move-object/from16 v22, v2

    .line 247
    .line 248
    move-object/from16 v23, v4

    .line 249
    .line 250
    move-object/from16 v24, v5

    .line 251
    .line 252
    invoke-direct/range {v18 .. v24}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;-><init>(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)V

    .line 253
    .line 254
    .line 255
    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 256
    .line 257
    iget-object v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 258
    .line 259
    new-instance v5, Landroid/util/ArraySet;

    .line 260
    .line 261
    invoke-direct {v5}, Landroid/util/ArraySet;-><init>()V

    .line 262
    .line 263
    .line 264
    new-instance v6, Landroid/util/ArraySet;

    .line 265
    .line 266
    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    .line 267
    .line 268
    .line 269
    move-object/from16 v2, v18

    .line 270
    .line 271
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->removeInaccessibleSchemaFilterCached(Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Ljava/util/Set;Ljava/util/Set;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)V

    .line 272
    .line 273
    .line 274
    invoke-virtual {v2}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->hasNothingToSearch()Z

    .line 275
    .line 276
    .line 277
    move-result v3

    .line 278
    if-eqz v3, :cond_147

    .line 279
    .line 280
    new-instance v0, Landroid/app/appsearch/SearchResultPage;

    .line 281
    .line 282
    invoke-direct {v0}, Landroid/app/appsearch/SearchResultPage;-><init>()V
    :try_end_11c
    .catchall {:try_start_b8 .. :try_end_11c} :catchall_65

    .line 283
    .line 284
    .line 285
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 286
    .line 287
    .line 288
    move-result-wide v6

    .line 289
    const/16 v8, 0xc

    .line 290
    .line 291
    move-wide v2, v11

    .line 292
    move-wide v4, v13

    .line 293
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 294
    .line 295
    .line 296
    move-wide v3, v2

    .line 297
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 298
    .line 299
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 300
    .line 301
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 302
    .line 303
    .line 304
    move-result-object v1

    .line 305
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 306
    .line 307
    .line 308
    if-eqz v15, :cond_146

    .line 309
    .line 310
    if-eqz v10, :cond_146

    .line 311
    .line 312
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 313
    .line 314
    .line 315
    move-result-wide v1

    .line 316
    sub-long/2addr v1, v3

    .line 317
    long-to-int v1, v1

    .line 318
    iput v1, v15, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mTotalLatencyMillis:I

    .line 319
    .line 320
    invoke-virtual {v15}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    .line 321
    .line 322
    .line 323
    move-result-object v1

    .line 324
    invoke-interface {v10, v1}, Lcom/android/server/appsearch/InternalAppSearchLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V

    .line 325
    .line 326
    .line 327
    :cond_146
    return-object v0

    .line 328
    :cond_147
    move-wide v3, v11

    .line 329
    if-eqz v15, :cond_156

    .line 330
    .line 331
    :try_start_14a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 332
    .line 333
    .line 334
    move-result-wide v5

    .line 335
    sub-long v5, v5, v16

    .line 336
    .line 337
    long-to-int v5, v5

    .line 338
    iput v5, v15, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mAclCheckLatencyMillis:I

    .line 339
    .line 340
    goto :goto_156

    .line 341
    :catchall_154
    move-exception v0

    .line 342
    goto :goto_191

    .line 343
    :cond_156
    :goto_156
    invoke-virtual {v1, v2, v15, v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->doQueryLocked(Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;

    .line 344
    .line 345
    .line 346
    move-result-object v11

    .line 347
    invoke-virtual {v11}, Landroid/app/appsearch/SearchResultPage;->getNextPageToken()J

    .line 348
    .line 349
    .line 350
    move-result-wide v5

    .line 351
    invoke-virtual {v1, v0, v5, v6}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->addNextPageToken(Ljava/lang/String;J)V
    :try_end_161
    .catchall {:try_start_14a .. :try_end_161} :catchall_154

    .line 352
    .line 353
    .line 354
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 355
    .line 356
    .line 357
    move-result-wide v6

    .line 358
    const/16 v8, 0xc

    .line 359
    .line 360
    move-wide v2, v3

    .line 361
    move-wide v4, v13

    .line 362
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 363
    .line 364
    .line 365
    move-wide v3, v2

    .line 366
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 367
    .line 368
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 369
    .line 370
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 371
    .line 372
    .line 373
    move-result-object v0

    .line 374
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 375
    .line 376
    .line 377
    if-eqz v15, :cond_18b

    .line 378
    .line 379
    if-eqz v10, :cond_18b

    .line 380
    .line 381
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 382
    .line 383
    .line 384
    move-result-wide v0

    .line 385
    sub-long/2addr v0, v3

    .line 386
    long-to-int v0, v0

    .line 387
    iput v0, v15, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mTotalLatencyMillis:I

    .line 388
    .line 389
    invoke-virtual {v15}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    .line 390
    .line 391
    .line 392
    move-result-object v0

    .line 393
    invoke-interface {v10, v0}, Lcom/android/server/appsearch/InternalAppSearchLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V

    .line 394
    .line 395
    .line 396
    :cond_18b
    return-object v11

    .line 397
    :catchall_18c
    move-exception v0

    .line 398
    move-wide v3, v11

    .line 399
    const-wide/16 v13, 0x0

    .line 400
    .line 401
    move-object v15, v2

    .line 402
    :goto_191
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 403
    .line 404
    .line 405
    move-result-wide v6

    .line 406
    const/16 v8, 0xc

    .line 407
    .line 408
    move-object/from16 v9, p5

    .line 409
    .line 410
    move-wide v2, v3

    .line 411
    move-wide v4, v13

    .line 412
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 413
    .line 414
    .line 415
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 416
    .line 417
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 418
    .line 419
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 420
    .line 421
    .line 422
    move-result-object v1

    .line 423
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 424
    .line 425
    .line 426
    if-eqz v15, :cond_1bc

    .line 427
    .line 428
    if-eqz v10, :cond_1bc

    .line 429
    .line 430
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 431
    .line 432
    .line 433
    move-result-wide v4

    .line 434
    sub-long/2addr v4, v2

    .line 435
    long-to-int v1, v4

    .line 436
    iput v1, v15, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mTotalLatencyMillis:I

    .line 437
    .line 438
    invoke-virtual {v15}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    .line 439
    .line 440
    .line 441
    move-result-object v1

    .line 442
    invoke-interface {v10, v1}, Lcom/android/server/appsearch/InternalAppSearchLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V

    .line 443
    .line 444
    .line 445
    :cond_1bc
    throw v0
.end method

.method public final initializeVisibilityStore(Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)Ljava/util/Map;
    .registers 9

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    new-instance v2, Landroid/util/ArrayMap;

    .line 6
    .line 7
    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    .line 8
    .line 9
    .line 10
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 11
    .line 12
    const-string v4, "VS#AndroidVDb"

    .line 13
    .line 14
    const-string v5, "VS#Db"

    .line 15
    .line 16
    invoke-direct {v3, p0, v5, v4}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;-><init>(Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v2, v5, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    const-string v3, "VSBlob#Db"

    .line 23
    .line 24
    if-eqz p1, :cond_21

    .line 25
    .line 26
    new-instance p1, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 27
    .line 28
    const-string v4, "VSBlob#AndroidVDb"

    .line 29
    .line 30
    invoke-direct {p1, p0, v3, v4}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;-><init>(Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    goto :goto_22

    .line 34
    :cond_21
    const/4 p1, 0x0

    .line 35
    :goto_22
    invoke-virtual {v2, v3, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 39
    .line 40
    .line 41
    move-result-wide p0

    .line 42
    sub-long/2addr p0, v0

    .line 43
    long-to-int p0, p0

    .line 44
    iput p0, p2, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mPrepareVisibilityStoreLatencyMillis:I

    .line 45
    .line 46
    return-object v2
.end method

.method public final invalidateNextPageToken(Ljava/lang/String;JLcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 15

    .line 1
    const-string v0, "Failed to invalidate token "

    .line 2
    .line 3
    const-wide/16 v1, 0x0

    .line 4
    .line 5
    cmp-long v3, p2, v1

    .line 6
    .line 7
    if-nez v3, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    move-wide v4, v1

    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 12
    .line 13
    .line 14
    move-result-wide v2

    .line 15
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 16
    .line 17
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 18
    .line 19
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 24
    .line 25
    .line 26
    :try_start_19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 27
    .line 28
    .line 29
    move-result-wide v4

    .line 30
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V
    :try_end_20
    .catchall {:try_start_19 .. :try_end_20} :catchall_94

    .line 31
    .line 32
    .line 33
    if-eqz p4, :cond_34

    .line 34
    .line 35
    :try_start_22
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 36
    .line 37
    invoke-virtual {p4, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 42
    .line 43
    iget v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 44
    .line 45
    invoke-virtual {v1, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;
    :try_end_2f
    .catchall {:try_start_22 .. :try_end_2f} :catchall_30

    .line 46
    .line 47
    .line 48
    goto :goto_34

    .line 49
    :catchall_30
    move-exception v0

    .line 50
    move-object p1, v0

    .line 51
    move-object p2, p1

    .line 52
    goto :goto_96

    .line 53
    :cond_34
    :goto_34
    :try_start_34
    const-string v1, "AppSearchImpl"

    .line 54
    .line 55
    const-string v6, "invalidateNextPageToken, request"

    .line 56
    .line 57
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 58
    .line 59
    .line 60
    move-result-object v7

    .line 61
    invoke-static {v1, v6, v7}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual/range {p0 .. p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkNextPageToken(Ljava/lang/String;J)V

    .line 65
    .line 66
    .line 67
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 68
    .line 69
    invoke-interface {v1, p2, p3}, Lcom/google/android/icing/IcingSearchEngineInterface;->invalidateNextPageToken(J)V

    .line 70
    .line 71
    .line 72
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 73
    .line 74
    monitor-enter v1
    :try_end_4a
    .catchall {:try_start_34 .. :try_end_4a} :catchall_94

    .line 75
    :try_start_4a
    iget-object v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 76
    .line 77
    check-cast v6, Landroid/util/ArrayMap;

    .line 78
    .line 79
    invoke-virtual {v6, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    check-cast p1, Ljava/util/Set;
    :try_end_54
    .catchall {:try_start_4a .. :try_end_54} :catchall_90

    .line 84
    .line 85
    if-eqz p1, :cond_62

    .line 86
    .line 87
    :try_start_56
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 88
    .line 89
    .line 90
    move-result-object p2

    .line 91
    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_5d
    .catchall {:try_start_56 .. :try_end_5d} :catchall_5e

    .line 92
    .line 93
    .line 94
    goto :goto_78

    .line 95
    :catchall_5e
    move-exception v0

    .line 96
    move-object p1, v0

    .line 97
    move-object p2, p1

    .line 98
    goto :goto_92

    .line 99
    :cond_62
    :try_start_62
    const-string p1, "AppSearchImpl"

    .line 100
    .line 101
    new-instance v6, Ljava/lang/StringBuilder;

    .line 102
    .line 103
    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v6, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    const-string p2, ": tokens are not cached."

    .line 110
    .line 111
    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p2

    .line 118
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    .line 120
    .line 121
    :goto_78
    monitor-exit v1
    :try_end_79
    .catchall {:try_start_62 .. :try_end_79} :catchall_90

    .line 122
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 123
    .line 124
    .line 125
    move-result-wide v6

    .line 126
    const/16 v8, 0x15

    .line 127
    .line 128
    move-object v1, p0

    .line 129
    move-object v9, p4

    .line 130
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 131
    .line 132
    .line 133
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 134
    .line 135
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 136
    .line 137
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 142
    .line 143
    .line 144
    return-void

    .line 145
    :catchall_90
    move-exception v0

    .line 146
    move-object p2, v0

    .line 147
    :goto_92
    :try_start_92
    monitor-exit v1
    :try_end_93
    .catchall {:try_start_92 .. :try_end_93} :catchall_90

    .line 148
    :try_start_93
    throw p2
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_94

    .line 149
    :catchall_94
    move-exception v0

    .line 150
    move-object p2, v0

    .line 151
    :goto_96
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 152
    .line 153
    .line 154
    move-result-wide v6

    .line 155
    const/16 v8, 0x15

    .line 156
    .line 157
    move-object v1, p0

    .line 158
    move-object v9, p4

    .line 159
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 160
    .line 161
    .line 162
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 163
    .line 164
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 165
    .line 166
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 171
    .line 172
    .line 173
    throw p2
.end method

.method public final logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 9

    .line 1
    sub-long/2addr p5, p3

    .line 2
    long-to-int p5, p5

    .line 3
    if-eqz p8, :cond_f

    .line 4
    .line 5
    sub-long/2addr p3, p1

    .line 6
    long-to-int p1, p3

    .line 7
    invoke-virtual {p8, p1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    check-cast p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 12
    .line 13
    invoke-virtual {p1, p5}, Landroid/app/appsearch/stats/BaseStats$Builder;->setUnblockedAppSearchLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 14
    .line 15
    .line 16
    :cond_f
    iput p7, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 17
    .line 18
    iput p5, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 19
    .line 20
    return-void
.end method

.method public final logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 11

    .line 1
    sub-long v0, p5, p3

    .line 2
    .line 3
    long-to-int v0, v0

    .line 4
    iput p7, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 5
    .line 6
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 7
    .line 8
    invoke-virtual/range {p0 .. p8}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final openReadBlob(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/os/ParcelFileDescriptor;
    .registers 15

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 2
    .line 3
    if-eqz v0, :cond_84

    .line 4
    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 10
    .line 11
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 18
    .line 19
    .line 20
    :try_start_13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 21
    .line 22
    .line 23
    move-result-wide v4
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_69

    .line 24
    :try_start_17
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 25
    .line 26
    .line 27
    iget v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 28
    .line 29
    invoke-virtual {p4, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 34
    .line 35
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 36
    .line 37
    invoke-virtual {v0, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 38
    .line 39
    .line 40
    invoke-static {p1, p2, p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->verifyCallingBlobHandle(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;)V

    .line 41
    .line 42
    .line 43
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 44
    .line 45
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->checkBlobStoreLimit(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 49
    .line 50
    invoke-static {p3}, Lcom/android/server/appsearch/external/localstorage/converter/BlobHandleToProtoConverter;->toBlobHandleProto(Landroid/app/appsearch/AppSearchBlobHandle;)Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 51
    .line 52
    .line 53
    move-result-object p3

    .line 54
    invoke-interface {p2, p3}, Lcom/google/android/icing/IcingSearchEngineInterface;->openReadBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    invoke-virtual {p2}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getGetVmLatencyMs()I

    .line 59
    .line 60
    .line 61
    move-result p3

    .line 62
    invoke-virtual {p4, p3}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 63
    .line 64
    .line 65
    const/high16 p3, 0x10000000

    .line 66
    .line 67
    invoke-virtual {p0, p2, p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->retrieveFileDescriptorLocked(Lcom/android/server/appsearch/icing/proto/BlobProto;I)Landroid/os/ParcelFileDescriptor;

    .line 68
    .line 69
    .line 70
    move-result-object p2

    .line 71
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 72
    .line 73
    const/4 v1, 0x0

    .line 74
    invoke-virtual {v0, p1, v1, p2, p3}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->wrapToRevocableFileDescriptor(Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Landroid/os/ParcelFileDescriptor;I)Landroid/os/ParcelFileDescriptor;

    .line 75
    .line 76
    .line 77
    move-result-object p1
    :try_end_4d
    .catchall {:try_start_17 .. :try_end_4d} :catchall_64

    .line 78
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 79
    .line 80
    .line 81
    move-result-wide v6

    .line 82
    const/16 v8, 0x22

    .line 83
    .line 84
    move-object v1, p0

    .line 85
    move-object v9, p4

    .line 86
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 87
    .line 88
    .line 89
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 90
    .line 91
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 92
    .line 93
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 98
    .line 99
    .line 100
    return-object p1

    .line 101
    :catchall_64
    move-exception v0

    .line 102
    move-object v1, p0

    .line 103
    move-object v9, p4

    .line 104
    move-object p0, v0

    .line 105
    goto :goto_6f

    .line 106
    :catchall_69
    move-exception v0

    .line 107
    move-object v1, p0

    .line 108
    move-object v9, p4

    .line 109
    move-object p0, v0

    .line 110
    const-wide/16 v4, 0x0

    .line 111
    .line 112
    :goto_6f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 113
    .line 114
    .line 115
    move-result-wide v6

    .line 116
    const/16 v8, 0x22

    .line 117
    .line 118
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 119
    .line 120
    .line 121
    iget-object p1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 122
    .line 123
    check-cast p1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 124
    .line 125
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 130
    .line 131
    .line 132
    throw p0

    .line 133
    :cond_84
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 134
    .line 135
    const-string p1, "BLOB_STORAGE is not available on this AppSearch implementation."

    .line 136
    .line 137
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    throw p0
.end method

.method public final openWriteBlob(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/os/ParcelFileDescriptor;
    .registers 15

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 2
    .line 3
    if-eqz v0, :cond_ce

    .line 4
    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 10
    .line 11
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 18
    .line 19
    .line 20
    :try_start_13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 21
    .line 22
    .line 23
    move-result-wide v4
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_b3

    .line 24
    :try_start_17
    iget v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 25
    .line 26
    invoke-virtual {p4, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 31
    .line 32
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 33
    .line 34
    invoke-virtual {v0, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 38
    .line 39
    .line 40
    invoke-static {p1, p2, p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->verifyCallingBlobHandle(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;)V

    .line 41
    .line 42
    .line 43
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 44
    .line 45
    invoke-virtual {v0, p1, p3}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->getOpenedRevocableFileDescriptorForWrite(Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;)Landroid/os/ParcelFileDescriptor;

    .line 46
    .line 47
    .line 48
    move-result-object v0
    :try_end_30
    .catchall {:try_start_17 .. :try_end_30} :catchall_af

    .line 49
    if-eqz v0, :cond_49

    .line 50
    .line 51
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 52
    .line 53
    .line 54
    move-result-wide v6

    .line 55
    const/16 v8, 0x20

    .line 56
    .line 57
    move-object v1, p0

    .line 58
    move-object v9, p4

    .line 59
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 60
    .line 61
    .line 62
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 63
    .line 64
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 65
    .line 66
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 71
    .line 72
    .line 73
    return-object v0

    .line 74
    :cond_49
    move-object v1, p0

    .line 75
    move-object v9, p4

    .line 76
    :try_start_4b
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 77
    .line 78
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->checkBlobStoreLimit(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    invoke-static {p3}, Lcom/android/server/appsearch/external/localstorage/converter/BlobHandleToProtoConverter;->toBlobHandleProto(Landroid/app/appsearch/AppSearchBlobHandle;)Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    iget-object p4, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 86
    .line 87
    invoke-interface {p4, p0}, Lcom/google/android/icing/IcingSearchEngineInterface;->openWriteBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 88
    .line 89
    .line 90
    move-result-object p4

    .line 91
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 92
    .line 93
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 94
    .line 95
    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p4}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getGetVmLatencyMs()I

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    invoke-virtual {v9, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 103
    .line 104
    .line 105
    const/high16 v0, 0x38000000

    .line 106
    .line 107
    invoke-virtual {v1, p4, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->retrieveFileDescriptorLocked(Lcom/android/server/appsearch/icing/proto/BlobProto;I)Landroid/os/ParcelFileDescriptor;

    .line 108
    .line 109
    .line 110
    move-result-object p4

    .line 111
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 112
    .line 113
    invoke-static {p1, p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object p2

    .line 117
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;->getNamespace()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p0

    .line 121
    iget-object v0, v0, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mBlobNamespaceMap:Ljava/util/Map;

    .line 122
    .line 123
    check-cast v0, Landroid/util/ArrayMap;

    .line 124
    .line 125
    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v6

    .line 129
    check-cast v6, Ljava/util/Set;

    .line 130
    .line 131
    if-nez v6, :cond_8c

    .line 132
    .line 133
    new-instance v6, Landroid/util/ArraySet;

    .line 134
    .line 135
    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v0, p2, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    :cond_8c
    invoke-interface {v6, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 142
    .line 143
    .line 144
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 145
    .line 146
    const/high16 p2, 0x30000000

    .line 147
    .line 148
    invoke-virtual {p0, p1, p3, p4, p2}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->wrapToRevocableFileDescriptor(Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Landroid/os/ParcelFileDescriptor;I)Landroid/os/ParcelFileDescriptor;

    .line 149
    .line 150
    .line 151
    move-result-object p0
    :try_end_97
    .catchall {:try_start_4b .. :try_end_97} :catchall_ac

    .line 152
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 153
    .line 154
    .line 155
    move-result-wide v6

    .line 156
    const/16 v8, 0x20

    .line 157
    .line 158
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 159
    .line 160
    .line 161
    iget-object p1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 162
    .line 163
    check-cast p1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 164
    .line 165
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 166
    .line 167
    .line 168
    move-result-object p1

    .line 169
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 170
    .line 171
    .line 172
    return-object p0

    .line 173
    :catchall_ac
    move-exception v0

    .line 174
    :goto_ad
    move-object p0, v0

    .line 175
    goto :goto_b9

    .line 176
    :catchall_af
    move-exception v0

    .line 177
    move-object v1, p0

    .line 178
    move-object v9, p4

    .line 179
    goto :goto_ad

    .line 180
    :catchall_b3
    move-exception v0

    .line 181
    move-object v1, p0

    .line 182
    move-object v9, p4

    .line 183
    move-object p0, v0

    .line 184
    const-wide/16 v4, 0x0

    .line 185
    .line 186
    :goto_b9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 187
    .line 188
    .line 189
    move-result-wide v6

    .line 190
    const/16 v8, 0x20

    .line 191
    .line 192
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 193
    .line 194
    .line 195
    iget-object p1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 196
    .line 197
    check-cast p1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 198
    .line 199
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 200
    .line 201
    .line 202
    move-result-object p1

    .line 203
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 204
    .line 205
    .line 206
    throw p0

    .line 207
    :cond_ce
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 208
    .line 209
    const-string p1, "BLOB_STORAGE is not available on this AppSearch implementation."

    .line 210
    .line 211
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 212
    .line 213
    .line 214
    throw p0
.end method

.method public final optimize(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 13

    .line 1
    const-string v0, "AppSearchImpl"

    .line 2
    .line 3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 4
    .line 5
    .line 6
    move-result-wide v2

    .line 7
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 8
    .line 9
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 16
    .line 17
    .line 18
    :try_start_11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 19
    .line 20
    .line 21
    move-result-wide v4
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_c9

    .line 22
    sub-long v6, v4, v2

    .line 23
    .line 24
    long-to-int v1, v6

    .line 25
    :try_start_18
    const-string v6, "optimize, request"

    .line 26
    .line 27
    invoke-static {v0, v6}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    iget-object v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 31
    .line 32
    invoke-interface {v6}, Lcom/google/android/icing/IcingSearchEngineInterface;->optimize()Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 33
    .line 34
    .line 35
    move-result-object v6

    .line 36
    const-string v7, "optimize, response"

    .line 37
    .line 38
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 39
    .line 40
    .line 41
    move-result-object v8

    .line 42
    invoke-static {v0, v7, v8, v6}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->getGetVmLatencyMs()I

    .line 46
    .line 47
    .line 48
    move-result v7

    .line 49
    invoke-virtual {p2, v7}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 53
    .line 54
    .line 55
    move-result-object p2

    .line 56
    invoke-static {p2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->statusProtoToResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto;)I

    .line 57
    .line 58
    .line 59
    move-result p2

    .line 60
    iput p2, p1, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mStatusCode:I

    .line 61
    .line 62
    invoke-virtual {p1, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 63
    .line 64
    .line 65
    move-result-object p2

    .line 66
    check-cast p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;

    .line 67
    .line 68
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 69
    .line 70
    invoke-virtual {p2, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    check-cast p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;

    .line 75
    .line 76
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 77
    .line 78
    invoke-virtual {p2, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 79
    .line 80
    .line 81
    move-result-object p2

    .line 82
    check-cast p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;

    .line 83
    .line 84
    iget-boolean v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 85
    .line 86
    invoke-virtual {p2, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 87
    .line 88
    .line 89
    move-result-object p2

    .line 90
    check-cast p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;

    .line 91
    .line 92
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->getGetVmLatencyMs()I

    .line 93
    .line 94
    .line 95
    move-result v1

    .line 96
    invoke-virtual {p2, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->getOptimizeStats()Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;

    .line 100
    .line 101
    .line 102
    move-result-object p2

    .line 103
    invoke-static {p2, p1}, Lcom/android/server/appsearch/external/localstorage/AppSearchLoggerHelper;->copyNativeStats(Lcom/android/server/appsearch/icing/proto/OptimizeStatsProto;Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    invoke-static {p1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->getBlobFileNamesToRemoveList()Ljava/util/List;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    const/4 p2, 0x0

    .line 118
    :goto_75
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 119
    .line 120
    .line 121
    move-result v1
    :try_end_79
    .catchall {:try_start_18 .. :try_end_79} :catchall_c5

    .line 122
    if-ge p2, v1, :cond_ae

    .line 123
    .line 124
    :try_start_7b
    new-instance v1, Ljava/io/File;

    .line 125
    .line 126
    iget-object v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 127
    .line 128
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object v7

    .line 132
    check-cast v7, Ljava/lang/String;

    .line 133
    .line 134
    invoke-direct {v1, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 138
    .line 139
    .line 140
    move-result v6

    .line 141
    if-nez v6, :cond_ab

    .line 142
    .line 143
    new-instance v6, Ljava/lang/StringBuilder;

    .line 144
    .line 145
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 146
    .line 147
    .line 148
    const-string v7, "Cannot delete the optimized blob file: "

    .line 149
    .line 150
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object v1

    .line 157
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    .line 159
    .line 160
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v1

    .line 164
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a6
    .catchall {:try_start_7b .. :try_end_a6} :catchall_a7

    .line 165
    .line 166
    .line 167
    goto :goto_ab

    .line 168
    :catchall_a7
    move-exception v0

    .line 169
    move-object p1, v0

    .line 170
    move-object v1, p0

    .line 171
    goto :goto_ce

    .line 172
    :cond_ab
    :goto_ab
    add-int/lit8 p2, p2, 0x1

    .line 173
    .line 174
    goto :goto_75

    .line 175
    :cond_ae
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 176
    .line 177
    .line 178
    move-result-wide v6

    .line 179
    const/16 v8, 0xa

    .line 180
    .line 181
    const/4 v9, 0x0

    .line 182
    move-object v1, p0

    .line 183
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 184
    .line 185
    .line 186
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 187
    .line 188
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 189
    .line 190
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 191
    .line 192
    .line 193
    move-result-object p0

    .line 194
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 195
    .line 196
    .line 197
    return-void

    .line 198
    :catchall_c5
    move-exception v0

    .line 199
    move-object v1, p0

    .line 200
    move-object p1, v0

    .line 201
    goto :goto_ce

    .line 202
    :catchall_c9
    move-exception v0

    .line 203
    move-object v1, p0

    .line 204
    move-object p1, v0

    .line 205
    const-wide/16 v4, 0x0

    .line 206
    .line 207
    :goto_ce
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 208
    .line 209
    .line 210
    move-result-wide v6

    .line 211
    const/16 v8, 0xa

    .line 212
    .line 213
    const/4 v9, 0x0

    .line 214
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 215
    .line 216
    .line 217
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 218
    .line 219
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 220
    .line 221
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 222
    .line 223
    .line 224
    move-result-object p0

    .line 225
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 226
    .line 227
    .line 228
    throw p1
.end method

.method public final persistToDisk(Ljava/lang/String;ILcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 17

    .line 1
    move-object/from16 v9, p5

    .line 2
    .line 3
    const-string v0, "AppSearchImpl"

    .line 4
    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 10
    .line 11
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 18
    .line 19
    .line 20
    const/4 v1, 0x0

    .line 21
    :try_start_14
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 22
    .line 23
    .line 24
    move-result-wide v4
    :try_end_18
    .catchall {:try_start_14 .. :try_end_18} :catchall_d9

    .line 25
    :try_start_18
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 26
    .line 27
    .line 28
    if-eqz v9, :cond_30

    .line 29
    .line 30
    iget v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 31
    .line 32
    invoke-virtual {v9, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 33
    .line 34
    .line 35
    move-result-object v6

    .line 36
    check-cast v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 37
    .line 38
    iget v7, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 39
    .line 40
    invoke-virtual {v6, v7}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 41
    .line 42
    .line 43
    goto :goto_30

    .line 44
    :catchall_2b
    move-exception v0

    .line 45
    move-object p1, v0

    .line 46
    :goto_2d
    move-object p3, v1

    .line 47
    goto/16 :goto_df

    .line 48
    .line 49
    :cond_30
    :goto_30
    if-eqz p4, :cond_60

    .line 50
    .line 51
    new-instance v6, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;

    .line 52
    .line 53
    invoke-direct {v6}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object p1, v6, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mPackageName:Ljava/lang/String;

    .line 57
    .line 58
    iput p2, v6, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mTriggerCallType:I

    .line 59
    .line 60
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 61
    .line 62
    .line 63
    sub-long p1, v4, v2

    .line 64
    .line 65
    long-to-int p1, p1

    .line 66
    invoke-virtual {v6, p1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    check-cast p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;

    .line 71
    .line 72
    iget p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 73
    .line 74
    invoke-virtual {p1, p2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    check-cast p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;

    .line 79
    .line 80
    iget p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 81
    .line 82
    invoke-virtual {p1, p2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    check-cast p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;

    .line 87
    .line 88
    iget-boolean p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 89
    .line 90
    invoke-virtual {p1, p2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    check-cast p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;
    :try_end_5f
    .catchall {:try_start_18 .. :try_end_5f} :catchall_2b

    .line 95
    .line 96
    goto :goto_61

    .line 97
    :cond_60
    move-object p1, v1

    .line 98
    :goto_61
    :try_start_61
    const-string p2, "persistToDisk, request"

    .line 99
    .line 100
    invoke-static {v0, p2, p3}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 104
    .line 105
    invoke-interface {p2, p3}, Lcom/google/android/icing/IcingSearchEngineInterface;->persistToDisk(Lcom/android/server/appsearch/icing/proto/PersistType$Code;)Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 106
    .line 107
    .line 108
    move-result-object p2
    :try_end_6c
    .catchall {:try_start_61 .. :try_end_6c} :catchall_d3

    .line 109
    if-eqz v9, :cond_7b

    .line 110
    .line 111
    :try_start_6e
    invoke-virtual {p2}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->getGetVmLatencyMs()I

    .line 112
    .line 113
    .line 114
    move-result p3

    .line 115
    invoke-virtual {v9, p3}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;
    :try_end_75
    .catchall {:try_start_6e .. :try_end_75} :catchall_76

    .line 116
    .line 117
    .line 118
    goto :goto_7b

    .line 119
    :catchall_76
    move-exception v0

    .line 120
    move-object p2, v0

    .line 121
    move-object p3, p1

    .line 122
    move-object p1, p2

    .line 123
    goto :goto_df

    .line 124
    :cond_7b
    :goto_7b
    :try_start_7b
    const-string p3, "persistToDisk, response"

    .line 125
    .line 126
    invoke-virtual {p2}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    invoke-static {v0, p3, v1, p2}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_84
    .catchall {:try_start_7b .. :try_end_84} :catchall_d3

    .line 131
    .line 132
    .line 133
    if-eqz p1, :cond_9f

    .line 134
    .line 135
    :try_start_86
    invoke-virtual {p2}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->getPersistStats()Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;

    .line 136
    .line 137
    .line 138
    move-result-object p3

    .line 139
    invoke-static {p3, p1}, Lcom/android/server/appsearch/external/localstorage/AppSearchLoggerHelper;->copyNativeStats(Lcom/android/server/appsearch/icing/proto/PersistToDiskStatsProto;Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {p2}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 143
    .line 144
    .line 145
    move-result-object p3

    .line 146
    invoke-static {p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->statusProtoToResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto;)I

    .line 147
    .line 148
    .line 149
    move-result p3

    .line 150
    iput p3, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mStatusCode:I

    .line 151
    .line 152
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 153
    .line 154
    .line 155
    move-result-wide v0

    .line 156
    sub-long/2addr v0, v2

    .line 157
    long-to-int p3, v0

    .line 158
    iput p3, p1, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;->mTotalLatencyMillis:I
    :try_end_9f
    .catchall {:try_start_86 .. :try_end_9f} :catchall_76

    .line 159
    .line 160
    :cond_9f
    :try_start_9f
    invoke-virtual {p2}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 161
    .line 162
    .line 163
    move-result-object p2

    .line 164
    invoke-static {p2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 165
    .line 166
    .line 167
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 168
    .line 169
    sget-object p3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 170
    .line 171
    invoke-virtual {p2, p3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
    :try_end_ad
    .catchall {:try_start_9f .. :try_end_ad} :catchall_d3

    .line 172
    .line 173
    .line 174
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 175
    .line 176
    .line 177
    move-result-wide v6

    .line 178
    const/16 v8, 0xb

    .line 179
    .line 180
    move-object v1, p0

    .line 181
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 182
    .line 183
    .line 184
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 185
    .line 186
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 187
    .line 188
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 189
    .line 190
    .line 191
    move-result-object p0

    .line 192
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 193
    .line 194
    .line 195
    if-eqz p4, :cond_d2

    .line 196
    .line 197
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 198
    .line 199
    .line 200
    new-instance p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;

    .line 201
    .line 202
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;)V

    .line 203
    .line 204
    .line 205
    move-object p1, p4

    .line 206
    check-cast p1, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 207
    .line 208
    invoke-virtual {p1, p0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;)V

    .line 209
    .line 210
    .line 211
    :cond_d2
    return-void

    .line 212
    :catchall_d3
    move-exception v0

    .line 213
    move-object p3, v0

    .line 214
    move-object v10, p3

    .line 215
    move-object p3, p1

    .line 216
    move-object p1, v10

    .line 217
    goto :goto_df

    .line 218
    :catchall_d9
    move-exception v0

    .line 219
    move-object p1, v0

    .line 220
    const-wide/16 v4, 0x0

    .line 221
    .line 222
    goto/16 :goto_2d

    .line 223
    .line 224
    :goto_df
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 225
    .line 226
    .line 227
    move-result-wide v6

    .line 228
    const/16 v8, 0xb

    .line 229
    .line 230
    move-object v1, p0

    .line 231
    move-object/from16 v9, p5

    .line 232
    .line 233
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 234
    .line 235
    .line 236
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 237
    .line 238
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 239
    .line 240
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 241
    .line 242
    .line 243
    move-result-object p0

    .line 244
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 245
    .line 246
    .line 247
    if-eqz p4, :cond_106

    .line 248
    .line 249
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 250
    .line 251
    .line 252
    new-instance p0, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;

    .line 253
    .line 254
    invoke-direct {p0, p3}, Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats$Builder;)V

    .line 255
    .line 256
    .line 257
    move-object p2, p4

    .line 258
    check-cast p2, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 259
    .line 260
    invoke-virtual {p2, p0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/PersistToDiskStats;)V

    .line 261
    .line 262
    .line 263
    :cond_106
    throw p1
.end method

.method public final prunePackageData(Ljava/util/Set;)V
    .registers 13

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v2

    .line 5
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 6
    .line 7
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 14
    .line 15
    .line 16
    :try_start_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 17
    .line 18
    .line 19
    move-result-wide v4
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_19a

    .line 20
    :try_start_13
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getPackageToDatabases()Ljava/util/Map;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    check-cast v0, Landroid/util/ArrayMap;

    .line 28
    .line 29
    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-interface {p1, v1}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    .line 34
    .line 35
    .line 36
    move-result v1
    :try_end_24
    .catchall {:try_start_13 .. :try_end_24} :catchall_196

    .line 37
    if-eqz v1, :cond_3d

    .line 38
    .line 39
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 40
    .line 41
    .line 42
    move-result-wide v6

    .line 43
    const/16 v8, 0x28

    .line 44
    .line 45
    const/4 v9, 0x0

    .line 46
    move-object v1, p0

    .line 47
    :goto_2e
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 48
    .line 49
    .line 50
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 51
    .line 52
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 53
    .line 54
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    :cond_3d
    move-object v1, p0

    .line 63
    :try_start_3e
    iget-boolean p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsIcingSchemaDatabaseEnabled:Z

    .line 64
    .line 65
    if-eqz p0, :cond_e9

    .line 66
    .line 67
    new-instance p0, Landroid/util/ArraySet;

    .line 68
    .line 69
    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    .line 70
    .line 71
    .line 72
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 73
    .line 74
    iget-object v6, v6, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 75
    .line 76
    check-cast v6, Landroid/util/ArrayMap;

    .line 77
    .line 78
    invoke-virtual {v6}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 79
    .line 80
    .line 81
    move-result-object v6

    .line 82
    invoke-static {v6}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 83
    .line 84
    .line 85
    move-result-object v6

    .line 86
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 87
    .line 88
    .line 89
    move-result-object v6

    .line 90
    :cond_59
    :goto_59
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 91
    .line 92
    .line 93
    move-result v7

    .line 94
    if-eqz v7, :cond_77

    .line 95
    .line 96
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v7

    .line 100
    check-cast v7, Ljava/lang/String;

    .line 101
    .line 102
    invoke-static {v7}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v8

    .line 106
    invoke-interface {p1, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result v8

    .line 110
    if-nez v8, :cond_59

    .line 111
    .line 112
    invoke-virtual {p0, v7}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    goto :goto_59

    .line 116
    :catchall_73
    move-exception v0

    .line 117
    :goto_74
    move-object p0, v0

    .line 118
    goto/16 :goto_19f

    .line 119
    .line 120
    :cond_77
    invoke-virtual {p0}, Landroid/util/ArraySet;->size()I

    .line 121
    .line 122
    .line 123
    move-result v6

    .line 124
    const/16 v7, 0x14

    .line 125
    .line 126
    if-ge v6, v7, :cond_e9

    .line 127
    .line 128
    invoke-virtual {p0}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    :goto_83
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 133
    .line 134
    .line 135
    move-result v6

    .line 136
    if-eqz v6, :cond_ec

    .line 137
    .line 138
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-result-object v6

    .line 142
    check-cast v6, Ljava/lang/String;

    .line 143
    .line 144
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto$Builder;

    .line 145
    .line 146
    .line 147
    move-result-object v7

    .line 148
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SchemaProto$Builder;

    .line 149
    .line 150
    .line 151
    move-result-object v8

    .line 152
    invoke-virtual {v8}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 153
    .line 154
    .line 155
    move-result-object v8

    .line 156
    check-cast v8, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 157
    .line 158
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 159
    .line 160
    .line 161
    iget-object v9, v7, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 162
    .line 163
    check-cast v9, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 164
    .line 165
    invoke-static {v9, v8}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->-$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;Lcom/android/server/appsearch/icing/proto/SchemaProto;)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 169
    .line 170
    .line 171
    iget-object v8, v7, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 172
    .line 173
    check-cast v8, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 174
    .line 175
    invoke-static {v8, v6}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->-$$Nest$msetDatabase(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 179
    .line 180
    .line 181
    iget-object v6, v7, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 182
    .line 183
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 184
    .line 185
    const/4 v8, 0x1

    .line 186
    invoke-static {v6, v8}, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;->-$$Nest$msetIgnoreErrorsAndDeleteDocuments(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;Z)V

    .line 187
    .line 188
    .line 189
    invoke-virtual {v7}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 190
    .line 191
    .line 192
    move-result-object v6

    .line 193
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;

    .line 194
    .line 195
    const-string v7, "AppSearchImpl"

    .line 196
    .line 197
    const-string v8, "clearPackageData.setSchema for database, request"

    .line 198
    .line 199
    invoke-static {v7, v8, v6}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 200
    .line 201
    .line 202
    iget-object v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 203
    .line 204
    invoke-interface {v7, v6}, Lcom/google/android/icing/IcingSearchEngineInterface;->setSchemaWithRequestProto(Lcom/android/server/appsearch/icing/proto/SetSchemaRequestProto;)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 205
    .line 206
    .line 207
    move-result-object v6

    .line 208
    const-string v7, "AppSearchImpl"

    .line 209
    .line 210
    const-string v8, "clearPackageData.setSchema, response"

    .line 211
    .line 212
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 213
    .line 214
    .line 215
    move-result-object v9

    .line 216
    invoke-static {v7, v8, v9, v6}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 217
    .line 218
    .line 219
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 220
    .line 221
    .line 222
    move-result-object v6

    .line 223
    invoke-static {v6}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 224
    .line 225
    .line 226
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 227
    .line 228
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 229
    .line 230
    invoke-virtual {v6, v7}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 231
    .line 232
    .line 233
    goto :goto_83

    .line 234
    :cond_e9
    invoke-virtual {v1, p1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->prunePackageDataUsingFullSetSchemaLocked(Ljava/util/Set;)V

    .line 235
    .line 236
    .line 237
    :cond_ec
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 238
    .line 239
    .line 240
    move-result-object p0

    .line 241
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 242
    .line 243
    .line 244
    move-result-object p0

    .line 245
    :cond_f4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 246
    .line 247
    .line 248
    move-result v0

    .line 249
    if-eqz v0, :cond_18d

    .line 250
    .line 251
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    check-cast v0, Ljava/util/Map$Entry;

    .line 256
    .line 257
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 258
    .line 259
    .line 260
    move-result-object v6

    .line 261
    check-cast v6, Ljava/lang/String;

    .line 262
    .line 263
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    move-result-object v0

    .line 267
    check-cast v0, Ljava/util/Set;

    .line 268
    .line 269
    invoke-interface {p1, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 270
    .line 271
    .line 272
    move-result v7

    .line 273
    if-nez v7, :cond_f4

    .line 274
    .line 275
    if-eqz v0, :cond_f4

    .line 276
    .line 277
    iget-object v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentLimiterLocked:Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;

    .line 278
    .line 279
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 280
    .line 281
    .line 282
    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    iget-object v8, v7, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentCountMap:Ljava/util/Map;

    .line 286
    .line 287
    check-cast v8, Landroid/util/ArrayMap;

    .line 288
    .line 289
    invoke-virtual {v8, v6}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    .line 291
    .line 292
    move-result-object v8

    .line 293
    check-cast v8, Ljava/lang/Integer;

    .line 294
    .line 295
    if-eqz v8, :cond_131

    .line 296
    .line 297
    iget v9, v7, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 298
    .line 299
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 300
    .line 301
    .line 302
    move-result v8

    .line 303
    sub-int/2addr v9, v8

    .line 304
    iput v9, v7, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 305
    .line 306
    :cond_131
    iget-object v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 307
    .line 308
    monitor-enter v7
    :try_end_134
    .catchall {:try_start_3e .. :try_end_134} :catchall_73

    .line 309
    :try_start_134
    iget-object v8, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 310
    .line 311
    check-cast v8, Landroid/util/ArrayMap;

    .line 312
    .line 313
    invoke-virtual {v8, v6}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    .line 315
    .line 316
    monitor-exit v7
    :try_end_13c
    .catchall {:try_start_134 .. :try_end_13c} :catchall_189

    .line 317
    :try_start_13c
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 318
    .line 319
    .line 320
    move-result-object v0

    .line 321
    :goto_140
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 322
    .line 323
    .line 324
    move-result v7

    .line 325
    if-eqz v7, :cond_f4

    .line 326
    .line 327
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 328
    .line 329
    .line 330
    move-result-object v7

    .line 331
    check-cast v7, Ljava/lang/String;

    .line 332
    .line 333
    invoke-static {v6, v7}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 334
    .line 335
    .line 336
    move-result-object v7

    .line 337
    iget-object v8, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 338
    .line 339
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 340
    .line 341
    .line 342
    iget-object v9, v8, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 343
    .line 344
    check-cast v9, Landroid/util/ArrayMap;

    .line 345
    .line 346
    invoke-virtual {v9, v7}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    move-result-object v9

    .line 350
    check-cast v9, Ljava/util/Map;

    .line 351
    .line 352
    invoke-static {v9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    .line 354
    .line 355
    iget-object v10, v8, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaParentToChildrenMap:Ljava/util/Map;

    .line 356
    .line 357
    check-cast v10, Landroid/util/ArrayMap;

    .line 358
    .line 359
    invoke-virtual {v10, v7}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    .line 361
    .line 362
    iget-object v8, v8, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaChildToTransitiveUnprefixedParentsMap:Ljava/util/Map;

    .line 363
    .line 364
    check-cast v8, Landroid/util/ArrayMap;

    .line 365
    .line 366
    invoke-virtual {v8, v7}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    .line 368
    .line 369
    invoke-interface {v9}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 370
    .line 371
    .line 372
    move-result-object v8

    .line 373
    iget-object v9, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 374
    .line 375
    if-eqz v9, :cond_17c

    .line 376
    .line 377
    const/4 v10, 0x0

    .line 378
    invoke-virtual {v9, v8, v10}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->removeVisibility(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 379
    .line 380
    .line 381
    :cond_17c
    iget-object v8, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 382
    .line 383
    iget-object v8, v8, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 384
    .line 385
    check-cast v8, Landroid/util/ArrayMap;

    .line 386
    .line 387
    invoke-virtual {v8, v7}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    .line 389
    .line 390
    move-result-object v7

    .line 391
    check-cast v7, Ljava/util/Set;
    :try_end_188
    .catchall {:try_start_13c .. :try_end_188} :catchall_73

    .line 392
    .line 393
    goto :goto_140

    .line 394
    :catchall_189
    move-exception v0

    .line 395
    move-object p0, v0

    .line 396
    :try_start_18b
    monitor-exit v7
    :try_end_18c
    .catchall {:try_start_18b .. :try_end_18c} :catchall_189

    .line 397
    :try_start_18c
    throw p0
    :try_end_18d
    .catchall {:try_start_18c .. :try_end_18d} :catchall_73

    .line 398
    :cond_18d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 399
    .line 400
    .line 401
    move-result-wide v6

    .line 402
    const/16 v8, 0x28

    .line 403
    .line 404
    const/4 v9, 0x0

    .line 405
    goto/16 :goto_2e

    .line 406
    .line 407
    :catchall_196
    move-exception v0

    .line 408
    move-object v1, p0

    .line 409
    goto/16 :goto_74

    .line 410
    .line 411
    :catchall_19a
    move-exception v0

    .line 412
    move-object v1, p0

    .line 413
    move-object p0, v0

    .line 414
    const-wide/16 v4, 0x0

    .line 415
    .line 416
    :goto_19f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 417
    .line 418
    .line 419
    move-result-wide v6

    .line 420
    const/16 v8, 0x28

    .line 421
    .line 422
    const/4 v9, 0x0

    .line 423
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 424
    .line 425
    .line 426
    iget-object p1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 427
    .line 428
    check-cast p1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 429
    .line 430
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 431
    .line 432
    .line 433
    move-result-object p1

    .line 434
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 435
    .line 436
    .line 437
    throw p0
.end method

.method public final prunePackageDataUsingFullSetSchemaLocked(Ljava/util/Set;)V
    .registers 7

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getSchemaProtoLocked(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SchemaProto$Builder;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    const/4 v2, 0x0

    .line 11
    :goto_a
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesCount()I

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    if-ge v2, v3, :cond_33

    .line 16
    .line 17
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypes(I)Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 18
    .line 19
    .line 20
    move-result-object v3

    .line 21
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getSchemaType()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    invoke-static {v3}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v3

    .line 29
    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    if-eqz v3, :cond_30

    .line 34
    .line 35
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypes(I)Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 40
    .line 41
    .line 42
    iget-object v4, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 43
    .line 44
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 45
    .line 46
    invoke-static {v4, v3}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->-$$Nest$maddTypes(Lcom/android/server/appsearch/icing/proto/SchemaProto;Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;)V

    .line 47
    .line 48
    .line 49
    :cond_30
    add-int/lit8 v2, v2, 0x1

    .line 50
    .line 51
    goto :goto_a

    .line 52
    :cond_33
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 57
    .line 58
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesCount()I

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    const-string v1, "AppSearchImpl"

    .line 67
    .line 68
    const-string v2, "clearPackageData.setSchema, request"

    .line 69
    .line 70
    invoke-static {v1, v2, v0, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 74
    .line 75
    const/4 v2, 0x1

    .line 76
    invoke-interface {v0, p1, v2}, Lcom/google/android/icing/IcingSearchEngineInterface;->setSchema(Lcom/android/server/appsearch/icing/proto/SchemaProto;Z)Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    const-string v0, "clearPackageData.setSchema, response"

    .line 81
    .line 82
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 83
    .line 84
    .line 85
    move-result-object v2

    .line 86
    invoke-static {v1, v0, v2, p1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    invoke-static {p1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 94
    .line 95
    .line 96
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 97
    .line 98
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 99
    .line 100
    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    return-void
.end method

.method public final putDocument(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GenericDocument;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 15

    .line 1
    const-string v0, "AppSearchImpl"

    .line 2
    .line 3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 4
    .line 5
    .line 6
    move-result-wide v2

    .line 7
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 8
    .line 9
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 10
    .line 11
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 16
    .line 17
    .line 18
    :try_start_11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 19
    .line 20
    .line 21
    move-result-wide v4
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_f9

    .line 22
    :try_start_15
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 23
    .line 24
    invoke-virtual {p4, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 29
    .line 30
    iget v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 31
    .line 32
    invoke-virtual {v1, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 36
    .line 37
    .line 38
    invoke-static {p1, p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 43
    .line 44
    .line 45
    invoke-static {p3}, Lcom/android/server/appsearch/external/localstorage/converter/GenericDocumentToProtoConverter;->toDocumentProto(Landroid/app/appsearch/GenericDocument;)Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 46
    .line 47
    .line 48
    move-result-object p3

    .line 49
    invoke-virtual {p3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 50
    .line 51
    .line 52
    move-result-object p3

    .line 53
    check-cast p3, Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;

    .line 54
    .line 55
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 56
    .line 57
    .line 58
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 59
    .line 60
    .line 61
    invoke-static {p3, p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->addPrefixToDocument(Lcom/android/server/appsearch/icing/proto/DocumentProto$Builder;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 65
    .line 66
    .line 67
    invoke-virtual {p3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 68
    .line 69
    .line 70
    move-result-object p3

    .line 71
    check-cast p3, Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 72
    .line 73
    invoke-virtual {p3}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getUri()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-virtual {p3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->getSerializedSize()I

    .line 78
    .line 79
    .line 80
    move-result v6

    .line 81
    invoke-virtual {p0, p1, v1, v6}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->enforceLimitConfigLocked(Ljava/lang/String;Ljava/lang/String;I)V

    .line 82
    .line 83
    .line 84
    const-string v1, "putDocument, request"

    .line 85
    .line 86
    invoke-virtual {p3}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getUri()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v6

    .line 90
    invoke-static {v0, v1, v6, p3}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 94
    .line 95
    invoke-interface {v1, p3}, Lcom/google/android/icing/IcingSearchEngineInterface;->put(Lcom/android/server/appsearch/icing/proto/DocumentProto;)Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    iget-object v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 100
    .line 101
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 102
    .line 103
    invoke-virtual {v6, v7}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    const-string v6, "putDocument, response"

    .line 107
    .line 108
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 109
    .line 110
    .line 111
    move-result-object v7

    .line 112
    invoke-static {v0, v6, v7, v1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getGetVmLatencyMs()I

    .line 116
    .line 117
    .line 118
    move-result v0

    .line 119
    invoke-virtual {p4, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 120
    .line 121
    .line 122
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 127
    .line 128
    .line 129
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 130
    .line 131
    invoke-virtual {p3}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getNamespace()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object p3
    :try_end_86
    .catchall {:try_start_15 .. :try_end_86} :catchall_ee

    .line 135
    :try_start_86
    iget-object v0, v0, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;
    :try_end_88
    .catchall {:try_start_86 .. :try_end_88} :catchall_f3

    .line 136
    .line 137
    :try_start_88
    check-cast v0, Landroid/util/ArrayMap;

    .line 138
    .line 139
    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    .line 141
    .line 142
    move-result-object v6

    .line 143
    check-cast v6, Ljava/util/Set;
    :try_end_90
    .catchall {:try_start_88 .. :try_end_90} :catchall_ee

    .line 144
    .line 145
    if-nez v6, :cond_9a

    .line 146
    .line 147
    :try_start_92
    new-instance v6, Landroid/util/ArraySet;

    .line 148
    .line 149
    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v0, p2, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9a
    .catchall {:try_start_92 .. :try_end_9a} :catchall_d5

    .line 153
    .line 154
    .line 155
    :cond_9a
    :try_start_9a
    invoke-interface {v6, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->getWasReplacement()Z

    .line 159
    .line 160
    .line 161
    move-result p2
    :try_end_a1
    .catchall {:try_start_9a .. :try_end_a1} :catchall_ee

    .line 162
    if-nez p2, :cond_d8

    .line 163
    .line 164
    :try_start_a3
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentLimiterLocked:Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;

    .line 165
    .line 166
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 167
    .line 168
    .line 169
    iget p3, p2, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 170
    .line 171
    add-int/lit8 p3, p3, 0x1

    .line 172
    .line 173
    iput p3, p2, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 174
    .line 175
    iget-object p3, p2, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentCountMap:Ljava/util/Map;

    .line 176
    .line 177
    const/4 v0, 0x0

    .line 178
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 179
    .line 180
    .line 181
    move-result-object v0

    .line 182
    check-cast p3, Landroid/util/ArrayMap;

    .line 183
    .line 184
    invoke-virtual {p3, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object p3

    .line 188
    if-eqz p3, :cond_be

    .line 189
    .line 190
    move-object v0, p3

    .line 191
    :cond_be
    check-cast v0, Ljava/lang/Integer;

    .line 192
    .line 193
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 194
    .line 195
    .line 196
    move-result p3

    .line 197
    add-int/lit8 p3, p3, 0x1

    .line 198
    .line 199
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 200
    .line 201
    .line 202
    move-result-object p3

    .line 203
    iget-object p2, p2, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentCountMap:Ljava/util/Map;

    .line 204
    .line 205
    check-cast p2, Landroid/util/ArrayMap;

    .line 206
    .line 207
    invoke-virtual {p2, p1, p3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d1
    .catchall {:try_start_a3 .. :try_end_d1} :catchall_d5

    .line 208
    .line 209
    .line 210
    goto :goto_d8

    .line 211
    :goto_d2
    move-object v1, p0

    .line 212
    move-object v9, p4

    .line 213
    goto :goto_ff

    .line 214
    :catchall_d5
    move-exception v0

    .line 215
    move-object p1, v0

    .line 216
    goto :goto_d2

    .line 217
    :cond_d8
    :goto_d8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 218
    .line 219
    .line 220
    move-result-wide v6

    .line 221
    const/4 v8, 0x6

    .line 222
    move-object v1, p0

    .line 223
    move-object v9, p4

    .line 224
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 225
    .line 226
    .line 227
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 228
    .line 229
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 230
    .line 231
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 232
    .line 233
    .line 234
    move-result-object p0

    .line 235
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 236
    .line 237
    .line 238
    return-void

    .line 239
    :catchall_ee
    move-exception v0

    .line 240
    move-object v1, p0

    .line 241
    move-object v9, p4

    .line 242
    move-object p1, v0

    .line 243
    goto :goto_ff

    .line 244
    :catchall_f3
    move-exception v0

    .line 245
    move-object v1, p0

    .line 246
    move-object v9, p4

    .line 247
    move-object p0, v0

    .line 248
    move-object p1, p0

    .line 249
    goto :goto_ff

    .line 250
    :catchall_f9
    move-exception v0

    .line 251
    move-object v1, p0

    .line 252
    move-object v9, p4

    .line 253
    move-object p1, v0

    .line 254
    const-wide/16 v4, 0x0

    .line 255
    .line 256
    :goto_ff
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 257
    .line 258
    .line 259
    move-result-wide v6

    .line 260
    const/4 v8, 0x6

    .line 261
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 262
    .line 263
    .line 264
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 265
    .line 266
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 267
    .line 268
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 269
    .line 270
    .line 271
    move-result-object p0

    .line 272
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 273
    .line 274
    .line 275
    throw p1
.end method

.method public final query(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Lcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;
    .registers 26

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    move-object/from16 v10, p5

    .line 6
    .line 7
    move-object/from16 v9, p6

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v2

    .line 13
    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 14
    .line 15
    check-cast v4, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 16
    .line 17
    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 22
    .line 23
    .line 24
    const/4 v4, 0x0

    .line 25
    move-object v6, v4

    .line 26
    :try_start_19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 27
    .line 28
    .line 29
    move-result-wide v4
    :try_end_1d
    .catchall {:try_start_19 .. :try_end_1d} :catchall_131

    .line 30
    if-eqz v10, :cond_56

    .line 31
    .line 32
    :try_start_1f
    new-instance v7, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 33
    .line 34
    const/4 v8, 0x1

    .line 35
    invoke-direct {v7, v0, v8}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;-><init>(Ljava/lang/String;I)V

    .line 36
    .line 37
    .line 38
    move-object/from16 v8, p2

    .line 39
    .line 40
    iput-object v8, v7, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mDatabase:Ljava/lang/String;

    .line 41
    .line 42
    invoke-virtual/range {p4 .. p4}, Landroid/app/appsearch/SearchSpec;->getSearchSourceLogTag()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v11

    .line 46
    iput-object v11, v7, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mSearchSourceLogTag:Ljava/lang/String;

    .line 47
    .line 48
    iget-boolean v11, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 49
    .line 50
    invoke-virtual {v7, v11}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 51
    .line 52
    .line 53
    move-result-object v7

    .line 54
    check-cast v7, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 55
    .line 56
    iget v11, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 57
    .line 58
    invoke-virtual {v7, v11}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 59
    .line 60
    .line 61
    move-result-object v7

    .line 62
    check-cast v7, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 63
    .line 64
    iget v11, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 65
    .line 66
    invoke-virtual {v7, v11}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 67
    .line 68
    .line 69
    move-result-object v7

    .line 70
    check-cast v7, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 71
    .line 72
    sub-long v11, v4, v2

    .line 73
    .line 74
    long-to-int v11, v11

    .line 75
    invoke-virtual {v7, v11}, Landroid/app/appsearch/stats/BaseStats$Builder;->setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    check-cast v7, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;
    :try_end_50
    .catchall {:try_start_1f .. :try_end_50} :catchall_52

    .line 80
    .line 81
    move-object v11, v7

    .line 82
    goto :goto_59

    .line 83
    :catchall_52
    move-exception v0

    .line 84
    :goto_53
    move-object v11, v6

    .line 85
    goto/16 :goto_136

    .line 86
    .line 87
    :cond_56
    move-object/from16 v8, p2

    .line 88
    .line 89
    move-object v11, v6

    .line 90
    :goto_59
    if-eqz v9, :cond_6c

    .line 91
    .line 92
    :try_start_5b
    iget v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 93
    .line 94
    invoke-virtual {v9, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 95
    .line 96
    .line 97
    move-result-object v6

    .line 98
    check-cast v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 99
    .line 100
    iget v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 101
    .line 102
    invoke-virtual {v6, v7}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 103
    .line 104
    .line 105
    goto :goto_6c

    .line 106
    :catchall_69
    move-exception v0

    .line 107
    goto/16 :goto_136

    .line 108
    .line 109
    :cond_6c
    :goto_6c
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 110
    .line 111
    .line 112
    invoke-virtual/range {p4 .. p4}, Landroid/app/appsearch/SearchSpec;->getFilterPackageNames()Ljava/util/List;

    .line 113
    .line 114
    .line 115
    move-result-object v6

    .line 116
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    .line 117
    .line 118
    .line 119
    move-result v7

    .line 120
    if-nez v7, :cond_b4

    .line 121
    .line 122
    invoke-interface {v6, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    move-result v6

    .line 126
    if-nez v6, :cond_b4

    .line 127
    .line 128
    if-eqz v11, :cond_87

    .line 129
    .line 130
    if-eqz v10, :cond_87

    .line 131
    .line 132
    const/16 v0, 0x8

    .line 133
    .line 134
    iput v0, v11, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mStatusCode:I

    .line 135
    .line 136
    :cond_87
    new-instance v0, Landroid/app/appsearch/SearchResultPage;

    .line 137
    .line 138
    invoke-direct {v0}, Landroid/app/appsearch/SearchResultPage;-><init>()V
    :try_end_8c
    .catchall {:try_start_5b .. :try_end_8c} :catchall_69

    .line 139
    .line 140
    .line 141
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 142
    .line 143
    .line 144
    move-result-wide v6

    .line 145
    const/16 v8, 0x9

    .line 146
    .line 147
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 148
    .line 149
    .line 150
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 151
    .line 152
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 153
    .line 154
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 155
    .line 156
    .line 157
    move-result-object v1

    .line 158
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 159
    .line 160
    .line 161
    if-eqz v11, :cond_b3

    .line 162
    .line 163
    if-eqz v10, :cond_b3

    .line 164
    .line 165
    :goto_a4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 166
    .line 167
    .line 168
    move-result-wide v4

    .line 169
    sub-long/2addr v4, v2

    .line 170
    long-to-int v1, v4

    .line 171
    iput v1, v11, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mTotalLatencyMillis:I

    .line 172
    .line 173
    invoke-virtual {v11}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    .line 174
    .line 175
    .line 176
    move-result-object v1

    .line 177
    invoke-interface {v10, v1}, Lcom/android/server/appsearch/InternalAppSearchLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V

    .line 178
    .line 179
    .line 180
    :cond_b3
    return-object v0

    .line 181
    :cond_b4
    :try_start_b4
    invoke-static/range {p1 .. p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v6

    .line 185
    new-instance v12, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;

    .line 186
    .line 187
    invoke-static {v6}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    .line 188
    .line 189
    .line 190
    move-result-object v15

    .line 191
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 192
    .line 193
    iget-object v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 194
    .line 195
    iget-object v8, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 196
    .line 197
    move-object/from16 v13, p3

    .line 198
    .line 199
    move-object/from16 v14, p4

    .line 200
    .line 201
    move-object/from16 v16, v6

    .line 202
    .line 203
    move-object/from16 v17, v7

    .line 204
    .line 205
    move-object/from16 v18, v8

    .line 206
    .line 207
    invoke-direct/range {v12 .. v18}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;-><init>(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)V

    .line 208
    .line 209
    .line 210
    invoke-virtual {v12}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->hasNothingToSearch()Z

    .line 211
    .line 212
    .line 213
    move-result v6
    :try_end_d5
    .catchall {:try_start_b4 .. :try_end_d5} :catchall_69

    .line 214
    if-eqz v6, :cond_fc

    .line 215
    .line 216
    :try_start_d7
    new-instance v0, Landroid/app/appsearch/SearchResultPage;

    .line 217
    .line 218
    invoke-direct {v0}, Landroid/app/appsearch/SearchResultPage;-><init>()V
    :try_end_dc
    .catchall {:try_start_d7 .. :try_end_dc} :catchall_f8

    .line 219
    .line 220
    .line 221
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 222
    .line 223
    .line 224
    move-result-wide v6

    .line 225
    const/16 v8, 0x9

    .line 226
    .line 227
    move-object/from16 v9, p6

    .line 228
    .line 229
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 230
    .line 231
    .line 232
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 233
    .line 234
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 235
    .line 236
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 237
    .line 238
    .line 239
    move-result-object v1

    .line 240
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 241
    .line 242
    .line 243
    if-eqz v11, :cond_f7

    .line 244
    .line 245
    if-eqz v10, :cond_f7

    .line 246
    .line 247
    goto :goto_a4

    .line 248
    :cond_f7
    return-object v0

    .line 249
    :catchall_f8
    move-exception v0

    .line 250
    move-object/from16 v9, p6

    .line 251
    .line 252
    goto :goto_136

    .line 253
    :cond_fc
    move-object/from16 v9, p6

    .line 254
    .line 255
    :try_start_fe
    invoke-virtual {v1, v12, v11, v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->doQueryLocked(Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;

    .line 256
    .line 257
    .line 258
    move-result-object v12

    .line 259
    invoke-virtual {v12}, Landroid/app/appsearch/SearchResultPage;->getNextPageToken()J

    .line 260
    .line 261
    .line 262
    move-result-wide v6

    .line 263
    invoke-virtual {v1, v0, v6, v7}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->addNextPageToken(Ljava/lang/String;J)V
    :try_end_109
    .catchall {:try_start_fe .. :try_end_109} :catchall_69

    .line 264
    .line 265
    .line 266
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 267
    .line 268
    .line 269
    move-result-wide v6

    .line 270
    const/16 v8, 0x9

    .line 271
    .line 272
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 273
    .line 274
    .line 275
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 276
    .line 277
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 278
    .line 279
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 280
    .line 281
    .line 282
    move-result-object v0

    .line 283
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 284
    .line 285
    .line 286
    if-eqz v11, :cond_130

    .line 287
    .line 288
    if-eqz v10, :cond_130

    .line 289
    .line 290
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 291
    .line 292
    .line 293
    move-result-wide v0

    .line 294
    sub-long/2addr v0, v2

    .line 295
    long-to-int v0, v0

    .line 296
    iput v0, v11, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mTotalLatencyMillis:I

    .line 297
    .line 298
    invoke-virtual {v11}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    .line 299
    .line 300
    .line 301
    move-result-object v0

    .line 302
    invoke-interface {v10, v0}, Lcom/android/server/appsearch/InternalAppSearchLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V

    .line 303
    .line 304
    .line 305
    :cond_130
    return-object v12

    .line 306
    :catchall_131
    move-exception v0

    .line 307
    const-wide/16 v4, 0x0

    .line 308
    .line 309
    goto/16 :goto_53

    .line 310
    .line 311
    :goto_136
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 312
    .line 313
    .line 314
    move-result-wide v6

    .line 315
    const/16 v8, 0x9

    .line 316
    .line 317
    move-object/from16 v9, p6

    .line 318
    .line 319
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 320
    .line 321
    .line 322
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 323
    .line 324
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 325
    .line 326
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 327
    .line 328
    .line 329
    move-result-object v1

    .line 330
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 331
    .line 332
    .line 333
    if-eqz v11, :cond_15f

    .line 334
    .line 335
    if-eqz v10, :cond_15f

    .line 336
    .line 337
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 338
    .line 339
    .line 340
    move-result-wide v4

    .line 341
    sub-long/2addr v4, v2

    .line 342
    long-to-int v1, v4

    .line 343
    iput v1, v11, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mTotalLatencyMillis:I

    .line 344
    .line 345
    invoke-virtual {v11}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    .line 346
    .line 347
    .line 348
    move-result-object v1

    .line 349
    invoke-interface {v10, v1}, Lcom/android/server/appsearch/InternalAppSearchLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V

    .line 350
    .line 351
    .line 352
    :cond_15f
    throw v0
.end method

.method public final rawGetAllBlobInfos()Lcom/android/server/appsearch/icing/proto/BlobProto;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 10
    .line 11
    .line 12
    :try_start_b
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 13
    .line 14
    invoke-interface {v0}, Lcom/google/android/icing/IcingSearchEngineInterface;->getAllBlobInfos()Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 15
    .line 16
    .line 17
    move-result-object v0
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_1d

    .line 18
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 19
    .line 20
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 27
    .line 28
    .line 29
    return-object v0

    .line 30
    :catchall_1d
    move-exception v0

    .line 31
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 32
    .line 33
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 34
    .line 35
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 40
    .line 41
    .line 42
    throw v0
.end method

.method public final rawGetNextPage(J)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 10
    .line 11
    .line 12
    :try_start_b
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 13
    .line 14
    invoke-interface {v0, p1, p2}, Lcom/google/android/icing/IcingSearchEngineInterface;->getNextPage(J)Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 15
    .line 16
    .line 17
    move-result-object p1
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_1d

    .line 18
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 19
    .line 20
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 27
    .line 28
    .line 29
    return-object p1

    .line 30
    :catchall_1d
    move-exception p1

    .line 31
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 32
    .line 33
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 34
    .line 35
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 40
    .line 41
    .line 42
    throw p1
.end method

.method public final rawGetSchema()Lcom/android/server/appsearch/icing/proto/SchemaProto;
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 10
    .line 11
    .line 12
    :try_start_b
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 13
    .line 14
    invoke-interface {v0}, Lcom/google/android/icing/IcingSearchEngineInterface;->getSchema()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->getSchema()Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 19
    .line 20
    .line 21
    move-result-object v0
    :try_end_15
    .catchall {:try_start_b .. :try_end_15} :catchall_21

    .line 22
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 23
    .line 24
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 31
    .line 32
    .line 33
    return-object v0

    .line 34
    :catchall_21
    move-exception v0

    .line 35
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 36
    .line 37
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 38
    .line 39
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 44
    .line 45
    .line 46
    throw v0
.end method

.method public final rawSearch(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto;
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 10
    .line 11
    .line 12
    :try_start_b
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 13
    .line 14
    invoke-interface {v0, p1, p2, p3}, Lcom/google/android/icing/IcingSearchEngineInterface;->search(Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Lcom/android/server/appsearch/icing/proto/ScoringSpecProto;Lcom/android/server/appsearch/icing/proto/ResultSpecProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 15
    .line 16
    .line 17
    move-result-object p1
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_1d

    .line 18
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 19
    .line 20
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 27
    .line 28
    .line 29
    return-object p1

    .line 30
    :catchall_1d
    move-exception p1

    .line 31
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 32
    .line 33
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 34
    .line 35
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 40
    .line 41
    .line 42
    throw p1
.end method

.method public final registerObserverCallback(Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Ljava/lang/String;Landroid/app/appsearch/observer/ObserverSpec;Ljava/util/concurrent/Executor;Lcom/android/server/appsearch/observer/AppSearchObserverProxy;)V
    .registers 8

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mLock:Ljava/lang/Object;

    .line 4
    .line 5
    monitor-enter v0

    .line 6
    :try_start_5
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mObserversLocked:Ljava/util/Map;

    .line 7
    .line 8
    check-cast v1, Landroid/util/ArrayMap;

    .line 9
    .line 10
    invoke-virtual {v1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    check-cast v1, Ljava/util/List;

    .line 15
    .line 16
    if-nez v1, :cond_20

    .line 17
    .line 18
    new-instance v1, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .line 22
    .line 23
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mObserversLocked:Ljava/util/Map;

    .line 24
    .line 25
    check-cast p0, Landroid/util/ArrayMap;

    .line 26
    .line 27
    invoke-virtual {p0, p2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    goto :goto_20

    .line 31
    :catchall_1e
    move-exception p0

    .line 32
    goto :goto_49

    .line 33
    :cond_20
    :goto_20
    new-instance p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;

    .line 34
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    .line 37
    .line 38
    new-instance p2, Landroid/util/ArrayMap;

    .line 39
    .line 40
    invoke-direct {p2}, Landroid/util/ArrayMap;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object p2, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mDocumentChanges:Ljava/util/Map;

    .line 44
    .line 45
    new-instance p2, Landroid/util/ArrayMap;

    .line 46
    .line 47
    invoke-direct {p2}, Landroid/util/ArrayMap;-><init>()V

    .line 48
    .line 49
    .line 50
    iput-object p2, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mSchemaChanges:Ljava/util/Map;

    .line 51
    .line 52
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mListeningPackageAccess:Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 53
    .line 54
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    iput-object p3, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mObserverSpec:Landroid/app/appsearch/observer/ObserverSpec;

    .line 58
    .line 59
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    iput-object p4, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mExecutor:Ljava/util/concurrent/Executor;

    .line 63
    .line 64
    iput-object p5, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mObserverCallback:Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

    .line 65
    .line 66
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 67
    .line 68
    .line 69
    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    monitor-exit v0

    .line 73
    return-void

    .line 74
    :goto_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_5 .. :try_end_4a} :catchall_1e

    .line 75
    throw p0
.end method

.method public final remove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 21

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v7, p3

    .line 4
    .line 5
    move-object/from16 v10, p4

    .line 6
    .line 7
    const-string v3, "VS#Pkg"

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v11

    .line 13
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 14
    .line 15
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 22
    .line 23
    .line 24
    :try_start_17
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 25
    .line 26
    .line 27
    move-result-wide v13
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_104

    .line 28
    :try_start_1b
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 29
    .line 30
    .line 31
    if-eqz v10, :cond_2d

    .line 32
    .line 33
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 34
    .line 35
    invoke-virtual {v10, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 40
    .line 41
    iget v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 42
    .line 43
    invoke-virtual {v0, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 44
    .line 45
    .line 46
    :cond_2d
    move-object/from16 v4, p1

    .line 47
    .line 48
    goto :goto_35

    .line 49
    :catchall_30
    move-exception v0

    .line 50
    move-wide v2, v11

    .line 51
    :goto_32
    move-wide v4, v13

    .line 52
    goto/16 :goto_10a

    .line 53
    .line 54
    :goto_35
    invoke-static {v3, v4}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    move-object/from16 v5, p2

    .line 59
    .line 60
    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 65
    .line 66
    invoke-virtual {v2, v3}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->isPackageObserved(Ljava/lang/String;)Z

    .line 67
    .line 68
    .line 69
    move-result v2
    :try_end_45
    .catchall {:try_start_1b .. :try_end_45} :catchall_30

    .line 70
    const-string v6, ", "

    .line 71
    .line 72
    const-string v8, "AppSearchImpl"

    .line 73
    .line 74
    if-eqz v2, :cond_96

    .line 75
    .line 76
    :try_start_4b
    invoke-static {}, Landroid/app/appsearch/util/LogUtil;->isPiiTraceEnabled()Z

    .line 77
    .line 78
    .line 79
    move-result v2

    .line 80
    if-eqz v2, :cond_68

    .line 81
    .line 82
    const-string v2, "removeById, getRequest"

    .line 83
    .line 84
    new-instance v9, Ljava/lang/StringBuilder;

    .line 85
    .line 86
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v9

    .line 102
    invoke-static {v8, v2, v9}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 103
    .line 104
    .line 105
    :cond_68
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 106
    .line 107
    sget-object v9, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->GET_RESULT_SPEC_NO_PROPERTIES:Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;

    .line 108
    .line 109
    invoke-interface {v2, v0, v7, v9}, Lcom/google/android/icing/IcingSearchEngineInterface;->get(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/GetResultSpecProto;)Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 110
    .line 111
    .line 112
    move-result-object v2

    .line 113
    if-eqz v10, :cond_79

    .line 114
    .line 115
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getGetVmLatencyMs()I

    .line 116
    .line 117
    .line 118
    move-result v9

    .line 119
    invoke-virtual {v10, v9}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 120
    .line 121
    .line 122
    :cond_79
    const-string v9, "removeById, getResponse"

    .line 123
    .line 124
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 125
    .line 126
    .line 127
    move-result-object v15

    .line 128
    invoke-static {v8, v9, v15, v2}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 132
    .line 133
    .line 134
    move-result-object v9

    .line 135
    invoke-static {v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->getDocument()Lcom/android/server/appsearch/icing/proto/DocumentProto;

    .line 139
    .line 140
    .line 141
    move-result-object v2

    .line 142
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentProto;->getSchema()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v2

    .line 146
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v2

    .line 150
    goto :goto_97

    .line 151
    :cond_96
    const/4 v2, 0x0

    .line 152
    :goto_97
    invoke-static {}, Landroid/app/appsearch/util/LogUtil;->isPiiTraceEnabled()Z

    .line 153
    .line 154
    .line 155
    move-result v9

    .line 156
    if-eqz v9, :cond_b4

    .line 157
    .line 158
    const-string v9, "removeById, request"

    .line 159
    .line 160
    new-instance v15, Ljava/lang/StringBuilder;

    .line 161
    .line 162
    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 163
    .line 164
    .line 165
    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    .line 167
    .line 168
    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    .line 170
    .line 171
    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    .line 173
    .line 174
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v6

    .line 178
    invoke-static {v8, v9, v6}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 179
    .line 180
    .line 181
    :cond_b4
    iget-object v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 182
    .line 183
    invoke-interface {v6, v0, v7}, Lcom/google/android/icing/IcingSearchEngineInterface;->delete(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 184
    .line 185
    .line 186
    move-result-object v0

    .line 187
    if-eqz v10, :cond_c3

    .line 188
    .line 189
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->getGetVmLatencyMs()I

    .line 190
    .line 191
    .line 192
    move-result v6

    .line 193
    invoke-virtual {v10, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 194
    .line 195
    .line 196
    :cond_c3
    const-string v6, "removeById, response"

    .line 197
    .line 198
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 199
    .line 200
    .line 201
    move-result-object v9

    .line 202
    invoke-static {v8, v6, v9, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 203
    .line 204
    .line 205
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 206
    .line 207
    .line 208
    move-result-object v0

    .line 209
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 210
    .line 211
    .line 212
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 213
    .line 214
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 215
    .line 216
    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 217
    .line 218
    .line 219
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentLimiterLocked:Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;

    .line 220
    .line 221
    const/4 v6, 0x1

    .line 222
    invoke-virtual {v0, v3, v6}, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->reportDocumentsRemoved(Ljava/lang/String;I)V

    .line 223
    .line 224
    .line 225
    if-eqz v2, :cond_ec

    .line 226
    .line 227
    move-object v6, v2

    .line 228
    iget-object v2, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 229
    .line 230
    iget-object v8, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 231
    .line 232
    iget-object v9, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mVisibilityCheckerLocked:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 233
    .line 234
    invoke-virtual/range {v2 .. v9}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->onDocumentChange(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;)V
    :try_end_ec
    .catchall {:try_start_4b .. :try_end_ec} :catchall_30

    .line 235
    .line 236
    .line 237
    :cond_ec
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 238
    .line 239
    .line 240
    move-result-wide v6

    .line 241
    const/16 v8, 0x8

    .line 242
    .line 243
    move-object v9, v10

    .line 244
    move-wide v2, v11

    .line 245
    move-wide v4, v13

    .line 246
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 247
    .line 248
    .line 249
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 250
    .line 251
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 252
    .line 253
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 254
    .line 255
    .line 256
    move-result-object v0

    .line 257
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 258
    .line 259
    .line 260
    return-void

    .line 261
    :catchall_104
    move-exception v0

    .line 262
    move-wide v2, v11

    .line 263
    const-wide/16 v13, 0x0

    .line 264
    .line 265
    goto/16 :goto_32

    .line 266
    .line 267
    :goto_10a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 268
    .line 269
    .line 270
    move-result-wide v6

    .line 271
    const/16 v8, 0x8

    .line 272
    .line 273
    move-object/from16 v9, p4

    .line 274
    .line 275
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 276
    .line 277
    .line 278
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 279
    .line 280
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 281
    .line 282
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 283
    .line 284
    .line 285
    move-result-object v1

    .line 286
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 287
    .line 288
    .line 289
    throw v0
.end method

.method public final removeBlob(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 16

    .line 1
    const-string v0, "Cannot delete the blob file: "

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 4
    .line 5
    if-eqz v1, :cond_b3

    .line 6
    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 8
    .line 9
    .line 10
    move-result-wide v3

    .line 11
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 12
    .line 13
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 14
    .line 15
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 20
    .line 21
    .line 22
    :try_start_15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 23
    .line 24
    .line 25
    move-result-wide v5
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_98

    .line 26
    :try_start_19
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 27
    .line 28
    .line 29
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 30
    .line 31
    invoke-virtual {p4, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 36
    .line 37
    iget v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 38
    .line 39
    invoke-virtual {v1, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 40
    .line 41
    .line 42
    invoke-static {p1, p2, p3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->verifyCallingBlobHandle(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;)V

    .line 43
    .line 44
    .line 45
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 46
    .line 47
    invoke-static {p3}, Lcom/android/server/appsearch/external/localstorage/converter/BlobHandleToProtoConverter;->toBlobHandleProto(Landroid/app/appsearch/AppSearchBlobHandle;)Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    invoke-interface {p2, v1}, Lcom/google/android/icing/IcingSearchEngineInterface;->removeBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 52
    .line 53
    .line 54
    move-result-object p2

    .line 55
    invoke-virtual {p2}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getGetVmLatencyMs()I

    .line 56
    .line 57
    .line 58
    move-result v1

    .line 59
    invoke-virtual {p4, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {p2}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 67
    .line 68
    .line 69
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 70
    .line 71
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 72
    .line 73
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    new-instance v1, Ljava/io/File;

    .line 77
    .line 78
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 79
    .line 80
    invoke-virtual {p2}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getFileName()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p2

    .line 84
    invoke-direct {v1, v2, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 88
    .line 89
    .line 90
    move-result p2

    .line 91
    if-eqz p2, :cond_7d

    .line 92
    .line 93
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mRevocableFileDescriptorStore:Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;

    .line 94
    .line 95
    invoke-virtual {p2, p1, p3}, Lcom/android/server/appsearch/FrameworkRevocableFileDescriptorStore;->revokeFdForWrite(Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;)V
    :try_end_61
    .catchall {:try_start_19 .. :try_end_61} :catchall_78

    .line 96
    .line 97
    .line 98
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 99
    .line 100
    .line 101
    move-result-wide v7

    .line 102
    const/16 v9, 0x24

    .line 103
    .line 104
    move-object v2, p0

    .line 105
    move-object v10, p4

    .line 106
    invoke-virtual/range {v2 .. v10}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 107
    .line 108
    .line 109
    iget-object p0, v2, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 110
    .line 111
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 112
    .line 113
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 118
    .line 119
    .line 120
    return-void

    .line 121
    :catchall_78
    move-exception v0

    .line 122
    move-object v2, p0

    .line 123
    move-object v10, p4

    .line 124
    :goto_7b
    move-object p0, v0

    .line 125
    goto :goto_9e

    .line 126
    :cond_7d
    move-object v2, p0

    .line 127
    move-object v10, p4

    .line 128
    :try_start_7f
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 129
    .line 130
    new-instance p1, Ljava/lang/StringBuilder;

    .line 131
    .line 132
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object p2

    .line 139
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    const/4 p2, 0x4

    .line 147
    invoke-direct {p0, p2, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 148
    .line 149
    .line 150
    throw p0
    :try_end_96
    .catchall {:try_start_7f .. :try_end_96} :catchall_96

    .line 151
    :catchall_96
    move-exception v0

    .line 152
    goto :goto_7b

    .line 153
    :catchall_98
    move-exception v0

    .line 154
    move-object v2, p0

    .line 155
    move-object v10, p4

    .line 156
    move-object p0, v0

    .line 157
    const-wide/16 v5, 0x0

    .line 158
    .line 159
    :goto_9e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 160
    .line 161
    .line 162
    move-result-wide v7

    .line 163
    const/16 v9, 0x24

    .line 164
    .line 165
    invoke-virtual/range {v2 .. v10}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 166
    .line 167
    .line 168
    iget-object p1, v2, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 169
    .line 170
    check-cast p1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 171
    .line 172
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 173
    .line 174
    .line 175
    move-result-object p1

    .line 176
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 177
    .line 178
    .line 179
    throw p0

    .line 180
    :cond_b3
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 181
    .line 182
    const-string p1, "BLOB_STORAGE is not available on this AppSearch implementation."

    .line 183
    .line 184
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 185
    .line 186
    .line 187
    throw p0
.end method

.method public final removeByQuery(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Ljava/util/Map;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 20

    .line 1
    move-object/from16 v9, p6

    .line 2
    .line 3
    invoke-virtual/range {p4 .. p4}, Landroid/app/appsearch/SearchSpec;->getJoinSpec()Landroid/app/appsearch/JoinSpec;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_106

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v2

    .line 13
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 14
    .line 15
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 22
    .line 23
    .line 24
    :try_start_17
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 25
    .line 26
    .line 27
    move-result-wide v4
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_ea

    .line 28
    :try_start_1b
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 29
    .line 30
    .line 31
    if-eqz v9, :cond_32

    .line 32
    .line 33
    iget v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 34
    .line 35
    invoke-virtual {v9, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 40
    .line 41
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 42
    .line 43
    invoke-virtual {v0, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 44
    .line 45
    .line 46
    goto :goto_32

    .line 47
    :catchall_2e
    move-exception v0

    .line 48
    :goto_2f
    move-object p1, v0

    .line 49
    goto/16 :goto_ee

    .line 50
    .line 51
    :cond_32
    :goto_32
    invoke-virtual/range {p4 .. p4}, Landroid/app/appsearch/SearchSpec;->getFilterPackageNames()Ljava/util/List;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 56
    .line 57
    .line 58
    move-result v1

    .line 59
    if-nez v1, :cond_58

    .line 60
    .line 61
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v0
    :try_end_40
    .catchall {:try_start_1b .. :try_end_40} :catchall_2e

    .line 65
    if-nez v0, :cond_58

    .line 66
    .line 67
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 68
    .line 69
    .line 70
    move-result-wide v6

    .line 71
    const/16 v8, 0xd

    .line 72
    .line 73
    move-object v1, p0

    .line 74
    :goto_49
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 75
    .line 76
    .line 77
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 78
    .line 79
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 80
    .line 81
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :cond_58
    :try_start_58
    invoke-static/range {p1 .. p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    iget-object v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 94
    .line 95
    iget-object v6, v6, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 96
    .line 97
    check-cast v6, Landroid/util/ArrayMap;

    .line 98
    .line 99
    invoke-virtual {v6}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 100
    .line 101
    .line 102
    move-result-object v6

    .line 103
    invoke-interface {v6, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v6
    :try_end_6a
    .catchall {:try_start_58 .. :try_end_6a} :catchall_2e

    .line 107
    if-nez v6, :cond_76

    .line 108
    .line 109
    :goto_6c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 110
    .line 111
    .line 112
    move-result-wide v6

    .line 113
    const/16 v8, 0xd

    .line 114
    .line 115
    move-object v1, p0

    .line 116
    :goto_73
    move-object/from16 v9, p6

    .line 117
    .line 118
    goto :goto_49

    .line 119
    :cond_76
    :try_start_76
    new-instance v6, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;

    .line 120
    .line 121
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    .line 122
    .line 123
    .line 124
    move-result-object v9

    .line 125
    iget-object v10, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 126
    .line 127
    iget-object v11, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 128
    .line 129
    iget-object v12, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 130
    .line 131
    move-object/from16 v7, p3

    .line 132
    .line 133
    move-object/from16 v8, p4

    .line 134
    .line 135
    invoke-direct/range {v6 .. v12}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;-><init>(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Lcom/android/server/appsearch/ServiceAppSearchConfig;)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v6}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->hasNothingToSearch()Z

    .line 139
    .line 140
    .line 141
    move-result v0
    :try_end_8d
    .catchall {:try_start_76 .. :try_end_8d} :catchall_2e

    .line 142
    if-eqz v0, :cond_90

    .line 143
    .line 144
    goto :goto_6c

    .line 145
    :cond_90
    move-wide v9, v2

    .line 146
    move-wide v7, v4

    .line 147
    :try_start_92
    iget-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 148
    .line 149
    invoke-virtual {v6, v0}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverter;->toSearchSpecProto(Z)Lcom/android/server/appsearch/icing/proto/SearchSpecProto;

    .line 150
    .line 151
    .line 152
    move-result-object v3

    .line 153
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 154
    .line 155
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->isPackageObserved(Ljava/lang/String;)Z

    .line 156
    .line 157
    .line 158
    move-result v0
    :try_end_9e
    .catchall {:try_start_92 .. :try_end_9e} :catchall_e5

    .line 159
    if-eqz v0, :cond_d6

    .line 160
    .line 161
    :try_start_a0
    new-instance v0, Landroid/util/ArraySet;

    .line 162
    .line 163
    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 164
    .line 165
    .line 166
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SearchSpecProto;->getSchemaTypeFiltersList()Ljava/util/List;

    .line 167
    .line 168
    .line 169
    move-result-object v2

    .line 170
    const/4 v4, 0x0

    .line 171
    :goto_aa
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 172
    .line 173
    .line 174
    move-result v5

    .line 175
    if-ge v4, v5, :cond_ce

    .line 176
    .line 177
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v5

    .line 181
    check-cast v5, Ljava/lang/String;

    .line 182
    .line 183
    invoke-static {v5}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->removePrefix(Ljava/lang/String;)Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object v6

    .line 187
    iget-object v11, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 188
    .line 189
    invoke-virtual {v11, p1, v6}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->isSchemaTypeObserved(Ljava/lang/String;Ljava/lang/String;)Z

    .line 190
    .line 191
    .line 192
    move-result v6

    .line 193
    if-eqz v6, :cond_cb

    .line 194
    .line 195
    invoke-virtual {v0, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_c5
    .catchall {:try_start_a0 .. :try_end_c5} :catchall_c6

    .line 196
    .line 197
    .line 198
    goto :goto_cb

    .line 199
    :catchall_c6
    move-exception v0

    .line 200
    move-object p1, v0

    .line 201
    move-wide v4, v7

    .line 202
    move-wide v2, v9

    .line 203
    goto :goto_ee

    .line 204
    :cond_cb
    :goto_cb
    add-int/lit8 v4, v4, 0x1

    .line 205
    .line 206
    goto :goto_aa

    .line 207
    :cond_ce
    :goto_ce
    move-object v1, p0

    .line 208
    move-object v2, p1

    .line 209
    move-object/from16 v5, p5

    .line 210
    .line 211
    move-object/from16 v6, p6

    .line 212
    .line 213
    move-object v4, v0

    .line 214
    goto :goto_d8

    .line 215
    :cond_d6
    const/4 v0, 0x0

    .line 216
    goto :goto_ce

    .line 217
    :goto_d8
    :try_start_d8
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->doRemoveByQueryLocked(Ljava/lang/String;Lcom/android/server/appsearch/icing/proto/SearchSpecProto;Ljava/util/Set;Ljava/util/Map;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_db
    .catchall {:try_start_d8 .. :try_end_db} :catchall_e5

    .line 218
    .line 219
    .line 220
    move-wide v4, v7

    .line 221
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 222
    .line 223
    .line 224
    move-result-wide v6

    .line 225
    const/16 v8, 0xd

    .line 226
    .line 227
    move-object v1, p0

    .line 228
    move-wide v2, v9

    .line 229
    goto :goto_73

    .line 230
    :catchall_e5
    move-exception v0

    .line 231
    move-wide v4, v7

    .line 232
    move-wide v2, v9

    .line 233
    goto/16 :goto_2f

    .line 234
    .line 235
    :catchall_ea
    move-exception v0

    .line 236
    move-object p1, v0

    .line 237
    const-wide/16 v4, 0x0

    .line 238
    .line 239
    :goto_ee
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 240
    .line 241
    .line 242
    move-result-wide v6

    .line 243
    const/16 v8, 0xd

    .line 244
    .line 245
    move-object v1, p0

    .line 246
    move-object/from16 v9, p6

    .line 247
    .line 248
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 249
    .line 250
    .line 251
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 252
    .line 253
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 254
    .line 255
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 256
    .line 257
    .line 258
    move-result-object p0

    .line 259
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 260
    .line 261
    .line 262
    throw p1

    .line 263
    :cond_106
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 264
    .line 265
    const-string p1, "JoinSpec not allowed in removeByQuery, but JoinSpec was provided"

    .line 266
    .line 267
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 268
    .line 269
    .line 270
    throw p0
.end method

.method public final reportUsage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZLcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 16

    .line 1
    const-string v0, "AppSearchImpl"

    .line 2
    .line 3
    move-object v1, p1

    .line 4
    move-object v2, p2

    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide p1

    .line 9
    iget-object v3, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 10
    .line 11
    check-cast v3, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 12
    .line 13
    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 18
    .line 19
    .line 20
    move-object v3, p3

    .line 21
    move-object v4, p4

    .line 22
    :try_start_15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 23
    .line 24
    .line 25
    move-result-wide p3
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_bf

    .line 26
    :try_start_19
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 27
    .line 28
    .line 29
    iget v5, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 30
    .line 31
    invoke-virtual {p8, v5}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 32
    .line 33
    .line 34
    move-result-object v5

    .line 35
    check-cast v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 36
    .line 37
    iget v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 38
    .line 39
    invoke-virtual {v5, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 40
    .line 41
    .line 42
    new-instance v5, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 45
    .line 46
    .line 47
    invoke-static {v1, v2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    if-eqz p7, :cond_45

    .line 62
    .line 63
    sget-object p7, Lcom/android/server/appsearch/icing/proto/UsageReport$UsageType;->USAGE_TYPE2:Lcom/android/server/appsearch/icing/proto/UsageReport$UsageType;

    .line 64
    .line 65
    goto :goto_47

    .line 66
    :catchall_41
    move-exception v0

    .line 67
    move-object p5, v0

    .line 68
    goto/16 :goto_c3

    .line 69
    .line 70
    :cond_45
    sget-object p7, Lcom/android/server/appsearch/icing/proto/UsageReport$UsageType;->USAGE_TYPE1:Lcom/android/server/appsearch/icing/proto/UsageReport$UsageType;

    .line 71
    .line 72
    :goto_47
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/UsageReport;->newBuilder()Lcom/android/server/appsearch/icing/proto/UsageReport$Builder;

    .line 73
    .line 74
    .line 75
    move-result-object v2
    :try_end_4b
    .catchall {:try_start_19 .. :try_end_4b} :catchall_41

    .line 76
    :try_start_4b
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 77
    .line 78
    .line 79
    iget-object v3, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 80
    .line 81
    check-cast v3, Lcom/android/server/appsearch/icing/proto/UsageReport;

    .line 82
    .line 83
    invoke-static {v3, v1}, Lcom/android/server/appsearch/icing/proto/UsageReport;->-$$Nest$msetDocumentNamespace(Lcom/android/server/appsearch/icing/proto/UsageReport;Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 87
    .line 88
    .line 89
    iget-object v1, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    check-cast v1, Lcom/android/server/appsearch/icing/proto/UsageReport;

    .line 92
    .line 93
    invoke-static {v1, v4}, Lcom/android/server/appsearch/icing/proto/UsageReport;->-$$Nest$msetDocumentUri(Lcom/android/server/appsearch/icing/proto/UsageReport;Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 97
    .line 98
    .line 99
    iget-object v1, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 100
    .line 101
    check-cast v1, Lcom/android/server/appsearch/icing/proto/UsageReport;

    .line 102
    .line 103
    invoke-static {v1, p5, p6}, Lcom/android/server/appsearch/icing/proto/UsageReport;->-$$Nest$msetUsageTimestampMs(Lcom/android/server/appsearch/icing/proto/UsageReport;J)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 107
    .line 108
    .line 109
    iget-object p5, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 110
    .line 111
    check-cast p5, Lcom/android/server/appsearch/icing/proto/UsageReport;

    .line 112
    .line 113
    invoke-static {p5, p7}, Lcom/android/server/appsearch/icing/proto/UsageReport;->-$$Nest$msetUsageType(Lcom/android/server/appsearch/icing/proto/UsageReport;Lcom/android/server/appsearch/icing/proto/UsageReport$UsageType;)V
    :try_end_73
    .catchall {:try_start_4b .. :try_end_73} :catchall_bb

    .line 114
    .line 115
    .line 116
    :try_start_73
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 117
    .line 118
    .line 119
    move-result-object p5

    .line 120
    check-cast p5, Lcom/android/server/appsearch/icing/proto/UsageReport;

    .line 121
    .line 122
    const-string p6, "reportUsage, request"

    .line 123
    .line 124
    invoke-virtual {p5}, Lcom/android/server/appsearch/icing/proto/UsageReport;->getDocumentUri()Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object p7

    .line 128
    invoke-static {v0, p6, p7, p5}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 129
    .line 130
    .line 131
    iget-object p6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 132
    .line 133
    invoke-interface {p6, p5}, Lcom/google/android/icing/IcingSearchEngineInterface;->reportUsage(Lcom/android/server/appsearch/icing/proto/UsageReport;)Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 134
    .line 135
    .line 136
    move-result-object p5

    .line 137
    invoke-virtual {p5}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->getGetVmLatencyMs()I

    .line 138
    .line 139
    .line 140
    move-result p6

    .line 141
    invoke-virtual {p8, p6}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 142
    .line 143
    .line 144
    const-string p6, "reportUsage, response"

    .line 145
    .line 146
    invoke-virtual {p5}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 147
    .line 148
    .line 149
    move-result-object p7

    .line 150
    invoke-static {v0, p6, p7, p5}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {p5}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 154
    .line 155
    .line 156
    move-result-object p5

    .line 157
    invoke-static {p5}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 158
    .line 159
    .line 160
    iget-object p5, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 161
    .line 162
    sget-object p6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 163
    .line 164
    invoke-virtual {p5, p6}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
    :try_end_a6
    .catchall {:try_start_73 .. :try_end_a6} :catchall_41

    .line 165
    .line 166
    .line 167
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 168
    .line 169
    .line 170
    move-result-wide p5

    .line 171
    const/16 p7, 0x1a

    .line 172
    .line 173
    invoke-virtual/range {p0 .. p8}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 174
    .line 175
    .line 176
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 177
    .line 178
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 179
    .line 180
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 185
    .line 186
    .line 187
    return-void

    .line 188
    :catchall_bb
    move-exception v0

    .line 189
    move-object p5, v0

    .line 190
    move-object v0, p5

    .line 191
    goto :goto_c3

    .line 192
    :catchall_bf
    move-exception v0

    .line 193
    move-object p5, v0

    .line 194
    const-wide/16 p3, 0x0

    .line 195
    .line 196
    :goto_c3
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 197
    .line 198
    .line 199
    move-result-wide p5

    .line 200
    const/16 p7, 0x1a

    .line 201
    .line 202
    invoke-virtual/range {p0 .. p8}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 203
    .line 204
    .line 205
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 206
    .line 207
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 208
    .line 209
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 210
    .line 211
    .line 212
    move-result-object p0

    .line 213
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 214
    .line 215
    .line 216
    throw v0
.end method

.method public final resetLocked(Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;)V
    .registers 8

    .line 1
    const-string v0, "AppSearchImpl"

    .line 2
    .line 3
    const-string v1, "icingSearchEngine.reset, request"

    .line 4
    .line 5
    invoke-static {v0, v1}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 9
    .line 10
    invoke-interface {v0}, Lcom/google/android/icing/IcingSearchEngineInterface;->reset()Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-string v1, "AppSearchImpl"

    .line 15
    .line 16
    const-string v2, "icingSearchEngine.reset, response"

    .line 17
    .line 18
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    invoke-static {v1, v2, v3, v0}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    const/4 v1, 0x0

    .line 26
    iput v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mOptimizeIntervalCountLocked:I

    .line 27
    .line 28
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 29
    .line 30
    iget-object v3, v2, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaMap:Ljava/util/Map;

    .line 31
    .line 32
    check-cast v3, Landroid/util/ArrayMap;

    .line 33
    .line 34
    invoke-virtual {v3}, Landroid/util/ArrayMap;->clear()V

    .line 35
    .line 36
    .line 37
    iget-object v3, v2, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaParentToChildrenMap:Ljava/util/Map;

    .line 38
    .line 39
    check-cast v3, Landroid/util/ArrayMap;

    .line 40
    .line 41
    invoke-virtual {v3}, Landroid/util/ArrayMap;->clear()V

    .line 42
    .line 43
    .line 44
    iget-object v2, v2, Lcom/android/server/appsearch/external/localstorage/SchemaCache;->mSchemaChildToTransitiveUnprefixedParentsMap:Ljava/util/Map;

    .line 45
    .line 46
    check-cast v2, Landroid/util/ArrayMap;

    .line 47
    .line 48
    invoke-virtual {v2}, Landroid/util/ArrayMap;->clear()V

    .line 49
    .line 50
    .line 51
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 52
    .line 53
    iget-object v3, v2, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mDocumentNamespaceMap:Ljava/util/Map;

    .line 54
    .line 55
    check-cast v3, Landroid/util/ArrayMap;

    .line 56
    .line 57
    invoke-virtual {v3}, Landroid/util/ArrayMap;->clear()V

    .line 58
    .line 59
    .line 60
    iget-object v2, v2, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mBlobNamespaceMap:Ljava/util/Map;

    .line 61
    .line 62
    check-cast v2, Landroid/util/ArrayMap;

    .line 63
    .line 64
    invoke-virtual {v2}, Landroid/util/ArrayMap;->clear()V

    .line 65
    .line 66
    .line 67
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 68
    .line 69
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;

    .line 70
    .line 71
    iget-object v4, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 72
    .line 73
    check-cast v4, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 74
    .line 75
    invoke-virtual {v4}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getDocumentCountLimitStartThreshold()I

    .line 76
    .line 77
    .line 78
    move-result v4

    .line 79
    iget-object v5, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 80
    .line 81
    check-cast v5, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 82
    .line 83
    invoke-virtual {v5}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getPerPackageDocumentCountLimit()I

    .line 84
    .line 85
    .line 86
    move-result v5

    .line 87
    invoke-direct {v3, v4, v5, v2}, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;-><init>(IILjava/util/List;)V

    .line 88
    .line 89
    .line 90
    iput-object v3, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mDocumentLimiterLocked:Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;

    .line 91
    .line 92
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 93
    .line 94
    monitor-enter v2

    .line 95
    :try_start_5e
    iget-object v3, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNextPageTokensLocked:Ljava/util/Map;

    .line 96
    .line 97
    check-cast v3, Landroid/util/ArrayMap;

    .line 98
    .line 99
    invoke-virtual {v3}, Landroid/util/ArrayMap;->clear()V

    .line 100
    .line 101
    .line 102
    monitor-exit v2
    :try_end_66
    .catchall {:try_start_5e .. :try_end_66} :catchall_101

    .line 103
    const/4 v2, 0x1

    .line 104
    iput-boolean v2, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mHasReset:Z

    .line 105
    .line 106
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 107
    .line 108
    .line 109
    move-result-object v2

    .line 110
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->statusProtoToResultCode(Lcom/android/server/appsearch/icing/proto/StatusProto;)I

    .line 111
    .line 112
    .line 113
    move-result v2

    .line 114
    iput v2, p1, Lcom/android/server/appsearch/external/localstorage/stats/InitializeStats$Builder;->mResetStatusCode:I

    .line 115
    .line 116
    const-string p1, "AppSearchImpl"

    .line 117
    .line 118
    new-instance v2, Ljava/lang/StringBuilder;

    .line 119
    .line 120
    const-string v3, "IcingSearchEngine Reset returned with status: "

    .line 121
    .line 122
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 126
    .line 127
    .line 128
    move-result-object v3

    .line 129
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v2

    .line 136
    invoke-static {p1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    .line 138
    .line 139
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    invoke-static {p1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 144
    .line 145
    .line 146
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 147
    .line 148
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 149
    .line 150
    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 154
    .line 155
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    .line 156
    .line 157
    .line 158
    move-result p1

    .line 159
    const/4 v0, 0x4

    .line 160
    if-eqz p1, :cond_b2

    .line 161
    .line 162
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 163
    .line 164
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 165
    .line 166
    .line 167
    move-result p1

    .line 168
    if-eqz p1, :cond_aa

    .line 169
    .line 170
    goto :goto_b2

    .line 171
    :cond_aa
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 172
    .line 173
    const-string p1, "The blob file directory is a file and cannot delete it."

    .line 174
    .line 175
    invoke-direct {p0, v0, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 176
    .line 177
    .line 178
    throw p0

    .line 179
    :cond_b2
    :goto_b2
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 180
    .line 181
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    .line 182
    .line 183
    .line 184
    move-result p1

    .line 185
    if-nez p1, :cond_cb

    .line 186
    .line 187
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 188
    .line 189
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 190
    .line 191
    .line 192
    move-result p1

    .line 193
    if-eqz p1, :cond_c3

    .line 194
    .line 195
    goto :goto_cb

    .line 196
    :cond_c3
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 197
    .line 198
    const-string p1, "The blob file directory does not exist and cannot create a new one."

    .line 199
    .line 200
    invoke-direct {p0, v0, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 201
    .line 202
    .line 203
    throw p0

    .line 204
    :cond_cb
    :goto_cb
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 205
    .line 206
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 207
    .line 208
    .line 209
    move-result-object p0

    .line 210
    if-eqz p0, :cond_f9

    .line 211
    .line 212
    :goto_d3
    array-length p1, p0

    .line 213
    if-ge v1, p1, :cond_f8

    .line 214
    .line 215
    aget-object p1, p0, v1

    .line 216
    .line 217
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 218
    .line 219
    .line 220
    move-result v0

    .line 221
    if-nez v0, :cond_f5

    .line 222
    .line 223
    const-string v0, "AppSearchImpl"

    .line 224
    .line 225
    new-instance v2, Ljava/lang/StringBuilder;

    .line 226
    .line 227
    const-string v3, "Cannot delete the blob file: "

    .line 228
    .line 229
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 230
    .line 231
    .line 232
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    move-result-object p1

    .line 236
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    .line 238
    .line 239
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object p1

    .line 243
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    .line 245
    .line 246
    :cond_f5
    add-int/lit8 v1, v1, 0x1

    .line 247
    .line 248
    goto :goto_d3

    .line 249
    :cond_f8
    return-void

    .line 250
    :cond_f9
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 251
    .line 252
    const-string p1, "Cannot list the blob files."

    .line 253
    .line 254
    invoke-direct {p0, v0, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 255
    .line 256
    .line 257
    throw p0

    .line 258
    :catchall_101
    move-exception p0

    .line 259
    :try_start_102
    monitor-exit v2
    :try_end_103
    .catchall {:try_start_102 .. :try_end_103} :catchall_101

    .line 260
    throw p0
.end method

.method public final retrieveFileDescriptorLocked(Lcom/android/server/appsearch/icing/proto/BlobProto;I)Landroid/os/ParcelFileDescriptor;
    .registers 4

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 6
    .line 7
    .line 8
    new-instance v0, Ljava/io/File;

    .line 9
    .line 10
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 11
    .line 12
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getFileName()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-static {v0, p2}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method

.method public final retrieveMoreResultsLocked(JILcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 25

    .line 1
    move-object/from16 v0, p4

    .line 2
    .line 3
    move-object/from16 v1, p5

    .line 4
    .line 5
    move-object/from16 v2, p6

    .line 6
    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 8
    .line 9
    .line 10
    move-result-wide v3

    .line 11
    const/4 v5, 0x0

    .line 12
    move/from16 v7, p3

    .line 13
    .line 14
    move v8, v5

    .line 15
    move v9, v8

    .line 16
    move-wide/from16 v5, p1

    .line 17
    .line 18
    :goto_11
    const-wide/16 v10, 0x0

    .line 19
    .line 20
    cmp-long v10, v5, v10

    .line 21
    .line 22
    if-eqz v10, :cond_1d1

    .line 23
    .line 24
    if-lez v7, :cond_1d1

    .line 25
    .line 26
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto$Builder;

    .line 27
    .line 28
    .line 29
    move-result-object v10

    .line 30
    invoke-virtual {v10}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 31
    .line 32
    .line 33
    iget-object v11, v10, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 34
    .line 35
    check-cast v11, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 36
    .line 37
    invoke-static {v11, v5, v6}, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->-$$Nest$msetNextPageToken(Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;J)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v10}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 41
    .line 42
    .line 43
    iget-object v5, v10, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 44
    .line 45
    check-cast v5, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 46
    .line 47
    invoke-static {v5, v7}, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;->-$$Nest$msetMaxResultsToRetrieveFromPage(Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;I)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v10}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 51
    .line 52
    .line 53
    move-result-object v5

    .line 54
    check-cast v5, Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;

    .line 55
    .line 56
    const-string v6, "getNextPage, request"

    .line 57
    .line 58
    const-string v10, "AppSearchImpl"

    .line 59
    .line 60
    invoke-static {v10, v6, v5}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    move-object/from16 v6, p0

    .line 64
    .line 65
    iget-object v11, v6, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 66
    .line 67
    invoke-interface {v11, v5}, Lcom/google/android/icing/IcingSearchEngineInterface;->getNextPage(Lcom/android/server/appsearch/icing/proto/GetNextPageRequestProto;)Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 68
    .line 69
    .line 70
    move-result-object v5

    .line 71
    if-eqz v2, :cond_4f

    .line 72
    .line 73
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getGetVmLatencyMs()I

    .line 74
    .line 75
    .line 76
    move-result v11

    .line 77
    invoke-virtual {v2, v11}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 78
    .line 79
    .line 80
    :cond_4f
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 81
    .line 82
    .line 83
    move-result v11

    .line 84
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 85
    .line 86
    .line 87
    move-result-object v11

    .line 88
    const-string v12, "getNextPage, response"

    .line 89
    .line 90
    invoke-static {v10, v12, v11, v5}, Landroid/app/appsearch/util/LogUtil;->piiTrace(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 94
    .line 95
    .line 96
    move-result-object v11

    .line 97
    invoke-static {v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 98
    .line 99
    .line 100
    add-int/lit8 v8, v8, 0x1

    .line 101
    .line 102
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getNextPageToken()J

    .line 103
    .line 104
    .line 105
    move-result-wide v11

    .line 106
    iget-object v13, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 107
    .line 108
    check-cast v13, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 109
    .line 110
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getQueryStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 111
    .line 112
    .line 113
    move-result-object v13

    .line 114
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getQueryStats()Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 115
    .line 116
    .line 117
    move-result-object v14

    .line 118
    invoke-static {v13}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->newBuilder(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;)Lcom/android/server/appsearch/icing/proto/QueryStatsProto$Builder;

    .line 119
    .line 120
    .line 121
    move-result-object v15

    .line 122
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 123
    .line 124
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 125
    .line 126
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 127
    .line 128
    .line 129
    move-result v2

    .line 130
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 131
    .line 132
    .line 133
    move-result v16

    .line 134
    add-int v2, v16, v2

    .line 135
    .line 136
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 137
    .line 138
    .line 139
    move-wide/from16 v16, v3

    .line 140
    .line 141
    iget-object v3, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 142
    .line 143
    check-cast v3, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 144
    .line 145
    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetNumResultsReturnedCurrentPage(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNumResultsWithSnippets()I

    .line 149
    .line 150
    .line 151
    move-result v2

    .line 152
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNumResultsWithSnippets()I

    .line 153
    .line 154
    .line 155
    move-result v3

    .line 156
    add-int/2addr v3, v2

    .line 157
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 158
    .line 159
    .line 160
    iget-object v2, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 161
    .line 162
    check-cast v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 163
    .line 164
    invoke-static {v2, v3}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetNumResultsWithSnippets(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 165
    .line 166
    .line 167
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getLatencyMs()I

    .line 168
    .line 169
    .line 170
    move-result v2

    .line 171
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getLatencyMs()I

    .line 172
    .line 173
    .line 174
    move-result v3

    .line 175
    add-int/2addr v3, v2

    .line 176
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 177
    .line 178
    .line 179
    iget-object v2, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 180
    .line 181
    check-cast v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 182
    .line 183
    invoke-static {v2, v3}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 184
    .line 185
    .line 186
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getRankingLatencyMs()I

    .line 187
    .line 188
    .line 189
    move-result v2

    .line 190
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getRankingLatencyMs()I

    .line 191
    .line 192
    .line 193
    move-result v3

    .line 194
    add-int/2addr v3, v2

    .line 195
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 196
    .line 197
    .line 198
    iget-object v2, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 199
    .line 200
    check-cast v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 201
    .line 202
    invoke-static {v2, v3}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetRankingLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 203
    .line 204
    .line 205
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getDocumentRetrievalLatencyMs()I

    .line 206
    .line 207
    .line 208
    move-result v2

    .line 209
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getDocumentRetrievalLatencyMs()I

    .line 210
    .line 211
    .line 212
    move-result v3

    .line 213
    add-int/2addr v3, v2

    .line 214
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 215
    .line 216
    .line 217
    iget-object v2, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 218
    .line 219
    check-cast v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 220
    .line 221
    invoke-static {v2, v3}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetDocumentRetrievalLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 222
    .line 223
    .line 224
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getLockAcquisitionLatencyMs()I

    .line 225
    .line 226
    .line 227
    move-result v2

    .line 228
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getLockAcquisitionLatencyMs()I

    .line 229
    .line 230
    .line 231
    move-result v3

    .line 232
    add-int/2addr v3, v2

    .line 233
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 234
    .line 235
    .line 236
    iget-object v2, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 237
    .line 238
    check-cast v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 239
    .line 240
    invoke-static {v2, v3}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetLockAcquisitionLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 241
    .line 242
    .line 243
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNativeToJavaJniLatencyMs()I

    .line 244
    .line 245
    .line 246
    move-result v2

    .line 247
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNativeToJavaJniLatencyMs()I

    .line 248
    .line 249
    .line 250
    move-result v3

    .line 251
    add-int/2addr v3, v2

    .line 252
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 253
    .line 254
    .line 255
    iget-object v2, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 256
    .line 257
    check-cast v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 258
    .line 259
    invoke-static {v2, v3}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetNativeToJavaJniLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 260
    .line 261
    .line 262
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getJavaToNativeJniLatencyMs()I

    .line 263
    .line 264
    .line 265
    move-result v2

    .line 266
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getJavaToNativeJniLatencyMs()I

    .line 267
    .line 268
    .line 269
    move-result v3

    .line 270
    add-int/2addr v3, v2

    .line 271
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 272
    .line 273
    .line 274
    iget-object v2, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 275
    .line 276
    check-cast v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 277
    .line 278
    invoke-static {v2, v3}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetJavaToNativeJniLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 279
    .line 280
    .line 281
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getJoinLatencyMs()I

    .line 282
    .line 283
    .line 284
    move-result v2

    .line 285
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getJoinLatencyMs()I

    .line 286
    .line 287
    .line 288
    move-result v3

    .line 289
    add-int/2addr v3, v2

    .line 290
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 291
    .line 292
    .line 293
    iget-object v2, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 294
    .line 295
    check-cast v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 296
    .line 297
    invoke-static {v2, v3}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetJoinLatencyMs(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 298
    .line 299
    .line 300
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNumJoinedResultsReturnedCurrentPage()I

    .line 301
    .line 302
    .line 303
    move-result v2

    .line 304
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNumJoinedResultsReturnedCurrentPage()I

    .line 305
    .line 306
    .line 307
    move-result v3

    .line 308
    add-int/2addr v3, v2

    .line 309
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 310
    .line 311
    .line 312
    iget-object v2, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 313
    .line 314
    check-cast v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 315
    .line 316
    invoke-static {v2, v3}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetNumJoinedResultsReturnedCurrentPage(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 317
    .line 318
    .line 319
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getPageTokenType()Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;

    .line 320
    .line 321
    .line 322
    move-result-object v2

    .line 323
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 324
    .line 325
    .line 326
    iget-object v3, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 327
    .line 328
    check-cast v3, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 329
    .line 330
    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetPageTokenType(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;Lcom/android/server/appsearch/icing/proto/QueryStatsProto$PageTokenType$Code;)V

    .line 331
    .line 332
    .line 333
    invoke-virtual {v13}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNumResultStatesEvicted()I

    .line 334
    .line 335
    .line 336
    move-result v2

    .line 337
    invoke-virtual {v14}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->getNumResultStatesEvicted()I

    .line 338
    .line 339
    .line 340
    move-result v3

    .line 341
    add-int/2addr v3, v2

    .line 342
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 343
    .line 344
    .line 345
    iget-object v2, v15, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 346
    .line 347
    check-cast v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 348
    .line 349
    invoke-static {v2, v3}, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;->-$$Nest$msetNumResultStatesEvicted(Lcom/android/server/appsearch/icing/proto/QueryStatsProto;I)V

    .line 350
    .line 351
    .line 352
    invoke-virtual {v15}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 353
    .line 354
    .line 355
    move-result-object v2

    .line 356
    check-cast v2, Lcom/android/server/appsearch/icing/proto/QueryStatsProto;

    .line 357
    .line 358
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 359
    .line 360
    .line 361
    move-result-object v3

    .line 362
    invoke-virtual {v0, v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 363
    .line 364
    .line 365
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsList()Ljava/util/List;

    .line 366
    .line 367
    .line 368
    move-result-object v3

    .line 369
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 370
    .line 371
    .line 372
    iget-object v4, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 373
    .line 374
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 375
    .line 376
    invoke-static {v4, v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->-$$Nest$maddAllResults(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Ljava/lang/Iterable;)V

    .line 377
    .line 378
    .line 379
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getNextPageToken()J

    .line 380
    .line 381
    .line 382
    move-result-wide v3

    .line 383
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 384
    .line 385
    .line 386
    iget-object v13, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 387
    .line 388
    check-cast v13, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 389
    .line 390
    invoke-static {v13, v3, v4}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->-$$Nest$msetNextPageToken(Lcom/android/server/appsearch/icing/proto/SearchResultProto;J)V

    .line 391
    .line 392
    .line 393
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getPageTokenNotFound()Z

    .line 394
    .line 395
    .line 396
    move-result v3

    .line 397
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 398
    .line 399
    .line 400
    iget-object v4, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 401
    .line 402
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 403
    .line 404
    invoke-static {v4, v3}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->-$$Nest$msetPageTokenNotFound(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Z)V

    .line 405
    .line 406
    .line 407
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 408
    .line 409
    .line 410
    iget-object v3, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 411
    .line 412
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 413
    .line 414
    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->-$$Nest$msetQueryStats(Lcom/android/server/appsearch/icing/proto/SearchResultProto;Lcom/android/server/appsearch/icing/proto/QueryStatsProto;)V

    .line 415
    .line 416
    .line 417
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 418
    .line 419
    .line 420
    move-result v2

    .line 421
    if-nez v2, :cond_1c0

    .line 422
    .line 423
    new-instance v0, Ljava/lang/StringBuilder;

    .line 424
    .line 425
    const-string v2, "Got additional page with 0 results during search. This should never happen normally. GetNextPage status code: "

    .line 426
    .line 427
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 428
    .line 429
    .line 430
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 431
    .line 432
    .line 433
    move-result-object v2

    .line 434
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/StatusProto;->getCode()Lcom/android/server/appsearch/icing/proto/StatusProto$Code;

    .line 435
    .line 436
    .line 437
    move-result-object v2

    .line 438
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 439
    .line 440
    .line 441
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 442
    .line 443
    .line 444
    move-result-object v0

    .line 445
    invoke-static {v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    .line 447
    .line 448
    goto :goto_1d3

    .line 449
    :cond_1c0
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 450
    .line 451
    .line 452
    move-result v2

    .line 453
    add-int/2addr v9, v2

    .line 454
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->getResultsCount()I

    .line 455
    .line 456
    .line 457
    move-result v2

    .line 458
    sub-int/2addr v7, v2

    .line 459
    move-object/from16 v2, p6

    .line 460
    .line 461
    move-wide v5, v11

    .line 462
    move-wide/from16 v3, v16

    .line 463
    .line 464
    goto/16 :goto_11

    .line 465
    .line 466
    :cond_1d1
    move-wide/from16 v16, v3

    .line 467
    .line 468
    :goto_1d3
    if-eqz v1, :cond_1e2

    .line 469
    .line 470
    iput v8, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mAdditionalPageCount:I

    .line 471
    .line 472
    iput v9, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mNumResultsReturnedAdditionalPages:I

    .line 473
    .line 474
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 475
    .line 476
    .line 477
    move-result-wide v2

    .line 478
    sub-long v2, v2, v16

    .line 479
    .line 480
    long-to-int v0, v2

    .line 481
    iput v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mAdditionalPageRetrievalLatencyMillis:I

    .line 482
    .line 483
    :cond_1e2
    return-void
.end method

.method public final searchSuggestion(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSuggestionSpec;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Ljava/util/List;
    .registers 22

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v9, p5

    .line 4
    .line 5
    const-string v0, "Trying to get "

    .line 6
    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 8
    .line 9
    .line 10
    move-result-wide v2

    .line 11
    iget-object v4, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 12
    .line 13
    check-cast v4, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 14
    .line 15
    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 20
    .line 21
    .line 22
    :try_start_15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 23
    .line 24
    .line 25
    move-result-wide v4
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_10c

    .line 26
    :try_start_19
    invoke-virtual {v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 27
    .line 28
    .line 29
    iget v6, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 30
    .line 31
    invoke-virtual {v9, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 32
    .line 33
    .line 34
    move-result-object v6

    .line 35
    check-cast v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 36
    .line 37
    iget v7, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 38
    .line 39
    invoke-virtual {v6, v7}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 40
    .line 41
    .line 42
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    .line 43
    .line 44
    .line 45
    move-result v6

    .line 46
    const/4 v7, 0x3

    .line 47
    if-nez v6, :cond_104

    .line 48
    .line 49
    invoke-virtual/range {p4 .. p4}, Landroid/app/appsearch/SearchSuggestionSpec;->getMaximumResultCount()I

    .line 50
    .line 51
    .line 52
    move-result v6

    .line 53
    iget-object v8, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 54
    .line 55
    check-cast v8, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 56
    .line 57
    invoke-virtual {v8}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getMaxSuggestionCount()I

    .line 58
    .line 59
    .line 60
    move-result v8

    .line 61
    if-gt v6, v8, :cond_de

    .line 62
    .line 63
    invoke-static/range {p1 .. p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    new-instance v10, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;

    .line 68
    .line 69
    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    .line 70
    .line 71
    .line 72
    move-result-object v13

    .line 73
    iget-object v14, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 74
    .line 75
    iget-object v15, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mSchemaCacheLocked:Lcom/android/server/appsearch/external/localstorage/SchemaCache;

    .line 76
    .line 77
    move-object/from16 v11, p3

    .line 78
    .line 79
    move-object/from16 v12, p4

    .line 80
    .line 81
    invoke-direct/range {v10 .. v15}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;-><init>(Ljava/lang/String;Landroid/app/appsearch/SearchSuggestionSpec;Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Lcom/android/server/appsearch/external/localstorage/SchemaCache;)V

    .line 82
    .line 83
    .line 84
    iget-object v0, v10, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mTargetPrefixedNamespaceFilters:Ljava/util/Set;

    .line 85
    .line 86
    check-cast v0, Landroid/util/ArraySet;

    .line 87
    .line 88
    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    .line 89
    .line 90
    .line 91
    move-result v0

    .line 92
    if-nez v0, :cond_c2

    .line 93
    .line 94
    iget-object v0, v10, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 95
    .line 96
    check-cast v0, Landroid/util/ArraySet;

    .line 97
    .line 98
    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    if-eqz v0, :cond_68

    .line 103
    .line 104
    goto :goto_c2

    .line 105
    :cond_68
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 106
    .line 107
    invoke-virtual {v10}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->toSearchSuggestionSpecProto()Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;

    .line 108
    .line 109
    .line 110
    move-result-object v6

    .line 111
    invoke-interface {v0, v6}, Lcom/google/android/icing/IcingSearchEngineInterface;->searchSuggestions(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;)Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->getGetVmLatencyMs()I

    .line 116
    .line 117
    .line 118
    move-result v6

    .line 119
    invoke-virtual {v9, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->addGetVmLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 120
    .line 121
    .line 122
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 123
    .line 124
    .line 125
    move-result-object v6

    .line 126
    invoke-static {v6}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 127
    .line 128
    .line 129
    new-instance v10, Ljava/util/ArrayList;

    .line 130
    .line 131
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->getSuggestionsCount()I

    .line 132
    .line 133
    .line 134
    move-result v6

    .line 135
    invoke-direct {v10, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 136
    .line 137
    .line 138
    const/4 v6, 0x0

    .line 139
    :goto_8a
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->getSuggestionsCount()I

    .line 140
    .line 141
    .line 142
    move-result v7

    .line 143
    if-ge v6, v7, :cond_ad

    .line 144
    .line 145
    new-instance v7, Landroid/app/appsearch/SearchSuggestionResult$Builder;

    .line 146
    .line 147
    invoke-direct {v7}, Landroid/app/appsearch/SearchSuggestionResult$Builder;-><init>()V

    .line 148
    .line 149
    .line 150
    invoke-virtual {v0, v6}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->getSuggestions(I)Lcom/android/server/appsearch/icing/proto/SuggestionResponse$Suggestion;

    .line 151
    .line 152
    .line 153
    move-result-object v8

    .line 154
    invoke-virtual {v8}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse$Suggestion;->getQuery()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v8

    .line 158
    invoke-virtual {v7, v8}, Landroid/app/appsearch/SearchSuggestionResult$Builder;->setSuggestedResult(Ljava/lang/String;)Landroid/app/appsearch/SearchSuggestionResult$Builder;

    .line 159
    .line 160
    .line 161
    move-result-object v7

    .line 162
    invoke-virtual {v7}, Landroid/app/appsearch/SearchSuggestionResult$Builder;->build()Landroid/app/appsearch/SearchSuggestionResult;

    .line 163
    .line 164
    .line 165
    move-result-object v7

    .line 166
    invoke-interface {v10, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a8
    .catchall {:try_start_19 .. :try_end_a8} :catchall_ab

    .line 167
    .line 168
    .line 169
    add-int/lit8 v6, v6, 0x1

    .line 170
    .line 171
    goto :goto_8a

    .line 172
    :catchall_ab
    move-exception v0

    .line 173
    goto :goto_10f

    .line 174
    :cond_ad
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 175
    .line 176
    .line 177
    move-result-wide v6

    .line 178
    const/16 v8, 0x18

    .line 179
    .line 180
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 181
    .line 182
    .line 183
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 184
    .line 185
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 186
    .line 187
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 188
    .line 189
    .line 190
    move-result-object v0

    .line 191
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 192
    .line 193
    .line 194
    return-object v10

    .line 195
    :cond_c2
    :goto_c2
    :try_start_c2
    new-instance v0, Ljava/util/ArrayList;

    .line 196
    .line 197
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    :try_end_c7
    .catchall {:try_start_c2 .. :try_end_c7} :catchall_ab

    .line 198
    .line 199
    .line 200
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 201
    .line 202
    .line 203
    move-result-wide v6

    .line 204
    const/16 v8, 0x18

    .line 205
    .line 206
    move-object/from16 v9, p5

    .line 207
    .line 208
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 209
    .line 210
    .line 211
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 212
    .line 213
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 214
    .line 215
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 216
    .line 217
    .line 218
    move-result-object v1

    .line 219
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 220
    .line 221
    .line 222
    return-object v0

    .line 223
    :cond_de
    :try_start_de
    new-instance v6, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 224
    .line 225
    new-instance v8, Ljava/lang/StringBuilder;

    .line 226
    .line 227
    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 228
    .line 229
    .line 230
    invoke-virtual/range {p4 .. p4}, Landroid/app/appsearch/SearchSuggestionSpec;->getMaximumResultCount()I

    .line 231
    .line 232
    .line 233
    move-result v0

    .line 234
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 235
    .line 236
    .line 237
    const-string v0, " suggestion results, which exceeds limit of "

    .line 238
    .line 239
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    .line 241
    .line 242
    iget-object v0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 243
    .line 244
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 245
    .line 246
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getMaxSuggestionCount()I

    .line 247
    .line 248
    .line 249
    move-result v0

    .line 250
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 251
    .line 252
    .line 253
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v0

    .line 257
    invoke-direct {v6, v7, v0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 258
    .line 259
    .line 260
    throw v6

    .line 261
    :cond_104
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 262
    .line 263
    const-string v6, "suggestionQueryExpression cannot be empty."

    .line 264
    .line 265
    invoke-direct {v0, v7, v6}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 266
    .line 267
    .line 268
    throw v0
    :try_end_10c
    .catchall {:try_start_de .. :try_end_10c} :catchall_ab

    .line 269
    :catchall_10c
    move-exception v0

    .line 270
    const-wide/16 v4, 0x0

    .line 271
    .line 272
    :goto_10f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 273
    .line 274
    .line 275
    move-result-wide v6

    .line 276
    const/16 v8, 0x18

    .line 277
    .line 278
    move-object/from16 v9, p5

    .line 279
    .line 280
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logReadOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 281
    .line 282
    .line 283
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 284
    .line 285
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 286
    .line 287
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 288
    .line 289
    .line 290
    move-result-object v1

    .line 291
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 292
    .line 293
    .line 294
    throw v0
.end method

.method public final setBlobNamespaceVisibility(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    .registers 15

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v2

    .line 5
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 6
    .line 7
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 14
    .line 15
    .line 16
    :try_start_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 17
    .line 18
    .line 19
    move-result-wide v4
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_b7

    .line 20
    :try_start_13
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 21
    .line 22
    .line 23
    iget v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLocked:I

    .line 24
    .line 25
    invoke-virtual {p4, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 30
    .line 31
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastWriteOperationLatencyMillisLocked:I

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 34
    .line 35
    .line 36
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 37
    .line 38
    if-eqz v0, :cond_ab

    .line 39
    .line 40
    invoke-static {p1, p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    iget-object p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;
    :try_end_2d
    .catchall {:try_start_13 .. :try_end_2d} :catchall_a0

    .line 45
    .line 46
    :try_start_2d
    iget-object p2, p2, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mBlobNamespaceMap:Ljava/util/Map;

    .line 47
    .line 48
    check-cast p2, Landroid/util/ArrayMap;

    .line 49
    .line 50
    invoke-virtual {p2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    check-cast p2, Ljava/util/Set;
    :try_end_37
    .catchall {:try_start_2d .. :try_end_37} :catchall_a5

    .line 55
    .line 56
    if-nez p2, :cond_45

    .line 57
    .line 58
    :try_start_39
    new-instance p2, Landroid/util/ArraySet;

    .line 59
    .line 60
    invoke-direct {p2}, Landroid/util/ArraySet;-><init>()V
    :try_end_3e
    .catchall {:try_start_39 .. :try_end_3e} :catchall_3f

    .line 61
    .line 62
    .line 63
    goto :goto_4b

    .line 64
    :catchall_3f
    move-exception v0

    .line 65
    move-object p1, v0

    .line 66
    move-object v1, p0

    .line 67
    move-object v9, p4

    .line 68
    goto/16 :goto_bd

    .line 69
    .line 70
    :cond_45
    :try_start_45
    new-instance v0, Landroid/util/ArraySet;

    .line 71
    .line 72
    invoke-direct {v0, p2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 73
    .line 74
    .line 75
    move-object p2, v0

    .line 76
    :goto_4b
    invoke-static {p1, p3, p2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->rewriteVisibilityConfigs(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)Ljava/util/List;

    .line 77
    .line 78
    .line 79
    move-result-object p3
    :try_end_4f
    .catchall {:try_start_45 .. :try_end_4f} :catchall_a0

    .line 80
    const/4 v0, 0x0

    .line 81
    :goto_50
    :try_start_50
    move-object v1, p3

    .line 82
    check-cast v1, Ljava/util/ArrayList;

    .line 83
    .line 84
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 85
    .line 86
    .line 87
    move-result v6
    :try_end_57
    .catchall {:try_start_50 .. :try_end_57} :catchall_a5

    .line 88
    if-ge v0, v6, :cond_7f

    .line 89
    .line 90
    :try_start_59
    iget-object v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNamespaceCacheLocked:Lcom/android/server/appsearch/external/localstorage/NamespaceCache;

    .line 91
    .line 92
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    check-cast v1, Landroid/app/appsearch/InternalVisibilityConfig;

    .line 97
    .line 98
    invoke-virtual {v1}, Landroid/app/appsearch/InternalVisibilityConfig;->getSchemaType()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    iget-object v6, v6, Lcom/android/server/appsearch/external/localstorage/NamespaceCache;->mBlobNamespaceMap:Ljava/util/Map;

    .line 103
    .line 104
    check-cast v6, Landroid/util/ArrayMap;

    .line 105
    .line 106
    invoke-virtual {v6, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v7

    .line 110
    check-cast v7, Ljava/util/Set;

    .line 111
    .line 112
    if-nez v7, :cond_79

    .line 113
    .line 114
    new-instance v7, Landroid/util/ArraySet;

    .line 115
    .line 116
    invoke-direct {v7}, Landroid/util/ArraySet;-><init>()V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v6, p1, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    :cond_79
    invoke-interface {v7, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_7c
    .catchall {:try_start_59 .. :try_end_7c} :catchall_3f

    .line 123
    .line 124
    .line 125
    add-int/lit8 v0, v0, 0x1

    .line 126
    .line 127
    goto :goto_50

    .line 128
    :cond_7f
    :try_start_7f
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 129
    .line 130
    invoke-virtual {p1, p3, p4}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->setVisibility(Ljava/util/List;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 131
    .line 132
    .line 133
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobVisibilityStoreLocked:Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;

    .line 134
    .line 135
    invoke-virtual {p1, p2, p4}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityStore;->removeVisibility(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_89
    .catchall {:try_start_7f .. :try_end_89} :catchall_a0

    .line 136
    .line 137
    .line 138
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 139
    .line 140
    .line 141
    move-result-wide v6

    .line 142
    const/16 v8, 0x25

    .line 143
    .line 144
    move-object v1, p0

    .line 145
    move-object v9, p4

    .line 146
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 147
    .line 148
    .line 149
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 150
    .line 151
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 152
    .line 153
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 154
    .line 155
    .line 156
    move-result-object p0

    .line 157
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 158
    .line 159
    .line 160
    return-void

    .line 161
    :catchall_a0
    move-exception v0

    .line 162
    move-object v1, p0

    .line 163
    move-object v9, p4

    .line 164
    :goto_a3
    move-object p1, v0

    .line 165
    goto :goto_bd

    .line 166
    :catchall_a5
    move-exception v0

    .line 167
    move-object v1, p0

    .line 168
    move-object v9, p4

    .line 169
    move-object p0, v0

    .line 170
    move-object p1, p0

    .line 171
    goto :goto_bd

    .line 172
    :cond_ab
    move-object v1, p0

    .line 173
    move-object v9, p4

    .line 174
    :try_start_ad
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 175
    .line 176
    const-string p1, "BLOB_STORAGE is not available on this AppSearch implementation."

    .line 177
    .line 178
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    throw p0
    :try_end_b5
    .catchall {:try_start_ad .. :try_end_b5} :catchall_b5

    .line 182
    :catchall_b5
    move-exception v0

    .line 183
    goto :goto_a3

    .line 184
    :catchall_b7
    move-exception v0

    .line 185
    move-object v1, p0

    .line 186
    move-object v9, p4

    .line 187
    move-object p1, v0

    .line 188
    const-wide/16 v4, 0x0

    .line 189
    .line 190
    :goto_bd
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 191
    .line 192
    .line 193
    move-result-wide v6

    .line 194
    const/16 v8, 0x25

    .line 195
    .line 196
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 197
    .line 198
    .line 199
    iget-object p0, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 200
    .line 201
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 202
    .line 203
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 204
    .line 205
    .line 206
    move-result-object p0

    .line 207
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 208
    .line 209
    .line 210
    throw p1
.end method

.method public final setSchema(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;
    .registers 20

    .line 1
    move-object/from16 v0, p8

    .line 2
    .line 3
    move-object/from16 v9, p9

    .line 4
    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 10
    .line 11
    check-cast v1, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 18
    .line 19
    .line 20
    :try_start_13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 21
    .line 22
    .line 23
    move-result-wide v4
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_88

    .line 24
    :try_start_17
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->throwIfClosedLocked()V

    .line 25
    .line 26
    .line 27
    if-eqz v9, :cond_2d

    .line 28
    .line 29
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 30
    .line 31
    invoke-virtual {v9, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 36
    .line 37
    iget v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 38
    .line 39
    invoke-virtual {v1, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 40
    .line 41
    .line 42
    goto :goto_2d

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    move-object p1, v0

    .line 45
    goto :goto_8c

    .line 46
    :cond_2d
    :goto_2d
    if-eqz v0, :cond_4d

    .line 47
    .line 48
    sub-long v6, v4, v2

    .line 49
    .line 50
    long-to-int v1, v6

    .line 51
    invoke-virtual {v0, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setJavaLockAcquisitionLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;

    .line 56
    .line 57
    iget v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLocked:I

    .line 58
    .line 59
    invoke-virtual {v1, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperation(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;

    .line 64
    .line 65
    iget v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mLastReadOrWriteOperationLatencyMillisLocked:I

    .line 66
    .line 67
    invoke-virtual {v1, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLastBlockingOperationLatencyMillis(I)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;

    .line 72
    .line 73
    iget-boolean v6, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 74
    .line 75
    invoke-virtual {v1, v6}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 76
    .line 77
    .line 78
    :cond_4d
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 79
    .line 80
    invoke-virtual {v1, p1}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->isPackageObserved(Ljava/lang/String;)Z

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    if-eqz v1, :cond_7f

    .line 85
    .line 86
    iget-boolean v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsIcingSchemaDatabaseEnabled:Z

    .line 87
    .line 88
    if-eqz v1, :cond_72

    .line 89
    .line 90
    invoke-virtual/range {p0 .. p9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->doSetSchemaWithChangeNotificationNoGetSchemaLocked(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;

    .line 91
    .line 92
    .line 93
    move-result-object p1
    :try_end_5d
    .catchall {:try_start_17 .. :try_end_5d} :catchall_2a

    .line 94
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 95
    .line 96
    .line 97
    move-result-wide v6

    .line 98
    const/4 v8, 0x2

    .line 99
    move-object v1, p0

    .line 100
    :goto_63
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 101
    .line 102
    .line 103
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 104
    .line 105
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 106
    .line 107
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 112
    .line 113
    .line 114
    return-object p1

    .line 115
    :cond_72
    :try_start_72
    invoke-virtual/range {p0 .. p9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->doSetSchemaWithChangeNotificationLocked(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;

    .line 116
    .line 117
    .line 118
    move-result-object p1
    :try_end_76
    .catchall {:try_start_72 .. :try_end_76} :catchall_2a

    .line 119
    :goto_76
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 120
    .line 121
    .line 122
    move-result-wide v6

    .line 123
    const/4 v8, 0x2

    .line 124
    move-object v1, p0

    .line 125
    move-object/from16 v9, p9

    .line 126
    .line 127
    goto :goto_63

    .line 128
    :cond_7f
    :try_start_7f
    invoke-virtual/range {p0 .. p9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->doSetSchemaNoChangeNotificationLocked(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/util/Pair;

    .line 129
    .line 130
    .line 131
    move-result-object p1

    .line 132
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 133
    .line 134
    check-cast p1, Landroid/app/appsearch/InternalSetSchemaResponse;
    :try_end_87
    .catchall {:try_start_7f .. :try_end_87} :catchall_2a

    .line 135
    .line 136
    goto :goto_76

    .line 137
    :catchall_88
    move-exception v0

    .line 138
    move-object p1, v0

    .line 139
    const-wide/16 v4, 0x0

    .line 140
    .line 141
    :goto_8c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 142
    .line 143
    .line 144
    move-result-wide v6

    .line 145
    const/4 v8, 0x2

    .line 146
    move-object v1, p0

    .line 147
    move-object/from16 v9, p9

    .line 148
    .line 149
    invoke-virtual/range {v1 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->logWriteOperationLatencyLocked(JJJILcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 150
    .line 151
    .line 152
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 153
    .line 154
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 155
    .line 156
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 161
    .line 162
    .line 163
    throw p1
.end method

.method public final swapIcingSearchEngineLocked(Lcom/google/android/icing/IcingSearchEngineInterface;Z)Lcom/google/android/icing/IcingSearchEngineInterface;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 5
    .line 6
    check-cast v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 13
    .line 14
    .line 15
    :try_start_e
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 16
    .line 17
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 18
    .line 19
    iput-boolean p2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 20
    .line 21
    const/4 p1, 0x1

    .line 22
    iput-boolean p1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsIcingSchemaDatabaseEnabled:Z

    .line 23
    .line 24
    iput-boolean p1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mResetVisibilityStore:Z
    :try_end_19
    .catchall {:try_start_e .. :try_end_19} :catchall_25

    .line 25
    .line 26
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 27
    .line 28
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 29
    .line 30
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 35
    .line 36
    .line 37
    return-object v0

    .line 38
    :catchall_25
    move-exception p1

    .line 39
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mReadWriteLock:Ljava/util/concurrent/locks/ReadWriteLock;

    .line 40
    .line 41
    check-cast p0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 42
    .line 43
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 48
    .line 49
    .line 50
    throw p1
.end method

.method public final throwIfClosedLocked()V
    .registers 2

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mClosedLocked:Z

    .line 2
    .line 3
    if-nez p0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 7
    .line 8
    const-string v0, "Trying to use a closed AppSearchImpl instance."

    .line 9
    .line 10
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    throw p0
.end method

.method public final unregisterObserverCallback(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverCallback;)V
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mLock:Ljava/lang/Object;

    .line 4
    .line 5
    monitor-enter v0

    .line 6
    :try_start_5
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mObserversLocked:Ljava/util/Map;

    .line 7
    .line 8
    check-cast p0, Landroid/util/ArrayMap;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Ljava/util/List;

    .line 15
    .line 16
    if-nez p0, :cond_15

    .line 17
    .line 18
    monitor-exit v0

    .line 19
    return-void

    .line 20
    :catchall_13
    move-exception p0

    .line 21
    goto :goto_34

    .line 22
    :cond_15
    const/4 p1, 0x0

    .line 23
    :goto_16
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-ge p1, v1, :cond_32

    .line 28
    .line 29
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;

    .line 34
    .line 35
    iget-object v1, v1, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;->mObserverCallback:Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

    .line 36
    .line 37
    invoke-virtual {v1, p2}, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-eqz v1, :cond_2f

    .line 42
    .line 43
    invoke-interface {p0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    add-int/lit8 p1, p1, -0x1

    .line 47
    .line 48
    :cond_2f
    add-int/lit8 p1, p1, 0x1

    .line 49
    .line 50
    goto :goto_16

    .line 51
    :cond_32
    monitor-exit v0

    .line 52
    return-void

    .line 53
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_5 .. :try_end_35} :catchall_13

    .line 54
    throw p0
.end method

.method public final verifyBlobIntegrityLocked(Landroid/app/appsearch/AppSearchBlobHandle;)V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 2
    .line 3
    invoke-static {p1}, Lcom/android/server/appsearch/external/localstorage/converter/BlobHandleToProtoConverter;->toBlobHandleProto(Landroid/app/appsearch/AppSearchBlobHandle;)Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-interface {v0, v1}, Lcom/google/android/icing/IcingSearchEngineInterface;->openWriteBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 19
    .line 20
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 21
    .line 22
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    new-instance v1, Ljava/io/File;

    .line 26
    .line 27
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 28
    .line 29
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getFileName()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    if-eqz v0, :cond_81

    .line 41
    .line 42
    const/high16 v2, 0x10000000

    .line 43
    .line 44
    invoke-static {v1, v2}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    :try_start_2f
    new-instance v2, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    .line 49
    .line 50
    invoke-direct {v2, v1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V
    :try_end_34
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2f .. :try_end_34} :catch_77

    .line 51
    .line 52
    .line 53
    :try_start_34
    new-instance v1, Ljava/security/DigestInputStream;

    .line 54
    .line 55
    const-string v3, "SHA-256"

    .line 56
    .line 57
    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 58
    .line 59
    .line 60
    move-result-object v3

    .line 61
    invoke-direct {v1, v2, v3}, Ljava/security/DigestInputStream;-><init>(Ljava/io/InputStream;Ljava/security/MessageDigest;)V
    :try_end_3f
    .catchall {:try_start_34 .. :try_end_3f} :catchall_62

    .line 62
    .line 63
    .line 64
    const/16 v3, 0x2000

    .line 65
    .line 66
    :try_start_41
    new-array v3, v3, [B

    .line 67
    .line 68
    :goto_43
    invoke-virtual {v1, v3}, Ljava/security/DigestInputStream;->read([B)I

    .line 69
    .line 70
    .line 71
    move-result v4

    .line 72
    const/4 v5, -0x1

    .line 73
    if-eq v4, v5, :cond_4b

    .line 74
    .line 75
    goto :goto_43

    .line 76
    :cond_4b
    invoke-virtual {v1}, Ljava/security/DigestInputStream;->getMessageDigest()Ljava/security/MessageDigest;

    .line 77
    .line 78
    .line 79
    move-result-object v3

    .line 80
    invoke-virtual {v3}, Ljava/security/MessageDigest;->digest()[B

    .line 81
    .line 82
    .line 83
    move-result-object v3
    :try_end_53
    .catchall {:try_start_41 .. :try_end_53} :catchall_64

    .line 84
    :try_start_53
    invoke-virtual {v1}, Ljava/security/DigestInputStream;->close()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_62

    .line 85
    .line 86
    .line 87
    :try_start_56
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_59
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_56 .. :try_end_59} :catch_77

    .line 88
    .line 89
    .line 90
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBlobHandle;->getSha256Digest()[B

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    invoke-static {v3, v1}, Ljava/util/Arrays;->equals([B[B)Z

    .line 95
    .line 96
    .line 97
    move-result v1

    .line 98
    goto :goto_82

    .line 99
    :catchall_62
    move-exception p0

    .line 100
    goto :goto_6e

    .line 101
    :catchall_64
    move-exception p0

    .line 102
    :try_start_65
    invoke-virtual {v1}, Ljava/security/DigestInputStream;->close()V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_69

    .line 103
    .line 104
    .line 105
    goto :goto_6d

    .line 106
    :catchall_69
    move-exception p1

    .line 107
    :try_start_6a
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 108
    .line 109
    .line 110
    :goto_6d
    throw p0
    :try_end_6e
    .catchall {:try_start_6a .. :try_end_6e} :catchall_62

    .line 111
    :goto_6e
    :try_start_6e
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_71
    .catchall {:try_start_6e .. :try_end_71} :catchall_72

    .line 112
    .line 113
    .line 114
    goto :goto_76

    .line 115
    :catchall_72
    move-exception p1

    .line 116
    :try_start_73
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 117
    .line 118
    .line 119
    :goto_76
    throw p0
    :try_end_77
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_73 .. :try_end_77} :catch_77

    .line 120
    :catch_77
    move-exception p0

    .line 121
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 122
    .line 123
    const/4 v0, 0x2

    .line 124
    const-string v1, "Failed to get MessageDigest for SHA-256."

    .line 125
    .line 126
    invoke-direct {p1, v0, v1, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 127
    .line 128
    .line 129
    throw p1

    .line 130
    :cond_81
    const/4 v1, 0x0

    .line 131
    :goto_82
    if-eqz v0, :cond_88

    .line 132
    .line 133
    if-nez v1, :cond_87

    .line 134
    .line 135
    goto :goto_88

    .line 136
    :cond_87
    return-void

    .line 137
    :cond_88
    :goto_88
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIcingSearchEngineLocked:Lcom/google/android/icing/IcingSearchEngineInterface;

    .line 138
    .line 139
    invoke-static {p1}, Lcom/android/server/appsearch/external/localstorage/converter/BlobHandleToProtoConverter;->toBlobHandleProto(Landroid/app/appsearch/AppSearchBlobHandle;)Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;

    .line 140
    .line 141
    .line 142
    move-result-object v2

    .line 143
    invoke-interface {v1, v2}, Lcom/google/android/icing/IcingSearchEngineInterface;->removeBlob(Lcom/android/server/appsearch/icing/proto/PropertyProto$BlobHandleProto;)Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getStatus()Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 148
    .line 149
    .line 150
    move-result-object v2

    .line 151
    invoke-static {v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkSuccess(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 152
    .line 153
    .line 154
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mNeedsPersistToDisk:Ljava/util/concurrent/atomic/AtomicReference;

    .line 155
    .line 156
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 157
    .line 158
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 159
    .line 160
    .line 161
    if-eqz v0, :cond_d5

    .line 162
    .line 163
    new-instance p1, Ljava/io/File;

    .line 164
    .line 165
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mBlobFilesDir:Ljava/io/File;

    .line 166
    .line 167
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/BlobProto;->getFileName()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 175
    .line 176
    .line 177
    move-result p0

    .line 178
    if-nez p0, :cond_cc

    .line 179
    .line 180
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 181
    .line 182
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object p1

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    .line 187
    .line 188
    const-string v1, "Cannot delete the blob file: "

    .line 189
    .line 190
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 191
    .line 192
    .line 193
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    .line 195
    .line 196
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 197
    .line 198
    .line 199
    move-result-object p1

    .line 200
    const/4 v0, 0x4

    .line 201
    invoke-direct {p0, v0, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 202
    .line 203
    .line 204
    throw p0

    .line 205
    :cond_cc
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 206
    .line 207
    const/4 p1, 0x3

    .line 208
    const-string v0, "The blob content doesn\'t match to the digest."

    .line 209
    .line 210
    invoke-direct {p0, p1, v0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 211
    .line 212
    .line 213
    throw p0

    .line 214
    :cond_d5
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 215
    .line 216
    new-instance v0, Ljava/lang/StringBuilder;

    .line 217
    .line 218
    const-string v1, "Cannot find the blob for handle: "

    .line 219
    .line 220
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 224
    .line 225
    .line 226
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object p1

    .line 230
    const/4 v0, 0x6

    .line 231
    invoke-direct {p0, v0, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 232
    .line 233
    .line 234
    throw p0
.end method
