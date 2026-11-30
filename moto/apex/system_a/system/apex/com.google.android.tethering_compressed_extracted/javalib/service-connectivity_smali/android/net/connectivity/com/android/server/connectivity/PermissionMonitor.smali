.class public Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;
.super Ljava/lang/Object;
.source "PermissionMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;,
        Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;
    }
.end annotation


# static fields
.field public static final PERMISSIONS:Ljava/util/List;

.field private static final sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;


# instance fields
.field private final mAllApps:Ljava/util/Set;

.field private final mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

.field private final mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private final mNetd:Landroid/net/connectivity/android/net/INetd;

.field private final mPackageManager:Landroid/content/pm/PackageManager;

.field private final mPermissionChangeListener:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;

.field private final mPermissionManager:Landroid/permission/PermissionManager;

.field private final mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final mSystemConfigManager:Landroid/os/SystemConfigManager;

.field private final mThread:Landroid/os/HandlerThread;

.field private final mUidToNetworkPerm:Landroid/util/SparseIntArray;

.field private final mUidsAllowedOnRestrictedNetworks:Ljava/util/Set;

.field private final mUseBroadcastReceiveHelper:Z

.field private final mUserManager:Landroid/os/UserManager;

.field private final mUsers:Ljava/util/Set;

.field private final mUsersAppIdsTrafficPermissions:Ljava/util/Map;

.field private final mUsersPackageManager:Ljava/util/Map;

.field private final mUsersUidsTrafficPermissions:Ljava/util/Map;

.field private final mVpnInterfaceUidRanges:Ljava/util/Map;

.field private final mVpnLockdownUidRanges:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;


