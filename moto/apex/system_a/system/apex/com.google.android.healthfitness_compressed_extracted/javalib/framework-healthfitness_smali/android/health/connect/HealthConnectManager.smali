.class public Landroid/health/connect/HealthConnectManager;
.super Ljava/lang/Object;
.source "HealthConnectManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/HealthConnectManager$LazyHolder;,
        Landroid/health/connect/HealthConnectManager$DataDownloadState;
    }
.end annotation


# static fields
.field public static final whitelist ACTION_HEALTH_CONNECT_MIGRATION_READY:Ljava/lang/String; = "android.health.connect.action.HEALTH_CONNECT_MIGRATION_READY"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ACTION_HEALTH_HOME_SETTINGS:Ljava/lang/String; = "android.health.connect.action.HEALTH_HOME_SETTINGS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ACTION_MANAGE_HEALTH_DATA:Ljava/lang/String; = "android.health.connect.action.MANAGE_HEALTH_DATA"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ACTION_MANAGE_HEALTH_PERMISSIONS:Ljava/lang/String; = "android.health.connect.action.MANAGE_HEALTH_PERMISSIONS"

.field public static final blacklist ACTION_MATCHMAKING:Ljava/lang/String; = "android.health.connect.action.MATCHMAKING"

.field public static final whitelist ACTION_REQUEST_EXERCISE_ROUTE:Ljava/lang/String; = "android.health.connect.action.REQUEST_EXERCISE_ROUTE"

.field public static final whitelist ACTION_REQUEST_HEALTH_PERMISSIONS:Ljava/lang/String; = "android.health.connect.action.REQUEST_HEALTH_PERMISSIONS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist ACTION_SHOW_DEVICE_MANAGEMENT:Ljava/lang/String; = "android.health.connect.action.SHOW_DEVICE_MANAGEMENT"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist ACTION_SHOW_DEVICE_ONBOARDING:Ljava/lang/String; = "android.health.connect.action.SHOW_DEVICE_ONBOARDING"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist ACTION_SHOW_HEALTH_CONNECT_BACKUP_SETTINGS:Ljava/lang/String; = "android.health.connect.action.SHOW_HEALTH_CONNECT_BACKUP_SETTINGS"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ACTION_SHOW_MIGRATION_INFO:Ljava/lang/String; = "android.health.connect.action.SHOW_MIGRATION_INFO"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist ACTION_SHOW_ONBOARDING:Ljava/lang/String; = "android.health.connect.action.SHOW_ONBOARDING"

.field public static final blacklist ACTION_SHOW_RESTORE_SETTINGS_AND_TRIGGER_RESTORE:Ljava/lang/String; = "android.health.connect.action.SHOW_RESTORE_SETTINGS_AND_TRIGGER_RESTORE"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist ACTION_SYNC_MORE_APPS:Ljava/lang/String; = "android.health.connect.action.SYNC_MORE_APPS"

.field public static final whitelist CATEGORY_HEALTH_PERMISSIONS:Ljava/lang/String; = "android.intent.category.HEALTH_PERMISSIONS"

.field public static final whitelist DATA_DOWNLOAD_COMPLETE:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist DATA_DOWNLOAD_FAILED:I = 0x3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist DATA_DOWNLOAD_RETRY:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist DATA_DOWNLOAD_STARTED:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist DATA_DOWNLOAD_STATE_UNKNOWN:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist EXTRA_DEVICE_ID:Ljava/lang/String; = "android.health.connect.extra.DEVICE_ID"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final blacklist EXTRA_DEVICE_RECORD_TYPES:Ljava/lang/String; = "android.health.connect.extra.DEVICE_RECORD_TYPES"
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist EXTRA_EXERCISE_ROUTE:Ljava/lang/String; = "android.health.connect.extra.EXERCISE_ROUTE"

.field public static final blacklist EXTRA_RECORD_TYPES:Ljava/lang/String; = "android.health.connect.extra.RECORD_TYPES"

.field public static final whitelist EXTRA_SESSION_ID:Ljava/lang/String; = "android.health.connect.extra.SESSION_ID"

.field private static final blacklist HEALTH_PERMISSION_PREFIX:Ljava/lang/String; = "android.permission.health."

.field private static final blacklist NON_PERMISSION_SENSITIVE_DEVICE_DATA_SOURCE_CAPABILITIES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final blacklist TAG:Ljava/lang/String; = "HealthConnectManager"

.field private static final blacklist TRACKING_PREFERENCE_PREFIX:Ljava/lang/String; = "TRACKING_PREF_"

.field private static volatile blacklist sHealthPermissions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mInternalExternalRecordConverter:Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;

.field private final blacklist mService:Landroid/health/connect/aidl/IHealthConnectService;


