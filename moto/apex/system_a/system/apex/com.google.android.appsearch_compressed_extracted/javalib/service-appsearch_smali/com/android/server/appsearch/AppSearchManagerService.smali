.class public Lcom/android/server/appsearch/AppSearchManagerService;
.super Lcom/android/server/SystemService;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final CHECK_OPTIMIZE_INTERVAL:I = 0x64

.field private static final MAX_NUMBER_OF_DOCS_BUFFERED:I = 0x32

.field private static final SHARED_EXECUTOR:Ljava/util/concurrent/Executor;

.field static final SYSTEM_UI_INTELLIGENCE:Ljava/lang/String; = "android.app.role.SYSTEM_UI_INTELLIGENCE"

.field private static final TAG:Ljava/lang/String; = "AppSearchManagerService"


# instance fields
.field private final mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

.field private final mAppSearchEnvironment:Landroid/app/appsearch/AppSearchEnvironment;

.field private mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

.field private final mContext:Landroid/content/Context;

.field private final mEnableIsolatedStorageReverseMigration:Z

.field private final mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

.field private final mIsIsolatedStorageAvailable:Z

.field private mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

.field private final mLifecycle:Lcom/android/server/appsearch/AppSearchModule$Lifecycle;

.field private mMutateBatchSize:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mPackageManager:Landroid/content/pm/PackageManager;

.field private final mPerUserCheckOptimizeFutureLocked:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/UserHandle;",
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;>;"
        }
    .end annotation
.end field

.field private final mPerUserPersistToDiskFutureLocked:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/UserHandle;",
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;>;"
        }
    .end annotation
.end field

.field private mRoleManager:Landroid/app/role/RoleManager;

.field private final mSearchSessionStatsExtractor:Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;

.field private mServiceImplHelper:Lcom/android/server/appsearch/util/ServiceImplHelper;