# direct methods
.method public static synthetic $r8$lambda$53Bk5aXtzQmmlVPBo6NSJRNN5Cw(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;Ljava/lang/Integer;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->lambda$new$1(Ljava/lang/Integer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iWPUS7jXh0xHxRSatqLJ0cAAUyY(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;Landroid/util/SparseIntArray;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->lambda$new$0(Landroid/util/SparseIntArray;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zKWZ7KE8yQwYPU_lqnzw0mXU3wg(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;Ljava/lang/Integer;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->lambda$new$2(Ljava/lang/Integer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUseBroadcastReceiveHelper(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUseBroadcastReceiveHelper:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$monSettingChanged(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->onSettingChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monUserAdded(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;Landroid/os/UserHandle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->onUserAdded(Landroid/os/UserHandle;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 130
    invoke-static {}, Landroid/net/connectivity/com/android/networkstack/apishim/api33/ProcessShimImpl;->newInstance()Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    .line 245
    const-string v0, "android.permission.UPDATE_DEVICE_STATS"

    const-string v1, "android.permission.INTERNET"

    const-string v2, "android.permission.ACCESS_LOCAL_NETWORK"

    invoke-static {v2, v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->PERMISSIONS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/BpfNetMaps;Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;Landroid/os/HandlerThread;)V
    .registers 10

    .line 413
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsers:Ljava/util/Set;

    .line 136
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    .line 143
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnInterfaceUidRanges:Ljava/util/Map;

    .line 150
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;-><init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnLockdownUidRanges:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;

    .line 156
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mAllApps:Ljava/util/Set;

    .line 164
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidsAllowedOnRestrictedNetworks:Ljava/util/Set;

    .line 169
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersPackageManager:Ljava/util/Map;

    .line 178
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersAppIdsTrafficPermissions:Ljava/util/Map;

    .line 187
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersUidsTrafficPermissions:Ljava/util/Map;

    .line 193
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const/16 v2, 0x28

    const-string v3, "PermissionMonitor"

    invoke-direct {v0, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 196
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 414
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 415
    const-class v2, Landroid/os/SystemConfigManager;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/SystemConfigManager;

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mSystemConfigManager:Landroid/os/SystemConfigManager;

    .line 416
    const-class v2, Landroid/permission/PermissionManager;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/permission/PermissionManager;

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 417
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;

    invoke-direct {v2, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;-><init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor-IA;)V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionChangeListener:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;

    .line 418
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 419
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    .line 420
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mContext:Landroid/content/Context;

    .line 421
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    .line 422
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mThread:Landroid/os/HandlerThread;

    .line 423
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p2

    if-eqz p2, :cond_8f

    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isPermissionPropagationEnabled()Z

    move-result p2

    if-nez p2, :cond_8f

    .line 428
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->addOnPermissionsChangeListener(Landroid/content/pm/PackageManager$OnPermissionsChangedListener;)V

    .line 431
    :cond_8f
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isPermissionPropagationEnabled()Z

    move-result p2

    if-eqz p2, :cond_a9

    .line 432
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V

    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V

    new-instance p5, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda2;

    invoke-direct {p5, p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->PERMISSIONS:Ljava/util/List;

    invoke-virtual {p4, p2, p3, p5, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->registerBpfMap(Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/function/Consumer;Ljava/util/List;)V

    .line 475
    :cond_a9
    const-string p2, "use_broadcast_receive_helper_for_permission_monitor"

    invoke-virtual {p4, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->isFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUseBroadcastReceiveHelper:Z

    if-nez p2, :cond_be

    .line 478
    const-class p2, Landroid/os/UserManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserManager;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUserManager:Landroid/os/UserManager;

    return-void

    .line 480
    :cond_be
    iput-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUserManager:Landroid/os/UserManager;

    return-void
.end method

.method private convertToChunkPermissionBits(I)I
    .registers 3

    .line 0
    and-int/lit8 p0, p1, 0x1

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_d

    or-int/lit8 p0, p0, 0x2

    :cond_d
    and-int/lit8 p1, p1, 0x4

    if-nez p1, :cond_13

    or-int/lit8 p0, p0, 0x4

    :cond_13
    return p0
.end method

.method private ensureRunningOnHandlerThread()V
    .registers 2

    .line 511
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne p0, v0, :cond_11

    return-void

    .line 513
    :cond_11
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Not running on Handler thread: "

    invoke-static {v0, p0}, Lcom/android/server/thread/NsdPublisher$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method private declared-synchronized getAppIdTrafficPermission(I)I
    .registers 8

    monitor-enter p0

    .line 1139
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersAppIdsTrafficPermissions:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/UserHandle;

    .line 1140
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersAppIdsTrafficPermissions:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/SparseIntArray;

    .line 1141
    invoke-virtual {v3, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v4

    if-ltz v4, :cond_d

    .line 1143
    invoke-virtual {v3, v4}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_31

    or-int/2addr v1, v2

    const/4 v2, 0x1

    move v5, v2

    move v2, v1

    move v1, v5

    goto :goto_d

    :catchall_31
    move-exception p1

    goto :goto_39

    :cond_33
    if-eqz v1, :cond_36

    goto :goto_37

    :cond_36
    const/4 v2, -0x1

    .line 1147
    :goto_37
    monitor-exit p0

    return v2

    :goto_39
    :try_start_39
    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_31

    throw p1
.end method

.method private static getNetdPermissionMask([Ljava/lang/String;[I)I
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_32

    if-nez p1, :cond_6

    goto :goto_32

    :cond_6
    move v1, v0

    .line 1312
    :goto_7
    array-length v2, p0

    if-ge v0, v2, :cond_31

    .line 1313
    aget-object v2, p0, v0

    const-string v3, "android.permission.INTERNET"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    aget v2, p1, v0

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_1c

    or-int/lit8 v1, v1, 0x4

    .line 1317
    :cond_1c
    aget-object v2, p0, v0

    const-string v3, "android.permission.UPDATE_DEVICE_STATS"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    aget v2, p1, v0

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_2e

    or-int/lit8 v1, v1, 0x8

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_31
    return v1

    :cond_32
    :goto_32
    return v0
.end method

.method private getPackageInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;)Landroid/content/pm/PackageInfo;
    .registers 3

    .line 1336
    :try_start_0
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getPackageManagerAsUser(Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 p2, 0x1000

    .line 1337
    invoke-virtual {p0, p1, p2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0
    :try_end_a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    .line 1341
    :catch_b
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "NameNotFoundException "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->loge(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private declared-synchronized getPackageManagerAsUser(Landroid/os/UserHandle;)Landroid/content/pm/PackageManager;
    .registers 4

    monitor-enter p0

    .line 1326
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersPackageManager:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManager;

    if-nez v0, :cond_1e

    .line 1328
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1329
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersPackageManager:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1c

    goto :goto_1e

    :catchall_1c
    move-exception p1

    goto :goto_20

    .line 1331
    :cond_1e
    :goto_1e
    monitor-exit p0

    return-object v0

    :goto_20
    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1c

    throw p1
.end method

.method private getPackageNetdNetworkPermission(Landroid/content/pm/PackageInfo;)I
    .registers 3

    .line 518
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasRestrictedNetworkPermission(Landroid/content/pm/PackageInfo;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x2

    return p0

    .line 521
    :cond_8
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasNetworkPermission(Landroid/content/pm/PackageInfo;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private getSystemTrafficPerm(Z)Landroid/util/SparseIntArray;
    .registers 10

    .line 630
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 631
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mSystemConfigManager:Landroid/os/SystemConfigManager;

    const-string v2, "android.permission.INTERNET"

    invoke-virtual {v1, v2}, Landroid/os/SystemConfigManager;->getSystemPermissionUids(Ljava/lang/String;)[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_10
    if-ge v4, v2, :cond_36

    aget v5, v1, v4

    if-eqz p1, :cond_17

    goto :goto_1b

    .line 632
    :cond_17
    invoke-static {v5}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v5

    .line 633
    :goto_1b
    invoke-virtual {v0, v5}, Landroid/util/SparseIntArray;->get(I)I

    move-result v6

    or-int/lit8 v6, v6, 0x4

    .line 634
    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->put(II)V

    .line 635
    invoke-static {v5}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v7

    if-eqz v7, :cond_33

    .line 636
    sget-object v7, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-interface {v7, v5}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result v5

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->put(II)V

    :cond_33
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 639
    :cond_36
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mSystemConfigManager:Landroid/os/SystemConfigManager;

    const-string v1, "android.permission.UPDATE_DEVICE_STATS"

    invoke-virtual {p0, v1}, Landroid/os/SystemConfigManager;->getSystemPermissionUids(Ljava/lang/String;)[I

    move-result-object p0

    array-length v1, p0

    :goto_3f
    if-ge v3, v1, :cond_65

    aget v2, p0, v3

    if-eqz p1, :cond_46

    goto :goto_4a

    .line 640
    :cond_46
    invoke-static {v2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v2

    .line 641
    :goto_4a
    invoke-virtual {v0, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v4

    or-int/lit8 v4, v4, 0x8

    .line 642
    invoke-virtual {v0, v2, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 643
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v5

    if-eqz v5, :cond_62

    .line 644
    sget-object v5, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-interface {v5, v2}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result v2

    invoke-virtual {v0, v2, v4}, Landroid/util/SparseIntArray;->put(II)V

    :cond_62
    add-int/lit8 v3, v3, 0x1

    goto :goto_3f

    :cond_65
    return-object v0
.end method

.method private getTrafficPermissionForUid(I)I
    .registers 8

    .line 1022
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2b

    .line 1023
    array-length v1, v0

    if-lez v1, :cond_2b

    .line 1024
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-ge v2, v1, :cond_2a

    aget-object v4, v0, v2

    .line 1026
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v5

    .line 1025
    invoke-direct {p0, v4, v5}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getPackageInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;)Landroid/content/pm/PackageInfo;

    move-result-object v4

    if-eqz v4, :cond_27

    .line 1027
    iget-object v5, v4, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-eqz v5, :cond_27

    .line 1028
    iget-object v4, v4, Landroid/content/pm/PackageInfo;->requestedPermissionsFlags:[I

    invoke-static {v5, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getNetdPermissionMask([Ljava/lang/String;[I)I

    move-result v4

    or-int/2addr v3, v4

    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_2a
    return v3

    :cond_2b
    const/4 p0, -0x1

    return p0
.end method

.method private declared-synchronized getUidPackagePermissions(I)I
    .registers 4

    monitor-enter p0

    .line 1128
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersUidsTrafficPermissions:Ljava/util/Map;

    .line 1129
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 1128
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseIntArray;

    if-eqz v0, :cond_21

    .line 1130
    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v1

    if-ltz v1, :cond_21

    .line 1131
    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result p1
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    monitor-exit p0

    return p1

    :catchall_1f
    move-exception p1

    goto :goto_24

    .line 1133
    :cond_21
    monitor-exit p0

    const/4 p0, -0x1

    return p0

    :goto_24
    :try_start_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_1f

    throw p1
.end method

.method private static hasSdkSandbox(I)Z
    .registers 2

    .line 546
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {p0}, Landroid/os/Process;->isApplicationUid(I)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private highestUidNetworkPermission(I)I
    .registers 7

    .line 1213
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    .line 1214
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1f

    .line 1215
    array-length v1, v0

    move v3, v2

    :goto_f
    if-ge v2, v1, :cond_1e

    aget-object v4, v0, v2

    .line 1218
    invoke-virtual {p0, p1, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->highestPermissionForUid(IILjava/lang/String;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1b

    return v3

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_1e
    return v3

    :cond_1f
    return v2
.end method

.method private intersectUids(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;
    .registers 8

    .line 1454
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 1455
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/UidRange;

    .line 1456
    invoke-virtual {v0}, Landroid/net/UidRange;->getStartUser()I

    move-result v1

    :goto_19
    invoke-virtual {v0}, Landroid/net/UidRange;->getEndUser()I

    move-result v2

    if-gt v1, v2, :cond_9

    .line 1457
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_23
    :goto_23
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1458
    invoke-static {v1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v4

    if-nez v4, :cond_3a

    goto :goto_23

    .line 1461
    :cond_3a
    invoke-virtual {v4, v3}, Landroid/os/UserHandle;->getUid(I)I

    move-result v3

    .line 1462
    invoke-virtual {v0, v3}, Landroid/net/UidRange;->contains(I)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 1463
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_4c
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_4f
    return-object p0
.end method

.method static isHigherNetworkPermission(II)Z
    .registers 2

    .line 0
    if-le p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method static isVendorApp(Landroid/content/pm/ApplicationInfo;)Z
    .registers 2

    .line 745
    invoke-virtual {p0}, Landroid/content/pm/ApplicationInfo;->isVendor()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-virtual {p0}, Landroid/content/pm/ApplicationInfo;->isOem()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-virtual {p0}, Landroid/content/pm/ApplicationInfo;->isProduct()Z

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    return p0

    :cond_15
    :goto_15
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$new$0(Landroid/util/SparseIntArray;)V
    .registers 14

    .line 434
    const-string v0, " microseconds."

    const-string v1, "setUidsPermissionBits in PermissionBpfMap took "

    const-string v2, "PermissionMonitor"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    .line 436
    :try_start_c
    new-instance v7, Landroid/util/SparseIntArray;

    invoke-direct {v7}, Landroid/util/SparseIntArray;-><init>()V

    const/4 v8, 0x0

    .line 437
    :goto_12
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v9

    if-ge v8, v9, :cond_3e

    .line 438
    invoke-virtual {p1, v8}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v9

    .line 440
    invoke-virtual {p1, v8}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v10

    .line 439
    invoke-direct {p0, v10}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->convertToChunkPermissionBits(I)I

    move-result v10

    .line 441
    invoke-virtual {v7, v9, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 442
    invoke-static {v9}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v11

    if-eqz v11, :cond_3b

    .line 443
    sget-object v11, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-interface {v11, v9}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result v9

    invoke-virtual {v7, v9, v10}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_3b

    :catchall_37
    move-exception p1

    goto :goto_83

    :catch_39
    move-exception p1

    goto :goto_62

    :cond_3b
    :goto_3b
    add-int/lit8 v8, v8, 0x1

    goto :goto_12

    .line 447
    :cond_3e
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {p1, v7}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->setChunkPermListForUids(Landroid/util/SparseIntArray;)V
    :try_end_43
    .catch Landroid/os/ServiceSpecificException; {:try_start_c .. :try_end_43} :catch_39
    .catchall {:try_start_c .. :try_end_43} :catchall_37

    .line 452
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v7

    sub-long/2addr v7, v3

    .line 453
    div-long/2addr v7, v5

    long-to-int p1, v7

    .line 455
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_4f
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->logPermissionChangeListenerLatency(I)V

    return-void

    .line 449
    :goto_62
    :try_start_62
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Send uid traffic permission failed."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_76
    .catchall {:try_start_62 .. :try_end_76} :catchall_37

    .line 452
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v7

    sub-long/2addr v7, v3

    .line 453
    div-long/2addr v7, v5

    long-to-int p1, v7

    .line 455
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_4f

    .line 452
    :goto_83
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v7

    sub-long/2addr v7, v3

    .line 453
    div-long/2addr v7, v5

    long-to-int v3, v7

    .line 455
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    invoke-virtual {p0, v3}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->logPermissionChangeListenerLatency(I)V

    .line 460
    throw p1
.end method

.method private synthetic lambda$new$1(Ljava/lang/Integer;)V
    .registers 4

    .line 463
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removePermissionsForAppId(I)V

    .line 464
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 465
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {v0, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result p1

    .line 466
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removePermissionsForAppId(I)V

    :cond_22
    return-void
.end method

.method private synthetic lambda$new$2(Ljava/lang/Integer;)V
    .registers 2

    .line 470
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removePermissionsForUserId(I)V

    return-void
.end method

.method private static log(Ljava/lang/String;)V
    .registers 2

    .line 1734
    const-string v0, "PermissionMonitor"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static loge(Ljava/lang/String;)V
    .registers 2

    .line 1739
    const-string v0, "PermissionMonitor"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static loge(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 1743
    const-string v0, "PermissionMonitor"

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static makeAppsTrafficPerm(Ljava/util/List;Z)Landroid/util/SparseIntArray;
    .registers 6

    .line 573
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 574
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageInfo;

    .line 575
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_25

    if-eqz p1, :cond_1e

    .line 576
    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    goto :goto_26

    .line 577
    :cond_1e
    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v2

    goto :goto_26

    :cond_25
    const/4 v2, -0x1

    :goto_26
    if-gez v2, :cond_29

    goto :goto_9

    .line 582
    :cond_29
    iget-object v3, v1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->requestedPermissionsFlags:[I

    invoke-static {v3, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getNetdPermissionMask([Ljava/lang/String;[I)I

    move-result v1

    .line 584
    invoke-virtual {v0, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v3

    or-int/2addr v1, v3

    .line 585
    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 587
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 588
    sget-object v3, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-interface {v3, v2}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result v2

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_9

    :cond_49
    return-object v0
.end method

.method private declared-synchronized makeTrafficPermForAllUsers(Ljava/util/Map;Z)Landroid/util/SparseIntArray;
    .registers 10

    monitor-enter p0

    .line 612
    :try_start_1
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 614
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_42

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserHandle;

    .line 615
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/SparseIntArray;

    const/4 v3, 0x0

    .line 616
    :goto_21
    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_e

    .line 617
    invoke-virtual {v2, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 618
    invoke-virtual {v2, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    if-eqz p2, :cond_37

    .line 620
    invoke-virtual {v0, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_3f

    :catchall_35
    move-exception p1

    goto :goto_44

    .line 622
    :cond_37
    invoke-virtual {v0, v4}, Landroid/util/SparseIntArray;->get(I)I

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual {v0, v4, v5}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_3f
    .catchall {:try_start_1 .. :try_end_3f} :catchall_35

    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_21

    .line 626
    :cond_42
    monitor-exit p0

    return-object v0

    :goto_44
    :try_start_44
    monitor-exit p0
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_35

    throw p1
.end method

.method private makeUidsNetworkPerm(Ljava/util/List;)Landroid/util/SparseIntArray;
    .registers 7

    .line 552
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 553
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageInfo;

    .line 554
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :cond_1c

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    goto :goto_1d

    :cond_1c
    const/4 v2, -0x1

    :goto_1d
    if-gez v2, :cond_20

    goto :goto_9

    .line 558
    :cond_20
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getPackageNetdNetworkPermission(Landroid/content/pm/PackageInfo;)I

    move-result v3

    const/4 v4, 0x0

    .line 559
    invoke-virtual {v0, v2, v4}, Landroid/util/SparseIntArray;->get(II)I

    move-result v4

    invoke-static {v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->isHigherNetworkPermission(II)Z

    move-result v4

    if-eqz v4, :cond_41

    .line 560
    invoke-virtual {v0, v2, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 561
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v4

    if-eqz v4, :cond_41

    .line 562
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-interface {v4, v2}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result v4

    .line 563
    invoke-virtual {v0, v4, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 566
    :cond_41
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0, v2, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->setLocalNetworkPermissions(ILjava/lang/String;)V

    goto :goto_9

    :cond_47
    return-object v0
.end method

.method private declared-synchronized onSettingChanged()V
    .registers 8

    monitor-enter p0

    .line 1643
    :try_start_1
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidsAllowedOnRestrictedNetworks:Ljava/util/Set;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 1644
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->getUidsAllowedOnRestrictedNetworks(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateUidsAllowedOnRestrictedNetworks(Ljava/util/Set;)V

    .line 1645
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidsAllowedOnRestrictedNetworks:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1647
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    .line 1648
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    .line 1651
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_26
    :goto_26
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_99

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 1652
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-direct {p0, v5}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->highestUidNetworkPermission(I)I

    move-result v5

    if-nez v5, :cond_6c

    .line 1656
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v2, v5, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 1657
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/util/SparseIntArray;->delete(I)V

    .line 1658
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v5

    if-eqz v5, :cond_26

    .line 1659
    sget-object v5, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v5, v3}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result v3

    .line 1660
    invoke-virtual {v2, v3, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 1661
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseIntArray;->delete(I)V

    goto :goto_26

    :catchall_6a
    move-exception v0

    goto :goto_c0

    .line 1664
    :cond_6c
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v1, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1665
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v4, v6, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1666
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v4

    if-eqz v4, :cond_26

    .line 1667
    sget-object v4, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v4, v3}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result v3

    .line 1668
    invoke-virtual {v1, v3, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1669
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {v4, v3, v5}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_26

    .line 1675
    :cond_99
    invoke-direct {p0, v1, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendUidsNetworkPermission(Landroid/util/SparseIntArray;Z)V

    const/4 v0, 0x0

    .line 1676
    invoke-direct {p0, v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendUidsNetworkPermission(Landroid/util/SparseIntArray;Z)V

    .line 1677
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Setting change: update="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", remove="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V
    :try_end_be
    .catchall {:try_start_1 .. :try_end_be} :catchall_6a

    .line 1679
    monitor-exit p0

    return-void

    :goto_c0
    :try_start_c0
    monitor-exit p0
    :try_end_c1
    .catchall {:try_start_c0 .. :try_end_c1} :catchall_6a

    throw v0
.end method

.method private declared-synchronized onUserAdded(Landroid/os/UserHandle;)V
    .registers 5

    monitor-enter p0

    .line 844
    :try_start_1
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUseBroadcastReceiveHelper:Z

    if-nez v0, :cond_18

    .line 848
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 849
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    const/16 v2, 0x1000

    .line 848
    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getInstalledPackagesAsUser(II)Ljava/util/List;

    move-result-object v0

    .line 850
    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->onUserAddedWithInstalledPackageList(Landroid/os/UserHandle;Ljava/util/List;)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 851
    monitor-exit p0

    return-void

    :catchall_16
    move-exception p1

    goto :goto_20

    .line 845
    :cond_18
    :try_start_18
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This should only be called if UseBroadcastReceiveHelper is false"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 851
    :goto_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_16

    throw p1
.end method

.method private permissionToString(I)Ljava/lang/String;
    .registers 2

    const/4 p0, -0x1

    if-eq p1, p0, :cond_2b

    if-eqz p1, :cond_28

    const/4 p0, 0x1

    if-eq p1, p0, :cond_25

    const/4 p0, 0x2

    if-eq p1, p0, :cond_22

    const/4 p0, 0x4

    if-eq p1, p0, :cond_1f

    const/16 p0, 0x8

    if-eq p1, p0, :cond_1c

    const/16 p0, 0xc

    if-eq p1, p0, :cond_19

    .line 1086
    const-string p0, "UNKNOWN"

    return-object p0

    .line 1082
    :cond_19
    const-string p0, "ALL"

    return-object p0

    .line 1080
    :cond_1c
    const-string p0, "UPDATE_DEVICE_STATS"

    return-object p0

    .line 1078
    :cond_1f
    const-string p0, "INTERNET"

    return-object p0

    .line 1076
    :cond_22
    const-string p0, "SYSTEM"

    return-object p0

    .line 1074
    :cond_25
    const-string p0, "NETWORK"

    return-object p0

    .line 1072
    :cond_28
    const-string p0, "NONE"

    return-object p0

    .line 1084
    :cond_2b
    const-string p0, "UNINSTALLED"

    return-object p0
.end method

.method private removeBypassingUids(Ljava/util/Set;ILjava/util/Set;)V
    .registers 4

    .line 1482
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1483
    invoke-interface {p1, p3}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 1484
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V

    invoke-interface {p1, p2}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    return-void
.end method

.method private sendUidsNetworkPermission(Landroid/util/SparseIntArray;Z)V
    .registers 8

    .line 818
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->ensureRunningOnHandlerThread()V

    .line 819
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 820
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 821
    :goto_e
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    const/4 v4, 0x2

    if-ge v2, v3, :cond_2f

    .line 822
    invoke-virtual {p1, v2}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    if-nez v3, :cond_1c

    goto :goto_2c

    :cond_1c
    if-ne v4, v3, :cond_20

    move-object v3, v1

    goto :goto_21

    :cond_20
    move-object v3, v0

    .line 827
    :goto_21
    invoke-virtual {p1, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 834
    :cond_2f
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mNetd:Landroid/net/connectivity/android/net/INetd;

    if-eqz p2, :cond_45

    .line 831
    :try_start_33
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p2

    const/4 v0, 0x1

    invoke-interface {p1, v0, p2}, Landroid/net/connectivity/android/net/INetd;->networkSetPermissionForUser(I[I)V

    .line 832
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p1

    invoke-interface {p0, v4, p1}, Landroid/net/connectivity/android/net/INetd;->networkSetPermissionForUser(I[I)V

    return-void

    .line 834
    :cond_45
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p2

    invoke-interface {p1, p2}, Landroid/net/connectivity/android/net/INetd;->networkClearPermissionForUser([I)V

    .line 835
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/INetd;->networkClearPermissionForUser([I)V
    :try_end_55
    .catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_55} :catch_56

    return-void

    :catch_56
    move-exception p0

    .line 838
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Exception when updating permissions: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private shouldEnforceLocalNetRestrictions(I)Z
    .registers 3

    .line 368
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->isOptedInToLocalNetworkRestrictions(I)Z

    move-result p1

    if-nez p1, :cond_13

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    .line 369
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->isAccessLocalNetworkPermissionEnabled()Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method private declared-synchronized updateAllApps(Ljava/util/List;)V
    .registers 4

    monitor-enter p0

    .line 535
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageInfo;

    .line 536
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v0, :cond_1e

    .line 537
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    goto :goto_1f

    :catchall_1c
    move-exception p1

    goto :goto_2e

    :cond_1e
    const/4 v0, -0x1

    :goto_1f
    if-gez v0, :cond_22

    goto :goto_5

    .line 541
    :cond_22
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mAllApps:Ljava/util/Set;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_1c

    goto :goto_5

    .line 543
    :cond_2c
    monitor-exit p0

    return-void

    :goto_2e
    :try_start_2e
    monitor-exit p0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_1c

    throw p1
.end method

.method private declared-synchronized updateAppIdTrafficPermission(I)V
    .registers 6

    const-string v0, "Can\'t get user traffic permission from uid="

    monitor-enter p0

    .line 1109
    :try_start_3
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getTrafficPermissionForUid(I)I

    move-result v1

    .line 1110
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersAppIdsTrafficPermissions:Ljava/util/Map;

    .line 1111
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/SparseIntArray;

    if-nez v2, :cond_2a

    .line 1113
    const-string v1, "PermissionMonitor"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_28

    .line 1114
    monitor-exit p0

    return-void

    :catchall_28
    move-exception p1

    goto :goto_3a

    .line 1119
    :cond_2a
    :try_start_2a
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result p1

    const/4 v0, -0x1

    if-ne v1, v0, :cond_35

    .line 1121
    invoke-virtual {v2, p1}, Landroid/util/SparseIntArray;->delete(I)V

    goto :goto_38

    .line 1123
    :cond_35
    invoke-virtual {v2, p1, v1}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_38
    .catchall {:try_start_2a .. :try_end_38} :catchall_28

    .line 1125
    :goto_38
    monitor-exit p0

    return-void

    :goto_3a
    :try_start_3a
    monitor-exit p0
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_28

    throw p1
.end method

.method private declared-synchronized updateLockdownUid(IZ)V
    .registers 4

    monitor-enter p0

    .line 1055
    :try_start_1
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasRestrictedNetworksPermission(I)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_19

    if-eqz v0, :cond_9

    .line 1056
    monitor-exit p0

    return-void

    .line 1059
    :cond_9
    :try_start_9
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnLockdownUidRanges:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;->getSet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/net/UidRange;->containsUid(Ljava/util/Collection;I)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1060
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateLockdownUidRule(IZ)V
    :try_end_18
    .catchall {:try_start_9 .. :try_end_18} :catchall_19

    goto :goto_1b

    :catchall_19
    move-exception p1

    goto :goto_1d

    .line 1062
    :cond_1b
    :goto_1b
    monitor-exit p0

    return-void

    :goto_1d
    :try_start_1d
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_19

    throw p1
.end method

.method private updateLockdownUidRule(IZ)V
    .registers 4

    .line 1516
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->updateUidLockdownRule(IZ)V
    :try_end_5
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 1518
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Failed to "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_13

    const-string p2, "add"

    goto :goto_15

    :cond_13
    const-string p2, "remove"

    :goto_15
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " Lockdown rule: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->loge(Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized updateUidTrafficPermission(I)V
    .registers 6

    const-string v0, "Can\'t get user traffic permission from uid="

    monitor-enter p0

    .line 1091
    :try_start_3
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getTrafficPermissionForUid(I)I

    move-result v1

    .line 1092
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersUidsTrafficPermissions:Ljava/util/Map;

    .line 1093
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/SparseIntArray;

    if-nez v2, :cond_2a

    .line 1095
    const-string v1, "PermissionMonitor"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_28

    .line 1096
    monitor-exit p0

    return-void

    :catchall_28
    move-exception p1

    goto :goto_36

    :cond_2a
    const/4 v0, -0x1

    if-ne v1, v0, :cond_31

    .line 1102
    :try_start_2d
    invoke-virtual {v2, p1}, Landroid/util/SparseIntArray;->delete(I)V

    goto :goto_34

    .line 1104
    :cond_31
    invoke-virtual {v2, p1, v1}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_34
    .catchall {:try_start_2d .. :try_end_34} :catchall_28

    .line 1106
    :goto_34
    monitor-exit p0

    return-void

    :goto_36
    :try_start_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_28

    throw p1
.end method

.method private declared-synchronized updateUidsNetworkPermission(Landroid/util/SparseIntArray;)V
    .registers 6

    monitor-enter p0

    const/4 v0, 0x0

    .line 595
    :goto_2
    :try_start_2
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1a

    .line 596
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    invoke-virtual {p1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :catchall_18
    move-exception p1

    goto :goto_20

    :cond_1a
    const/4 v0, 0x1

    .line 598
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendUidsNetworkPermission(Landroid/util/SparseIntArray;Z)V
    :try_end_1e
    .catchall {:try_start_2 .. :try_end_1e} :catchall_18

    .line 599
    monitor-exit p0

    return-void

    :goto_20
    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_18

    throw p1
.end method

.method private declared-synchronized updateVpnUid(IZ)V
    .registers 7

    monitor-enter p0

    .line 1041
    :try_start_1
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasRestrictedNetworksPermission(I)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_41

    if-eqz v0, :cond_9

    .line 1042
    monitor-exit p0

    return-void

    .line 1044
    :cond_9
    :try_start_9
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnInterfaceUidRanges:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1045
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2, p1}, Landroid/net/UidRange;->containsUid(Ljava/util/Collection;I)Z

    move-result v2

    if-eqz v2, :cond_13

    .line 1046
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1047
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1048
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {p0, v1, v2, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateVpnUidsInterfaceRules(Ljava/lang/String;Ljava/util/Set;Z)V
    :try_end_40
    .catchall {:try_start_9 .. :try_end_40} :catchall_41

    goto :goto_13

    :catchall_41
    move-exception p1

    goto :goto_45

    .line 1051
    :cond_43
    monitor-exit p0

    return-void

    :goto_45
    :try_start_45
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_41

    throw p1
.end method

.method private updateVpnUidsInterfaceRules(Ljava/lang/String;Ljava/util/Set;Z)V
    .registers 5

    .line 1500
    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1507
    :cond_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    if-eqz p3, :cond_13

    .line 1505
    :try_start_b
    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->addUidInterfaceRules(Ljava/lang/String;[I)V

    return-void

    .line 1507
    :cond_13
    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removeUidInterfaceRules([I)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_1a} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_b .. :try_end_1a} :catch_1b

    return-void

    :catch_1b
    move-exception p0

    .line 1510
    const-string p1, "Exception when updating permissions: "

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 6

    .line 1706
    const-string v0, "Interface filtering rules:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1707
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 1708
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnInterfaceUidRanges:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1709
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Interface: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1710
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "UIDs: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1711
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    goto :goto_12

    .line 1713
    :cond_54
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 1715
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1716
    const-string v0, "Lockdown filtering rules:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1717
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 1718
    monitor-enter p0

    .line 1719
    :try_start_63
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnLockdownUidRanges:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;->getSet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_90

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/UidRange;

    .line 1720
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UIDs: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_6d

    :catchall_8e
    move-exception p1

    goto :goto_a8

    .line 1722
    :cond_90
    monitor-exit p0
    :try_end_91
    .catchall {:try_start_63 .. :try_end_91} :catchall_8e

    .line 1723
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 1725
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 1726
    const-string v0, "Update logs:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1727
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 1728
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->reverseDump(Ljava/io/PrintWriter;)V

    .line 1729
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    return-void

    .line 1722
    :goto_a8
    :try_start_a8
    monitor-exit p0
    :try_end_a9
    .catchall {:try_start_a8 .. :try_end_a9} :catchall_8e

    throw p1
.end method

.method hasNetworkPermission(Landroid/content/pm/PackageInfo;)Z
    .registers 3

    .line 785
    const-string v0, "android.permission.CHANGE_NETWORK_STATE"

    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasPermission(Landroid/content/pm/PackageInfo;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method hasPermission(Landroid/content/pm/PackageInfo;Ljava/lang/String;)Z
    .registers 5

    .line 775
    iget-object p0, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    const/4 v0, 0x0

    if-eqz p0, :cond_1e

    iget-object v1, p1, Landroid/content/pm/PackageInfo;->requestedPermissionsFlags:[I

    if-nez v1, :cond_a

    goto :goto_1e

    .line 778
    :cond_a
    invoke-static {p0, p2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    if-ltz p0, :cond_1e

    .line 779
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->requestedPermissionsFlags:[I

    array-length p2, p1

    if-lt p0, p2, :cond_16

    goto :goto_1e

    .line 780
    :cond_16
    aget p0, p1, p0

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    :goto_1e
    return v0
.end method

.method hasRestrictedNetworkPermission(Landroid/content/pm/PackageInfo;)Z
    .registers 3

    .line 792
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->isCarryoverPackage(Landroid/content/pm/ApplicationInfo;)Z

    move-result v0

    if-nez v0, :cond_2b

    iget-object v0, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 793
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->isUidAllowedOnRestrictedNetworks(Landroid/content/pm/ApplicationInfo;)Z

    move-result v0

    if-nez v0, :cond_2b

    const-string v0, "android.permission.MAINLINE_NETWORK_STACK"

    .line 794
    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasPermission(Landroid/content/pm/PackageInfo;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2b

    const-string v0, "android.permission.NETWORK_STACK"

    .line 795
    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasPermission(Landroid/content/pm/PackageInfo;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2b

    const-string v0, "android.permission.CONNECTIVITY_USE_RESTRICTED_NETWORKS"

    .line 796
    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasPermission(Landroid/content/pm/PackageInfo;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_29

    goto :goto_2b

    :cond_29
    const/4 p0, 0x0

    return p0

    :cond_2b
    :goto_2b
    const/4 p0, 0x1

    return p0
.end method

.method public declared-synchronized hasRestrictedNetworksPermission(I)Z
    .registers 4

    monitor-enter p0

    .line 814
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_e

    const/4 v0, 0x2

    if-ne v0, p1, :cond_c

    const/4 v1, 0x1

    :cond_c
    monitor-exit p0

    return v1

    :catchall_e
    move-exception p1

    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw p1
.end method

.method public declared-synchronized hasUseBackgroundNetworksPermission(I)Z
    .registers 4

    monitor-enter p0

    .line 807
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_d

    if-eqz p1, :cond_b

    const/4 v1, 0x1

    :cond_b
    monitor-exit p0

    return v1

    :catchall_d
    move-exception p1

    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw p1
.end method

.method protected highestPermissionForUid(IILjava/lang/String;)I
    .registers 5

    const/4 v0, 0x2

    if-ne p2, v0, :cond_4

    goto :goto_1a

    .line 1008
    :cond_4
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getPackageInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;)Landroid/content/pm/PackageInfo;

    move-result-object p1

    if-nez p1, :cond_f

    goto :goto_1a

    .line 1011
    :cond_f
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getPackageNetdNetworkPermission(Landroid/content/pm/PackageInfo;)I

    move-result p0

    .line 1012
    invoke-static {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->isHigherNetworkPermission(II)Z

    move-result p1

    if-eqz p1, :cond_1a

    return p0

    :cond_1a
    :goto_1a
    return p2
.end method

.method public declared-synchronized initialize()V
    .registers 8

    monitor-enter p0

    .line 658
    :try_start_1
    const-string v0, "Initialize"

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->log(Ljava/lang/String;)V

    .line 660
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 661
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v1

    .line 663
    iget-boolean v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUseBroadcastReceiveHelper:Z

    if-nez v4, :cond_61

    .line 664
    new-instance v4, Landroid/content/IntentFilter;

    invoke-direct {v4}, Landroid/content/IntentFilter;-><init>()V

    .line 665
    const-string v5, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 666
    const-string v5, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 667
    const-string v5, "package"

    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 668
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    const-string v6, "android.permission.NETWORK_STACK"

    invoke-virtual {v1, v5, v4, v6, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 676
    new-instance v4, Landroid/content/IntentFilter;

    const-string v5, "android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE"

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 678
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    const-string v6, "android.permission.NETWORK_STACK"

    invoke-virtual {v1, v5, v4, v6, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 682
    new-instance v4, Landroid/content/IntentFilter;

    invoke-direct {v4}, Landroid/content/IntentFilter;-><init>()V

    .line 683
    const-string v5, "android.intent.action.USER_ADDED"

    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 684
    const-string v5, "android.intent.action.USER_REMOVED"

    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 685
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    const-string v6, "android.permission.NETWORK_STACK"

    invoke-virtual {v1, v5, v4, v6, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    goto :goto_61

    :catchall_5e
    move-exception v0

    goto/16 :goto_da

    .line 690
    :cond_61
    :goto_61
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    const-string v5, "uids_allowed_on_restricted_networks"

    .line 692
    invoke-static {v5}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    new-instance v6, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$2;

    invoke-direct {v6, p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$2;-><init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;Landroid/os/Handler;)V

    .line 690
    invoke-virtual {v4, v1, v5, v3, v6}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->registerContentObserver(Landroid/content/Context;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 703
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->getUidsAllowedOnRestrictedNetworks(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateUidsAllowedOnRestrictedNetworks(Ljava/util/Set;)V

    .line 707
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isUidMigrationEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_97

    .line 708
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isPermissionPropagationEnabled()Z

    move-result v0

    if-nez v0, :cond_a0

    .line 709
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersUidsTrafficPermissions:Ljava/util/Map;

    .line 710
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getSystemTrafficPerm(Z)Landroid/util/SparseIntArray;

    move-result-object v3

    .line 709
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a0

    .line 713
    :cond_97
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersAppIdsTrafficPermissions:Ljava/util/Map;

    .line 714
    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getSystemTrafficPerm(Z)Landroid/util/SparseIntArray;

    move-result-object v3

    .line 713
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 717
    :cond_a0
    :goto_a0
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUseBroadcastReceiveHelper:Z

    if-nez v0, :cond_be

    .line 718
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {v0, v1}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object v0

    .line 720
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_ae
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_be

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    .line 721
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->onUserAdded(Landroid/os/UserHandle;)V

    goto :goto_ae

    .line 725
    :cond_be
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UidToNetworkPerm: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->log(Ljava/lang/String;)V
    :try_end_d8
    .catchall {:try_start_1 .. :try_end_d8} :catchall_5e

    .line 726
    monitor-exit p0

    return-void

    :goto_da
    :try_start_da
    monitor-exit p0
    :try_end_db
    .catchall {:try_start_da .. :try_end_db} :catchall_5e

    throw v0
.end method

.method isCarryoverPackage(Landroid/content/pm/ApplicationInfo;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 751
    :cond_4
    iget v1, p1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 v2, 0x1d

    if-ge v1, v2, :cond_10

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->isVendorApp(Landroid/content/pm/ApplicationInfo;)Z

    move-result v1

    if-nez v1, :cond_22

    :cond_10
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 754
    invoke-static {p1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result p1

    const/16 v1, 0x3e8

    if-ne p1, v1, :cond_24

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    .line 755
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->getDeviceFirstSdkInt()I

    move-result p0

    if-ge p0, v2, :cond_24

    :cond_22
    const/4 p0, 0x1

    return p0

    :cond_24
    return v0
.end method

.method public declared-synchronized isUidAllowedOnRestrictedNetworks(I)Z
    .registers 3

    monitor-enter p0

    .line 770
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidsAllowedOnRestrictedNetworks:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return p1

    :catchall_d
    move-exception p1

    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw p1
.end method

.method declared-synchronized isUidAllowedOnRestrictedNetworks(Landroid/content/pm/ApplicationInfo;)Z
    .registers 2

    monitor-enter p0

    if-nez p1, :cond_6

    .line 760
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    .line 763
    :cond_6
    :try_start_6
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->isUidAllowedOnRestrictedNetworks(I)Z

    move-result p1
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_e

    monitor-exit p0

    return p1

    :catchall_e
    move-exception p1

    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw p1
.end method

.method public declared-synchronized onExternalApplicationsAvailable([Ljava/lang/String;)V
    .registers 7

    monitor-enter p0

    .line 1687
    :try_start_1
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->ensureRunningOnHandlerThread()V

    .line 1688
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1689
    const-string p1, "PermissionMonitor"

    const-string v0, "No available external application."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_13

    .line 1690
    monitor-exit p0

    return-void

    :catchall_13
    move-exception p1

    goto :goto_43

    .line 1693
    :cond_15
    :try_start_15
    array-length v0, p1

    const/4 v1, 0x0

    :goto_17
    if-ge v1, v0, :cond_41

    aget-object v2, p1, v1

    .line 1694
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsers:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_21
    :goto_21
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/UserHandle;

    .line 1695
    invoke-direct {p0, v2, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getPackageInfoAsUser(Ljava/lang/String;Landroid/os/UserHandle;)Landroid/content/pm/PackageInfo;

    move-result-object v4

    if-eqz v4, :cond_21

    .line 1696
    iget-object v4, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v4, :cond_38

    goto :goto_21

    .line 1698
    :cond_38
    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1699
    invoke-virtual {p0, v2, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->onPackageAdded(Ljava/lang/String;I)V
    :try_end_3d
    .catchall {:try_start_15 .. :try_end_3d} :catchall_13

    goto :goto_21

    :cond_3e
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    .line 1702
    :cond_41
    monitor-exit p0

    return-void

    :goto_43
    :try_start_43
    monitor-exit p0
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_13

    throw p1
.end method

.method public declared-synchronized onPackageAdded(Ljava/lang/String;I)V
    .registers 11

    const-string v0, "Package add: uid="

    const-string v1, "Package add: uid="

    const-string v2, "Package add: uid="

    monitor-enter p0

    .line 1157
    :try_start_7
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->ensureRunningOnHandlerThread()V

    .line 1158
    invoke-static {p2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v3

    .line 1160
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isUidMigrationEnabled()Z

    move-result v4

    if-eqz v4, :cond_49

    .line 1161
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isPermissionPropagationEnabled()Z

    move-result v1

    if-nez v1, :cond_70

    .line 1162
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateUidTrafficPermission(I)V

    .line 1163
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getUidPackagePermissions(I)I

    move-result v1

    .line 1164
    invoke-virtual {p0, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendPackagePermissionsForUid(II)V

    .line 1166
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", tPerm="

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1167
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->permissionToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1166
    invoke-virtual {v4, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    goto :goto_70

    :catchall_46
    move-exception p1

    goto/16 :goto_e4

    .line 1171
    :cond_49
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateAppIdTrafficPermission(I)V

    .line 1173
    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getAppIdTrafficPermission(I)I

    move-result v2

    .line 1174
    invoke-virtual {p0, v3, v2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendPackagePermissionsForAppId(II)V

    .line 1176
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tPerm="

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1177
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->permissionToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1176
    invoke-virtual {v4, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 1180
    :cond_70
    :goto_70
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    const/4 v2, 0x0

    invoke-virtual {v1, p2, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    .line 1181
    invoke-virtual {p0, p2, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->highestPermissionForUid(IILjava/lang/String;)I

    move-result v2

    const/4 v4, 0x1

    if-eq v2, v1, :cond_a2

    .line 1183
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {v5, p2, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1185
    new-instance v5, Landroid/util/SparseIntArray;

    invoke-direct {v5}, Landroid/util/SparseIntArray;-><init>()V

    .line 1186
    invoke-virtual {v5, p2, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1188
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v6

    if-eqz v6, :cond_9f

    .line 1189
    sget-object v6, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-interface {v6, p2}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result v6

    .line 1190
    iget-object v7, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {v7, v6, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1191
    invoke-virtual {v5, v6, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1193
    :cond_9f
    invoke-direct {p0, v5, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendUidsNetworkPermission(Landroid/util/SparseIntArray;Z)V

    .line 1195
    :cond_a2
    invoke-virtual {p0, p2, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->setLocalNetworkPermissions(ILjava/lang/String;)V

    .line 1201
    invoke-direct {p0, p2, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateVpnUid(IZ)V

    .line 1202
    invoke-direct {p0, p2, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateLockdownUid(IZ)V

    .line 1203
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mAllApps:Ljava/util/Set;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1206
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", nPerm=("

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1207
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->permissionToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1208
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->permissionToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1206
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V
    :try_end_e2
    .catchall {:try_start_7 .. :try_end_e2} :catchall_46

    .line 1209
    monitor-exit p0

    return-void

    :goto_e4
    :try_start_e4
    monitor-exit p0
    :try_end_e5
    .catchall {:try_start_e4 .. :try_end_e5} :catchall_46

    throw p1
.end method

.method public declared-synchronized onPackageRemoved(Ljava/lang/String;I)V
    .registers 9

    const-string p1, "Package remove: uid="

    const-string v0, "Package remove: uid="

    const-string v1, "Package remove: uid="

    monitor-enter p0

    .line 1234
    :try_start_7
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->ensureRunningOnHandlerThread()V

    .line 1235
    invoke-static {p2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v2

    .line 1237
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isUidMigrationEnabled()Z

    move-result v3

    if-eqz v3, :cond_49

    .line 1238
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isPermissionPropagationEnabled()Z

    move-result v0

    if-nez v0, :cond_70

    .line 1239
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateUidTrafficPermission(I)V

    .line 1240
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getUidPackagePermissions(I)I

    move-result v0

    .line 1241
    invoke-virtual {p0, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendPackagePermissionsForUid(II)V

    .line 1243
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", tPerm="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1244
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->permissionToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1243
    invoke-virtual {v3, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    goto :goto_70

    :catchall_46
    move-exception p1

    goto/16 :goto_128

    .line 1248
    :cond_49
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateAppIdTrafficPermission(I)V

    .line 1250
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->getAppIdTrafficPermission(I)I

    move-result v1

    .line 1251
    invoke-virtual {p0, v2, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendPackagePermissionsForAppId(II)V

    .line 1253
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", tPerm="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1254
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->permissionToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1253
    invoke-virtual {v3, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 1257
    :cond_70
    :goto_70
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_94

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isPermissionPropagationEnabled()Z

    move-result v0

    if-nez v0, :cond_94

    .line 1258
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v0, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removeUidFromLocalNetBlockMap(I)V

    .line 1259
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v0

    if-eqz v0, :cond_94

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    .line 1260
    invoke-interface {v1, p2}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result v1

    .line 1259
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removeUidFromLocalNetBlockMap(I)V

    :cond_94
    const/4 v0, 0x0

    .line 1267
    invoke-direct {p0, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateVpnUid(IZ)V

    .line 1268
    invoke-direct {p0, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateLockdownUid(IZ)V

    .line 1270
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v1, p2}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_ac

    .line 1271
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mAllApps:Ljava/util/Set;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1274
    :cond_ac
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p2, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    .line 1275
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->highestUidNetworkPermission(I)I

    move-result v2

    .line 1278
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", nPerm=("

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1279
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->permissionToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1280
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->permissionToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1278
    invoke-virtual {v3, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    if-eq v2, v1, :cond_126

    .line 1283
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    .line 1285
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v1

    const/4 v3, -0x1

    if-eqz v1, :cond_f9

    .line 1286
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-interface {v1, p2}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result v1
    :try_end_f8
    .catchall {:try_start_7 .. :try_end_f8} :catchall_46

    goto :goto_fa

    :cond_f9
    move v1, v3

    .line 1297
    :goto_fa
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    const/4 v5, 0x1

    if-nez v2, :cond_113

    .line 1289
    :try_start_ff
    invoke-virtual {v4, p2}, Landroid/util/SparseIntArray;->delete(I)V

    .line 1290
    invoke-virtual {p1, p2, v5}, Landroid/util/SparseIntArray;->put(II)V

    if-eq v1, v3, :cond_10f

    .line 1292
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {p2, v1}, Landroid/util/SparseIntArray;->delete(I)V

    .line 1293
    invoke-virtual {p1, v1, v5}, Landroid/util/SparseIntArray;->put(II)V

    .line 1295
    :cond_10f
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendUidsNetworkPermission(Landroid/util/SparseIntArray;Z)V

    goto :goto_126

    .line 1297
    :cond_113
    invoke-virtual {v4, p2, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1298
    invoke-virtual {p1, p2, v2}, Landroid/util/SparseIntArray;->put(II)V

    if-eq v1, v3, :cond_123

    .line 1300
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {p2, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1301
    invoke-virtual {p1, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1303
    :cond_123
    invoke-direct {p0, p1, v5}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendUidsNetworkPermission(Landroid/util/SparseIntArray;Z)V
    :try_end_126
    .catchall {:try_start_ff .. :try_end_126} :catchall_46

    .line 1306
    :cond_126
    :goto_126
    monitor-exit p0

    return-void

    :goto_128
    :try_start_128
    monitor-exit p0
    :try_end_129
    .catchall {:try_start_128 .. :try_end_129} :catchall_46

    throw p1
.end method

.method public declared-synchronized onUserAddedWithInstalledPackageList(Landroid/os/UserHandle;Ljava/util/List;)V
    .registers 8

    const-string v0, "New user("

    const-string v1, "New user("

    const-string v2, "New user("

    monitor-enter p0

    .line 861
    :try_start_7
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->ensureRunningOnHandlerThread()V

    .line 862
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsers:Ljava/util/Set;

    invoke-interface {v3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 865
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateAllApps(Ljava/util/List;)V

    .line 868
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->makeUidsNetworkPerm(Ljava/util/List;)Landroid/util/SparseIntArray;

    move-result-object v3

    .line 869
    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateUidsNetworkPermission(Landroid/util/SparseIntArray;)V

    .line 871
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isUidMigrationEnabled()Z

    move-result v4

    if-eqz v4, :cond_82

    .line 872
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isPermissionPropagationEnabled()Z

    move-result v0

    if-eqz v0, :cond_49

    .line 874
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") added: nPerm uids="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    goto :goto_ba

    :catchall_47
    move-exception p1

    goto :goto_bc

    :cond_49
    const/4 v0, 0x1

    .line 878
    invoke-static {p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->makeAppsTrafficPerm(Ljava/util/List;Z)Landroid/util/SparseIntArray;

    move-result-object p2

    .line 880
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersUidsTrafficPermissions:Ljava/util/Map;

    invoke-interface {v2, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 882
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersUidsTrafficPermissions:Ljava/util/Map;

    invoke-direct {p0, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->makeTrafficPermForAllUsers(Ljava/util/Map;Z)Landroid/util/SparseIntArray;

    move-result-object p2

    .line 884
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendUidsTrafficPermission(Landroid/util/SparseIntArray;)V

    .line 887
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") added: networkPerm uids="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", trafficPerm uids="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    goto :goto_ba

    :cond_82
    const/4 v1, 0x0

    .line 892
    invoke-static {p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->makeAppsTrafficPerm(Ljava/util/List;Z)Landroid/util/SparseIntArray;

    move-result-object p2

    .line 894
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersAppIdsTrafficPermissions:Ljava/util/Map;

    invoke-interface {v2, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 896
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersAppIdsTrafficPermissions:Ljava/util/Map;

    invoke-direct {p0, v2, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->makeTrafficPermForAllUsers(Ljava/util/Map;Z)Landroid/util/SparseIntArray;

    move-result-object v1

    .line 898
    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendAppIdsTrafficPermission(Landroid/util/SparseIntArray;)V

    .line 901
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") added: nPerm uids="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", tPerm appIds="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V
    :try_end_ba
    .catchall {:try_start_7 .. :try_end_ba} :catchall_47

    .line 905
    :goto_ba
    monitor-exit p0

    return-void

    :goto_bc
    :try_start_bc
    monitor-exit p0
    :try_end_bd
    .catchall {:try_start_bc .. :try_end_bd} :catchall_47

    throw p1
.end method

.method public declared-synchronized onUserRemoved(Landroid/os/UserHandle;)V
    .registers 9

    monitor-enter p0

    .line 913
    :try_start_1
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->ensureRunningOnHandlerThread()V

    .line 914
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsers:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 917
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 918
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clone()Landroid/util/SparseIntArray;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 919
    :goto_16
    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_61

    .line 920
    invoke-virtual {v1, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 921
    invoke-static {v4}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5e

    .line 922
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidToNetworkPerm:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseIntArray;->delete(I)V

    .line 923
    invoke-direct {p0, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->shouldEnforceLocalNetRestrictions(I)Z

    move-result v5

    if-eqz v5, :cond_57

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    .line 924
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isPermissionPropagationEnabled()Z

    move-result v5

    if-nez v5, :cond_57

    .line 925
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v5, v4}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removeUidFromLocalNetBlockMap(I)V

    .line 926
    invoke-static {v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v5

    if-eqz v5, :cond_57

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    sget-object v6, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    .line 927
    invoke-interface {v6, v4}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result v6

    .line 926
    invoke-virtual {v5, v6}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removeUidFromLocalNetBlockMap(I)V

    goto :goto_57

    :catchall_54
    move-exception p1

    goto/16 :goto_16d

    .line 929
    :cond_57
    :goto_57
    invoke-virtual {v1, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    invoke-virtual {v0, v4, v5}, Landroid/util/SparseIntArray;->put(II)V

    :cond_5e
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 932
    :cond_61
    invoke-direct {p0, v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendUidsNetworkPermission(Landroid/util/SparseIntArray;Z)V

    .line 934
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isUidMigrationEnabled()Z

    move-result v1

    const/4 v3, -0x1

    if-eqz v1, :cond_100

    .line 935
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isPermissionPropagationEnabled()Z

    move-result v1

    if-eqz v1, :cond_99

    .line 937
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "User("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") removed: nPerm uids="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    goto/16 :goto_16b

    .line 941
    :cond_99
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersUidsTrafficPermissions:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseIntArray;

    .line 943
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersUidsTrafficPermissions:Ljava/util/Map;

    const/4 v5, 0x1

    invoke-direct {p0, v4, v5}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->makeTrafficPermForAllUsers(Ljava/util/Map;Z)Landroid/util/SparseIntArray;

    move-result-object v4

    if-nez v1, :cond_c2

    .line 947
    const-string v0, "PermissionMonitor"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUserRemoved: Receive unknown user="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c0
    .catchall {:try_start_1 .. :try_end_c0} :catchall_54

    .line 948
    monitor-exit p0

    return-void

    .line 953
    :cond_c2
    :goto_c2
    :try_start_c2
    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v5

    if-ge v2, v5, :cond_d2

    .line 954
    invoke-virtual {v1, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v5

    .line 955
    invoke-virtual {v4, v5, v3}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_c2

    .line 957
    :cond_d2
    invoke-virtual {p0, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendUidsTrafficPermission(Landroid/util/SparseIntArray;)V

    .line 960
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "User("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") removed: nPerm uids="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", tPerm uids="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    goto :goto_16b

    .line 965
    :cond_100
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersAppIdsTrafficPermissions:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseIntArray;

    .line 967
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUsersAppIdsTrafficPermissions:Ljava/util/Map;

    invoke-direct {p0, v4, v2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->makeTrafficPermForAllUsers(Ljava/util/Map;Z)Landroid/util/SparseIntArray;

    move-result-object v4

    if-nez v1, :cond_128

    .line 971
    const-string v0, "PermissionMonitor"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUserRemoved: Receive unknown user="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_126
    .catchall {:try_start_c2 .. :try_end_126} :catchall_54

    .line 972
    monitor-exit p0

    return-void

    .line 977
    :cond_128
    :goto_128
    :try_start_128
    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v5

    if-ge v2, v5, :cond_13e

    .line 978
    invoke-virtual {v1, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v5

    .line 980
    invoke-virtual {v4, v5}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v6

    if-gez v6, :cond_13b

    .line 981
    invoke-virtual {v4, v5, v3}, Landroid/util/SparseIntArray;->put(II)V

    :cond_13b
    add-int/lit8 v2, v2, 0x1

    goto :goto_128

    .line 984
    :cond_13e
    invoke-virtual {p0, v4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendAppIdsTrafficPermission(Landroid/util/SparseIntArray;)V

    .line 987
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionUpdateLogs:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "User("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") removed: nPerm uids="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", tPerm appIds="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V
    :try_end_16b
    .catchall {:try_start_128 .. :try_end_16b} :catchall_54

    .line 990
    :goto_16b
    monitor-exit p0

    return-void

    :goto_16d
    :try_start_16d
    monitor-exit p0
    :try_end_16e
    .catchall {:try_start_16d .. :try_end_16e} :catchall_54

    throw p1
.end method

.method public declared-synchronized onVpnUidRangesAdded(Ljava/lang/String;Ljava/util/Set;ILjava/util/Set;)V
    .registers 6

    monitor-enter p0

    .line 1361
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mAllApps:Ljava/util/Set;

    invoke-direct {p0, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->intersectUids(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    .line 1362
    invoke-direct {p0, v0, p3, p4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->removeBypassingUids(Ljava/util/Set;ILjava/util/Set;)V

    const/4 p3, 0x1

    .line 1363
    invoke-direct {p0, p1, v0, p3}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateVpnUidsInterfaceRules(Ljava/lang/String;Ljava/util/Set;Z)V

    .line 1364
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnInterfaceUidRanges:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p3
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_22

    .line 1367
    iget-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnInterfaceUidRanges:Ljava/util/Map;

    if-eqz p3, :cond_24

    .line 1365
    :try_start_18
    invoke-interface {p4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_2c

    :catchall_22
    move-exception p1

    goto :goto_2e

    .line 1367
    :cond_24
    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {p4, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2c
    .catchall {:try_start_18 .. :try_end_2c} :catchall_22

    .line 1369
    :goto_2c
    monitor-exit p0

    return-void

    :goto_2e
    :try_start_2e
    monitor-exit p0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_22

    throw p1
.end method

.method public declared-synchronized onVpnUidRangesRemoved(Ljava/lang/String;Ljava/util/Set;ILjava/util/Set;)V
    .registers 7

    const-string v0, "Attempt to remove unknown vpn uid Range iface = "

    monitor-enter p0

    .line 1383
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mAllApps:Ljava/util/Set;

    invoke-direct {p0, p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->intersectUids(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 1384
    invoke-direct {p0, v1, p3, p4}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->removeBypassingUids(Ljava/util/Set;ILjava/util/Set;)V

    const/4 p3, 0x0

    .line 1385
    invoke-direct {p0, p1, v1, p3}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateVpnUidsInterfaceRules(Ljava/lang/String;Ljava/util/Set;Z)V

    .line 1386
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnInterfaceUidRanges:Ljava/util/Map;

    const/4 p4, 0x0

    invoke-interface {p3, p1, p4}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Set;

    if-nez p3, :cond_2e

    .line 1388
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->loge(Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_2c

    .line 1389
    monitor-exit p0

    return-void

    :catchall_2c
    move-exception p1

    goto :goto_3e

    .line 1391
    :cond_2e
    :try_start_2e
    invoke-interface {p3, p2}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 1392
    invoke-interface {p3}, Ljava/util/Set;->size()I

    move-result p2

    if-nez p2, :cond_3c

    .line 1393
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnInterfaceUidRanges:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3c
    .catchall {:try_start_2e .. :try_end_3c} :catchall_2c

    .line 1395
    :cond_3c
    monitor-exit p0

    return-void

    :goto_3e
    :try_start_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_2c

    throw p1
.end method

.method sendAppIdsTrafficPermission(Landroid/util/SparseIntArray;)V
    .registers 15

    .line 1583
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->ensureRunningOnHandlerThread()V

    .line 1584
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1585
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1586
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1587
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1588
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    move v6, v5

    .line 1589
    :goto_1e
    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result v7

    const-string v8, "PermissionMonitor"

    const/16 v9, 0xc

    const/16 v10, 0x8

    const/4 v11, 0x4

    const/4 v12, -0x1

    if-ge v6, v7, :cond_96

    .line 1590
    invoke-virtual {p1, v6}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v7

    if-eq v7, v12, :cond_88

    if-eqz v7, :cond_7c

    if-eq v7, v11, :cond_70

    if-eq v7, v10, :cond_64

    if-eq v7, v9, :cond_58

    .line 1608
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "unknown permission type: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "for uid: "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1609
    invoke-virtual {p1, v6}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1608
    invoke-static {v8, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_93

    .line 1593
    :cond_58
    invoke-virtual {p1, v6}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_93

    .line 1599
    :cond_64
    invoke-virtual {p1, v6}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_93

    .line 1596
    :cond_70
    invoke-virtual {p1, v6}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_93

    .line 1602
    :cond_7c
    invoke-virtual {p1, v6}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_93

    .line 1605
    :cond_88
    invoke-virtual {p1, v6}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_93
    add-int/lit8 v6, v6, 0x1

    goto :goto_1e

    .line 1614
    :cond_96
    :try_start_96
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-eqz p1, :cond_a8

    .line 1615
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    .line 1617
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v0

    .line 1615
    invoke-virtual {p1, v9, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->setNetPermForUids(I[I)V

    goto :goto_a8

    :catch_a6
    move-exception p0

    goto :goto_e5

    .line 1619
    :cond_a8
    :goto_a8
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-eqz p1, :cond_b7

    .line 1620
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    .line 1621
    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v0

    .line 1620
    invoke-virtual {p1, v11, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->setNetPermForUids(I[I)V

    .line 1623
    :cond_b7
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-eqz p1, :cond_c6

    .line 1624
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    .line 1625
    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v0

    .line 1624
    invoke-virtual {p1, v10, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->setNetPermForUids(I[I)V

    .line 1627
    :cond_c6
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-eqz p1, :cond_d5

    .line 1628
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    .line 1629
    invoke-static {v3}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v0

    .line 1628
    invoke-virtual {p1, v5, v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->setNetPermForUids(I[I)V

    .line 1631
    :cond_d5
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-eqz p1, :cond_e4

    .line 1632
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    .line 1633
    invoke-static {v4}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p1

    .line 1632
    invoke-virtual {p0, v12, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->setNetPermForUids(I[I)V
    :try_end_e4
    .catch Landroid/os/RemoteException; {:try_start_96 .. :try_end_e4} :catch_a6
    .catch Landroid/os/ServiceSpecificException; {:try_start_96 .. :try_end_e4} :catch_a6

    :cond_e4
    return-void

    .line 1636
    :goto_e5
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Pass appId list of special permission failed."

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method sendPackagePermissionsForAppId(II)V
    .registers 5

    .line 1549
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 1550
    invoke-virtual {v0, p1, p2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1551
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 1552
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-interface {v1, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result p1

    .line 1553
    invoke-virtual {v0, p1, p2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1555
    :cond_17
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendAppIdsTrafficPermission(Landroid/util/SparseIntArray;)V

    return-void
.end method

.method sendPackagePermissionsForUid(II)V
    .registers 5

    .line 1531
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->ensureRunningOnHandlerThread()V

    .line 1532
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 1533
    invoke-virtual {v0, p1, p2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1534
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 1535
    sget-object v1, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-interface {v1, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result p1

    .line 1536
    invoke-virtual {v0, p1, p2}, Landroid/util/SparseIntArray;->put(II)V

    .line 1538
    :cond_1a
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sendUidsTrafficPermission(Landroid/util/SparseIntArray;)V

    return-void
.end method

.method sendUidsTrafficPermission(Landroid/util/SparseIntArray;)V
    .registers 3

    .line 1567
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->ensureRunningOnHandlerThread()V

    .line 1569
    :try_start_3
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->setPermListForUids(Landroid/util/SparseIntArray;)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_9
    .catch Landroid/os/ServiceSpecificException; {:try_start_3 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p0

    .line 1571
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Send uid traffic permission failed."

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PermissionMonitor"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method setLocalNetworkPermissions(ILjava/lang/String;)V
    .registers 5

    .line 486
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->shouldEnforceLocalNetRestrictions(I)Z

    move-result v0

    if-eqz v0, :cond_53

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    .line 487
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->isPermissionPropagationEnabled()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_53

    .line 491
    :cond_f
    new-instance v0, Landroid/content/AttributionSource$Builder;

    invoke-direct {v0, p1}, Landroid/content/AttributionSource$Builder;-><init>(I)V

    .line 492
    invoke-virtual {v0, p2}, Landroid/content/AttributionSource$Builder;->setPackageName(Ljava/lang/String;)Landroid/content/AttributionSource$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/AttributionSource$Builder;->build()Landroid/content/AttributionSource;

    move-result-object p2

    .line 493
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->isAccessLocalNetworkPermissionEnabled()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 494
    const-string v0, "android.permission.ACCESS_LOCAL_NETWORK"

    goto :goto_29

    .line 495
    :cond_27
    const-string v0, "android.permission.NEARBY_WIFI_DEVICES"

    .line 496
    :goto_29
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mPermissionManager:Landroid/permission/PermissionManager;

    invoke-virtual {v1, v0, p2}, Landroid/permission/PermissionManager;->checkPermissionForPreflight(Ljava/lang/String;Landroid/content/AttributionSource;)I

    move-result v0

    .line 501
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    if-nez v0, :cond_3b

    .line 499
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getUid()I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->removeUidFromLocalNetBlockMap(I)V

    goto :goto_42

    .line 501
    :cond_3b
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getUid()I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->addUidToLocalNetBlockMap(I)V

    .line 503
    :goto_42
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasSdkSandbox(I)Z

    move-result p2

    if-eqz p2, :cond_53

    .line 505
    sget-object p2, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->sProcessShim:Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;

    invoke-interface {p2, p1}, Landroid/net/connectivity/com/android/networkstack/apishim/common/ProcessShim;->toSdkSandboxUid(I)I

    move-result p1

    .line 506
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mBpfNetMaps:Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->addUidToLocalNetBlockMap(I)V

    :cond_53
    :goto_53
    return-void
.end method

.method declared-synchronized updateUidsAllowedOnRestrictedNetworks(Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 739
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidsAllowedOnRestrictedNetworks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 740
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUidsAllowedOnRestrictedNetworks:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    .line 741
    monitor-exit p0

    return-void

    :catchall_d
    move-exception p1

    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw p1
.end method

.method public declared-synchronized updateVpnLockdownUidRanges(Z[Landroid/net/UidRange;)V
    .registers 9

    monitor-enter p0

    .line 1409
    :try_start_1
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1411
    array-length v1, p2

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_29

    aget-object v3, p2, v2
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_1a

    .line 1421
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnLockdownUidRanges:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;

    if-eqz p1, :cond_1c

    .line 1415
    :try_start_10
    invoke-virtual {v4, v3}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;->add(Ljava/lang/Object;)I

    move-result v4

    if-nez v4, :cond_26

    .line 1416
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_26

    :catchall_1a
    move-exception p1

    goto :goto_5d

    .line 1421
    :cond_1c
    invoke-virtual {v4, v3}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;->remove(Ljava/lang/Object;)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_26

    .line 1422
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_26
    :goto_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 1430
    :cond_29
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mAllApps:Ljava/util/Set;

    invoke-direct {p0, v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->intersectUids(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p2

    .line 1439
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_33
    :goto_33
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1440
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->hasRestrictedNetworksPermission(I)Z

    move-result v1

    if-nez v1, :cond_33

    if-nez p1, :cond_57

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mVpnLockdownUidRanges:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;

    .line 1441
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$MultiSet;->getSet()Ljava/util/Set;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/net/UidRange;->containsUid(Ljava/util/Collection;I)Z

    move-result v1

    if-nez v1, :cond_33

    .line 1442
    :cond_57
    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->updateLockdownUidRule(IZ)V
    :try_end_5a
    .catchall {:try_start_10 .. :try_end_5a} :catchall_1a

    goto :goto_33

    .line 1445
    :cond_5b
    monitor-exit p0

    return-void

    :goto_5d
    :try_start_5d
    monitor-exit p0
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_1a

    throw p1
.end method

.method public useBroadcastReceiveHelper()Z
    .registers 1

    .line 734
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->mUseBroadcastReceiveHelper:Z

    return p0
.end method