# direct methods
.method public static synthetic blacklist $r8$lambda$9nOJ4GZfq9uH16xc83DtdZOJ2ao(Ljava/lang/Class;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Landroid/health/connect/HealthConnectManager;->getDataTypePrefKey(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$VniqQ7K-oXN-oezr_0TsfzUwLjI(Landroid/health/connect/HealthConnectManager;Landroid/health/connect/datatypes/Record;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    invoke-direct {p0, p1}, Landroid/health/connect/HealthConnectManager;->lambda$insertDeviceRecords$8(Landroid/health/connect/datatypes/Record;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$pU-cyifqmHjXGtaYRk3lzgl91ho(Landroid/health/connect/HealthConnectManager;Landroid/health/connect/datatypes/Record;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 2

    invoke-direct {p0, p1}, Landroid/health/connect/HealthConnectManager;->lambda$insertRecords$1(Landroid/health/connect/datatypes/Record;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmInternalExternalRecordConverter(Landroid/health/connect/HealthConnectManager;)Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;
    .registers 1

    iget-object p0, p0, Landroid/health/connect/HealthConnectManager;->mInternalExternalRecordConverter:Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mreturnError(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/health/connect/aidl/HealthConnectExceptionParcel;Landroid/os/OutcomeReceiver;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/health/connect/HealthConnectManager;->returnError(Ljava/util/concurrent/Executor;Landroid/health/connect/aidl/HealthConnectExceptionParcel;Landroid/os/OutcomeReceiver;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mtoExternalRecordsWithUuids(Landroid/health/connect/HealthConnectManager;Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/health/connect/HealthConnectManager;->toExternalRecordsWithUuids(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetNON_PERMISSION_SENSITIVE_DEVICE_DATA_SOURCE_CAPABILITIES()Ljava/util/Set;
    .registers 1

    sget-object v0, Landroid/health/connect/HealthConnectManager;->NON_PERMISSION_SENSITIVE_DEVICE_DATA_SOURCE_CAPABILITIES:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$smreturnResult(Ljava/util/concurrent/Executor;Ljava/lang/Object;Landroid/os/OutcomeReceiver;)V
    .registers 3

    invoke-static {p0, p1, p2}, Landroid/health/connect/HealthConnectManager;->returnResult(Ljava/util/concurrent/Executor;Ljava/lang/Object;Landroid/os/OutcomeReceiver;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 248
    const-class v0, Landroid/health/connect/datatypes/StepsRecord;

    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Landroid/health/connect/HealthConnectManager;->NON_PERMISSION_SENSITIVE_DEVICE_DATA_SOURCE_CAPABILITIES:Ljava/util/Set;

    return-void
.end method

.method constructor blacklist <init>(Landroid/content/Context;Landroid/health/connect/aidl/IHealthConnectService;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/health/connect/aidl/IHealthConnectService;

    .line 609
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 610
    iput-object p1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 611
    iput-object p2, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    .line 612
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;->getInstance()Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/HealthConnectManager;->mInternalExternalRecordConverter:Landroid/health/connect/internal/datatypes/utils/InternalExternalRecordConverter;

    .line 613
    return-void
.end method

.method private static blacklist getDataTypePrefKey(Ljava/lang/Class;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 4111
    .local p0, "dataType":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TRACKING_PREF_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-class v1, Landroid/health/connect/datatypes/Identifier;

    .line 4112
    invoke-virtual {p0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v1

    check-cast v1, Landroid/health/connect/datatypes/Identifier;

    invoke-interface {v1}, Landroid/health/connect/datatypes/Identifier;->recordIdentifier()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4111
    return-object v0
.end method

.method public static whitelist getHealthPermissions(Landroid/content/Context;)Ljava/util/Set;
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2439
    sget-object v0, Landroid/health/connect/HealthConnectManager;->sHealthPermissions:Ljava/util/Set;

    if-eqz v0, :cond_7

    .line 2440
    sget-object v0, Landroid/health/connect/HealthConnectManager;->sHealthPermissions:Ljava/util/Set;

    return-object v0

    .line 2445
    :cond_7
    :try_start_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 2446
    .local v0, "pm":Landroid/content/pm/PackageManager;
    const-string v1, "android.permission-group.HEALTH"

    .line 2447
    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPermissionGroupInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionGroupInfo;

    move-result-object v1

    .line 2450
    .local v1, "permGroupInfo":Landroid/content/pm/PermissionGroupInfo;
    iget-object v3, v1, Landroid/content/pm/PermissionGroupInfo;->packageName:Ljava/lang/String;

    .line 2453
    const-wide/16 v4, 0x1000

    invoke-static {v4, v5}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v4

    .line 2451
    invoke-virtual {v0, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;

    move-result-object v3
    :try_end_22
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7 .. :try_end_22} :catch_44

    .line 2459
    .end local v0    # "pm":Landroid/content/pm/PackageManager;
    .end local v1    # "permGroupInfo":Landroid/content/pm/PermissionGroupInfo;
    .local v3, "packageInfo":Landroid/content/pm/PackageInfo;
    nop

    .line 2461
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 2462
    .local v0, "permissions":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v1, v3, Landroid/content/pm/PackageInfo;->permissions:[Landroid/content/pm/PermissionInfo;

    array-length v4, v1

    :goto_2b
    if-ge v2, v4, :cond_3d

    aget-object v5, v1, v2

    .line 2463
    .local v5, "perm":Landroid/content/pm/PermissionInfo;
    invoke-static {v5}, Landroid/health/connect/HealthPermissions;->isValidHealthPermission(Landroid/content/pm/PermissionInfo;)Z

    move-result v6

    if-eqz v6, :cond_3a

    .line 2464
    iget-object v6, v5, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2462
    .end local v5    # "perm":Landroid/content/pm/PermissionInfo;
    :cond_3a
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 2467
    :cond_3d
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 2468
    .local v1, "result":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    sput-object v1, Landroid/health/connect/HealthConnectManager;->sHealthPermissions:Ljava/util/Set;

    .line 2469
    return-object v1

    .line 2454
    .end local v0    # "permissions":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v1    # "result":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v3    # "packageInfo":Landroid/content/pm/PackageInfo;
    :catch_44
    move-exception v0

    .line 2455
    .local v0, "ex":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v1, "HealthConnectManager"

    const-string v2, "Health permission group or HC package not found"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2456
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    .line 2457
    .restart local v1    # "result":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    sput-object v1, Landroid/health/connect/HealthConnectManager;->sHealthPermissions:Ljava/util/Set;

    .line 2458
    return-object v1
.end method

.method public static blacklist getPermissionSensitiveDeviceDataSourceCapabilities()Ljava/util/Set;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;"
        }
    .end annotation

    .line 271
    invoke-static {}, Landroid/health/connect/HealthConnectManager$LazyHolder;->-$$Nest$sfgetPERMISSION_SENSITIVE_DEVICE_DATA_SOURCE_CAPABILITIES_INSTANCE()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method private blacklist getReadCallback(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/health/connect/aidl/IReadRecordsResponseCallback$Stub;
    .registers 4
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/health/connect/datatypes/Record;",
            ">(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/ReadRecordsResponse<",
            "TT;>;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)",
            "Landroid/health/connect/aidl/IReadRecordsResponseCallback$Stub;"
        }
    .end annotation

    .line 2342
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/ReadRecordsResponse<TT;>;Landroid/health/connect/HealthConnectException;>;"
    new-instance v0, Landroid/health/connect/HealthConnectManager$28;

    invoke-direct {v0, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$28;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    return-object v0
.end method

.method public static whitelist isHealthPermission(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "permission"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 2421
    const-string v0, "android.permission.health."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 2422
    const/4 v0, 0x0

    return v0

    .line 2424
    :cond_a
    invoke-static {p0}, Landroid/health/connect/HealthConnectManager;->getHealthPermissions(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$createMatchmakingIntent$4(I)[Ljava/lang/String;
    .registers 2
    .param p0, "x$0"    # I

    .line 3617
    new-array v0, p0, [Ljava/lang/String;

    return-object v0
.end method

.method static synthetic blacklist lambda$insertDeviceRecords$7(Landroid/health/connect/datatypes/Record;)V
    .registers 3
    .param p0, "record"    # Landroid/health/connect/datatypes/Record;

    .line 3900
    invoke-virtual {p0}, Landroid/health/connect/datatypes/Record;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/Metadata;->setId(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$insertDeviceRecords$8(Landroid/health/connect/datatypes/Record;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 4
    .param p1, "record"    # Landroid/health/connect/datatypes/Record;

    .line 3905
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Record;->toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 3906
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    .line 3905
    return-object v0
.end method

.method static synthetic blacklist lambda$insertRecords$0(Landroid/health/connect/datatypes/Record;)V
    .registers 3
    .param p0, "record"    # Landroid/health/connect/datatypes/Record;

    .line 792
    invoke-virtual {p0}, Landroid/health/connect/datatypes/Record;->getMetadata()Landroid/health/connect/datatypes/Metadata;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/Metadata;->setId(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic blacklist lambda$insertRecords$1(Landroid/health/connect/datatypes/Record;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 4
    .param p1, "record"    # Landroid/health/connect/datatypes/Record;

    .line 797
    invoke-virtual {p1}, Landroid/health/connect/datatypes/Record;->toRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 798
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    move-result-object v0

    .line 797
    return-object v0
.end method

.method static synthetic blacklist lambda$isTrackingEnabled$5(Ljava/lang/Class;)Ljava/lang/Class;
    .registers 1
    .param p0, "dataType"    # Ljava/lang/Class;

    .line 3767
    return-object p0
.end method

.method static synthetic blacklist lambda$isTrackingEnabled$6(Ljava/util/Map;Ljava/util/Map$Entry;)Ljava/lang/Class;
    .registers 3
    .param p0, "keyToDataTypeMap"    # Ljava/util/Map;
    .param p1, "entry"    # Ljava/util/Map$Entry;

    .line 3773
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    return-object v0
.end method

.method static synthetic blacklist lambda$returnError$3(Landroid/os/OutcomeReceiver;Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    .registers 3
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;
    .param p1, "exception"    # Landroid/health/connect/aidl/HealthConnectExceptionParcel;

    .line 2399
    invoke-virtual {p1}, Landroid/health/connect/aidl/HealthConnectExceptionParcel;->getHealthConnectException()Landroid/health/connect/HealthConnectException;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic blacklist lambda$returnResult$2(Landroid/os/OutcomeReceiver;Ljava/lang/Object;)V
    .registers 2
    .param p0, "callback"    # Landroid/os/OutcomeReceiver;
    .param p1, "result"    # Ljava/lang/Object;

    .line 2391
    invoke-interface {p0, p1}, Landroid/os/OutcomeReceiver;->onResult(Ljava/lang/Object;)V

    return-void
.end method

.method public static blacklist resetHealthPermissionsCache()V
    .registers 1

    .line 2482
    const/4 v0, 0x0

    sput-object v0, Landroid/health/connect/HealthConnectManager;->sHealthPermissions:Ljava/util/Set;

    .line 2483
    return-void
.end method

.method private blacklist returnError(Ljava/util/concurrent/Executor;Landroid/health/connect/aidl/HealthConnectExceptionParcel;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "exception"    # Landroid/health/connect/aidl/HealthConnectExceptionParcel;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/health/connect/aidl/HealthConnectExceptionParcel;",
            "Landroid/os/OutcomeReceiver<",
            "*",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2398
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<*Landroid/health/connect/HealthConnectException;>;"
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 2399
    new-instance v0, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda12;

    invoke-direct {v0, p3, p2}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda12;-><init>(Landroid/os/OutcomeReceiver;Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 2400
    return-void
.end method

.method private static blacklist returnResult(Ljava/util/concurrent/Executor;Ljava/lang/Object;Landroid/os/OutcomeReceiver;)V
    .registers 4
    .param p0, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RES:",
            "Ljava/lang/Object;",
            "ERR:",
            "Ljava/lang/Throwable;",
            ">(",
            "Ljava/util/concurrent/Executor;",
            "TRES;",
            "Landroid/os/OutcomeReceiver<",
            "TRES;TERR;>;)V"
        }
    .end annotation

    .line 2390
    .local p1, "result":Ljava/lang/Object;, "TRES;"
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<TRES;TERR;>;"
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 2391
    new-instance v0, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2, p1}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda3;-><init>(Landroid/os/OutcomeReceiver;Ljava/lang/Object;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 2392
    return-void
.end method

.method private blacklist toExternalRecordsWithUuids(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;>;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/Record;",
            ">;"
        }
    .end annotation

    .line 2377
    .local p1, "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    .local p2, "uuids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v0, 0x0

    .line 2378
    .local v0, "i":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2380
    .local v1, "records":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/Record;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 2381
    .local v3, "recordInternal":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<*>;"
    add-int/lit8 v4, v0, 0x1

    .end local v0    # "i":I
    .local v4, "i":I
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setUuid(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 2382
    invoke-virtual {v3}, Landroid/health/connect/internal/datatypes/RecordInternal;->toExternalRecord()Landroid/health/connect/datatypes/Record;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2383
    .end local v3    # "recordInternal":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<*>;"
    move v0, v4

    goto :goto_a

    .line 2385
    .end local v4    # "i":I
    .restart local v0    # "i":I
    :cond_2a
    return-object v1
.end method

.method private blacklist verifyIds(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/internal/datatypes/RecordInternal<",
            "*>;>;)V"
        }
    .end annotation

    .line 4116
    .local p1, "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 4117
    .local v1, "recordInternal":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<*>;"
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getClientRecordId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_20

    .line 4118
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getClientRecordId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_26

    .line 4119
    :cond_20
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    move-result-object v2

    if-eqz v2, :cond_27

    .line 4125
    .end local v1    # "recordInternal":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<*>;"
    :cond_26
    goto :goto_4

    .line 4120
    .restart local v1    # "recordInternal":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<*>;"
    :cond_27
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "At least one of the records is missing either ClientRecordID or UUID. RecordType of the input: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 4123
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4126
    .end local v1    # "recordInternal":Landroid/health/connect/internal/datatypes/RecordInternal;, "Landroid/health/connect/internal/datatypes/RecordInternal<*>;"
    :cond_44
    return-void
.end method

.method private static blacklist wrapMigrationCallback(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/health/connect/aidl/IMigrationCallback;
    .registers 3
    .param p0, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/migration/MigrationException;",
            ">;)",
            "Landroid/health/connect/aidl/IMigrationCallback;"
        }
    .end annotation

    .line 2489
    .local p1, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/migration/MigrationException;>;"
    new-instance v0, Landroid/health/connect/HealthConnectManager$29;

    invoke-direct {v0, p0, p1}, Landroid/health/connect/HealthConnectManager$29;-><init>(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    return-object v0
.end method


# virtual methods
.method public blacklist advertiseDeviceDataSources(Ljava/util/Set;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/health/connect/device/DeviceDataAdvertisement;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3840
    .local p1, "deviceDataAdvertisements":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/device/DeviceDataAdvertisement;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3841
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3842
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3845
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 3846
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v3, Landroid/health/connect/HealthConnectManager$50;

    invoke-direct {v3, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$50;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 3845
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->advertiseDeviceDataSources(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1e} :catch_20

    .line 3862
    nop

    .line 3863
    return-void

    .line 3860
    :catch_20
    move-exception v0

    .line 3861
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist aggregate(Landroid/health/connect/AggregateRecordsRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/health/connect/AggregateRecordsRequest<",
            "TT;>;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/AggregateRecordsResponse<",
            "TT;>;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 845
    .local p1, "request":Landroid/health/connect/AggregateRecordsRequest;, "Landroid/health/connect/AggregateRecordsRequest<TT;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/AggregateRecordsResponse<TT;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 846
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 847
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 849
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 850
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/aidl/AggregateDataRequestParcel;

    invoke-direct {v2, p1}, Landroid/health/connect/aidl/AggregateDataRequestParcel;-><init>(Landroid/health/connect/AggregateRecordsRequest;)V

    new-instance v3, Landroid/health/connect/HealthConnectManager$2;

    invoke-direct {v3, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$2;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 849
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->aggregateRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/AggregateDataRequestParcel;Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;)V
    :try_end_1e
    .catch Ljava/lang/ClassCastException; {:try_start_9 .. :try_end_1e} :catch_25
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1e} :catch_1f

    goto :goto_34

    .line 880
    :catch_1f
    move-exception v0

    .line 881
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 874
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_25
    move-exception v0

    .line 875
    .local v0, "classCastException":Ljava/lang/ClassCastException;
    new-instance v1, Landroid/health/connect/aidl/HealthConnectExceptionParcel;

    new-instance v2, Landroid/health/connect/HealthConnectException;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Landroid/health/connect/HealthConnectException;-><init>(I)V

    invoke-direct {v1, v2}, Landroid/health/connect/aidl/HealthConnectExceptionParcel;-><init>(Landroid/health/connect/HealthConnectException;)V

    invoke-direct {p0, p2, v1, p3}, Landroid/health/connect/HealthConnectManager;->returnError(Ljava/util/concurrent/Executor;Landroid/health/connect/aidl/HealthConnectExceptionParcel;Landroid/os/OutcomeReceiver;)V

    .line 882
    .end local v0    # "classCastException":Ljava/lang/ClassCastException;
    :goto_34
    nop

    .line 883
    return-void
.end method

.method public whitelist aggregateGroupByDuration(Landroid/health/connect/AggregateRecordsRequest;Ljava/time/Duration;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 9
    .param p2, "duration"    # Ljava/time/Duration;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/health/connect/AggregateRecordsRequest<",
            "TT;>;",
            "Ljava/time/Duration;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/health/connect/AggregateRecordsGroupedByDurationResponse<",
            "TT;>;>;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 910
    .local p1, "request":Landroid/health/connect/AggregateRecordsRequest;, "Landroid/health/connect/AggregateRecordsRequest<TT;>;"
    .local p4, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/health/connect/AggregateRecordsGroupedByDurationResponse<TT;>;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 911
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 912
    invoke-virtual {p2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    cmp-long v0, v0, v2

    if-ltz v0, :cond_43

    .line 915
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 916
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 918
    :try_start_16
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 919
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/aidl/AggregateDataRequestParcel;

    invoke-direct {v2, p1, p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;-><init>(Landroid/health/connect/AggregateRecordsRequest;Ljava/time/Duration;)V

    new-instance v3, Landroid/health/connect/HealthConnectManager$3;

    invoke-direct {v3, p0, p3, p4}, Landroid/health/connect/HealthConnectManager$3;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 918
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->aggregateRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/AggregateDataRequestParcel;Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;)V
    :try_end_2b
    .catch Ljava/lang/ClassCastException; {:try_start_16 .. :try_end_2b} :catch_32
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_2b} :catch_2c

    goto :goto_41

    .line 948
    :catch_2c
    move-exception v0

    .line 949
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 942
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_32
    move-exception v0

    .line 943
    .local v0, "classCastException":Ljava/lang/ClassCastException;
    new-instance v1, Landroid/health/connect/aidl/HealthConnectExceptionParcel;

    new-instance v2, Landroid/health/connect/HealthConnectException;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Landroid/health/connect/HealthConnectException;-><init>(I)V

    invoke-direct {v1, v2}, Landroid/health/connect/aidl/HealthConnectExceptionParcel;-><init>(Landroid/health/connect/HealthConnectException;)V

    invoke-direct {p0, p3, v1, p4}, Landroid/health/connect/HealthConnectManager;->returnError(Ljava/util/concurrent/Executor;Landroid/health/connect/aidl/HealthConnectExceptionParcel;Landroid/os/OutcomeReceiver;)V

    .line 950
    .end local v0    # "classCastException":Ljava/lang/ClassCastException;
    :goto_41
    nop

    .line 951
    return-void

    .line 913
    :cond_43
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Duration should be at least 1 millisecond"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist aggregateGroupByPeriod(Landroid/health/connect/AggregateRecordsRequest;Ljava/time/Period;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 9
    .param p2, "period"    # Ljava/time/Period;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/health/connect/AggregateRecordsRequest<",
            "TT;>;",
            "Ljava/time/Period;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse<",
            "TT;>;>;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 980
    .local p1, "request":Landroid/health/connect/AggregateRecordsRequest;, "Landroid/health/connect/AggregateRecordsRequest<TT;>;"
    .local p4, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/health/connect/AggregateRecordsGroupedByPeriodResponse<TT;>;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 981
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 982
    sget-object v0, Ljava/time/Period;->ZERO:Ljava/time/Period;

    if-eq p2, v0, :cond_3d

    .line 985
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 986
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 988
    :try_start_10
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 989
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/aidl/AggregateDataRequestParcel;

    invoke-direct {v2, p1, p2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;-><init>(Landroid/health/connect/AggregateRecordsRequest;Ljava/time/Period;)V

    new-instance v3, Landroid/health/connect/HealthConnectManager$4;

    invoke-direct {v3, p0, p3, p4}, Landroid/health/connect/HealthConnectManager$4;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 988
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->aggregateRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/AggregateDataRequestParcel;Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;)V
    :try_end_25
    .catch Ljava/lang/ClassCastException; {:try_start_10 .. :try_end_25} :catch_2c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_25} :catch_26

    goto :goto_3b

    .line 1019
    :catch_26
    move-exception v0

    .line 1020
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1013
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_2c
    move-exception v0

    .line 1014
    .local v0, "classCastException":Ljava/lang/ClassCastException;
    new-instance v1, Landroid/health/connect/aidl/HealthConnectExceptionParcel;

    new-instance v2, Landroid/health/connect/HealthConnectException;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Landroid/health/connect/HealthConnectException;-><init>(I)V

    invoke-direct {v1, v2}, Landroid/health/connect/aidl/HealthConnectExceptionParcel;-><init>(Landroid/health/connect/HealthConnectException;)V

    invoke-direct {p0, p3, v1, p4}, Landroid/health/connect/HealthConnectManager;->returnError(Ljava/util/concurrent/Executor;Landroid/health/connect/aidl/HealthConnectExceptionParcel;Landroid/os/OutcomeReceiver;)V

    .line 1021
    .end local v0    # "classCastException":Ljava/lang/ClassCastException;
    :goto_3b
    nop

    .line 1022
    return-void

    .line 983
    :cond_3d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Period duration should be at least a day"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist canRestore(ILjava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "dataVersion"    # I
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Boolean;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3381
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Boolean;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3382
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3384
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/HealthConnectManager$43;

    invoke-direct {v1, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$43;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, p1, v1}, Landroid/health/connect/aidl/IHealthConnectService;->canRestore(ILandroid/health/connect/aidl/ICanRestoreResponseCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_10} :catch_12

    .line 3399
    nop

    .line 3400
    return-void

    .line 3397
    :catch_12
    move-exception v0

    .line 3398
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist configureScheduledExport(Landroid/health/connect/exportimport/ScheduledExportSettings;)V
    .registers 4
    .param p1, "settings"    # Landroid/health/connect/exportimport/ScheduledExportSettings;

    .line 2134
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/health/connect/aidl/IHealthConnectService;->configureScheduledExport(Landroid/health/connect/exportimport/ScheduledExportSettings;Landroid/os/UserHandle;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_c

    .line 2137
    goto :goto_10

    .line 2135
    :catch_c
    move-exception v0

    .line 2136
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 2138
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_10
    return-void
.end method

.method public whitelist createMatchmakingIntent(Landroid/health/connect/MatchmakingRequest;)Landroid/content/Intent;
    .registers 5
    .param p1, "request"    # Landroid/health/connect/MatchmakingRequest;

    .line 3611
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3612
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.health.connect.action.MATCHMAKING"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3613
    .local v0, "intent":Landroid/content/Intent;
    nop

    .line 3614
    invoke-virtual {p1}, Landroid/health/connect/MatchmakingRequest;->getRecordTypes()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda1;-><init>()V

    .line 3615
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 3616
    invoke-interface {v1}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda2;-><init>()V

    .line 3617
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 3618
    .local v1, "recordTypeNames":[Ljava/lang/String;
    const-string v2, "android.health.connect.extra.RECORD_TYPES"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 3619
    return-object v0
.end method

.method public whitelist createMedicalDataSource(Landroid/health/connect/CreateMedicalDataSourceRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "request"    # Landroid/health/connect/CreateMedicalDataSourceRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/CreateMedicalDataSourceRequest;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/datatypes/MedicalDataSource;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2945
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/datatypes/MedicalDataSource;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2946
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2947
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2950
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2951
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$36;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$36;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 2950
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->createMedicalDataSource(Landroid/content/AttributionSource;Landroid/health/connect/CreateMedicalDataSourceRequest;Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_19} :catch_1b

    .line 2966
    nop

    .line 2967
    return-void

    .line 2964
    :catch_1b
    move-exception v0

    .line 2965
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist deleteAllStagedRemoteData()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 1732
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/health/connect/aidl/IHealthConnectService;->deleteAllStagedRemoteData(Landroid/os/UserHandle;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 1735
    nop

    .line 1736
    return-void

    .line 1733
    :catch_d
    move-exception v0

    .line 1734
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist deleteDeviceRecords(Ljava/lang/String;Ljava/lang/Class;Landroid/health/connect/TimeRangeFilter;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 10
    .param p1, "deviceId"    # Ljava/lang/String;
    .param p3, "timeRangeFilter"    # Landroid/health/connect/TimeRangeFilter;
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;",
            "Landroid/health/connect/TimeRangeFilter;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 4076
    .local p2, "recordType":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;"
    .local p5, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4077
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4078
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4079
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4080
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4083
    :try_start_f
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 4084
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    new-instance v3, Landroid/health/connect/DeleteUsingFiltersRequest$Builder;

    invoke-direct {v3}, Landroid/health/connect/DeleteUsingFiltersRequest$Builder;-><init>()V

    .line 4088
    invoke-virtual {v3, p2}, Landroid/health/connect/DeleteUsingFiltersRequest$Builder;->addRecordType(Ljava/lang/Class;)Landroid/health/connect/DeleteUsingFiltersRequest$Builder;

    move-result-object v3

    .line 4089
    invoke-virtual {v3, p3}, Landroid/health/connect/DeleteUsingFiltersRequest$Builder;->setTimeRangeFilter(Landroid/health/connect/TimeRangeFilter;)Landroid/health/connect/DeleteUsingFiltersRequest$Builder;

    move-result-object v3

    .line 4090
    invoke-virtual {v3}, Landroid/health/connect/DeleteUsingFiltersRequest$Builder;->build()Landroid/health/connect/DeleteUsingFiltersRequest;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;-><init>(Landroid/health/connect/DeleteUsingFiltersRequest;)V

    new-instance v3, Landroid/health/connect/HealthConnectManager$53;

    invoke-direct {v3, p0, p4, p5}, Landroid/health/connect/HealthConnectManager$53;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 4083
    invoke-interface {v0, v1, p1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->deleteDeviceRecords(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_35} :catch_37

    .line 4107
    nop

    .line 4108
    return-void

    .line 4105
    :catch_37
    move-exception v0

    .line 4106
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist deleteMedicalDataSourceWithData(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3156
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3157
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3158
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3161
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 3162
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$39;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$39;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 3161
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->deleteMedicalDataSourceWithData(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_19} :catch_1b

    .line 3177
    nop

    .line 3178
    return-void

    .line 3175
    :catch_1b
    move-exception v0

    .line 3176
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist deleteMedicalResources(Landroid/health/connect/DeleteMedicalResourcesRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "request"    # Landroid/health/connect/DeleteMedicalResourcesRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/DeleteMedicalResourcesRequest;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2787
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2788
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2789
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2792
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2793
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$33;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$33;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 2792
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->deleteMedicalResourcesByRequest(Landroid/content/AttributionSource;Landroid/health/connect/DeleteMedicalResourcesRequest;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_19} :catch_1b

    .line 2808
    nop

    .line 2809
    return-void

    .line 2806
    :catch_1b
    move-exception v0

    .line 2807
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist deleteMedicalResources(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/MedicalResourceId;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2844
    .local p1, "ids":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/MedicalResourceId;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2845
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2846
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2848
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 2849
    const/4 v0, 0x0

    invoke-static {p2, v0, p3}, Landroid/health/connect/HealthConnectManager;->returnResult(Ljava/util/concurrent/Executor;Ljava/lang/Object;Landroid/os/OutcomeReceiver;)V

    .line 2850
    return-void

    .line 2854
    :cond_14
    :try_start_14
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2855
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$34;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$34;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 2854
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->deleteMedicalResourcesByIds(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_24} :catch_26

    .line 2870
    nop

    .line 2871
    return-void

    .line 2868
    :catch_26
    move-exception v0

    .line 2869
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist deleteRecords(Landroid/health/connect/DeleteUsingFiltersRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p1, "request"    # Landroid/health/connect/DeleteUsingFiltersRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/DeleteUsingFiltersRequest;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1039
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1040
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1041
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1044
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1045
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    invoke-direct {v2, p1}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;-><init>(Landroid/health/connect/DeleteUsingFiltersRequest;)V

    new-instance v3, Landroid/health/connect/HealthConnectManager$5;

    invoke-direct {v3, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$5;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1044
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->deleteUsingFilters(Landroid/content/AttributionSource;Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1e} :catch_1f

    .line 1060
    goto :goto_23

    .line 1058
    :catch_1f
    move-exception v0

    .line 1059
    .local v0, "remoteException":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1061
    .end local v0    # "remoteException":Landroid/os/RemoteException;
    :goto_23
    return-void
.end method

.method public whitelist deleteRecords(Ljava/lang/Class;Landroid/health/connect/TimeRangeFilter;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 11
    .param p2, "timeRangeFilter"    # Landroid/health/connect/TimeRangeFilter;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;",
            "Landroid/health/connect/TimeRangeFilter;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1121
    .local p1, "recordType":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;"
    .local p4, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1122
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1123
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1124
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1127
    :try_start_c
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1128
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    new-instance v3, Landroid/health/connect/DeleteUsingFiltersRequest$Builder;

    invoke-direct {v3}, Landroid/health/connect/DeleteUsingFiltersRequest$Builder;-><init>()V

    new-instance v4, Landroid/health/connect/datatypes/DataOrigin$Builder;

    invoke-direct {v4}, Landroid/health/connect/datatypes/DataOrigin$Builder;-><init>()V

    iget-object v5, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1133
    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/health/connect/datatypes/DataOrigin$Builder;->setPackageName(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin$Builder;

    move-result-object v4

    .line 1134
    invoke-virtual {v4}, Landroid/health/connect/datatypes/DataOrigin$Builder;->build()Landroid/health/connect/datatypes/DataOrigin;

    move-result-object v4

    .line 1131
    invoke-virtual {v3, v4}, Landroid/health/connect/DeleteUsingFiltersRequest$Builder;->addDataOrigin(Landroid/health/connect/datatypes/DataOrigin;)Landroid/health/connect/DeleteUsingFiltersRequest$Builder;

    move-result-object v3

    .line 1135
    invoke-virtual {v3, p1}, Landroid/health/connect/DeleteUsingFiltersRequest$Builder;->addRecordType(Ljava/lang/Class;)Landroid/health/connect/DeleteUsingFiltersRequest$Builder;

    move-result-object v3

    .line 1136
    invoke-virtual {v3, p2}, Landroid/health/connect/DeleteUsingFiltersRequest$Builder;->setTimeRangeFilter(Landroid/health/connect/TimeRangeFilter;)Landroid/health/connect/DeleteUsingFiltersRequest$Builder;

    move-result-object v3

    .line 1137
    invoke-virtual {v3}, Landroid/health/connect/DeleteUsingFiltersRequest$Builder;->build()Landroid/health/connect/DeleteUsingFiltersRequest;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;-><init>(Landroid/health/connect/DeleteUsingFiltersRequest;)V

    new-instance v3, Landroid/health/connect/HealthConnectManager$7;

    invoke-direct {v3, p0, p3, p4}, Landroid/health/connect/HealthConnectManager$7;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1127
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->deleteUsingFilters(Landroid/content/AttributionSource;Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_49
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_49} :catch_4a

    .line 1151
    goto :goto_4e

    .line 1149
    :catch_4a
    move-exception v0

    .line 1150
    .local v0, "remoteException":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1152
    .end local v0    # "remoteException":Landroid/os/RemoteException;
    :goto_4e
    return-void
.end method

.method public whitelist deleteRecords(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 9
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/RecordIdFilter;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1077
    .local p1, "recordIds":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/RecordIdFilter;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1078
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1079
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1081
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_35

    .line 1086
    :try_start_f
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1087
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    new-instance v3, Landroid/health/connect/aidl/RecordIdFiltersParcel;

    invoke-direct {v3, p1}, Landroid/health/connect/aidl/RecordIdFiltersParcel;-><init>(Ljava/util/List;)V

    iget-object v4, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1089
    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;-><init>(Landroid/health/connect/aidl/RecordIdFiltersParcel;Ljava/lang/String;)V

    new-instance v3, Landroid/health/connect/HealthConnectManager$6;

    invoke-direct {v3, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$6;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1086
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->deleteUsingFilters(Landroid/content/AttributionSource;Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_2f} :catch_30

    .line 1103
    goto :goto_34

    .line 1101
    :catch_30
    move-exception v0

    .line 1102
    .local v0, "remoteException":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1104
    .end local v0    # "remoteException":Landroid/os/RemoteException;
    :goto_34
    return-void

    .line 1082
    :cond_35
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "record ids can\'t be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist fetchDataOriginsPriorityOrder(ILjava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "dataCategory"    # I
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/FetchDataOriginsPriorityOrderResponse;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1253
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/FetchDataOriginsPriorityOrderResponse;Landroid/health/connect/HealthConnectException;>;"
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1254
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$10;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$10;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1253
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getCurrentPriority(Landroid/content/AttributionSource;ILandroid/health/connect/aidl/IGetPriorityResponseCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_10} :catch_12

    .line 1271
    nop

    .line 1272
    return-void

    .line 1269
    :catch_12
    move-exception v0

    .line 1270
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist finishMigration(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/migration/MigrationException;",
            ">;)V"
        }
    .end annotation

    .line 2057
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/migration/MigrationException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2058
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2060
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2061
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, p2}, Landroid/health/connect/HealthConnectManager;->wrapMigrationCallback(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/health/connect/aidl/IMigrationCallback;

    move-result-object v2

    .line 2060
    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->finishMigration(Ljava/lang/String;Landroid/health/connect/aidl/IMigrationCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_15} :catch_17

    .line 2064
    nop

    .line 2065
    return-void

    .line 2062
    :catch_17
    move-exception v0

    .line 2063
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getAllBackupFileNames(Z)Ljava/util/Set;
    .registers 4
    .param p1, "forDeviceToDevice"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1715
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    invoke-interface {v0, p1}, Landroid/health/connect/aidl/IHealthConnectService;->getAllBackupFileNames(Z)Landroid/health/connect/restore/BackupFileNamesSet;

    move-result-object v0

    invoke-virtual {v0}, Landroid/health/connect/restore/BackupFileNamesSet;->getFileNames()Ljava/util/Set;

    move-result-object v0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    .line 1716
    :catch_b
    move-exception v0

    .line 1717
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getAllDataForBackup(Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/ParcelFileDescriptor;",
            ">;)V"
        }
    .end annotation

    .line 1698
    .local p1, "pfdsByFileName":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/os/ParcelFileDescriptor;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1701
    :try_start_3
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/restore/StageRemoteDataRequest;

    invoke-direct {v1, p1}, Landroid/health/connect/restore/StageRemoteDataRequest;-><init>(Ljava/util/Map;)V

    iget-object v2, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1702
    invoke-virtual {v2}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    .line 1701
    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getAllDataForBackup(Landroid/health/connect/restore/StageRemoteDataRequest;Landroid/os/UserHandle;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_13} :catch_15

    .line 1705
    nop

    .line 1706
    return-void

    .line 1703
    :catch_15
    move-exception v0

    .line 1704
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getChangeLogToken(Landroid/health/connect/changelog/ChangeLogTokenRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "request"    # Landroid/health/connect/changelog/ChangeLogTokenRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/changelog/ChangeLogTokenRequest;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/changelog/ChangeLogTokenResponse;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1215
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/changelog/ChangeLogTokenResponse;Landroid/health/connect/HealthConnectException;>;"
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1216
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$9;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$9;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1215
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getChangeLogToken(Landroid/content/AttributionSource;Landroid/health/connect/changelog/ChangeLogTokenRequest;Landroid/health/connect/aidl/IGetChangeLogTokenCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_10} :catch_12

    .line 1232
    nop

    .line 1233
    return-void

    .line 1230
    :catch_12
    move-exception v0

    .line 1231
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getChangeLogs(Landroid/health/connect/changelog/ChangeLogsRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p1, "changeLogsRequest"    # Landroid/health/connect/changelog/ChangeLogsRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/changelog/ChangeLogsRequest;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/changelog/ChangeLogsResponse;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1166
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/changelog/ChangeLogsResponse;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1167
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1168
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1171
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1172
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$8;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$8;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1171
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getChangeLogs(Landroid/content/AttributionSource;Landroid/health/connect/changelog/ChangeLogsRequest;Landroid/health/connect/aidl/IChangeLogsResponseCallback;)V
    :try_end_19
    .catch Ljava/lang/ClassCastException; {:try_start_9 .. :try_end_19} :catch_20
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_19} :catch_1a

    goto :goto_2e

    .line 1191
    :catch_1a
    move-exception v0

    .line 1192
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1186
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_20
    move-exception v0

    .line 1187
    .local v0, "invalidArgumentException":Ljava/lang/ClassCastException;
    new-instance v1, Landroid/health/connect/HealthConnectException;

    .line 1190
    invoke-virtual {v0}, Ljava/lang/ClassCastException;->getMessage()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {v1, v3, v2}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 1187
    invoke-interface {p3, v1}, Landroid/os/OutcomeReceiver;->onError(Ljava/lang/Throwable;)V

    .line 1193
    .end local v0    # "invalidArgumentException":Ljava/lang/ClassCastException;
    :goto_2e
    nop

    .line 1194
    return-void
.end method

.method public whitelist getChangesForBackup(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "changeToken"    # Ljava/lang/String;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/backuprestore/GetChangesForBackupResponse;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3246
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/backuprestore/GetChangesForBackupResponse;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3247
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3249
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/HealthConnectManager$40;

    invoke-direct {v1, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$40;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, p1, v1}, Landroid/health/connect/aidl/IHealthConnectService;->getChangesForBackup(Ljava/lang/String;Landroid/health/connect/aidl/IGetChangesForBackupResponseCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_10} :catch_12

    .line 3264
    nop

    .line 3265
    return-void

    .line 3262
    :catch_12
    move-exception v0

    .line 3263
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getContributorApplicationsInfo(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/ApplicationInfoResponse;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1559
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/ApplicationInfoResponse;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1560
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1563
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1564
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$16;

    invoke-direct {v2, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$16;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1563
    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getContributorApplicationsInfo(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IApplicationInfoResponseCallback;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_16} :catch_18

    .line 1584
    nop

    .line 1585
    return-void

    .line 1582
    :catch_18
    move-exception v0

    .line 1583
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getCurrentDeviceId()Ljava/lang/String;
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 3803
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/health/connect/aidl/IHealthConnectService;->getCurrentDeviceId(Landroid/content/AttributionSource;)Ljava/lang/String;

    move-result-object v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    .line 3804
    :catch_d
    move-exception v0

    .line 3805
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getDeviceDataSourceCapabilities(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/DeviceDataSourceCapabilities;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1950
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/DeviceDataSourceCapabilities;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1951
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1954
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1955
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$21;

    invoke-direct {v2, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$21;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1954
    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getDeviceDataSourceCapabilities(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_16} :catch_18

    .line 1976
    nop

    .line 1977
    return-void

    .line 1974
    :catch_18
    move-exception v0

    .line 1975
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getDeviceDataSourceInfos(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/health/connect/DeviceDataSourceInfo;",
            ">;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1600
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/health/connect/DeviceDataSourceInfo;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1601
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1604
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1605
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$17;

    invoke-direct {v2, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$17;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1604
    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getDeviceDataSourceInfos(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_16} :catch_18

    .line 1622
    nop

    .line 1623
    return-void

    .line 1620
    :catch_18
    move-exception v0

    .line 1621
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getGrantedHealthPermissions(Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 687
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/health/connect/aidl/IHealthConnectService;->getGrantedHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    .line 688
    :catch_d
    move-exception v0

    .line 689
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getHealthConnectDataState(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/HealthConnectDataState;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1884
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/HealthConnectDataState;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1885
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1887
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/HealthConnectManager$20;

    invoke-direct {v1, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$20;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, v1}, Landroid/health/connect/aidl/IHealthConnectService;->getHealthConnectDataState(Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_10} :catch_12

    .line 1904
    nop

    .line 1905
    return-void

    .line 1902
    :catch_12
    move-exception v0

    .line 1903
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getHealthConnectMigrationUiState(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/migration/HealthConnectMigrationUiState;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1838
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/migration/HealthConnectMigrationUiState;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1839
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1842
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/HealthConnectManager$19;

    invoke-direct {v1, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$19;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, v1}, Landroid/health/connect/aidl/IHealthConnectService;->getHealthConnectMigrationUiState(Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_10} :catch_12

    .line 1859
    nop

    .line 1860
    return-void

    .line 1857
    :catch_12
    move-exception v0

    .line 1858
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getHealthConnectOnboardingState(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/HealthConnectOnboardingState;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3472
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/HealthConnectOnboardingState;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3473
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3475
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/HealthConnectManager$45;

    invoke-direct {v1, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$45;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, v1}, Landroid/health/connect/aidl/IHealthConnectService;->getHealthConnectOnboardingState(Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_10} :catch_12

    .line 3493
    nop

    .line 3494
    return-void

    .line 3491
    :catch_12
    move-exception v0

    .line 3492
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getHealthDataHistoricalAccessStartDate(Ljava/lang/String;)Ljava/time/Instant;
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;

    .line 757
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 759
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    .line 758
    invoke-interface {v0, p1, v1}, Landroid/health/connect/aidl/IHealthConnectService;->getHistoricalAccessStartDateInMilliseconds(Ljava/lang/String;Landroid/os/UserHandle;)J

    move-result-wide v0

    .line 760
    .local v0, "dateMilli":J
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-nez v2, :cond_14

    .line 761
    const/4 v2, 0x0

    return-object v2

    .line 763
    :cond_14
    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v2
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_18} :catch_19

    return-object v2

    .line 765
    .end local v0    # "dateMilli":J
    :catch_19
    move-exception v0

    .line 766
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getHealthPermissionsFlags(Ljava/lang/String;Ljava/util/List;)Ljava/util/Map;
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 717
    .local p2, "permissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-interface {v0, p1, v1, p2}, Landroid/health/connect/aidl/IHealthConnectService;->getHealthPermissionsFlags(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)Ljava/util/Map;

    move-result-object v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    .line 718
    :catch_d
    move-exception v0

    .line 719
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getImportStatus(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/exportimport/ImportStatus;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2185
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/exportimport/ImportStatus;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2186
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2189
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2190
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$24;

    invoke-direct {v2, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$24;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 2189
    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getImportStatus(Landroid/os/UserHandle;Landroid/health/connect/exportimport/IImportStatusCallback;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_16} :catch_17

    .line 2205
    goto :goto_1b

    .line 2203
    :catch_17
    move-exception v0

    .line 2204
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 2206
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1b
    return-void
.end method

.method public whitelist getLatestMetadataForBackup(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/backuprestore/GetLatestMetadataForBackupResponse;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3291
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/backuprestore/GetLatestMetadataForBackupResponse;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3292
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3294
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/HealthConnectManager$41;

    invoke-direct {v1, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$41;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, v1}, Landroid/health/connect/aidl/IHealthConnectService;->getLatestMetadataForBackup(Landroid/health/connect/aidl/IGetLatestMetadataForBackupResponseCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_10} :catch_12

    .line 3308
    nop

    .line 3309
    return-void

    .line 3306
    :catch_12
    move-exception v0

    .line 3307
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getMatchingDataSources(Landroid/health/connect/MatchmakingRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "request"    # Landroid/health/connect/MatchmakingRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/MatchmakingRequest;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3643
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3644
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3645
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3647
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 3648
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$47;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$47;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 3647
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getMatchingDataSources(Landroid/content/AttributionSource;Landroid/health/connect/MatchmakingRequest;Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_19} :catch_1b

    .line 3669
    nop

    .line 3670
    return-void

    .line 3667
    :catch_1b
    move-exception v0

    .line 3668
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getMedicalDataSources(Landroid/health/connect/GetMedicalDataSourcesRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "request"    # Landroid/health/connect/GetMedicalDataSourcesRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/GetMedicalDataSourcesRequest;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/MedicalDataSource;",
            ">;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3102
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/health/connect/datatypes/MedicalDataSource;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3103
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3104
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3107
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 3108
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$38;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$38;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 3107
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getMedicalDataSourcesByRequest(Landroid/content/AttributionSource;Landroid/health/connect/GetMedicalDataSourcesRequest;Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_19} :catch_1b

    .line 3123
    nop

    .line 3124
    return-void

    .line 3121
    :catch_1b
    move-exception v0

    .line 3122
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist getMedicalDataSources(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/MedicalDataSource;",
            ">;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3018
    .local p1, "ids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/health/connect/datatypes/MedicalDataSource;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3019
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3020
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3022
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 3023
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    invoke-static {p2, v0, p3}, Landroid/health/connect/HealthConnectManager;->returnResult(Ljava/util/concurrent/Executor;Ljava/lang/Object;Landroid/os/OutcomeReceiver;)V

    .line 3024
    return-void

    .line 3027
    :cond_17
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x1388

    if-gt v0, v1, :cond_37

    .line 3033
    :try_start_1f
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 3034
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$37;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$37;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 3033
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getMedicalDataSourcesByIds(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;)V
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_2f} :catch_31

    .line 3049
    nop

    .line 3050
    return-void

    .line 3047
    :catch_31
    move-exception v0

    .line 3048
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 3028
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_37
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The number of requested IDs must be <= 5000"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getRecordRetentionPeriodInDays()I
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1363
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/health/connect/aidl/IHealthConnectService;->getRecordRetentionPeriodInDays(Landroid/os/UserHandle;)I

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 1364
    :catch_d
    move-exception v0

    .line 1365
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getScheduledExportPeriodInDays()I
    .registers 3

    .line 2296
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/health/connect/aidl/IHealthConnectService;->getScheduledExportPeriodInDays(Landroid/os/UserHandle;)I

    move-result v0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return v0

    .line 2297
    :catch_d
    move-exception v0

    .line 2298
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist getScheduledExportStatus(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/exportimport/ScheduledExportStatus;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2151
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/exportimport/ScheduledExportStatus;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2152
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2155
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2156
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$23;

    invoke-direct {v2, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$23;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 2155
    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getScheduledExportStatus(Landroid/os/UserHandle;Landroid/health/connect/exportimport/IScheduledExportStatusCallback;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_16} :catch_17

    .line 2171
    goto :goto_1b

    .line 2169
    :catch_17
    move-exception v0

    .line 2170
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 2172
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1b
    return-void
.end method

.method public blacklist grantHealthPermission(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permissionName"    # Ljava/lang/String;

    .line 629
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-interface {v0, p1, p2, v1}, Landroid/health/connect/aidl/IHealthConnectService;->grantHealthPermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 632
    nop

    .line 633
    return-void

    .line 630
    :catch_d
    move-exception v0

    .line 631
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist insertDeviceRecords(Ljava/lang/String;Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 10
    .param p1, "deviceId"    # Ljava/lang/String;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/Record;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/InsertRecordsResponse;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3894
    .local p2, "records":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/Record;>;"
    .local p4, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/InsertRecordsResponse;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3895
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3896
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3900
    :try_start_9
    new-instance v0, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {p2, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 3901
    nop

    .line 3902
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda5;-><init>(Landroid/health/connect/HealthConnectManager;)V

    .line 3903
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 3907
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 3908
    .local v0, "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v2, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 3909
    invoke-virtual {v2}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    new-instance v3, Landroid/health/connect/aidl/RecordsParcel;

    invoke-direct {v3, v0}, Landroid/health/connect/aidl/RecordsParcel;-><init>(Ljava/util/List;)V

    new-instance v4, Landroid/health/connect/HealthConnectManager$51;

    invoke-direct {v4, p0, p3, p4, v0}, Landroid/health/connect/HealthConnectManager$51;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;Ljava/util/List;)V

    .line 3908
    invoke-interface {v1, v2, p1, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService;->insertDeviceRecords(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IInsertRecordsResponseCallback;)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_3e} :catch_40

    .line 3932
    .end local v0    # "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    nop

    .line 3933
    return-void

    .line 3930
    :catch_40
    move-exception v0

    .line 3931
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist insertMinDataMigrationSdkExtensionVersion(ILjava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "requiredSdkExtension"    # I
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/migration/MigrationException;",
            ">;)V"
        }
    .end annotation

    .line 2110
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/migration/MigrationException;>;"
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2111
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2113
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2114
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 2116
    invoke-static {p2, p3}, Landroid/health/connect/HealthConnectManager;->wrapMigrationCallback(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/health/connect/aidl/IMigrationCallback;

    move-result-object v2

    .line 2113
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->insertMinDataMigrationSdkExtensionVersion(Ljava/lang/String;ILandroid/health/connect/aidl/IMigrationCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_15} :catch_17

    .line 2120
    nop

    .line 2121
    return-void

    .line 2118
    :catch_17
    move-exception v0

    .line 2119
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist insertRecords(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 9
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/Record;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/InsertRecordsResponse;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 786
    .local p1, "records":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/Record;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/InsertRecordsResponse;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 787
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 788
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 792
    :try_start_9
    new-instance v0, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda10;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 793
    nop

    .line 794
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda11;-><init>(Landroid/health/connect/HealthConnectManager;)V

    .line 795
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 799
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 800
    .local v0, "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v2, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 801
    invoke-virtual {v2}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    new-instance v3, Landroid/health/connect/aidl/RecordsParcel;

    invoke-direct {v3, v0}, Landroid/health/connect/aidl/RecordsParcel;-><init>(Ljava/util/List;)V

    new-instance v4, Landroid/health/connect/HealthConnectManager$1;

    invoke-direct {v4, p0, p2, p3, v0}, Landroid/health/connect/HealthConnectManager$1;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;Ljava/util/List;)V

    .line 800
    invoke-interface {v1, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService;->insertRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IInsertRecordsResponseCallback;)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_3e} :catch_40

    .line 823
    .end local v0    # "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    nop

    .line 824
    return-void

    .line 821
    :catch_40
    move-exception v0

    .line 822
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist isMatchmakingPossible(Landroid/health/connect/MatchmakingRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "request"    # Landroid/health/connect/MatchmakingRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/MatchmakingRequest;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/MatchmakingResponse;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3523
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/MatchmakingResponse;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3524
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3525
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3527
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 3528
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$46;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$46;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 3527
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->isMatchmakingPossible(Landroid/content/AttributionSource;Landroid/health/connect/MatchmakingRequest;Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_19} :catch_1b

    .line 3546
    nop

    .line 3547
    return-void

    .line 3544
    :catch_1b
    move-exception v0

    .line 3545
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist isTrackingEnabled(Ljava/util/List;)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;)",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 3760
    .local p1, "dataTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3762
    nop

    .line 3763
    :try_start_4
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda6;-><init>()V

    new-instance v2, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda7;-><init>()V

    .line 3765
    invoke-static {v1, v2}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object v1

    .line 3764
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    .line 3768
    .local v0, "keyToDataTypeMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;>;"
    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v2, Ljava/util/ArrayList;

    .line 3769
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->isTrackingEnabled(Ljava/util/List;)Ljava/util/Map;

    move-result-object v1

    .line 3770
    .local v1, "dataTypeTrackingStatusMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda8;

    invoke-direct {v3, v0}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda8;-><init>(Ljava/util/Map;)V

    new-instance v4, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda9;

    invoke-direct {v4}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda9;-><init>()V

    .line 3772
    invoke-static {v3, v4}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object v3

    .line 3771
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;
    :try_end_47
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_47} :catch_48

    .line 3770
    return-object v2

    .line 3775
    .end local v0    # "keyToDataTypeMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;>;"
    .end local v1    # "dataTypeTrackingStatusMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Boolean;>;"
    :catch_48
    move-exception v0

    .line 3776
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist queryAccessLogs(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/health/connect/accesslog/AccessLog;",
            ">;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1427
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/health/connect/accesslog/AccessLog;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1428
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1430
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1431
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$14;

    invoke-direct {v2, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$14;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1430
    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->queryAccessLogs(Ljava/lang/String;Landroid/health/connect/aidl/IAccessLogsResponseCallback;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_16} :catch_18

    .line 1446
    nop

    .line 1447
    return-void

    .line 1444
    :catch_18
    move-exception v0

    .line 1445
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist queryActivityDates(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Ljava/time/LocalDate;",
            ">;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1994
    .local p1, "recordTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Ljava/time/LocalDate;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1995
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1996
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1998
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24

    .line 2003
    :try_start_f
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/aidl/ActivityDatesRequestParcel;

    invoke-direct {v1, p1}, Landroid/health/connect/aidl/ActivityDatesRequestParcel;-><init>(Ljava/util/List;)V

    new-instance v2, Landroid/health/connect/HealthConnectManager$22;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$22;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->getActivityDates(Landroid/health/connect/aidl/ActivityDatesRequestParcel;Landroid/health/connect/aidl/IActivityDatesResponseCallback;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_1e} :catch_1f

    .line 2020
    goto :goto_23

    .line 2018
    :catch_1f
    move-exception v0

    .line 2019
    .local v0, "exception":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 2021
    .end local v0    # "exception":Landroid/os/RemoteException;
    :goto_23
    return-void

    .line 1999
    :cond_24
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Record types list can not be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist queryAllMedicalResourceTypeInfos(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/health/connect/MedicalResourceTypeInfo;",
            ">;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2889
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/health/connect/MedicalResourceTypeInfo;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2890
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2893
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/HealthConnectManager$35;

    invoke-direct {v1, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$35;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, v1}, Landroid/health/connect/aidl/IHealthConnectService;->queryAllMedicalResourceTypeInfos(Landroid/health/connect/aidl/IMedicalResourceTypeInfosCallback;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_10} :catch_12

    .line 2908
    nop

    .line 2909
    return-void

    .line 2906
    :catch_12
    move-exception v0

    .line 2907
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist queryAllRecordTypesInfo(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;",
            "Landroid/health/connect/RecordTypeInfoResponse;",
            ">;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1325
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/Map<Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;Landroid/health/connect/RecordTypeInfoResponse;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1326
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1328
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1329
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$12;

    invoke-direct {v2, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$12;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1328
    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->queryAllRecordTypesInfo(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IRecordTypeInfoResponseCallback;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_16} :catch_18

    .line 1345
    nop

    .line 1346
    return-void

    .line 1343
    :catch_18
    move-exception v0

    .line 1344
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist queryDocumentProviders(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/health/connect/exportimport/ExportImportDocumentProvider;",
            ">;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2315
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/health/connect/exportimport/ExportImportDocumentProvider;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2316
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2319
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2320
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$27;

    invoke-direct {v2, p0, p1, p2}, Landroid/health/connect/HealthConnectManager$27;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 2319
    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->queryDocumentProviders(Landroid/os/UserHandle;Landroid/health/connect/exportimport/IQueryDocumentProvidersCallback;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_16} :catch_17

    .line 2335
    goto :goto_1b

    .line 2333
    :catch_17
    move-exception v0

    .line 2334
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 2336
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1b
    return-void
.end method

.method public blacklist readDeviceRecords(Landroid/health/connect/ReadRecordsRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/health/connect/datatypes/Record;",
            ">(",
            "Landroid/health/connect/ReadRecordsRequest<",
            "TT;>;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/ReadRecordsResponse<",
            "TT;>;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 4032
    .local p1, "request":Landroid/health/connect/ReadRecordsRequest;, "Landroid/health/connect/ReadRecordsRequest<TT;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/ReadRecordsResponse<TT;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4033
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4034
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4035
    instance-of v0, p1, Landroid/health/connect/ReadRecordsRequestUsingFilters;

    if-eqz v0, :cond_23

    move-object v0, p1

    check-cast v0, Landroid/health/connect/ReadRecordsRequestUsingFilters;

    .line 4036
    .local v0, "readRequest":Landroid/health/connect/ReadRecordsRequestUsingFilters;, "Landroid/health/connect/ReadRecordsRequestUsingFilters<*>;"
    invoke-virtual {v0}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->getDataOrigins()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1b

    goto :goto_23

    .line 4037
    :cond_1b
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "DataOrigins must be empty, use device id instead."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4042
    .end local v0    # "readRequest":Landroid/health/connect/ReadRecordsRequestUsingFilters;, "Landroid/health/connect/ReadRecordsRequestUsingFilters<*>;"
    :cond_23
    :goto_23
    :try_start_23
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 4043
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    .line 4044
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequest;->toReadRecordsRequestParcel()Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    move-result-object v2

    .line 4045
    invoke-direct {p0, p2, p3}, Landroid/health/connect/HealthConnectManager;->getReadCallback(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/health/connect/aidl/IReadRecordsResponseCallback$Stub;

    move-result-object v3

    .line 4042
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->readDeviceRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Landroid/health/connect/aidl/IReadRecordsResponseCallback;)V
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_36} :catch_37

    .line 4048
    goto :goto_3b

    .line 4046
    :catch_37
    move-exception v0

    .line 4047
    .local v0, "remoteException":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 4049
    .end local v0    # "remoteException":Landroid/os/RemoteException;
    :goto_3b
    return-void
.end method

.method public whitelist readMedicalResources(Landroid/health/connect/ReadMedicalResourcesRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p1, "request"    # Landroid/health/connect/ReadMedicalResourcesRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/ReadMedicalResourcesRequest;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/ReadMedicalResourcesResponse;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2735
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/ReadMedicalResourcesResponse;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2736
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2737
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2740
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2741
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    .line 2742
    invoke-virtual {p1}, Landroid/health/connect/ReadMedicalResourcesRequest;->toParcel()Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;

    move-result-object v2

    new-instance v3, Landroid/health/connect/HealthConnectManager$32;

    invoke-direct {v3, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$32;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 2740
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->readMedicalResourcesByRequest(Landroid/content/AttributionSource;Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1d} :catch_1f

    .line 2756
    nop

    .line 2757
    return-void

    .line 2754
    :catch_1f
    move-exception v0

    .line 2755
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist readMedicalResources(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/MedicalResourceId;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/MedicalResource;",
            ">;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2661
    .local p1, "ids":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/MedicalResourceId;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/health/connect/datatypes/MedicalResource;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2662
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2663
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2665
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 2666
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    invoke-static {p2, v0, p3}, Landroid/health/connect/HealthConnectManager;->returnResult(Ljava/util/concurrent/Executor;Ljava/lang/Object;Landroid/os/OutcomeReceiver;)V

    .line 2667
    return-void

    .line 2670
    :cond_17
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x1388

    if-gt v0, v1, :cond_37

    .line 2676
    :try_start_1f
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2677
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$31;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$31;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 2676
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->readMedicalResourcesByIds(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;)V
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_2f} :catch_31

    .line 2692
    nop

    .line 2693
    return-void

    .line 2690
    :catch_31
    move-exception v0

    .line 2691
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 2671
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_37
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The number of requested IDs must be <= 5000"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist readRecords(Landroid/health/connect/ReadRecordsRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/health/connect/datatypes/Record;",
            ">(",
            "Landroid/health/connect/ReadRecordsRequest<",
            "TT;>;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/health/connect/ReadRecordsResponse<",
            "TT;>;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1480
    .local p1, "request":Landroid/health/connect/ReadRecordsRequest;, "Landroid/health/connect/ReadRecordsRequest<TT;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Landroid/health/connect/ReadRecordsResponse<TT;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1481
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1482
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1484
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1485
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    .line 1486
    invoke-virtual {p1}, Landroid/health/connect/ReadRecordsRequest;->toReadRecordsRequestParcel()Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    move-result-object v2

    .line 1487
    invoke-direct {p0, p2, p3}, Landroid/health/connect/HealthConnectManager;->getReadCallback(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/health/connect/aidl/IReadRecordsResponseCallback$Stub;

    move-result-object v3

    .line 1484
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->readRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Landroid/health/connect/aidl/IReadRecordsResponseCallback;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1c} :catch_1d

    .line 1490
    goto :goto_21

    .line 1488
    :catch_1d
    move-exception v0

    .line 1489
    .local v0, "remoteException":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1491
    .end local v0    # "remoteException":Landroid/os/RemoteException;
    :goto_21
    return-void
.end method

.method public blacklist recordMatchmakingDenial(Ljava/lang/String;Ljava/util/Map;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p1, "callingPackageName"    # Ljava/lang/String;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3688
    .local p2, "deniedApps":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .local p4, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3689
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3690
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3691
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3694
    :try_start_c
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 3695
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$48;

    invoke-direct {v2, p0, p3, p4}, Landroid/health/connect/HealthConnectManager$48;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 3694
    invoke-interface {v0, v1, p1, p2, v2}, Landroid/health/connect/aidl/IHealthConnectService;->recordMatchmakingDenial(Landroid/content/AttributionSource;Ljava/lang/String;Ljava/util/Map;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_1c} :catch_1e

    .line 3712
    nop

    .line 3713
    return-void

    .line 3710
    :catch_1e
    move-exception v0

    .line 3711
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist restoreChanges(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/backuprestore/RestoreChange;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3431
    .local p1, "restoreChanges":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/backuprestore/RestoreChange;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3432
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3433
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3435
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/HealthConnectManager$44;

    invoke-direct {v1, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$44;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, p1, v1}, Landroid/health/connect/aidl/IHealthConnectService;->restoreChanges(Ljava/util/List;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_13} :catch_15

    .line 3450
    nop

    .line 3451
    return-void

    .line 3448
    :catch_15
    move-exception v0

    .line 3449
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist restoreLatestMetadata(Landroid/health/connect/backuprestore/BackupMetadata;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "backupMetadata"    # Landroid/health/connect/backuprestore/BackupMetadata;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/backuprestore/BackupMetadata;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3337
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3338
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3339
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3341
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/HealthConnectManager$42;

    invoke-direct {v1, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$42;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, p1, v1}, Landroid/health/connect/aidl/IHealthConnectService;->restoreLatestMetadata(Landroid/health/connect/backuprestore/BackupMetadata;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_13} :catch_15

    .line 3356
    nop

    .line 3357
    return-void

    .line 3354
    :catch_15
    move-exception v0

    .line 3355
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist revokeAllHealthPermissions(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "reason"    # Ljava/lang/String;

    .line 671
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-interface {v0, p1, p2, v1}, Landroid/health/connect/aidl/IHealthConnectService;->revokeAllHealthPermissions(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 674
    nop

    .line 675
    return-void

    .line 672
    :catch_d
    move-exception v0

    .line 673
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist revokeHealthPermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "permissionName"    # Ljava/lang/String;
    .param p3, "reason"    # Ljava/lang/String;

    .line 653
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 654
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    .line 653
    invoke-interface {v0, p1, p2, p3, v1}, Landroid/health/connect/aidl/IHealthConnectService;->revokeHealthPermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 657
    nop

    .line 658
    return-void

    .line 655
    :catch_d
    move-exception v0

    .line 656
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist runImmediateExport(Landroid/net/Uri;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "file"    # Landroid/net/Uri;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2257
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2258
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2259
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2261
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/HealthConnectManager$26;

    invoke-direct {v1, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$26;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    invoke-interface {v0, p1, v1}, Landroid/health/connect/aidl/IHealthConnectService;->runImmediateExport(Landroid/net/Uri;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_13} :catch_14

    .line 2277
    goto :goto_18

    .line 2275
    :catch_14
    move-exception v0

    .line 2276
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 2278
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_18
    return-void
.end method

.method public blacklist runImport(Landroid/net/Uri;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "file"    # Landroid/net/Uri;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2220
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2221
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2222
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2224
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2225
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$25;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$25;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 2224
    invoke-interface {v0, v1, p1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->runImport(Landroid/os/UserHandle;Landroid/net/Uri;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_19} :catch_1a

    .line 2241
    goto :goto_1e

    .line 2239
    :catch_1a
    move-exception v0

    .line 2240
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 2242
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1e
    return-void
.end method

.method public blacklist setHealthPermissionsUserFixedFlagValue(Ljava/lang/String;Ljava/util/List;Z)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p3, "value"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 739
    .local p2, "permissions":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 740
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    .line 739
    invoke-interface {v0, p1, v1, p2, p3}, Landroid/health/connect/aidl/IHealthConnectService;->setHealthPermissionsUserFixedFlagValue(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;Z)V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_d

    .line 743
    nop

    .line 744
    return-void

    .line 741
    :catch_d
    move-exception v0

    .line 742
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist setLowerRateLimitsForTesting(Z)V
    .registers 4
    .param p1, "enabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 1746
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    invoke-interface {v0, p1}, Landroid/health/connect/aidl/IHealthConnectService;->setLowerRateLimitsForTesting(Z)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1749
    nop

    .line 1750
    return-void

    .line 1747
    :catch_7
    move-exception v0

    .line 1748
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist setRecordRetentionPeriodInDays(ILjava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 7
    .param p1, "days"    # I
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1387
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1388
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1390
    if-ltz p1, :cond_22

    const/16 v0, 0x1c84

    if-gt p1, v0, :cond_22

    .line 1395
    :try_start_c
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1397
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$13;

    invoke-direct {v2, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$13;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1395
    invoke-interface {v0, p1, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->setRecordRetentionPeriodInDays(ILandroid/os/UserHandle;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_1c} :catch_1d

    .line 1412
    goto :goto_21

    .line 1410
    :catch_1d
    move-exception v0

    .line 1411
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1413
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_21
    return-void

    .line 1391
    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "days should be between 0 and 7300"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setTrackingEnabled(Ljava/lang/Class;ZLjava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p2, "enabled"    # Z
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;Z",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3729
    .local p1, "dataType":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;"
    .local p4, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3731
    :try_start_3
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    .line 3732
    invoke-static {p1}, Landroid/health/connect/HealthConnectManager;->getDataTypePrefKey(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/health/connect/HealthConnectManager$49;

    invoke-direct {v2, p0, p3, p4}, Landroid/health/connect/HealthConnectManager$49;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 3731
    invoke-interface {v0, v1, p2, v2}, Landroid/health/connect/aidl/IHealthConnectService;->setTrackingEnabled(Ljava/lang/String;ZLandroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_11} :catch_13

    .line 3748
    nop

    .line 3749
    return-void

    .line 3746
    :catch_13
    move-exception v0

    .line 3747
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist stageAllHealthConnectRemoteData(Ljava/util/Map;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/ParcelFileDescriptor;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/restore/StageRemoteDataException;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 1660
    .local p1, "pfdsByFileName":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/os/ParcelFileDescriptor;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/restore/StageRemoteDataException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1661
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1662
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1665
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    new-instance v1, Landroid/health/connect/restore/StageRemoteDataRequest;

    invoke-direct {v1, p1}, Landroid/health/connect/restore/StageRemoteDataRequest;-><init>(Ljava/util/Map;)V

    iget-object v2, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1667
    invoke-virtual {v2}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    new-instance v3, Landroid/health/connect/HealthConnectManager$18;

    invoke-direct {v3, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$18;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1665
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->stageAllHealthConnectRemoteData(Landroid/health/connect/restore/StageRemoteDataRequest;Landroid/os/UserHandle;Landroid/health/connect/aidl/IDataStagingFinishedCallback;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1e} :catch_20

    .line 1683
    nop

    .line 1684
    return-void

    .line 1681
    :catch_20
    move-exception v0

    .line 1682
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist startMigration(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/migration/MigrationException;",
            ">;)V"
        }
    .end annotation

    .line 2035
    .local p2, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/migration/MigrationException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2036
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2038
    :try_start_6
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2039
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, p2}, Landroid/health/connect/HealthConnectManager;->wrapMigrationCallback(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/health/connect/aidl/IMigrationCallback;

    move-result-object v2

    .line 2038
    invoke-interface {v0, v1, v2}, Landroid/health/connect/aidl/IHealthConnectService;->startMigration(Ljava/lang/String;Landroid/health/connect/aidl/IMigrationCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_15} :catch_17

    .line 2042
    nop

    .line 2043
    return-void

    .line 2040
    :catch_17
    move-exception v0

    .line 2041
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist updateDataDownloadState(I)V
    .registers 4
    .param p1, "downloadState"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1786
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    invoke-interface {v0, p1}, Landroid/health/connect/aidl/IHealthConnectService;->updateDataDownloadState(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1789
    nop

    .line 1790
    return-void

    .line 1787
    :catch_7
    move-exception v0

    .line 1788
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist updateDataOriginPriorityOrder(Landroid/health/connect/UpdateDataOriginPriorityOrderRequest;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p1, "request"    # Landroid/health/connect/UpdateDataOriginPriorityOrderRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/UpdateDataOriginPriorityOrderRequest;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1289
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1290
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/aidl/UpdatePriorityRequestParcel;

    invoke-direct {v2, p1}, Landroid/health/connect/aidl/UpdatePriorityRequestParcel;-><init>(Landroid/health/connect/UpdateDataOriginPriorityOrderRequest;)V

    new-instance v3, Landroid/health/connect/HealthConnectManager$11;

    invoke-direct {v3, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$11;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1289
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->updatePriority(Landroid/content/AttributionSource;Landroid/health/connect/aidl/UpdatePriorityRequestParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_15} :catch_17

    .line 1306
    nop

    .line 1307
    return-void

    .line 1304
    :catch_17
    move-exception v0

    .line 1305
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist updateDeviceRecords(Ljava/lang/String;Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 10
    .param p1, "deviceId"    # Ljava/lang/String;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/Record;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 3966
    .local p2, "records":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/Record;>;"
    .local p4, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3967
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3968
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3970
    nop

    .line 3971
    :try_start_a
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 3972
    .local v0, "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    invoke-direct {p0, v0}, Landroid/health/connect/HealthConnectManager;->verifyIds(Ljava/util/List;)V

    .line 3974
    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v2, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 3975
    invoke-virtual {v2}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    new-instance v3, Landroid/health/connect/aidl/RecordsParcel;

    invoke-direct {v3, v0}, Landroid/health/connect/aidl/RecordsParcel;-><init>(Ljava/util/List;)V

    new-instance v4, Landroid/health/connect/HealthConnectManager$52;

    invoke-direct {v4, p0, p3, p4}, Landroid/health/connect/HealthConnectManager$52;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 3974
    invoke-interface {v1, v2, p1, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService;->updateDeviceRecords(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_39} :catch_3b

    .line 3994
    .end local v0    # "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    nop

    .line 3995
    return-void

    .line 3992
    :catch_3b
    move-exception v0

    .line 3993
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist updateHealthConnectBackupAndRestoreSettings(Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;)V
    .registers 4
    .param p1, "request"    # Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;

    .line 1812
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    invoke-interface {v0, p1}, Landroid/health/connect/aidl/IHealthConnectService;->updateHealthConnectBackupAndRestoreSettings(Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1815
    nop

    .line 1816
    return-void

    .line 1813
    :catch_7
    move-exception v0

    .line 1814
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist updateHealthConnectBackupStatus(Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;)V
    .registers 4
    .param p1, "request"    # Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;

    .line 1924
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    invoke-interface {v0, p1}, Landroid/health/connect/aidl/IHealthConnectService;->updateHealthConnectBackupStatus(Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 1927
    nop

    .line 1928
    return-void

    .line 1925
    :catch_7
    move-exception v0

    .line 1926
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public blacklist updateHealthConnectRestoreStatus(Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;)V
    .registers 4
    .param p1, "request"    # Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;

    .line 3197
    :try_start_0
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    invoke-interface {v0, p1}, Landroid/health/connect/aidl/IHealthConnectService;->updateHealthConnectRestoreStatus(Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_7

    .line 3200
    nop

    .line 3201
    return-void

    .line 3198
    :catch_7
    move-exception v0

    .line 3199
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist updateRecords(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 9
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/Record;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 1512
    .local p1, "records":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/datatypes/Record;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1513
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1514
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1516
    nop

    .line 1517
    :try_start_a
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/health/connect/HealthConnectManager$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 1518
    .local v0, "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    invoke-direct {p0, v0}, Landroid/health/connect/HealthConnectManager;->verifyIds(Ljava/util/List;)V

    .line 1520
    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v2, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 1521
    invoke-virtual {v2}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v2

    new-instance v3, Landroid/health/connect/aidl/RecordsParcel;

    invoke-direct {v3, v0}, Landroid/health/connect/aidl/RecordsParcel;-><init>(Ljava/util/List;)V

    new-instance v4, Landroid/health/connect/HealthConnectManager$15;

    invoke-direct {v4, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$15;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 1520
    invoke-interface {v1, v2, v3, v4}, Landroid/health/connect/aidl/IHealthConnectService;->updateRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    :try_end_39
    .catch Ljava/lang/ArithmeticException; {:try_start_a .. :try_end_39} :catch_41
    .catch Ljava/lang/ClassCastException; {:try_start_a .. :try_end_39} :catch_41
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_39} :catch_41
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_39} :catch_3b

    .line 1542
    .end local v0    # "recordInternals":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/internal/datatypes/RecordInternal<*>;>;"
    nop

    .line 1543
    return-void

    .line 1540
    :catch_3b
    move-exception v0

    .line 1541
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1

    .line 1536
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_41
    move-exception v0

    .line 1539
    .local v0, "invalidArgumentException":Ljava/lang/RuntimeException;
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public whitelist upsertMedicalResources(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/UpsertMedicalResourceRequest;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/util/List<",
            "Landroid/health/connect/datatypes/MedicalResource;",
            ">;",
            "Landroid/health/connect/HealthConnectException;",
            ">;)V"
        }
    .end annotation

    .line 2575
    .local p1, "requests":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/UpsertMedicalResourceRequest;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/util/List<Landroid/health/connect/datatypes/MedicalResource;>;Landroid/health/connect/HealthConnectException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2576
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2577
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2579
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 2580
    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    invoke-static {p2, v0, p3}, Landroid/health/connect/HealthConnectManager;->returnResult(Ljava/util/concurrent/Executor;Ljava/lang/Object;Landroid/os/OutcomeReceiver;)V

    .line 2581
    return-void

    .line 2585
    :cond_17
    :try_start_17
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2586
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    new-instance v2, Landroid/health/connect/aidl/UpsertMedicalResourceRequestsParcel;

    invoke-direct {v2, p1}, Landroid/health/connect/aidl/UpsertMedicalResourceRequestsParcel;-><init>(Ljava/util/List;)V

    new-instance v3, Landroid/health/connect/HealthConnectManager$30;

    invoke-direct {v3, p0, p2, p3}, Landroid/health/connect/HealthConnectManager$30;-><init>(Landroid/health/connect/HealthConnectManager;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V

    .line 2585
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->upsertMedicalResourcesFromRequestsParcel(Landroid/content/AttributionSource;Landroid/health/connect/aidl/UpsertMedicalResourceRequestsParcel;Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback;)V
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_2c} :catch_2e

    .line 2604
    nop

    .line 2605
    return-void

    .line 2602
    :catch_2e
    move-exception v0

    .line 2603
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public whitelist writeMigrationData(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    .registers 8
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/health/connect/migration/MigrationEntity;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Landroid/health/connect/migration/MigrationException;",
            ">;)V"
        }
    .end annotation

    .line 2082
    .local p1, "entities":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/migration/MigrationEntity;>;"
    .local p3, "callback":Landroid/os/OutcomeReceiver;, "Landroid/os/OutcomeReceiver<Ljava/lang/Void;Landroid/health/connect/migration/MigrationException;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2083
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2084
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2087
    :try_start_9
    iget-object v0, p0, Landroid/health/connect/HealthConnectManager;->mService:Landroid/health/connect/aidl/IHealthConnectService;

    iget-object v1, p0, Landroid/health/connect/HealthConnectManager;->mContext:Landroid/content/Context;

    .line 2088
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/health/connect/migration/MigrationEntityParcel;

    invoke-direct {v2, p1}, Landroid/health/connect/migration/MigrationEntityParcel;-><init>(Ljava/util/List;)V

    .line 2090
    invoke-static {p2, p3}, Landroid/health/connect/HealthConnectManager;->wrapMigrationCallback(Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)Landroid/health/connect/aidl/IMigrationCallback;

    move-result-object v3

    .line 2087
    invoke-interface {v0, v1, v2, v3}, Landroid/health/connect/aidl/IHealthConnectService;->writeMigrationData(Ljava/lang/String;Landroid/health/connect/migration/MigrationEntityParcel;Landroid/health/connect/aidl/IMigrationCallback;)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_1d} :catch_1f

    .line 2093
    nop

    .line 2094
    return-void

    .line 2091
    :catch_1f
    move-exception v0

    .line 2092
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method