# direct methods
.method public static synthetic $r8$lambda$6m0vPy0_LSKo6fVZhs8FsD6yAOk(Lcom/android/server/appsearch/AppSearchManagerService;Lcom/android/server/appsearch/AppSearchUserInstance;JJLandroid/os/UserHandle;)V
    .registers 7

    .line 1
    invoke-direct/range {p0 .. p6}, Lcom/android/server/appsearch/AppSearchManagerService;->lambda$checkForOptimize$6(Lcom/android/server/appsearch/AppSearchUserInstance;JJLandroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$KW9N_FPGTYWUNtFsytOU1YWUGgw(Lcom/android/server/appsearch/AppSearchManagerService;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/AppSearchManagerService;->lambda$initializeIsolatedStorageIfNeeded$0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$XRF3tWPK8Q3z2dkNo6Y2ecUSqfA(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/AppSearchManagerService;->lambda$handlePackageRemoved$1(Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$hEanuvrxCFVa0bWFETb2los16M0(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/AppSearchManagerService;->lambda$onUserUnlocking$3(Landroid/os/UserHandle;Lcom/android/server/SystemService$TargetUser;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$u0Xn0CTqP2KyjKwTWu6xb-5dqsk(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->lambda$onUserUnlocking$2(Landroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$w6oY41a2KePEZRTPGZzer5MTsRY(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Z)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/AppSearchManagerService;->lambda$onUserStopping$4(Landroid/os/UserHandle;Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$xL2n1tGaTccEZ8_c-M0Xj_ejuUU(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Ljava/lang/String;ILcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;JJJ)V
    .registers 12

    .line 1
    invoke-direct/range {p0 .. p11}, Lcom/android/server/appsearch/AppSearchManagerService;->lambda$maybeSchedulePersistToDisk$7(Landroid/os/UserHandle;Ljava/lang/String;ILcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;JJJ)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic $r8$lambda$zql2aBV8RuTqbJryzxT_QMXY0aQ(Lcom/android/server/appsearch/AppSearchManagerService;Lcom/android/server/appsearch/AppSearchUserInstance;IJJLandroid/os/UserHandle;)V
    .registers 8

    .line 1
    invoke-direct/range {p0 .. p7}, Lcom/android/server/appsearch/AppSearchManagerService;->lambda$checkForOptimize$5(Lcom/android/server/appsearch/AppSearchUserInstance;IJJLandroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAppSearchEnvironment(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/app/appsearch/AppSearchEnvironment;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchEnvironment:Landroid/app/appsearch/AppSearchEnvironment;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/content/Context;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEnableIsolatedStorageReverseMigration(Lcom/android/server/appsearch/AppSearchManagerService;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mEnableIsolatedStorageReverseMigration:Z

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsIsolatedStorageAvailable(Lcom/android/server/appsearch/AppSearchManagerService;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsIsolatedStorageAvailable:Z

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsolatedStorageServiceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLifecycle(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchModule$Lifecycle;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mLifecycle:Lcom/android/server/appsearch/AppSearchModule$Lifecycle;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageManager(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/content/pm/PackageManager;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSearchSessionStatsExtractor(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mSearchSessionStatsExtractor:Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mServiceImplHelper:Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;JJ)Z
    .registers 18

    .line 1
    const/4 v2, 0x0

    .line 2
    const/4 v9, 0x1

    .line 3
    move-object v0, p0

    .line 4
    move-object v1, p1

    .line 5
    move v3, p2

    .line 6
    move-object v4, p3

    .line 7
    move-wide v5, p4

    .line 8
    move-wide/from16 v7, p6

    .line 9
    .line 10
    invoke-direct/range {v0 .. v9}, Lcom/android/server/appsearch/AppSearchManagerService;->checkCallDenied(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJI)Z

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/os/UserHandle;JJI)Z
    .registers 11

    .line 15
    invoke-direct/range {p0 .. p10}, Lcom/android/server/appsearch/AppSearchManagerService;->checkCallDenied(Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/os/UserHandle;JJI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z
    .registers 11

    .line 16
    invoke-direct/range {p0 .. p10}, Lcom/android/server/appsearch/AppSearchManagerService;->checkCallDenied(Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcheckForOptimize(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/AppSearchManagerService;->checkForOptimize(Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;)Z

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckForOptimize(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;I)V
    .registers 4

    .line 5
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/appsearch/AppSearchManagerService;->checkForOptimize(Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckForOptimize$1(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;)V
    .registers 4

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/appsearch/AppSearchManagerService;->checkForOptimize(Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;Z)Z

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckUnsupportedEmbeddingUse(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/app/appsearch/SearchSpec;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->checkUnsupportedEmbeddingUse(Landroid/app/appsearch/SearchSpec;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckUnsupportedEmbeddingUse(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/util/List;)V
    .registers 2

    .line 5
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->checkUnsupportedEmbeddingUse(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdispatchChangeNotifications(Lcom/android/server/appsearch/AppSearchManagerService;Lcom/android/server/appsearch/AppSearchUserInstance;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->dispatchChangeNotifications(Lcom/android/server/appsearch/AppSearchUserInstance;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->dropStorageInfoCacheForUser(Landroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$mhandlePackageRemoved(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;I)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/AppSearchManagerService;->handlePackageRemoved(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$misGlobalCall(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 4

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/appsearch/AppSearchManagerService;->isGlobalCall(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method static bridge synthetic -$$Nest$misVmEnabledForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)Z
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->isVmEnabledForUser(Landroid/os/UserHandle;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method static bridge synthetic -$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V
    .registers 23

    .line 1
    const/16 v11, 0xa

    .line 2
    .line 3
    move-object v0, p0

    .line 4
    move-object v1, p1

    .line 5
    move-object v2, p2

    .line 6
    move v3, p3

    .line 7
    move-object/from16 v4, p4

    .line 8
    .line 9
    move-wide/from16 v5, p5

    .line 10
    .line 11
    move-wide/from16 v7, p7

    .line 12
    .line 13
    move/from16 v9, p9

    .line 14
    .line 15
    move/from16 v10, p10

    .line 16
    .line 17
    invoke-direct/range {v0 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->logRateLimitedOrCallDeniedCallStats(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJIII)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeSchedulePersistToDisk(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V
    .registers 8

    .line 1
    invoke-direct/range {p0 .. p7}, Lcom/android/server/appsearch/AppSearchManagerService;->maybeSchedulePersistToDisk(Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$monUserRemoved(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->onUserRemoved(Landroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static bridge synthetic -$$Nest$mrunCommandLineQuery(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/AppSearchManagerService;->runCommandLineQuery(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/util/ExecutorManager;->createDefaultExecutorService()Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sput-object v0, Lcom/android/server/appsearch/AppSearchManagerService;->SHARED_EXECUTOR:Ljava/util/concurrent/Executor;

    .line 6
    .line 7
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/appsearch/AppSearchModule$Lifecycle;)V
    .registers 8

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mMutateBatchSize:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 11
    .line 12
    new-instance v0, Landroid/util/ArrayMap;

    .line 13
    .line 14
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserPersistToDiskFutureLocked:Ljava/util/Map;

    .line 18
    .line 19
    new-instance v0, Landroid/util/ArrayMap;

    .line 20
    .line 21
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserCheckOptimizeFutureLocked:Ljava/util/Map;

    .line 25
    .line 26
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-object v0, p1

    .line 30
    check-cast v0, Landroid/content/Context;

    .line 31
    .line 32
    iput-object p1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 33
    .line 34
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-object v0, p2

    .line 38
    check-cast v0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;

    .line 39
    .line 40
    iput-object p2, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mLifecycle:Lcom/android/server/appsearch/AppSearchModule$Lifecycle;

    .line 41
    .line 42
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    iput-object p2, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchEnvironment:Landroid/app/appsearch/AppSearchEnvironment;

    .line 47
    .line 48
    sget-object p2, Lcom/android/server/appsearch/AppSearchManagerService;->SHARED_EXECUTOR:Ljava/util/concurrent/Executor;

    .line 49
    .line 50
    invoke-static {p2, p1}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getConfigInstance(Ljava/util/concurrent/Executor;Landroid/content/Context;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    iput-object p2, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 55
    .line 56
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;

    .line 57
    .line 58
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 59
    .line 60
    .line 61
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mSearchSessionStatsExtractor:Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;

    .line 62
    .line 63
    sget-object v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->ISOLATED_STORAGE_USER:Landroid/os/UserHandle;

    .line 64
    .line 65
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    const-string v0, "isolated_storage_disabled"

    .line 72
    .line 73
    const-string v2, "appsearch"

    .line 74
    .line 75
    invoke-static {v2, v0, v1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-nez v0, :cond_60

    .line 80
    .line 81
    const-string v0, "ro.appsearch.feature.enable_isolated_storage"

    .line 82
    .line 83
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    .line 84
    .line 85
    .line 86
    move-result v0

    .line 87
    if-eqz v0, :cond_60

    .line 88
    .line 89
    invoke-static {p1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->deviceSupportsVmsAndNewApis(Landroid/content/Context;)Z

    .line 90
    .line 91
    .line 92
    move-result v0

    .line 93
    if-eqz v0, :cond_60

    .line 94
    .line 95
    const/4 v0, 0x1

    .line 96
    goto :goto_61

    .line 97
    :cond_60
    move v0, v1

    .line 98
    :goto_61
    iput-boolean v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsIsolatedStorageAvailable:Z

    .line 99
    .line 100
    new-instance v3, Lcom/android/server/appsearch/util/ExecutorManager;

    .line 101
    .line 102
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 103
    .line 104
    .line 105
    new-instance v4, Landroid/util/ArrayMap;

    .line 106
    .line 107
    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    .line 108
    .line 109
    .line 110
    iput-object v4, v3, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserExecutorsLocked:Ljava/util/Map;

    .line 111
    .line 112
    new-instance v4, Landroid/util/ArrayMap;

    .line 113
    .line 114
    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    .line 115
    .line 116
    .line 117
    iput-object v4, v3, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserReadOnlyExecutorsLocked:Ljava/util/Map;

    .line 118
    .line 119
    new-instance v4, Landroid/util/ArrayMap;

    .line 120
    .line 121
    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    .line 122
    .line 123
    .line 124
    iput-object v4, v3, Lcom/android/server/appsearch/util/ExecutorManager;->mPerUserScheduledExecutorsLocked:Ljava/util/Map;

    .line 125
    .line 126
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    iput-object p2, v3, Lcom/android/server/appsearch/util/ExecutorManager;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 130
    .line 131
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 132
    .line 133
    .line 134
    iput-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 135
    .line 136
    const-string v3, "AppSearchManagerService"

    .line 137
    .line 138
    if-eqz v0, :cond_9c

    .line 139
    .line 140
    const-string v0, "Isolated storage is enabled."

    .line 141
    .line 142
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    .line 144
    .line 145
    new-instance v0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 146
    .line 147
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    .line 148
    .line 149
    .line 150
    move-result-object v3

    .line 151
    invoke-direct {v0, p1, p2, v3}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/ServiceAppSearchConfig;Ljava/util/concurrent/ScheduledExecutorService;)V

    .line 152
    .line 153
    .line 154
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 155
    .line 156
    goto :goto_a1

    .line 157
    :cond_9c
    const-string p1, "Isolated storage is not enabled."

    .line 158
    .line 159
    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    .line 161
    .line 162
    :goto_a1
    check-cast p2, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 163
    .line 164
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 165
    .line 166
    .line 167
    const-string p1, "isolated_storage_enable_reverse_migration"

    .line 168
    .line 169
    invoke-static {v2, p1, v1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 170
    .line 171
    .line 172
    move-result p1

    .line 173
    iput-boolean p1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mEnableIsolatedStorageReverseMigration:Z

    .line 174
    .line 175
    return-void
.end method

.method private checkCallDenied(Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/os/UserHandle;JJI)Z
    .registers 21

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p5

    move-wide/from16 v5, p6

    move-wide/from16 v7, p8

    move/from16 v9, p10

    .line 122
    invoke-direct/range {v0 .. v9}, Lcom/android/server/appsearch/AppSearchManagerService;->checkCallDenied(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJI)Z

    move-result p0

    if-eqz p0, :cond_1d

    const/16 p0, 0x9

    const/4 p1, 0x0

    .line 123
    invoke-static {p0, p1}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(ILjava/lang/String;)Landroid/app/appsearch/AppSearchResult;

    move-result-object p0

    invoke-static {p4, p0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/AppSearchResult;)V

    const/4 p0, 0x1

    return p0

    :cond_1d
    const/4 p0, 0x0

    return p0
.end method

.method private checkCallDenied(Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z
    .registers 21

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p5

    move-wide/from16 v5, p6

    move-wide/from16 v7, p8

    move/from16 v9, p10

    .line 119
    invoke-direct/range {v0 .. v9}, Lcom/android/server/appsearch/AppSearchManagerService;->checkCallDenied(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJI)Z

    move-result p0

    if-eqz p0, :cond_21

    const/16 p0, 0x9

    const/4 p1, 0x0

    .line 120
    invoke-static {p0, p1}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(ILjava/lang/String;)Landroid/app/appsearch/AppSearchResult;

    move-result-object p0

    .line 121
    invoke-static {p0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    move-result-object p0

    invoke-static {p4, p0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V

    const/4 p0, 0x1

    return p0

    :cond_21
    const/4 p0, 0x0

    return p0
.end method

.method private checkCallDenied(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJI)Z
    .registers 23

    .line 1
    move/from16 v3, p3

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 4
    .line 5
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 6
    .line 7
    iget-object v1, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 8
    .line 9
    monitor-enter v1

    .line 10
    :try_start_9
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 11
    .line 12
    .line 13
    iget-object v0, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mDenylistLocked:Lcom/android/server/appsearch/Denylist;

    .line 14
    .line 15
    monitor-exit v1
    :try_end_f
    .catchall {:try_start_9 .. :try_end_f} :catchall_72

    .line 16
    if-nez p2, :cond_17

    .line 17
    .line 18
    invoke-virtual {v0, p1, v3}, Lcom/android/server/appsearch/Denylist;->checkDeniedPackage(Ljava/lang/String;I)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    :goto_15
    move v12, v0

    .line 23
    goto :goto_5e

    .line 24
    :cond_17
    invoke-virtual {v0, p1, v3}, Lcom/android/server/appsearch/Denylist;->checkDeniedPackage(Ljava/lang/String;I)Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    const/4 v2, 0x1

    .line 29
    if-nez v1, :cond_5c

    .line 30
    .line 31
    iget-object v1, v0, Lcom/android/server/appsearch/Denylist;->deniedDatabases:Ljava/util/Map;

    .line 32
    .line 33
    check-cast v1, Landroid/util/ArrayMap;

    .line 34
    .line 35
    invoke-virtual {v1, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    check-cast v1, Ljava/util/Set;

    .line 40
    .line 41
    if-eqz v1, :cond_35

    .line 42
    .line 43
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v1

    .line 51
    if-eqz v1, :cond_35

    .line 52
    .line 53
    goto :goto_5c

    .line 54
    :cond_35
    iget-object v1, v0, Lcom/android/server/appsearch/Denylist;->deniedPrefixes:Ljava/util/Map;

    .line 55
    .line 56
    check-cast v1, Landroid/util/ArrayMap;

    .line 57
    .line 58
    invoke-virtual {v1}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 59
    .line 60
    .line 61
    move-result v1

    .line 62
    const/4 v4, 0x0

    .line 63
    if-eqz v1, :cond_42

    .line 64
    .line 65
    :cond_40
    move v0, v4

    .line 66
    goto :goto_15

    .line 67
    :cond_42
    invoke-static/range {p1 .. p2}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->createPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    iget-object v0, v0, Lcom/android/server/appsearch/Denylist;->deniedPrefixes:Ljava/util/Map;

    .line 72
    .line 73
    check-cast v0, Landroid/util/ArrayMap;

    .line 74
    .line 75
    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    check-cast v0, Ljava/util/Set;

    .line 80
    .line 81
    if-eqz v0, :cond_40

    .line 82
    .line 83
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v0

    .line 91
    if-eqz v0, :cond_40

    .line 92
    .line 93
    :cond_5c
    :goto_5c
    move v0, v2

    .line 94
    goto :goto_15

    .line 95
    :goto_5e
    if-eqz v12, :cond_71

    .line 96
    .line 97
    const/4 v9, 0x0

    .line 98
    const/16 v11, 0x9

    .line 99
    .line 100
    move-object v0, p0

    .line 101
    move-object v1, p1

    .line 102
    move-object v2, p2

    .line 103
    move-object/from16 v4, p4

    .line 104
    .line 105
    move-wide/from16 v5, p5

    .line 106
    .line 107
    move-wide/from16 v7, p7

    .line 108
    .line 109
    move/from16 v10, p9

    .line 110
    .line 111
    invoke-direct/range {v0 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->logRateLimitedOrCallDeniedCallStats(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJIII)V

    .line 112
    .line 113
    .line 114
    :cond_71
    return v12

    .line 115
    :catchall_72
    move-exception v0

    .line 116
    move-object p0, v0

    .line 117
    :try_start_74
    monitor-exit v1
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_72

    .line 118
    throw p0
.end method

.method private checkForOptimize(Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;I)V
    .registers 11

    .line 135
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 136
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mServiceImplHelper:Lcom/android/server/appsearch/util/ServiceImplHelper;

    invoke-virtual {v2, p1}, Lcom/android/server/appsearch/util/ServiceImplHelper;->isUserLocked(Landroid/os/UserHandle;)Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_2d

    .line 137
    :cond_d
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->isVmEnabledForUser(Landroid/os/UserHandle;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2e

    .line 138
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mMutateBatchSize:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p3}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    move-result p3

    int-to-long v0, p3

    const-wide/16 v4, 0x64

    cmp-long p3, v0, v4

    if-ltz p3, :cond_2d

    const/4 p3, 0x1

    .line 139
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/appsearch/AppSearchManagerService;->checkForOptimize(Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;Z)Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 140
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mMutateBatchSize:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    :cond_2d
    :goto_2d
    return-void

    .line 141
    :cond_2e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 142
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    new-instance v6, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    iput-object p0, v6, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/AppSearchManagerService;

    iput-object p2, v6, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda3;->f$1:Lcom/android/server/appsearch/AppSearchUserInstance;

    iput p3, v6, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda3;->f$2:I

    iput-wide v4, v6, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda3;->f$3:J

    iput-wide v0, v6, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda3;->f$4:J

    iput-object p1, v6, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda3;->f$5:Landroid/os/UserHandle;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v2, p1, v3, v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;ZLjava/lang/Runnable;)V

    return-void
.end method

.method private checkForOptimize(Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;)Z
    .registers 4

    .line 133
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->isVmEnabledForUser(Landroid/os/UserHandle;)Z

    move-result v0

    .line 134
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/appsearch/AppSearchManagerService;->checkForOptimize(Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;Z)Z

    move-result p0

    return p0
.end method

.method private checkForOptimize(Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;Z)Z
    .registers 14

    .line 1
    const-string v1, "Scheduling checkForOptimize for user: "

    .line 2
    .line 3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 4
    .line 5
    .line 6
    move-result-wide v3

    .line 7
    iget-object v5, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mServiceImplHelper:Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 8
    .line 9
    invoke-virtual {v5, p1}, Lcom/android/server/appsearch/util/ServiceImplHelper;->isUserLocked(Landroid/os/UserHandle;)Z

    .line 10
    .line 11
    .line 12
    move-result v5

    .line 13
    const/4 v6, 0x0

    .line 14
    if-eqz v5, :cond_10

    .line 15
    .line 16
    return v6

    .line 17
    :cond_10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 18
    .line 19
    .line 20
    move-result-wide v7

    .line 21
    new-instance v5, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda4;

    .line 22
    .line 23
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object p0, v5, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 27
    .line 28
    iput-object p2, v5, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda4;->f$1:Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 29
    .line 30
    iput-wide v7, v5, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda4;->f$2:J

    .line 31
    .line 32
    iput-wide v3, v5, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda4;->f$3:J

    .line 33
    .line 34
    iput-object p1, v5, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda4;->f$4:Landroid/os/UserHandle;

    .line 35
    .line 36
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 37
    .line 38
    .line 39
    if-eqz p3, :cond_7c

    .line 40
    .line 41
    iget-object v7, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserCheckOptimizeFutureLocked:Ljava/util/Map;

    .line 42
    .line 43
    monitor-enter v7

    .line 44
    :try_start_2b
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserCheckOptimizeFutureLocked:Ljava/util/Map;

    .line 45
    .line 46
    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    check-cast v3, Ljava/util/concurrent/ScheduledFuture;

    .line 51
    .line 52
    if-eqz v3, :cond_3e

    .line 53
    .line 54
    invoke-interface {v3}, Ljava/util/concurrent/ScheduledFuture;->isDone()Z

    .line 55
    .line 56
    .line 57
    move-result v3

    .line 58
    if-eqz v3, :cond_75

    .line 59
    .line 60
    goto :goto_3e

    .line 61
    :catchall_3c
    move-exception v0

    .line 62
    goto :goto_7a

    .line 63
    :cond_3e
    :goto_3e
    const-string v3, "AppSearchManagerService"

    .line 64
    .line 65
    new-instance v4, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    .line 79
    .line 80
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 81
    .line 82
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 83
    .line 84
    check-cast v3, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 85
    .line 86
    iget-object v4, v3, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 87
    .line 88
    monitor-enter v4
    :try_end_58
    .catchall {:try_start_2b .. :try_end_58} :catchall_3c

    .line 89
    :try_start_58
    invoke-virtual {v3}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 90
    .line 91
    .line 92
    iget-object v3, v3, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 93
    .line 94
    const-string v6, "check_optimize_delay_millis"

    .line 95
    .line 96
    const-wide/32 v8, 0x493e0

    .line 97
    .line 98
    .line 99
    invoke-virtual {v3, v6, v8, v9}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    .line 100
    .line 101
    .line 102
    move-result-wide v8

    .line 103
    monitor-exit v4
    :try_end_67
    .catchall {:try_start_58 .. :try_end_67} :catchall_77

    .line 104
    :try_start_67
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 105
    .line 106
    move-object v2, p1

    .line 107
    move-object v3, v5

    .line 108
    move-wide v4, v8

    .line 109
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->scheduleLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 110
    .line 111
    .line 112
    move-result-object v1

    .line 113
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserCheckOptimizeFutureLocked:Ljava/util/Map;

    .line 114
    .line 115
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    :cond_75
    monitor-exit v7
    :try_end_76
    .catchall {:try_start_67 .. :try_end_76} :catchall_3c

    .line 119
    goto :goto_82

    .line 120
    :catchall_77
    move-exception v0

    .line 121
    :try_start_78
    monitor-exit v4
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_77

    .line 122
    :try_start_79
    throw v0

    .line 123
    :goto_7a
    monitor-exit v7
    :try_end_7b
    .catchall {:try_start_79 .. :try_end_7b} :catchall_3c

    .line 124
    throw v0

    .line 125
    :cond_7c
    move-object v3, v5

    .line 126
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 127
    .line 128
    invoke-virtual {v0, p1, v6, v3}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;ZLjava/lang/Runnable;)V

    .line 129
    .line 130
    .line 131
    :goto_82
    const/4 v0, 0x1

    .line 132
    return v0
.end method

.method private checkUnsupportedEmbeddingUse(Landroid/app/appsearch/SearchSpec;)V
    .registers 3

    .line 58
    invoke-static {}, Lcom/android/server/appsearch/AppSearchManagerService;->isAtLeastBaklava()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_22

    .line 59
    :cond_7
    invoke-virtual {p1}, Landroid/app/appsearch/SearchSpec;->getEmbeddingParameters()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 60
    invoke-virtual {p1}, Landroid/app/appsearch/SearchSpec;->getJoinSpec()Landroid/app/appsearch/JoinSpec;

    move-result-object v0

    if-eqz v0, :cond_22

    .line 61
    invoke-virtual {p1}, Landroid/app/appsearch/SearchSpec;->getJoinSpec()Landroid/app/appsearch/JoinSpec;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/appsearch/JoinSpec;->getNestedSearchSpec()Landroid/app/appsearch/SearchSpec;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->checkUnsupportedEmbeddingUse(Landroid/app/appsearch/SearchSpec;)V

    :cond_22
    :goto_22
    return-void

    .line 62
    :cond_23
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "SCHEMA_EMBEDDING_PROPERTY_CONFIG is not available on this AppSearch implementation."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private checkUnsupportedEmbeddingUse(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/app/appsearch/AppSearchSchema;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/AppSearchManagerService;->isAtLeastBaklava()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_7

    .line 6
    .line 7
    goto :goto_38

    .line 8
    :cond_7
    const/4 p0, 0x0

    .line 9
    move v0, p0

    .line 10
    :goto_9
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-ge v0, v1, :cond_38

    .line 15
    .line 16
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Landroid/app/appsearch/AppSearchSchema;

    .line 21
    .line 22
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchSchema;->getProperties()Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    move v2, p0

    .line 27
    :goto_1a
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    if-ge v2, v3, :cond_35

    .line 32
    .line 33
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    check-cast v3, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;

    .line 38
    .line 39
    instance-of v3, v3, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig;

    .line 40
    .line 41
    if-nez v3, :cond_2d

    .line 42
    .line 43
    add-int/lit8 v2, v2, 0x1

    .line 44
    .line 45
    goto :goto_1a

    .line 46
    :cond_2d
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 47
    .line 48
    const-string p1, "SCHEMA_EMBEDDING_PROPERTY_CONFIG is not available on this AppSearch implementation."

    .line 49
    .line 50
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw p0

    .line 54
    :cond_35
    add-int/lit8 v0, v0, 0x1

    .line 55
    .line 56
    goto :goto_9

    .line 57
    :cond_38
    :goto_38
    return-void
.end method

.method private dispatchChangeNotifications(Lcom/android/server/appsearch/AppSearchUserInstance;)V
    .registers 6

    .line 1
    iget-object p0, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mObserverManager:Lcom/android/server/appsearch/external/localstorage/ObserverManager;

    .line 4
    .line 5
    iget-boolean p1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mHasNotifications:Z

    .line 6
    .line 7
    if-nez p1, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    iget-object p1, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mLock:Ljava/lang/Object;

    .line 11
    .line 12
    monitor-enter p1

    .line 13
    :try_start_c
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mObserversLocked:Ljava/util/Map;

    .line 14
    .line 15
    check-cast v0, Landroid/util/ArrayMap;

    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_4c

    .line 22
    .line 23
    iget-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mHasNotifications:Z

    .line 24
    .line 25
    if-nez v0, :cond_1b

    .line 26
    .line 27
    goto :goto_4c

    .line 28
    :cond_1b
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mObserversLocked:Ljava/util/Map;

    .line 29
    .line 30
    check-cast v0, Landroid/util/ArrayMap;

    .line 31
    .line 32
    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    :cond_27
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    const/4 v2, 0x0

    .line 45
    if-eqz v1, :cond_48

    .line 46
    .line 47
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    check-cast v1, Ljava/util/List;

    .line 52
    .line 53
    :goto_34
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 54
    .line 55
    .line 56
    move-result v3

    .line 57
    if-ge v2, v3, :cond_27

    .line 58
    .line 59
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    check-cast v3, Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;

    .line 64
    .line 65
    invoke-static {v3}, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->dispatchAndClearPendingNotificationsLocked(Lcom/android/server/appsearch/external/localstorage/ObserverManager$ObserverInfo;)V

    .line 66
    .line 67
    .line 68
    add-int/lit8 v2, v2, 0x1

    .line 69
    .line 70
    goto :goto_34

    .line 71
    :catchall_46
    move-exception p0

    .line 72
    goto :goto_4e

    .line 73
    :cond_48
    iput-boolean v2, p0, Lcom/android/server/appsearch/external/localstorage/ObserverManager;->mHasNotifications:Z

    .line 74
    .line 75
    monitor-exit p1

    .line 76
    return-void

    .line 77
    :cond_4c
    :goto_4c
    monitor-exit p1

    .line 78
    return-void

    .line 79
    :goto_4e
    monitor-exit p1
    :try_end_4f
    .catchall {:try_start_c .. :try_end_4f} :catchall_46

    .line 80
    throw p0
.end method

.method private dropStorageInfoCacheForUser(Landroid/os/UserHandle;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchEnvironment:Landroid/app/appsearch/AppSearchEnvironment;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 4
    .line 5
    invoke-interface {v0, v1, p1}, Landroid/app/appsearch/AppSearchEnvironment;->createContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 10
    .line 11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mStorageInfoLocked:Ljava/util/Map;

    .line 21
    .line 22
    monitor-enter v0

    .line 23
    :try_start_16
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mStorageInfoLocked:Ljava/util/Map;

    .line 24
    .line 25
    check-cast p0, Landroid/util/ArrayMap;

    .line 26
    .line 27
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Lcom/android/server/appsearch/UserStorageInfo;

    .line 32
    .line 33
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_16 .. :try_end_21} :catchall_27

    .line 34
    if-eqz p0, :cond_26

    .line 35
    .line 36
    invoke-virtual {p0}, Lcom/android/server/appsearch/UserStorageInfo;->dropStorageInfoCache()V

    .line 37
    .line 38
    .line 39
    :cond_26
    return-void

    .line 40
    :catchall_27
    move-exception p0

    .line 41
    :try_start_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    .line 42
    throw p0
.end method

.method private handlePackageRemoved(Ljava/lang/String;I)V
    .registers 6

    .line 1
    invoke-static {p2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mServiceImplHelper:Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 6
    .line 7
    invoke-virtual {v0, p2}, Lcom/android/server/appsearch/util/ServiceImplHelper;->isUserLocked(Landroid/os/UserHandle;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_d

    .line 12
    .line 13
    goto :goto_2f

    .line 14
    :cond_d
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchEnvironment:Landroid/app/appsearch/AppSearchEnvironment;

    .line 15
    .line 16
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 17
    .line 18
    invoke-interface {v0, v1, p2}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_2f

    .line 27
    .line 28
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 29
    .line 30
    new-instance v1, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;

    .line 31
    .line 32
    const/4 v2, 0x0

    .line 33
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;-><init>(I)V

    .line 34
    .line 35
    .line 36
    iput-object p0, v1, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 37
    .line 38
    iput-object p2, v1, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 39
    .line 40
    iput-object p1, v1, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 41
    .line 42
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, p2, v2, v1}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;ZLjava/lang/Runnable;)V

    .line 46
    .line 47
    .line 48
    :cond_2f
    :goto_2f
    return-void
.end method

.method private initializeIsolatedStorageIfNeeded()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    if-nez v0, :cond_c

    .line 4
    .line 5
    const-string p0, "AppSearchManagerService"

    .line 6
    .line 7
    const-string v0, "Isolated storage is not enabled, no need to initialize it"

    .line 8
    .line 9
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_c
    sget-object v0, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    .line 14
    .line 15
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 16
    .line 17
    new-instance v2, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda2;

    .line 18
    .line 19
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object p0, v2, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 23
    .line 24
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 25
    .line 26
    .line 27
    const/4 p0, 0x1

    .line 28
    invoke-virtual {v1, v0, p0, v2}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;ZLjava/lang/Runnable;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private static isAtLeastBaklava()Z
    .registers 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x24

    .line 4
    .line 5
    if-ge v0, v1, :cond_17

    .line 6
    .line 7
    const/16 v1, 0x23

    .line 8
    .line 9
    if-ne v0, v1, :cond_15

    .line 10
    .line 11
    sget-object v0, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    .line 12
    .line 13
    const-string v1, "Baklava"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_15

    .line 20
    .line 21
    goto :goto_17

    .line 22
    :cond_15
    const/4 v0, 0x0

    .line 23
    return v0

    .line 24
    :cond_17
    :goto_17
    const/4 v0, 0x1

    .line 25
    return v0
.end method

.method private isGlobalCall(Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 4

    .line 1
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_b

    .line 6
    .line 7
    if-eqz p3, :cond_9

    .line 8
    .line 9
    goto :goto_b

    .line 10
    :cond_9
    const/4 p0, 0x0

    .line 11
    return p0

    .line 12
    :cond_b
    :goto_b
    const/4 p0, 0x1

    .line 13
    return p0
.end method

.method private isVmEnabledForUser(Landroid/os/UserHandle;)Z
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    if-eqz p0, :cond_e

    .line 4
    .line 5
    sget-object p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->ISOLATED_STORAGE_USER:Landroid/os/UserHandle;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-eqz p0, :cond_e

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_e
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method private lambda$checkForOptimize$5(Lcom/android/server/appsearch/AppSearchUserInstance;IJJLandroid/os/UserHandle;)V
    .registers 15

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;

    .line 6
    .line 7
    invoke-direct {v2}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 8
    .line 9
    .line 10
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 11
    .line 12
    invoke-direct {v3}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 13
    .line 14
    .line 15
    :try_start_e
    iget-object v4, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 16
    .line 17
    invoke-virtual {v4, p2, v2, v3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkForOptimize(ILcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_13} :catch_44
    .catchall {:try_start_e .. :try_end_13} :catchall_42

    .line 18
    .line 19
    .line 20
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 21
    .line 22
    .line 23
    move-result-wide v3

    .line 24
    sub-long v5, v3, p3

    .line 25
    .line 26
    long-to-int p2, v5

    .line 27
    sub-long p3, v0, p3

    .line 28
    .line 29
    long-to-int p3, p3

    .line 30
    sub-long/2addr v3, v0

    .line 31
    long-to-int p4, v3

    .line 32
    iput p2, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mTotalLatencyMillis:I

    .line 33
    .line 34
    iput-wide p5, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mCallReceivedTimestampMillis:J

    .line 35
    .line 36
    iput p3, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 37
    .line 38
    iput p4, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mOnExecutorLatencyMillis:I

    .line 39
    .line 40
    new-instance p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;

    .line 41
    .line 42
    invoke-direct {p2, v2}, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;)V

    .line 43
    .line 44
    .line 45
    iget p3, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeOriginalDocumentCount:I

    .line 46
    .line 47
    if-lez p3, :cond_7a

    .line 48
    .line 49
    iget p3, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDeletedDocumentCount:I

    .line 50
    .line 51
    iget p4, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeExpiredDocumentCount:I

    .line 52
    .line 53
    add-int/2addr p3, p4

    .line 54
    if-lez p3, :cond_3a

    .line 55
    .line 56
    invoke-direct {p0, p7}, Lcom/android/server/appsearch/AppSearchManagerService;->dropStorageInfoCacheForUser(Landroid/os/UserHandle;)V

    .line 57
    .line 58
    .line 59
    :cond_3a
    iget-object p0, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 60
    .line 61
    check-cast p0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 62
    .line 63
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;)V

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :catchall_42
    move-exception p2

    .line 68
    goto :goto_7b

    .line 69
    :catch_44
    move-exception p2

    .line 70
    :try_start_45
    const-string v3, "AppSearchManagerService"

    .line 71
    .line 72
    const-string v4, "Error occurred when check for optimize"

    .line 73
    .line 74
    invoke-static {v3, v4, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4c
    .catchall {:try_start_45 .. :try_end_4c} :catchall_42

    .line 75
    .line 76
    .line 77
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 78
    .line 79
    .line 80
    move-result-wide v3

    .line 81
    sub-long v5, v3, p3

    .line 82
    .line 83
    long-to-int p2, v5

    .line 84
    sub-long p3, v0, p3

    .line 85
    .line 86
    long-to-int p3, p3

    .line 87
    sub-long/2addr v3, v0

    .line 88
    long-to-int p4, v3

    .line 89
    iput p2, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mTotalLatencyMillis:I

    .line 90
    .line 91
    iput-wide p5, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mCallReceivedTimestampMillis:J

    .line 92
    .line 93
    iput p3, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 94
    .line 95
    iput p4, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mOnExecutorLatencyMillis:I

    .line 96
    .line 97
    new-instance p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;

    .line 98
    .line 99
    invoke-direct {p2, v2}, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;)V

    .line 100
    .line 101
    .line 102
    iget p3, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeOriginalDocumentCount:I

    .line 103
    .line 104
    if-lez p3, :cond_7a

    .line 105
    .line 106
    iget p3, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDeletedDocumentCount:I

    .line 107
    .line 108
    iget p4, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeExpiredDocumentCount:I

    .line 109
    .line 110
    add-int/2addr p3, p4

    .line 111
    if-lez p3, :cond_73

    .line 112
    .line 113
    invoke-direct {p0, p7}, Lcom/android/server/appsearch/AppSearchManagerService;->dropStorageInfoCacheForUser(Landroid/os/UserHandle;)V

    .line 114
    .line 115
    .line 116
    :cond_73
    iget-object p0, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 117
    .line 118
    check-cast p0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 119
    .line 120
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;)V

    .line 121
    .line 122
    .line 123
    :cond_7a
    return-void

    .line 124
    :goto_7b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 125
    .line 126
    .line 127
    move-result-wide v3

    .line 128
    sub-long v5, v3, p3

    .line 129
    .line 130
    long-to-int v5, v5

    .line 131
    sub-long p3, v0, p3

    .line 132
    .line 133
    long-to-int p3, p3

    .line 134
    sub-long/2addr v3, v0

    .line 135
    long-to-int p4, v3

    .line 136
    iput v5, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mTotalLatencyMillis:I

    .line 137
    .line 138
    iput-wide p5, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mCallReceivedTimestampMillis:J

    .line 139
    .line 140
    iput p3, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 141
    .line 142
    iput p4, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mOnExecutorLatencyMillis:I

    .line 143
    .line 144
    new-instance p3, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;

    .line 145
    .line 146
    invoke-direct {p3, v2}, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;)V

    .line 147
    .line 148
    .line 149
    iget p4, p3, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeOriginalDocumentCount:I

    .line 150
    .line 151
    if-lez p4, :cond_a9

    .line 152
    .line 153
    iget p4, p3, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDeletedDocumentCount:I

    .line 154
    .line 155
    iget p5, p3, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeExpiredDocumentCount:I

    .line 156
    .line 157
    add-int/2addr p4, p5

    .line 158
    if-lez p4, :cond_a2

    .line 159
    .line 160
    invoke-direct {p0, p7}, Lcom/android/server/appsearch/AppSearchManagerService;->dropStorageInfoCacheForUser(Landroid/os/UserHandle;)V

    .line 161
    .line 162
    .line 163
    :cond_a2
    iget-object p0, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 164
    .line 165
    check-cast p0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 166
    .line 167
    invoke-virtual {p0, p3}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;)V

    .line 168
    .line 169
    .line 170
    :cond_a9
    throw p2
.end method

.method private lambda$checkForOptimize$6(Lcom/android/server/appsearch/AppSearchUserInstance;JJLandroid/os/UserHandle;)V
    .registers 15

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;

    .line 6
    .line 7
    invoke-direct {v2}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 8
    .line 9
    .line 10
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 11
    .line 12
    invoke-direct {v3}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 13
    .line 14
    .line 15
    :try_start_e
    iget-object v4, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 16
    .line 17
    invoke-virtual {v4, v2, v3}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->checkForOptimize(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_13} :catch_44
    .catchall {:try_start_e .. :try_end_13} :catchall_42

    .line 18
    .line 19
    .line 20
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 21
    .line 22
    .line 23
    move-result-wide v3

    .line 24
    sub-long v5, v3, p2

    .line 25
    .line 26
    long-to-int v5, v5

    .line 27
    sub-long p2, v0, p2

    .line 28
    .line 29
    long-to-int p2, p2

    .line 30
    sub-long/2addr v3, v0

    .line 31
    long-to-int p3, v3

    .line 32
    iput v5, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mTotalLatencyMillis:I

    .line 33
    .line 34
    iput-wide p4, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mCallReceivedTimestampMillis:J

    .line 35
    .line 36
    iput p2, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 37
    .line 38
    iput p3, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mOnExecutorLatencyMillis:I

    .line 39
    .line 40
    new-instance p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;

    .line 41
    .line 42
    invoke-direct {p2, v2}, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;)V

    .line 43
    .line 44
    .line 45
    iget p3, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeOriginalDocumentCount:I

    .line 46
    .line 47
    if-lez p3, :cond_7a

    .line 48
    .line 49
    iget p3, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDeletedDocumentCount:I

    .line 50
    .line 51
    iget p4, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeExpiredDocumentCount:I

    .line 52
    .line 53
    add-int/2addr p3, p4

    .line 54
    if-lez p3, :cond_3a

    .line 55
    .line 56
    invoke-direct {p0, p6}, Lcom/android/server/appsearch/AppSearchManagerService;->dropStorageInfoCacheForUser(Landroid/os/UserHandle;)V

    .line 57
    .line 58
    .line 59
    :cond_3a
    iget-object p0, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 60
    .line 61
    check-cast p0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 62
    .line 63
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;)V

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :catchall_42
    move-exception v3

    .line 68
    goto :goto_7b

    .line 69
    :catch_44
    move-exception v3

    .line 70
    :try_start_45
    const-string v4, "AppSearchManagerService"

    .line 71
    .line 72
    const-string v5, "Error occurred when check for optimize"

    .line 73
    .line 74
    invoke-static {v4, v5, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4c
    .catchall {:try_start_45 .. :try_end_4c} :catchall_42

    .line 75
    .line 76
    .line 77
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 78
    .line 79
    .line 80
    move-result-wide v3

    .line 81
    sub-long v5, v3, p2

    .line 82
    .line 83
    long-to-int v5, v5

    .line 84
    sub-long p2, v0, p2

    .line 85
    .line 86
    long-to-int p2, p2

    .line 87
    sub-long/2addr v3, v0

    .line 88
    long-to-int p3, v3

    .line 89
    iput v5, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mTotalLatencyMillis:I

    .line 90
    .line 91
    iput-wide p4, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mCallReceivedTimestampMillis:J

    .line 92
    .line 93
    iput p2, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 94
    .line 95
    iput p3, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mOnExecutorLatencyMillis:I

    .line 96
    .line 97
    new-instance p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;

    .line 98
    .line 99
    invoke-direct {p2, v2}, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;)V

    .line 100
    .line 101
    .line 102
    iget p3, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeOriginalDocumentCount:I

    .line 103
    .line 104
    if-lez p3, :cond_7a

    .line 105
    .line 106
    iget p3, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDeletedDocumentCount:I

    .line 107
    .line 108
    iget p4, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeExpiredDocumentCount:I

    .line 109
    .line 110
    add-int/2addr p3, p4

    .line 111
    if-lez p3, :cond_73

    .line 112
    .line 113
    invoke-direct {p0, p6}, Lcom/android/server/appsearch/AppSearchManagerService;->dropStorageInfoCacheForUser(Landroid/os/UserHandle;)V

    .line 114
    .line 115
    .line 116
    :cond_73
    iget-object p0, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 117
    .line 118
    check-cast p0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 119
    .line 120
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;)V

    .line 121
    .line 122
    .line 123
    :cond_7a
    return-void

    .line 124
    :goto_7b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 125
    .line 126
    .line 127
    move-result-wide v4

    .line 128
    sub-long v6, v4, p2

    .line 129
    .line 130
    long-to-int v6, v6

    .line 131
    sub-long p2, v0, p2

    .line 132
    .line 133
    long-to-int p2, p2

    .line 134
    sub-long/2addr v4, v0

    .line 135
    long-to-int p3, v4

    .line 136
    iput v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mTotalLatencyMillis:I

    .line 137
    .line 138
    iput-wide p4, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mCallReceivedTimestampMillis:J

    .line 139
    .line 140
    iput p2, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 141
    .line 142
    iput p3, v2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;->mOnExecutorLatencyMillis:I

    .line 143
    .line 144
    new-instance p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;

    .line 145
    .line 146
    invoke-direct {p2, v2}, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats$Builder;)V

    .line 147
    .line 148
    .line 149
    iget p3, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeOriginalDocumentCount:I

    .line 150
    .line 151
    if-lez p3, :cond_a9

    .line 152
    .line 153
    iget p3, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeDeletedDocumentCount:I

    .line 154
    .line 155
    iget p4, p2, Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;->mNativeExpiredDocumentCount:I

    .line 156
    .line 157
    add-int/2addr p3, p4

    .line 158
    if-lez p3, :cond_a2

    .line 159
    .line 160
    invoke-direct {p0, p6}, Lcom/android/server/appsearch/AppSearchManagerService;->dropStorageInfoCacheForUser(Landroid/os/UserHandle;)V

    .line 161
    .line 162
    .line 163
    :cond_a2
    iget-object p0, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 164
    .line 165
    check-cast p0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 166
    .line 167
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/OptimizeStats;)V

    .line 168
    .line 169
    .line 170
    :cond_a9
    throw v3
.end method

.method private lambda$handlePackageRemoved$1(Landroid/os/UserHandle;Ljava/lang/String;)V
    .registers 13

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchEnvironment:Landroid/app/appsearch/AppSearchEnvironment;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 4
    .line 5
    invoke-interface {v0, v1, p1}, Landroid/app/appsearch/AppSearchEnvironment;->createContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 6
    .line 7
    .line 8
    move-result-object v3

    .line 9
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 10
    .line 11
    iget-object v5, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 12
    .line 13
    iget-object v6, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 14
    .line 15
    iget-object v7, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 16
    .line 17
    iget-boolean v8, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mEnableIsolatedStorageReverseMigration:Z

    .line 18
    .line 19
    iget-boolean v9, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsIsolatedStorageAvailable:Z

    .line 20
    .line 21
    move-object v4, p1

    .line 22
    invoke-virtual/range {v2 .. v9}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getOrCreateUserInstance(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/ServiceAppSearchConfig;Lcom/android/server/appsearch/util/ExecutorManager;Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;ZZ)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    move-object v3, v4

    .line 27
    iget-object v0, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 28
    .line 29
    invoke-virtual {v0, p2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->clearPackageData(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 33
    .line 34
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 35
    .line 36
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLightweightPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 41
    .line 42
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 43
    .line 44
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedPersistDelayMillis()J

    .line 45
    .line 46
    .line 47
    move-result-wide v5

    .line 48
    const/4 v7, 0x0

    .line 49
    const/4 v1, 0x0

    .line 50
    const/16 v2, 0x2c

    .line 51
    .line 52
    move-object v0, p0

    .line 53
    invoke-direct/range {v0 .. v7}, Lcom/android/server/appsearch/AppSearchManagerService;->maybeSchedulePersistToDisk(Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V

    .line 54
    .line 55
    .line 56
    invoke-direct {v0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->dispatchChangeNotifications(Lcom/android/server/appsearch/AppSearchUserInstance;)V

    .line 57
    .line 58
    .line 59
    iget-object p0, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 60
    .line 61
    check-cast p0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 62
    .line 63
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/stats/PlatformLogger;->removeCachedUidForPackage(Ljava/lang/String;)I
    :try_end_41
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_0 .. :try_end_41} :catch_42
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_41} :catch_42
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_41} :catch_42

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :catch_42
    move-exception v0

    .line 68
    move-object p0, v0

    .line 69
    new-instance p1, Ljava/lang/StringBuilder;

    .line 70
    .line 71
    const-string v0, "Unable to remove data for package: "

    .line 72
    .line 73
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    const-string p2, "AppSearchManagerService"

    .line 84
    .line 85
    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    .line 87
    .line 88
    invoke-static {p0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 89
    .line 90
    .line 91
    return-void
.end method

.method private lambda$initializeIsolatedStorageIfNeeded$0()V
    .registers 5

    .line 1
    const-string v0, "Initializing isolated storage service"

    .line 2
    .line 3
    const-string v1, "AppSearchManagerService"

    .line 4
    .line 5
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    :try_start_7
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 9
    .line 10
    const/4 v0, 0x3

    .line 11
    const/4 v2, 0x1

    .line 12
    const/4 v3, 0x0

    .line 13
    invoke-virtual {p0, v3, v0, v2, v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->initialize(ZIII)V
    :try_end_f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_7 .. :try_end_f} :catch_10

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :catch_10
    move-exception p0

    .line 18
    const-string v0, "Unable to prepare IsolatedStorageServiceManager"

    .line 19
    .line 20
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method private lambda$maybeSchedulePersistToDisk$7(Landroid/os/UserHandle;Ljava/lang/String;ILcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;JJJ)V
    .registers 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-wide/from16 v6, p8

    .line 6
    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 8
    .line 9
    .line 10
    move-result-wide v8

    .line 11
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService;->mServiceImplHelper:Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 12
    .line 13
    invoke-virtual {v2, v1}, Lcom/android/server/appsearch/util/ServiceImplHelper;->isUserLocked(Landroid/os/UserHandle;)Z

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-eqz v2, :cond_14

    .line 18
    .line 19
    goto/16 :goto_cd

    .line 20
    .line 21
    :cond_14
    const/4 v10, 0x1

    .line 22
    const/16 v11, 0x2d

    .line 23
    .line 24
    const/4 v12, 0x0

    .line 25
    const/4 v2, 0x0

    .line 26
    :try_start_19
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 29
    .line 30
    .line 31
    move-result-object v13
    :try_end_1f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_19 .. :try_end_1f} :catch_80
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_1f} :catch_80
    .catch Ljava/lang/InterruptedException; {:try_start_19 .. :try_end_1f} :catch_80
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_19 .. :try_end_1f} :catch_80
    .catchall {:try_start_19 .. :try_end_1f} :catchall_78

    .line 32
    :try_start_1f
    iget-object v0, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 33
    .line 34
    iget-object v4, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;
    :try_end_23
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1f .. :try_end_23} :catch_72
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_23} :catch_72
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_23} :catch_72
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1f .. :try_end_23} :catch_72
    .catchall {:try_start_1f .. :try_end_23} :catchall_6c

    .line 35
    .line 36
    move-object/from16 v1, p2

    .line 37
    .line 38
    move/from16 v2, p3

    .line 39
    .line 40
    move-object/from16 v3, p4

    .line 41
    .line 42
    move-object/from16 v5, p5

    .line 43
    .line 44
    :try_start_2b
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->persistToDisk(Ljava/lang/String;ILcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_2e
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2b .. :try_end_2e} :catch_69
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_2e} :catch_69
    .catch Ljava/lang/InterruptedException; {:try_start_2b .. :try_end_2e} :catch_69
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2b .. :try_end_2e} :catch_69
    .catchall {:try_start_2b .. :try_end_2e} :catchall_63

    .line 45
    .line 46
    .line 47
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 48
    .line 49
    .line 50
    move-result-wide v2

    .line 51
    sub-long v14, v2, v8

    .line 52
    .line 53
    long-to-int v0, v14

    .line 54
    sub-long v2, v2, p6

    .line 55
    .line 56
    long-to-int v2, v2

    .line 57
    iget-object v3, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 58
    .line 59
    iput-object v1, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 60
    .line 61
    iput v12, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 62
    .line 63
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 64
    .line 65
    iput-wide v6, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 66
    .line 67
    iput v11, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 68
    .line 69
    sub-long v8, v8, p10

    .line 70
    .line 71
    long-to-int v1, v8

    .line 72
    iput v1, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 73
    .line 74
    iput v0, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 75
    .line 76
    iput v10, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 77
    .line 78
    iput v12, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 79
    .line 80
    iget-object v0, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 81
    .line 82
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 83
    .line 84
    invoke-virtual {v5, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 89
    .line 90
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    check-cast v3, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 95
    .line 96
    invoke-virtual {v3, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 97
    .line 98
    .line 99
    return-void

    .line 100
    :catchall_63
    move-exception v0

    .line 101
    :goto_64
    move v3, v12

    .line 102
    move v10, v3

    .line 103
    move-object v2, v13

    .line 104
    goto/16 :goto_d2

    .line 105
    .line 106
    :catch_69
    move-exception v0

    .line 107
    :goto_6a
    move-object v2, v13

    .line 108
    goto :goto_85

    .line 109
    :catchall_6c
    move-exception v0

    .line 110
    move-object/from16 v1, p2

    .line 111
    .line 112
    move-object/from16 v5, p5

    .line 113
    .line 114
    goto :goto_64

    .line 115
    :catch_72
    move-exception v0

    .line 116
    move-object/from16 v1, p2

    .line 117
    .line 118
    move-object/from16 v5, p5

    .line 119
    .line 120
    goto :goto_6a

    .line 121
    :catchall_78
    move-exception v0

    .line 122
    move-object/from16 v1, p2

    .line 123
    .line 124
    move-object/from16 v5, p5

    .line 125
    .line 126
    move v3, v12

    .line 127
    move v10, v3

    .line 128
    goto :goto_d2

    .line 129
    :catch_80
    move-exception v0

    .line 130
    move-object/from16 v1, p2

    .line 131
    .line 132
    move-object/from16 v5, p5

    .line 133
    .line 134
    :goto_85
    :try_start_85
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 135
    .line 136
    .line 137
    move-result-object v3

    .line 138
    invoke-virtual {v3}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 139
    .line 140
    .line 141
    move-result v3
    :try_end_8d
    .catchall {:try_start_85 .. :try_end_8d} :catchall_d0

    .line 142
    :try_start_8d
    const-string v4, "AppSearchManagerService"

    .line 143
    .line 144
    const-string v13, "Unable to persist the data to disk"

    .line 145
    .line 146
    invoke-static {v4, v13, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_94
    .catchall {:try_start_8d .. :try_end_94} :catchall_ce

    .line 147
    .line 148
    .line 149
    if-eqz v2, :cond_cd

    .line 150
    .line 151
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 152
    .line 153
    .line 154
    move-result-wide v13

    .line 155
    move-wide/from16 p0, v13

    .line 156
    .line 157
    sub-long v12, p0, v8

    .line 158
    .line 159
    long-to-int v0, v12

    .line 160
    sub-long v13, p0, p6

    .line 161
    .line 162
    long-to-int v12, v13

    .line 163
    iget-object v13, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 164
    .line 165
    iput-object v1, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 166
    .line 167
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 168
    .line 169
    iput v12, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 170
    .line 171
    iput-wide v6, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 172
    .line 173
    iput v11, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 174
    .line 175
    sub-long v8, v8, p10

    .line 176
    .line 177
    long-to-int v1, v8

    .line 178
    iput v1, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 179
    .line 180
    iput v0, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 181
    .line 182
    const/4 v4, 0x0

    .line 183
    iput v4, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 184
    .line 185
    iput v10, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 186
    .line 187
    iget-object v0, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 188
    .line 189
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 190
    .line 191
    invoke-virtual {v5, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 192
    .line 193
    .line 194
    move-result-object v0

    .line 195
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 196
    .line 197
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 198
    .line 199
    .line 200
    move-result-object v0

    .line 201
    check-cast v13, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 202
    .line 203
    invoke-virtual {v13, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 204
    .line 205
    .line 206
    :cond_cd
    :goto_cd
    return-void

    .line 207
    :catchall_ce
    move-exception v0

    .line 208
    goto :goto_d2

    .line 209
    :catchall_d0
    move-exception v0

    .line 210
    const/4 v3, 0x0

    .line 211
    :goto_d2
    if-eqz v2, :cond_109

    .line 212
    .line 213
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 214
    .line 215
    .line 216
    move-result-wide v12

    .line 217
    sub-long v14, v12, v8

    .line 218
    .line 219
    long-to-int v14, v14

    .line 220
    sub-long v12, v12, p6

    .line 221
    .line 222
    long-to-int v12, v12

    .line 223
    iget-object v13, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 224
    .line 225
    iput-object v1, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 226
    .line 227
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 228
    .line 229
    iput v12, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 230
    .line 231
    iput-wide v6, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 232
    .line 233
    iput v11, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 234
    .line 235
    sub-long v8, v8, p10

    .line 236
    .line 237
    long-to-int v1, v8

    .line 238
    iput v1, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 239
    .line 240
    iput v14, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 241
    .line 242
    const/4 v4, 0x0

    .line 243
    iput v4, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 244
    .line 245
    iput v10, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 246
    .line 247
    iget-object v1, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 248
    .line 249
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 250
    .line 251
    invoke-virtual {v5, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 252
    .line 253
    .line 254
    move-result-object v1

    .line 255
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 256
    .line 257
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 258
    .line 259
    .line 260
    move-result-object v1

    .line 261
    check-cast v13, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 262
    .line 263
    invoke-virtual {v13, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 264
    .line 265
    .line 266
    :cond_109
    throw v0
.end method

.method private synthetic lambda$onUserStopping$4(Landroid/os/UserHandle;Z)V
    .registers 5

    .line 1
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 2
    .line 3
    if-eqz v0, :cond_17

    .line 4
    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string v1, "Closing AppSearch for user "

    .line 8
    .line 9
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-string v1, "AppSearchManagerService"

    .line 20
    .line 21
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    :cond_17
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 25
    .line 26
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->closeAndRemoveUserInstance(Landroid/os/UserHandle;Z)V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method private synthetic lambda$onUserUnlocking$2(Landroid/os/UserHandle;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 4
    .line 5
    invoke-virtual {v0, p0, p1}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->onUserUnlocking(Lcom/android/server/appsearch/ServiceAppSearchConfig;Landroid/os/UserHandle;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method private lambda$onUserUnlocking$3(Landroid/os/UserHandle;Lcom/android/server/SystemService$TargetUser;)V
    .registers 15

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchEnvironment:Landroid/app/appsearch/AppSearchEnvironment;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 4
    .line 5
    invoke-interface {v0, v1, p1}, Landroid/app/appsearch/AppSearchEnvironment;->createContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 6
    .line 7
    .line 8
    move-result-object v3

    .line 9
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 10
    .line 11
    iget-object v5, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 12
    .line 13
    iget-object v6, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 14
    .line 15
    iget-object v7, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 16
    .line 17
    iget-boolean v8, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mEnableIsolatedStorageReverseMigration:Z

    .line 18
    .line 19
    iget-boolean v9, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsIsolatedStorageAvailable:Z
    :try_end_14
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_0 .. :try_end_14} :catch_75
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_14} :catch_75

    .line 20
    .line 21
    move-object v4, p1

    .line 22
    :try_start_15
    invoke-virtual/range {v2 .. v9}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getOrCreateUserInstance(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/ServiceAppSearchConfig;Lcom/android/server/appsearch/util/ExecutorManager;Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;ZZ)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    const/4 v1, 0x0

    .line 31
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    new-instance v2, Landroid/util/ArraySet;

    .line 36
    .line 37
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    invoke-direct {v2, v3}, Landroid/util/ArraySet;-><init>(I)V

    .line 42
    .line 43
    .line 44
    :goto_2b
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 45
    .line 46
    .line 47
    move-result v3
    :try_end_2f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_15 .. :try_end_2f} :catch_71
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_2f} :catch_71

    .line 48
    if-ge v1, v3, :cond_44

    .line 49
    .line 50
    :try_start_31
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    check-cast v3, Landroid/content/pm/PackageInfo;

    .line 55
    .line 56
    iget-object v3, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 57
    .line 58
    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_3c
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_31 .. :try_end_3c} :catch_3f
    .catch Ljava/lang/RuntimeException; {:try_start_31 .. :try_end_3c} :catch_3f

    .line 59
    .line 60
    .line 61
    add-int/lit8 v1, v1, 0x1

    .line 62
    .line 63
    goto :goto_2b

    .line 64
    :catch_3f
    move-exception v0

    .line 65
    move-object p1, v0

    .line 66
    move-object v7, v4

    .line 67
    move-object v4, p0

    .line 68
    goto :goto_79

    .line 69
    :cond_44
    :try_start_44
    const-string v0, "VS#Pkg"

    .line 70
    .line 71
    invoke-virtual {v2, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    iget-object p1, p1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 75
    .line 76
    invoke-virtual {p1, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->prunePackageData(Ljava/util/Set;)V

    .line 77
    .line 78
    .line 79
    iget-object p1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;
    :try_end_50
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_44 .. :try_end_50} :catch_71
    .catch Ljava/lang/RuntimeException; {:try_start_44 .. :try_end_50} :catch_71

    .line 80
    .line 81
    :try_start_50
    check-cast p1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 82
    .line 83
    invoke-virtual {p1}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLightweightPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 84
    .line 85
    .line 86
    move-result-object v8
    :try_end_56
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_50 .. :try_end_56} :catch_6b
    .catch Ljava/lang/RuntimeException; {:try_start_50 .. :try_end_56} :catch_6b

    .line 87
    :try_start_56
    iget-object p1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;
    :try_end_58
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_56 .. :try_end_58} :catch_71
    .catch Ljava/lang/RuntimeException; {:try_start_56 .. :try_end_58} :catch_71

    .line 88
    .line 89
    :try_start_58
    check-cast p1, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 90
    .line 91
    invoke-virtual {p1}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedPersistDelayMillis()J

    .line 92
    .line 93
    .line 94
    move-result-wide v9
    :try_end_5e
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_58 .. :try_end_5e} :catch_6b
    .catch Ljava/lang/RuntimeException; {:try_start_58 .. :try_end_5e} :catch_6b

    .line 95
    const/4 v11, 0x0

    .line 96
    const/4 v5, 0x0

    .line 97
    const/16 v6, 0x2b

    .line 98
    .line 99
    move-object v7, v4

    .line 100
    move-object v4, p0

    .line 101
    :try_start_64
    invoke-direct/range {v4 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->maybeSchedulePersistToDisk(Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V
    :try_end_67
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_64 .. :try_end_67} :catch_68
    .catch Ljava/lang/RuntimeException; {:try_start_64 .. :try_end_67} :catch_68

    .line 102
    .line 103
    .line 104
    goto :goto_8f

    .line 105
    :catch_68
    move-exception v0

    .line 106
    :goto_69
    move-object p1, v0

    .line 107
    goto :goto_79

    .line 108
    :catch_6b
    move-exception v0

    .line 109
    move-object v7, v4

    .line 110
    move-object v4, p0

    .line 111
    move-object p0, v0

    .line 112
    move-object p1, p0

    .line 113
    goto :goto_79

    .line 114
    :catch_71
    move-exception v0

    .line 115
    move-object v7, v4

    .line 116
    move-object v4, p0

    .line 117
    goto :goto_69

    .line 118
    :catch_75
    move-exception v0

    .line 119
    move-object v4, p0

    .line 120
    move-object v7, p1

    .line 121
    goto :goto_69

    .line 122
    :goto_79
    const-string p0, "AppSearchManagerService"

    .line 123
    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    .line 125
    .line 126
    const-string v1, "Unable to prune packages for "

    .line 127
    .line 128
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    invoke-static {p0, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 139
    .line 140
    .line 141
    invoke-static {p1}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 142
    .line 143
    .line 144
    :goto_8f
    :try_start_8f
    iget-object p0, v4, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 145
    .line 146
    invoke-virtual {v7}, Landroid/os/UserHandle;->getIdentifier()I

    .line 147
    .line 148
    .line 149
    move-result p1

    .line 150
    iget-object v0, v4, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 151
    .line 152
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 153
    .line 154
    iget-object v1, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 155
    .line 156
    monitor-enter v1
    :try_end_9c
    .catch Ljava/lang/RuntimeException; {:try_start_8f .. :try_end_9c} :catch_af

    .line 157
    :try_start_9c
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 158
    .line 159
    .line 160
    iget-object v0, v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 161
    .line 162
    const-string v2, "fully_persist_job_interval"

    .line 163
    .line 164
    const-wide/32 v3, 0x5265c00

    .line 165
    .line 166
    .line 167
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    .line 168
    .line 169
    .line 170
    move-result-wide v2

    .line 171
    monitor-exit v1
    :try_end_ab
    .catchall {:try_start_9c .. :try_end_ab} :catchall_b2

    .line 172
    :try_start_ab
    invoke-static {p0, p1, v2, v3}, Lcom/android/server/appsearch/AppSearchMaintenanceService;->scheduleFullyPersistJob(Landroid/content/Context;IJ)V
    :try_end_ae
    .catch Ljava/lang/RuntimeException; {:try_start_ab .. :try_end_ae} :catch_af

    .line 173
    .line 174
    .line 175
    goto :goto_cc

    .line 176
    :catch_af
    move-exception v0

    .line 177
    move-object p0, v0

    .line 178
    goto :goto_b6

    .line 179
    :catchall_b2
    move-exception v0

    .line 180
    move-object p0, v0

    .line 181
    :try_start_b4
    monitor-exit v1
    :try_end_b5
    .catchall {:try_start_b4 .. :try_end_b5} :catchall_b2

    .line 182
    :try_start_b5
    throw p0
    :try_end_b6
    .catch Ljava/lang/RuntimeException; {:try_start_b5 .. :try_end_b6} :catch_af

    .line 183
    :goto_b6
    const-string p1, "AppSearchManagerService"

    .line 184
    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    .line 186
    .line 187
    const-string v1, "Unable to schedule fully persist job for "

    .line 188
    .line 189
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 190
    .line 191
    .line 192
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object p2

    .line 199
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 200
    .line 201
    .line 202
    invoke-static {p0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 203
    .line 204
    .line 205
    :goto_cc
    return-void
.end method

.method private logRateLimitedOrCallDeniedCallStats(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJIII)V
    .registers 14

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    sub-long p5, p7, p5

    .line 8
    .line 9
    long-to-int p5, p5

    .line 10
    mul-int/lit8 p5, p5, 0x2

    .line 11
    .line 12
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 13
    .line 14
    .line 15
    move-result-wide v0

    .line 16
    sub-long/2addr v0, p7

    .line 17
    long-to-int p6, v0

    .line 18
    :try_start_11
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 19
    .line 20
    invoke-virtual {p0, p4}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 25
    .line 26
    new-instance p7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 27
    .line 28
    invoke-direct {p7}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object p1, p7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 32
    .line 33
    iput-object p2, p7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 34
    .line 35
    iput p11, p7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 36
    .line 37
    iput p6, p7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 38
    .line 39
    iput p9, p7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 40
    .line 41
    iput p3, p7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 42
    .line 43
    iput p5, p7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 44
    .line 45
    iput p10, p7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 46
    .line 47
    new-instance p1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 48
    .line 49
    invoke-direct {p1, p7}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 50
    .line 51
    .line 52
    check-cast p0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 53
    .line 54
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V
    :try_end_38
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_11 .. :try_end_38} :catch_39
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_38} :catch_39
    .catch Ljava/util/concurrent/CancellationException; {:try_start_11 .. :try_end_38} :catch_39

    .line 55
    .line 56
    .line 57
    return-void

    .line 58
    :catch_39
    move-exception p0

    .line 59
    new-instance p1, Ljava/lang/StringBuilder;

    .line 60
    .line 61
    const-string p2, "Failed to get logger for user: "

    .line 62
    .line 63
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    const-string p2, " due to "

    .line 70
    .line 71
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    const-string p1, "AppSearchManagerService"

    .line 86
    .line 87
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    .line 89
    .line 90
    return-void
.end method

.method private maybeSchedulePersistToDisk(Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V
    .registers 19

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v2

    .line 5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 6
    .line 7
    .line 8
    move-result-wide v4

    .line 9
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mServiceImplHelper:Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 10
    .line 11
    invoke-virtual {v0, p3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->isUserLocked(Landroid/os/UserHandle;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-eqz v0, :cond_11

    .line 16
    .line 17
    goto :goto_21

    .line 18
    :cond_11
    :try_start_11
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 19
    .line 20
    invoke-virtual {v0, p3}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 25
    .line 26
    invoke-virtual {v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getAndResetNeedPersistToDisk()Z

    .line 27
    .line 28
    .line 29
    move-result v0
    :try_end_1d
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_1d} :catch_72
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_11 .. :try_end_1d} :catch_72
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_1d} :catch_72

    .line 30
    if-nez v0, :cond_22

    .line 31
    .line 32
    if-nez p7, :cond_22

    .line 33
    .line 34
    :goto_21
    return-void

    .line 35
    :cond_22
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 36
    .line 37
    invoke-direct {v0}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 38
    .line 39
    .line 40
    iget-object v6, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserPersistToDiskFutureLocked:Ljava/util/Map;

    .line 41
    .line 42
    monitor-enter v6

    .line 43
    :try_start_2a
    iget-object v7, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserPersistToDiskFutureLocked:Ljava/util/Map;

    .line 44
    .line 45
    invoke-interface {v7, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v7

    .line 49
    check-cast v7, Ljava/util/concurrent/ScheduledFuture;

    .line 50
    .line 51
    if-eqz v7, :cond_3e

    .line 52
    .line 53
    invoke-interface {v7}, Ljava/util/concurrent/ScheduledFuture;->isDone()Z

    .line 54
    .line 55
    .line 56
    move-result v7

    .line 57
    if-eqz v7, :cond_6e

    .line 58
    .line 59
    goto :goto_3e

    .line 60
    :catchall_3b
    move-exception v0

    .line 61
    move-object p0, v0

    .line 62
    goto :goto_70

    .line 63
    :cond_3e
    :goto_3e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 64
    .line 65
    .line 66
    move-result-wide v7

    .line 67
    iget-object v9, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 68
    .line 69
    new-instance v10, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda1;

    .line 70
    .line 71
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 72
    .line 73
    .line 74
    iput-object p0, v10, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 75
    .line 76
    iput-object p3, v10, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda1;->f$1:Landroid/os/UserHandle;

    .line 77
    .line 78
    iput-object p1, v10, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    .line 79
    .line 80
    iput p2, v10, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda1;->f$3:I

    .line 81
    .line 82
    iput-object p4, v10, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda1;->f$4:Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 83
    .line 84
    iput-object v0, v10, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda1;->f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 85
    .line 86
    iput-wide v2, v10, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda1;->f$6:J

    .line 87
    .line 88
    iput-wide v4, v10, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda1;->f$7:J

    .line 89
    .line 90
    iput-wide v7, v10, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda1;->f$8:J

    .line 91
    .line 92
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 93
    .line 94
    .line 95
    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 96
    .line 97
    move-object v1, p3

    .line 98
    move-wide/from16 v3, p5

    .line 99
    .line 100
    move-object v0, v9

    .line 101
    move-object v2, v10

    .line 102
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/util/ExecutorManager;->scheduleLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserPersistToDiskFutureLocked:Ljava/util/Map;

    .line 107
    .line 108
    invoke-interface {p0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    :cond_6e
    monitor-exit v6

    .line 112
    return-void

    .line 113
    :goto_70
    monitor-exit v6
    :try_end_71
    .catchall {:try_start_2a .. :try_end_71} :catchall_3b

    .line 114
    throw p0

    .line 115
    :catch_72
    move-exception v0

    .line 116
    move-object p0, v0

    .line 117
    const-string p1, "AppSearchManagerService"

    .line 118
    .line 119
    const-string p2, "Unable to check if persistToDisk is needed or not: "

    .line 120
    .line 121
    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 122
    .line 123
    .line 124
    return-void
.end method

.method private onUserRemoved(Landroid/os/UserHandle;)V
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 5
    .line 6
    if-eqz v0, :cond_1a

    .line 7
    .line 8
    new-instance v0, Ljava/lang/StringBuilder;

    .line 9
    .line 10
    const-string v1, "Removing AppSearch user and associated data for user "

    .line 11
    .line 12
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const-string v1, "AppSearchManagerService"

    .line 23
    .line 24
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    :cond_1a
    const/4 v0, 0x1

    .line 28
    invoke-direct {p0, p1, v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService;->onUserStopping(Landroid/os/UserHandle;ZZ)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method private onUserStopping(Landroid/os/UserHandle;ZZ)V
    .registers 11

    .line 1
    const-string v0, "Removed AppSearchImpl instance for: "

    .line 2
    .line 3
    const-string v1, "Shutting down executor and closing AppSearch for user "

    .line 4
    .line 5
    const-string v2, "Scheduling close for AppSearch for user "

    .line 6
    .line 7
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    sget-boolean v3, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 11
    .line 12
    if-eqz v3, :cond_20

    .line 13
    .line 14
    const-string v4, "AppSearchManagerService"

    .line 15
    .line 16
    new-instance v5, Ljava/lang/StringBuilder;

    .line 17
    .line 18
    const-string v6, "Shutting down AppSearch for user "

    .line 19
    .line 20
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    :cond_20
    :try_start_20
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mServiceImplHelper:Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 34
    .line 35
    const/4 v5, 0x1

    .line 36
    invoke-virtual {v4, p1, v5}, Lcom/android/server/appsearch/util/ServiceImplHelper;->setUserIsLocked(Landroid/os/UserHandle;Z)V

    .line 37
    .line 38
    .line 39
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserPersistToDiskFutureLocked:Ljava/util/Map;

    .line 40
    .line 41
    monitor-enter v4
    :try_end_29
    .catch Ljava/lang/InterruptedException; {:try_start_20 .. :try_end_29} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_29} :catch_39

    .line 42
    :try_start_29
    iget-object v5, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserPersistToDiskFutureLocked:Ljava/util/Map;

    .line 43
    .line 44
    invoke-interface {v5, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v5

    .line 48
    check-cast v5, Ljava/util/concurrent/ScheduledFuture;

    .line 49
    .line 50
    monitor-exit v4
    :try_end_32
    .catchall {:try_start_29 .. :try_end_32} :catchall_bf

    .line 51
    const/4 v4, 0x0

    .line 52
    if-eqz v5, :cond_3c

    .line 53
    .line 54
    :try_start_35
    invoke-interface {v5, v4}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 55
    .line 56
    .line 57
    goto :goto_3c

    .line 58
    :catch_39
    move-exception p0

    .line 59
    goto/16 :goto_c2

    .line 60
    .line 61
    :cond_3c
    :goto_3c
    iget-object v5, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserCheckOptimizeFutureLocked:Ljava/util/Map;

    .line 62
    .line 63
    monitor-enter v5
    :try_end_3f
    .catch Ljava/lang/InterruptedException; {:try_start_35 .. :try_end_3f} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_3f} :catch_39

    .line 64
    :try_start_3f
    iget-object v6, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPerUserCheckOptimizeFutureLocked:Ljava/util/Map;

    .line 65
    .line 66
    invoke-interface {v6, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v6

    .line 70
    check-cast v6, Ljava/util/concurrent/ScheduledFuture;

    .line 71
    .line 72
    monitor-exit v5
    :try_end_48
    .catchall {:try_start_3f .. :try_end_48} :catchall_bc

    .line 73
    if-eqz v6, :cond_4d

    .line 74
    .line 75
    :try_start_4a
    invoke-interface {v6, v4}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 76
    .line 77
    .line 78
    :cond_4d
    iget-object v5, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 79
    .line 80
    invoke-virtual {v5, p1}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->cancelUserCreation(Landroid/os/UserHandle;)V

    .line 81
    .line 82
    .line 83
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->isVmEnabledForUser(Landroid/os/UserHandle;)Z

    .line 84
    .line 85
    .line 86
    move-result v5

    .line 87
    if-eqz v5, :cond_82

    .line 88
    .line 89
    if-eqz p2, :cond_5b

    .line 90
    .line 91
    goto :goto_82

    .line 92
    :cond_5b
    if-eqz v3, :cond_6e

    .line 93
    .line 94
    const-string p2, "AppSearchManagerService"

    .line 95
    .line 96
    new-instance v1, Ljava/lang/StringBuilder;

    .line 97
    .line 98
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v1

    .line 108
    invoke-static {p2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    .line 110
    .line 111
    :cond_6e
    iget-object p2, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 112
    .line 113
    new-instance v1, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda0;

    .line 114
    .line 115
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 116
    .line 117
    .line 118
    iput-object p0, v1, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 119
    .line 120
    iput-object p1, v1, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda0;->f$1:Landroid/os/UserHandle;

    .line 121
    .line 122
    iput-boolean p3, v1, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda0;->f$2:Z

    .line 123
    .line 124
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 125
    .line 126
    .line 127
    invoke-virtual {p2, p1, v4, v1}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;ZLjava/lang/Runnable;)V

    .line 128
    .line 129
    .line 130
    goto :goto_9f

    .line 131
    :cond_82
    :goto_82
    if-eqz v3, :cond_95

    .line 132
    .line 133
    const-string p2, "AppSearchManagerService"

    .line 134
    .line 135
    new-instance v2, Ljava/lang/StringBuilder;

    .line 136
    .line 137
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    invoke-static {p2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    .line 149
    .line 150
    :cond_95
    iget-object p2, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 151
    .line 152
    invoke-virtual {p2, p1}, Lcom/android/server/appsearch/util/ExecutorManager;->shutDownAndRemoveUserExecutor(Landroid/os/UserHandle;)V

    .line 153
    .line 154
    .line 155
    iget-object p2, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 156
    .line 157
    invoke-virtual {p2, p1, p3}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->closeAndRemoveUserInstance(Landroid/os/UserHandle;Z)V

    .line 158
    .line 159
    .line 160
    :goto_9f
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 161
    .line 162
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 163
    .line 164
    .line 165
    move-result p2

    .line 166
    invoke-static {p0, p2}, Lcom/android/server/appsearch/AppSearchMaintenanceService;->cancelFullyPersistJobIfScheduled(Landroid/content/Context;I)V

    .line 167
    .line 168
    .line 169
    if-eqz v3, :cond_bb

    .line 170
    .line 171
    const-string p0, "AppSearchManagerService"

    .line 172
    .line 173
    new-instance p2, Ljava/lang/StringBuilder;

    .line 174
    .line 175
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 179
    .line 180
    .line 181
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object p2

    .line 185
    invoke-static {p0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_bb
    .catch Ljava/lang/InterruptedException; {:try_start_4a .. :try_end_bb} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_4a .. :try_end_bb} :catch_39

    .line 186
    .line 187
    .line 188
    :cond_bb
    return-void

    .line 189
    :catchall_bc
    move-exception p0

    .line 190
    :try_start_bd
    monitor-exit v5
    :try_end_be
    .catchall {:try_start_bd .. :try_end_be} :catchall_bc

    .line 191
    :try_start_be
    throw p0
    :try_end_bf
    .catch Ljava/lang/InterruptedException; {:try_start_be .. :try_end_bf} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_be .. :try_end_bf} :catch_39

    .line 192
    :catchall_bf
    move-exception p0

    .line 193
    :try_start_c0
    monitor-exit v4
    :try_end_c1
    .catchall {:try_start_c0 .. :try_end_c1} :catchall_bf

    .line 194
    :try_start_c1
    throw p0
    :try_end_c2
    .catch Ljava/lang/InterruptedException; {:try_start_c1 .. :try_end_c2} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_c1 .. :try_end_c2} :catch_39

    .line 195
    :goto_c2
    const-string p2, "AppSearchManagerService"

    .line 196
    .line 197
    new-instance p3, Ljava/lang/StringBuilder;

    .line 198
    .line 199
    const-string v0, "Unable to remove data for: "

    .line 200
    .line 201
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 202
    .line 203
    .line 204
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 205
    .line 206
    .line 207
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object p1

    .line 211
    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 212
    .line 213
    .line 214
    invoke-static {p0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 215
    .line 216
    .line 217
    return-void
.end method

.method private printResultPage(Ljava/io/PrintWriter;Landroid/app/appsearch/SearchResultPage;)V
    .registers 8

    .line 1
    const-string p0, "Printing result page: "

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p2}, Landroid/app/appsearch/SearchResultPage;->getResults()Ljava/util/List;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result p2

    .line 18
    if-eqz p2, :cond_60

    .line 19
    .line 20
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    check-cast p2, Landroid/app/appsearch/SearchResult;

    .line 25
    .line 26
    invoke-virtual {p2}, Landroid/app/appsearch/SearchResult;->getPackageName()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-virtual {p2}, Landroid/app/appsearch/SearchResult;->getDatabaseName()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual {p2}, Landroid/app/appsearch/SearchResult;->getGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-virtual {v2}, Landroid/app/appsearch/GenericDocument;->getNamespace()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    invoke-virtual {p2}, Landroid/app/appsearch/SearchResult;->getGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    invoke-virtual {p2}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p2

    .line 50
    new-instance v3, Ljava/lang/StringBuilder;

    .line 51
    .line 52
    const-string v4, "Result={pkg="

    .line 53
    .line 54
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    const-string v0, ", db="

    .line 61
    .line 62
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    const-string v0, ", ns="

    .line 69
    .line 70
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    const-string v0, ", id="

    .line 77
    .line 78
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    const-string p2, "}"

    .line 85
    .line 86
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p2

    .line 93
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    goto :goto_d

    .line 97
    :cond_60
    return-void
.end method

.method private printStats(Ljava/io/PrintWriter;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/PrintWriter;",
            "Ljava/util/List<",
            "Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;",
            ">;)V"
        }
    .end annotation

    .line 1
    const-string p0, "Printing search stats: "

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result p2

    .line 14
    if-eqz p2, :cond_19

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    check-cast p2, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    .line 21
    .line 22
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    goto :goto_9

    .line 26
    :cond_19
    return-void
.end method

.method private registerReceivers()V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    new-instance v1, Lcom/android/server/appsearch/AppSearchManagerService$UserActionReceiver;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v1, p0, v2}, Lcom/android/server/appsearch/AppSearchManagerService$UserActionReceiver;-><init>(Lcom/android/server/appsearch/AppSearchManagerService;I)V

    .line 7
    .line 8
    .line 9
    new-instance v2, Landroid/content/IntentFilter;

    .line 10
    .line 11
    const-string v3, "android.intent.action.USER_REMOVED"

    .line 12
    .line 13
    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    invoke-virtual {v0, v1, v2, v3, v3}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 18
    .line 19
    .line 20
    new-instance v0, Landroid/content/IntentFilter;

    .line 21
    .line 22
    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 23
    .line 24
    .line 25
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    const-string v1, "android.intent.action.PACKAGE_FULLY_REMOVED"

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    const-string v1, "android.intent.action.PACKAGE_DATA_CLEARED"

    .line 36
    .line 37
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    const-string v1, "package"

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    const/16 v1, 0x3e8

    .line 46
    .line 47
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 48
    .line 49
    .line 50
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 51
    .line 52
    new-instance v2, Lcom/android/server/appsearch/AppSearchManagerService$UserActionReceiver;

    .line 53
    .line 54
    const/4 v4, 0x1

    .line 55
    invoke-direct {v2, p0, v4}, Lcom/android/server/appsearch/AppSearchManagerService$UserActionReceiver;-><init>(Lcom/android/server/appsearch/AppSearchManagerService;I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 59
    .line 60
    .line 61
    return-void
.end method

.method private runCommandLineQuery(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 14

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    :try_start_b
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 13
    .line 14
    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    new-instance v1, Landroid/app/appsearch/SearchSpec$Builder;

    .line 19
    .line 20
    invoke-direct {v1}, Landroid/app/appsearch/SearchSpec$Builder;-><init>()V

    .line 21
    .line 22
    .line 23
    const/4 v2, 0x2

    .line 24
    invoke-virtual {v1, v2}, Landroid/app/appsearch/SearchSpec$Builder;->setTermMatch(I)Landroid/app/appsearch/SearchSpec$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    const/16 v3, 0x19

    .line 29
    .line 30
    invoke-virtual {v1, v3}, Landroid/app/appsearch/SearchSpec$Builder;->setResultCountPerPage(I)Landroid/app/appsearch/SearchSpec$Builder;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSpec$Builder;->build()Landroid/app/appsearch/SearchSpec;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    new-instance v1, Ljava/util/ArrayList;

    .line 39
    .line 40
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 41
    .line 42
    .line 43
    new-instance v7, Lcom/android/server/appsearch/AppSearchManagerService$1;

    .line 44
    .line 45
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 46
    .line 47
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 48
    .line 49
    invoke-direct {v7, v3, v4, v1}, Lcom/android/server/appsearch/AppSearchManagerService$1;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/ServiceAppSearchConfig;Ljava/util/List;)V

    .line 50
    .line 51
    .line 52
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 53
    .line 54
    new-instance v6, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 55
    .line 56
    new-instance v4, Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 57
    .line 58
    iget-object v8, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 59
    .line 60
    invoke-virtual {v8}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v8

    .line 64
    invoke-static {}, Landroid/os/Process;->myUid()I

    .line 65
    .line 66
    .line 67
    move-result v9

    .line 68
    invoke-static {}, Landroid/os/Process;->myPid()I

    .line 69
    .line 70
    .line 71
    move-result v10

    .line 72
    invoke-direct {v4, v8, v9, v10}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;-><init>(Ljava/lang/String;II)V

    .line 73
    .line 74
    .line 75
    const/4 v8, 0x1

    .line 76
    const/4 v9, 0x0

    .line 77
    invoke-direct {v6, v4, v8, v9}, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;ZZ)V

    .line 78
    .line 79
    .line 80
    const/4 v8, 0x0

    .line 81
    move-object v4, p2

    .line 82
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->globalQuery(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Lcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;

    .line 83
    .line 84
    .line 85
    move-result-object p2

    .line 86
    :goto_55
    invoke-virtual {p2}, Landroid/app/appsearch/SearchResultPage;->getResults()Ljava/util/List;

    .line 87
    .line 88
    .line 89
    move-result-object v3

    .line 90
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    .line 91
    .line 92
    .line 93
    move-result v3

    .line 94
    if-nez v3, :cond_89

    .line 95
    .line 96
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/AppSearchManagerService;->printResultPage(Ljava/io/PrintWriter;Landroid/app/appsearch/SearchResultPage;)V

    .line 97
    .line 98
    .line 99
    new-instance v8, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    .line 100
    .line 101
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 102
    .line 103
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v3

    .line 107
    invoke-direct {v8, v3, v2}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;-><init>(Ljava/lang/String;I)V

    .line 108
    .line 109
    .line 110
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 111
    .line 112
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 113
    .line 114
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v5

    .line 118
    invoke-virtual {p2}, Landroid/app/appsearch/SearchResultPage;->getNextPageToken()J

    .line 119
    .line 120
    .line 121
    move-result-wide v6

    .line 122
    const/4 v9, 0x0

    .line 123
    invoke-virtual/range {v4 .. v9}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getNextPage(Ljava/lang/String;JLcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;

    .line 124
    .line 125
    .line 126
    move-result-object p2

    .line 127
    invoke-virtual {v8}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    .line 128
    .line 129
    .line 130
    move-result-object v3

    .line 131
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    goto :goto_55

    .line 135
    :catch_86
    move-exception v0

    .line 136
    move-object p0, v0

    .line 137
    goto :goto_8d

    .line 138
    :cond_89
    invoke-direct {p0, p1, v1}, Lcom/android/server/appsearch/AppSearchManagerService;->printStats(Ljava/io/PrintWriter;Ljava/util/List;)V
    :try_end_8c
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_8c} :catch_86

    .line 139
    .line 140
    .line 141
    return-void

    .line 142
    :goto_8d
    new-instance p2, Ljava/lang/StringBuilder;

    .line 143
    .line 144
    const-string v0, "Encountered exception: "

    .line 145
    .line 146
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object p2

    .line 156
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    const-string p1, "AppSearchManagerService"

    .line 160
    .line 161
    const-string p2, "Encountered exception "

    .line 162
    .line 163
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 164
    .line 165
    .line 166
    return-void
.end method


# virtual methods
.method getExecutorManager()Lcom/android/server/appsearch/util/ExecutorManager;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 2
    .line 3
    return-object p0
.end method

.method public onBootPhase(I)V
    .registers 7

    .line 1
    const/16 v0, 0x3e8

    .line 2
    .line 3
    if-ne p1, v0, :cond_48

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 6
    .line 7
    sget-object p1, Lcom/android/server/appsearch/AppSearchManagerService;->SHARED_EXECUTOR:Ljava/util/concurrent/Executor;

    .line 8
    .line 9
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    sget-object v0, Lcom/android/server/appsearch/stats/StatsCollector;->sStatsCollector:Lcom/android/server/appsearch/stats/StatsCollector;

    .line 16
    .line 17
    if-nez v0, :cond_48

    .line 18
    .line 19
    const-class v0, Lcom/android/server/appsearch/stats/StatsCollector;

    .line 20
    .line 21
    monitor-enter v0

    .line 22
    :try_start_15
    sget-object v1, Lcom/android/server/appsearch/stats/StatsCollector;->sStatsCollector:Lcom/android/server/appsearch/stats/StatsCollector;

    .line 23
    .line 24
    if-nez v1, :cond_44

    .line 25
    .line 26
    new-instance v1, Lcom/android/server/appsearch/stats/StatsCollector;

    .line 27
    .line 28
    const-string v2, "AppSearchStatsCollector"

    .line 29
    .line 30
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 31
    .line 32
    .line 33
    const-class v3, Landroid/app/StatsManager;

    .line 34
    .line 35
    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    check-cast p0, Landroid/app/StatsManager;

    .line 40
    .line 41
    if-eqz p0, :cond_3a

    .line 42
    .line 43
    const/16 v3, 0x2784

    .line 44
    .line 45
    const/4 v4, 0x0

    .line 46
    invoke-virtual {p0, v3, v4, p1, v1}, Landroid/app/StatsManager;->setPullAtomCallback(ILandroid/app/StatsManager$PullAtomMetadata;Ljava/util/concurrent/Executor;Landroid/app/StatsManager$StatsPullAtomCallback;)V

    .line 47
    .line 48
    .line 49
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 50
    .line 51
    if-eqz p0, :cond_3f

    .line 52
    .line 53
    const-string p0, "atoms registered"

    .line 54
    .line 55
    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    .line 57
    .line 58
    goto :goto_3f

    .line 59
    :cond_3a
    const-string p0, "could not get StatsManager, atoms not registered"

    .line 60
    .line 61
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    .line 63
    .line 64
    :cond_3f
    :goto_3f
    sput-object v1, Lcom/android/server/appsearch/stats/StatsCollector;->sStatsCollector:Lcom/android/server/appsearch/stats/StatsCollector;

    .line 65
    .line 66
    goto :goto_44

    .line 67
    :catchall_42
    move-exception p0

    .line 68
    goto :goto_46

    .line 69
    :cond_44
    :goto_44
    monitor-exit v0

    .line 70
    return-void

    .line 71
    :goto_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_15 .. :try_end_47} :catchall_42

    .line 72
    throw p0

    .line 73
    :cond_48
    return-void
.end method

.method public onStart()V
    .registers 4

    .line 1
    new-instance v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;-><init>(Lcom/android/server/appsearch/AppSearchManagerService;)V

    .line 4
    .line 5
    .line 6
    const-string v1, "app_search"

    .line 7
    .line 8
    invoke-virtual {p0, v1, v0}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    const-class v1, Landroid/app/role/RoleManager;

    .line 26
    .line 27
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    check-cast v0, Landroid/app/role/RoleManager;

    .line 32
    .line 33
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mRoleManager:Landroid/app/role/RoleManager;

    .line 34
    .line 35
    new-instance v0, Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 36
    .line 37
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 38
    .line 39
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 40
    .line 41
    .line 42
    new-instance v2, Landroid/util/ArraySet;

    .line 43
    .line 44
    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    .line 45
    .line 46
    .line 47
    iput-object v2, v0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mUnlockedUsersLocked:Ljava/util/Set;

    .line 48
    .line 49
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    iput-object v1, v0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mContext:Landroid/content/Context;

    .line 53
    .line 54
    const-class v2, Landroid/os/UserManager;

    .line 55
    .line 56
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    check-cast v2, Landroid/os/UserManager;

    .line 61
    .line 62
    iput-object v2, v0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mUserManager:Landroid/os/UserManager;

    .line 63
    .line 64
    invoke-static {}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getInstance()Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 65
    .line 66
    .line 67
    move-result-object v2

    .line 68
    iput-object v2, v0, Lcom/android/server/appsearch/util/ServiceImplHelper;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 69
    .line 70
    const-class v2, Landroid/app/admin/DevicePolicyManager;

    .line 71
    .line 72
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    check-cast v1, Landroid/app/admin/DevicePolicyManager;

    .line 77
    .line 78
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 79
    .line 80
    .line 81
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mServiceImplHelper:Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 82
    .line 83
    invoke-static {}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getInstance()Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    iput-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchUserInstanceManager:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 88
    .line 89
    invoke-direct {p0}, Lcom/android/server/appsearch/AppSearchManagerService;->registerReceivers()V

    .line 90
    .line 91
    .line 92
    const-class v0, Lcom/android/server/usage/StorageStatsManagerLocal;

    .line 93
    .line 94
    invoke-static {v0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    check-cast v0, Lcom/android/server/usage/StorageStatsManagerLocal;

    .line 99
    .line 100
    new-instance v1, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;

    .line 101
    .line 102
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 103
    .line 104
    .line 105
    iput-object p0, v1, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 106
    .line 107
    new-instance v2, Ljava/util/concurrent/locks/ReentrantLock;

    .line 108
    .line 109
    invoke-direct {v2}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    .line 110
    .line 111
    .line 112
    iput-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$AppSearchStorageStatsAugmenter;->mStorageStatsCacheRefreshLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 113
    .line 114
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 115
    .line 116
    .line 117
    const-string v2, "AppSearchManagerService"

    .line 118
    .line 119
    invoke-interface {v0, v1, v2}, Lcom/android/server/usage/StorageStatsManagerLocal;->registerStorageStatsAugmenter(Lcom/android/server/usage/StorageStatsManagerLocal$StorageStatsAugmenter;Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    new-instance v0, Lcom/android/server/appsearch/AppSearchManagerService$LocalService;

    .line 123
    .line 124
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 125
    .line 126
    .line 127
    iput-object p0, v0, Lcom/android/server/appsearch/AppSearchManagerService$LocalService;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 128
    .line 129
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 130
    .line 131
    .line 132
    const-class v1, Lcom/android/server/appsearch/AppSearchManagerService$LocalService;

    .line 133
    .line 134
    invoke-static {v1, v0}, Lcom/android/server/LocalManagerRegistry;->addManager(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 135
    .line 136
    .line 137
    invoke-direct {p0}, Lcom/android/server/appsearch/AppSearchManagerService;->initializeIsolatedStorageIfNeeded()V

    .line 138
    .line 139
    .line 140
    return-void
.end method

.method public onUserStopping(Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    .line 218
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    const/4 v0, 0x0

    .line 220
    invoke-direct {p0, p1, v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService;->onUserStopping(Landroid/os/UserHandle;ZZ)V

    return-void
.end method

.method public onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V
    .registers 8

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mServiceImplHelper:Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-virtual {v1, v0, v2}, Lcom/android/server/appsearch/util/ServiceImplHelper;->setUserIsLocked(Landroid/os/UserHandle;Z)V

    .line 12
    .line 13
    .line 14
    iget-boolean v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mEnableIsolatedStorageReverseMigration:Z

    .line 15
    .line 16
    if-eqz v1, :cond_34

    .line 17
    .line 18
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchEnvironment:Landroid/app/appsearch/AppSearchEnvironment;

    .line 19
    .line 20
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 21
    .line 22
    invoke-interface {v1, v3, v0}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 27
    .line 28
    if-nez v3, :cond_34

    .line 29
    .line 30
    sget-object v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->ISOLATED_STORAGE_USER:Landroid/os/UserHandle;

    .line 31
    .line 32
    invoke-static {v3, v1}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->migrationStatusFileExists(Landroid/os/UserHandle;Ljava/io/File;)Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    if-eqz v1, :cond_34

    .line 37
    .line 38
    new-instance v1, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 39
    .line 40
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 41
    .line 42
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 43
    .line 44
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    .line 45
    .line 46
    .line 47
    move-result-object v5

    .line 48
    invoke-direct {v1, v3, v4, v5}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/ServiceAppSearchConfig;Ljava/util/concurrent/ScheduledExecutorService;)V

    .line 49
    .line 50
    .line 51
    iput-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 52
    .line 53
    :cond_34
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mIsolatedStorageServiceManager:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 54
    .line 55
    if-eqz v1, :cond_49

    .line 56
    .line 57
    sget-object v1, Lcom/android/server/appsearch/AppSearchManagerService;->SHARED_EXECUTOR:Ljava/util/concurrent/Executor;

    .line 58
    .line 59
    new-instance v3, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda6;

    .line 60
    .line 61
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 62
    .line 63
    .line 64
    iput-object p0, v3, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 65
    .line 66
    iput-object v0, v3, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda6;->f$1:Landroid/os/UserHandle;

    .line 67
    .line 68
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 69
    .line 70
    .line 71
    invoke-interface {v1, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 72
    .line 73
    .line 74
    :cond_49
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mAppSearchEnvironment:Landroid/app/appsearch/AppSearchEnvironment;

    .line 75
    .line 76
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mContext:Landroid/content/Context;

    .line 77
    .line 78
    invoke-interface {v1, v3, v0}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    .line 83
    .line 84
    .line 85
    move-result v1

    .line 86
    if-eqz v1, :cond_6b

    .line 87
    .line 88
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchManagerService;->mExecutorManager:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 89
    .line 90
    new-instance v3, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;

    .line 91
    .line 92
    const/4 v4, 0x1

    .line 93
    invoke-direct {v3, v4}, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;-><init>(I)V

    .line 94
    .line 95
    .line 96
    iput-object p0, v3, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 97
    .line 98
    iput-object v0, v3, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 99
    .line 100
    iput-object p1, v3, Lcom/android/server/appsearch/AppSearchManagerService$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 101
    .line 102
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v1, v0, v2, v3}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;ZLjava/lang/Runnable;)V

    .line 106
    .line 107
    .line 108
    :cond_6b
    return-void
.end method
