.class public Lcom/android/server/wifi/aware/WifiAwareServiceImpl;
.super Landroid/net/wifi/aware/IWifiAwareManager$Stub;
.source "WifiAwareServiceImpl.java"


# instance fields
.field private final mBuildProperties:Lcom/android/server/wifi/BuildProperties;

.field private final mContext:Landroid/content/Context;

.field private final mDeathRecipientsByClientId:Landroid/util/SparseArray;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mHandler:Lcom/android/server/wifi/RunnerHandler;

.field private final mLock:Ljava/lang/Object;

.field private mNextClientId:I

.field private mShellCommand:Lcom/android/server/wifi/aware/WifiAwareShellCommand;

.field private mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

.field private final mUidByClientId:Landroid/util/SparseIntArray;

.field private mVerboseHalLoggingEnabled:Z

.field private mVerboseLoggingEnabled:Z

.field private mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

.field private mWifiAwareNativeCallback:Lcom/android/server/wifi/aware/WifiAwareNativeCallback;

.field private mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

.field private mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public static synthetic $r8$lambda$7LsZgM4rhtXAPDJui3PO-ClK3UU(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->lambda$startLate$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$C_cvaAAkPW1BFSPwfDjnK3nf-_s(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)Landroid/net/wifi/aware/AwareResources;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->lambda$getAvailableAwareResources$3()Landroid/net/wifi/aware/AwareResources;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Roqg_ISbOPvMclZYC3Gn92jdnw4(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->lambda$start$0(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ycFDXfogN_pkKjVqmwwx2vNnW78(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;Landroid/os/HandlerThread;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/WifiLockManager;Lcom/android/server/wifi/WifiSettingsConfigStore;)V
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p8}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->lambda$start$1(Landroid/os/HandlerThread;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/WifiLockManager;Lcom/android/server/wifi/WifiSettingsConfigStore;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmDeathRecipientsByClientId(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mDeathRecipientsByClientId:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateManager(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)Lcom/android/server/wifi/aware/WifiAwareStateManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUidByClientId(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)Landroid/util/SparseIntArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mUidByClientId:Landroid/util/SparseIntArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 104
    invoke-direct {p0}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;-><init>()V

    const/4 v0, 0x0

    .line 84
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    .line 85
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseHalLoggingEnabled:Z

    .line 95
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mLock:Ljava/lang/Object;

    .line 96
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mDeathRecipientsByClientId:Landroid/util/SparseArray;

    const/4 v0, 0x1

    .line 98
    iput v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mNextClientId:I

    .line 99
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mUidByClientId:Landroid/util/SparseIntArray;

    .line 105
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    .line 106
    new-instance p1, Lcom/android/server/wifi/SystemBuildProperties;

    invoke-direct {p1}, Lcom/android/server/wifi/SystemBuildProperties;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    .line 107
    new-instance p1, Lcom/android/server/wifi/FrameworkFacade;

    invoke-direct {p1}, Lcom/android/server/wifi/FrameworkFacade;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    return-void
.end method

.method private checkNetworkStackPermission()Z
    .registers 2

    .line 911
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.NETWORK_STACK"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private enableVerboseLogging(Z)V
    .registers 4

    .line 155
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseHalLoggingEnabled:Z

    .line 156
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->updateVerboseLoggingEnabled()V

    if-nez p1, :cond_18

    .line 157
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const/high16 v0, 0x7f020000

    .line 158
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_16

    goto :goto_18

    :cond_16
    const/4 p1, 0x0

    goto :goto_19

    :cond_18
    :goto_18
    const/4 p1, 0x1

    .line 159
    :goto_19
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {v0, v1, v1, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->enableVerboseLogging(ZZZ)V

    .line 160
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiAwareNativeCallback:Lcom/android/server/wifi/aware/WifiAwareNativeCallback;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/aware/WifiAwareNativeCallback;->enableVerboseLogging(Z)V

    .line 161
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {v0, v1, v1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->enableVerboseLogging(ZZ)V

    .line 163
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->enableVerboseLogging(ZZ)V

    .line 164
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/RunnerHandler;->enableVerboseLogging(Z)V

    return-void
.end method

.method private enforceAccessPermission()V
    .registers 3

    .line 887
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.ACCESS_WIFI_STATE"

    const-string v1, "WifiAwareService"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceChangePermission()V
    .registers 3

    .line 891
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.CHANGE_WIFI_STATE"

    const-string v1, "WifiAwareService"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceClientValidity(II)V
    .registers 6

    .line 877
    const-string v0, "Attempting to use invalid uid+clientId mapping: uid="

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 878
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mUidByClientId:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v2

    if-ltz v2, :cond_19

    .line 879
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mUidByClientId:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v2}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result p0

    if-ne p0, p1, :cond_19

    .line 883
    monitor-exit v1

    return-void

    :catchall_17
    move-exception p0

    goto :goto_33

    .line 880
    :cond_19
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", clientId="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 883
    :goto_33
    monitor-exit v1
    :try_end_34
    .catchall {:try_start_5 .. :try_end_34} :catchall_17

    throw p0
.end method

.method private enforceNearbyOrLocationPermission(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/String;)V
    .registers 8

    .line 896
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    const/16 v1, 0x21

    invoke-virtual {v0, p1, v1, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isTargetSdkLessThan(Ljava/lang/String;II)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_20

    .line 901
    :cond_11
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    const-string p1, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    invoke-virtual {p4, p1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/AttributionSource;

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2, p5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enforceNearbyDevicesPermission(Landroid/content/AttributionSource;ZLjava/lang/String;)V

    return-void

    .line 899
    :cond_20
    :goto_20
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enforceLocationPermission(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private enforceNetworkStackPermission()V
    .registers 3

    .line 907
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.NETWORK_STACK"

    const-string v1, "WifiAwareService"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$getAvailableAwareResources$3()Landroid/net/wifi/aware/AwareResources;
    .registers 1

    .line 202
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getAvailableAwareResources()Landroid/net/wifi/aware/AwareResources;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$start$0(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V
    .registers 3

    .line 148
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enableVerboseLogging(Z)V

    return-void
.end method

.method private synthetic lambda$start$1(Landroid/os/HandlerThread;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/WifiLockManager;Lcom/android/server/wifi/WifiSettingsConfigStore;)V
    .registers 20

    move-object/from16 v0, p8

    .line 142
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    new-instance v7, Lcom/android/server/wifi/Clock;

    invoke-direct {v7}, Lcom/android/server/wifi/Clock;-><init>()V

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    invoke-virtual/range {v1 .. v10}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->start(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/WifiLockManager;)V

    .line 146
    sget-object p1, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_AWARE_VERBOSE_LOGGING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    new-instance p2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)V

    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/WifiSettingsConfigStore;->registerChangeListener(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;Landroid/os/Handler;)V

    .line 150
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enableVerboseLogging(Z)V

    return-void
.end method

.method private synthetic lambda$startLate$2()V
    .registers 1

    .line 173
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->startLate()V

    return-void
.end method

.method private updateVerboseLoggingEnabled()V
    .registers 4

    .line 177
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05008a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 179
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/FrameworkFacade;->isVerboseLoggingAlwaysOn(ILcom/android/server/wifi/BuildProperties;)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseHalLoggingEnabled:Z

    if-eqz v0, :cond_1c

    goto :goto_1e

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1f

    :cond_1e
    :goto_1e
    const/4 v0, 0x1

    :goto_1f
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    return-void
.end method


# virtual methods
.method public connect(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZLandroid/os/Bundle;Z)V
    .registers 20

    move/from16 v8, p6

    .line 315
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 316
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 318
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v7

    .line 319
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v7, p2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    if-eqz p4, :cond_10e

    if-eqz p1, :cond_108

    if-eqz p7, :cond_102

    if-eqz v8, :cond_27

    .line 334
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v3

    const-string v5, "Wifi Aware attach"

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object/from16 v4, p7

    .line 333
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceNearbyOrLocationPermission(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/String;)V

    :cond_27
    if-eqz p8, :cond_38

    .line 336
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v7}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result v1

    if-eqz v1, :cond_32

    goto :goto_38

    .line 337
    :cond_32
    const-string v0, "Enable Wifi Aware for offloading requireOVERRIDE_WIFI_CONFIG permission"

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline4;->m(Ljava/lang/String;)V

    return-void

    :cond_38
    :goto_38
    if-eqz p5, :cond_6b

    .line 342
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->checkNetworkStackPermission()Z

    move-result v1

    .line 343
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 344
    invoke-virtual {v2, v7}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v2

    if-nez v1, :cond_4f

    if-eqz v2, :cond_49

    goto :goto_4f

    .line 346
    :cond_49
    const-string v0, "Insufficient permission to include a ConfigRequest"

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline4;->m(Ljava/lang/String;)V

    return-void

    :cond_4f
    :goto_4f
    if-nez v1, :cond_68

    .line 352
    new-instance v1, Landroid/net/wifi/aware/ConfigRequest$Builder;

    invoke-direct {v1}, Landroid/net/wifi/aware/ConfigRequest$Builder;-><init>()V

    .line 353
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v2

    if-eqz v2, :cond_63

    .line 354
    invoke-virtual/range {p5 .. p5}, Landroid/net/wifi/aware/ConfigRequest;->getVendorData()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/wifi/aware/ConfigRequest$Builder;->setVendorData(Ljava/util/List;)Landroid/net/wifi/aware/ConfigRequest$Builder;

    .line 356
    :cond_63
    invoke-virtual {v1}, Landroid/net/wifi/aware/ConfigRequest$Builder;->build()Landroid/net/wifi/aware/ConfigRequest;

    move-result-object v1

    goto :goto_74

    :cond_68
    move-object/from16 v1, p5

    goto :goto_74

    .line 359
    :cond_6b
    new-instance v1, Landroid/net/wifi/aware/ConfigRequest$Builder;

    invoke-direct {v1}, Landroid/net/wifi/aware/ConfigRequest$Builder;-><init>()V

    invoke-virtual {v1}, Landroid/net/wifi/aware/ConfigRequest$Builder;->build()Landroid/net/wifi/aware/ConfigRequest;

    move-result-object v1

    .line 361
    :goto_74
    invoke-virtual {v1}, Landroid/net/wifi/aware/ConfigRequest;->validate()V

    .line 364
    invoke-static {}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->getCallingPid()I

    move-result v3

    .line 367
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 368
    :try_start_7e
    iget v4, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mNextClientId:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mNextClientId:I

    .line 369
    monitor-exit v2
    :try_end_85
    .catchall {:try_start_7e .. :try_end_85} :catchall_ff

    .line 371
    iget-boolean v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_b4

    .line 372
    const-string v2, "WifiAwareService"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "connect: uid="

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", clientId="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ", configRequest="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, ", notifyOnIdentityChanged="

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    :cond_b4
    new-instance v2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;

    invoke-direct {v2, p0, v4, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$1;-><init>(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;ILandroid/os/IBinder;)V

    const/4 v5, 0x0

    .line 392
    :try_start_ba
    invoke-interface {p1, v2, v5}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_bd
    .catch Landroid/os/RemoteException; {:try_start_ba .. :try_end_bd} :catch_de

    .line 403
    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 404
    :try_start_c0
    iget-object v6, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mDeathRecipientsByClientId:Landroid/util/SparseArray;

    invoke-virtual {v6, v4, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 405
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mUidByClientId:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v4, v7}, Landroid/util/SparseIntArray;->put(II)V

    .line 406
    monitor-exit v5
    :try_end_cb
    .catchall {:try_start_c0 .. :try_end_cb} :catchall_db

    .line 408
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v9, p7

    move/from16 v10, p8

    move v2, v7

    move-object v7, v1

    move v1, v4

    move-object v4, p2

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->connect(IIILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZLandroid/os/Bundle;Z)V

    return-void

    :catchall_db
    move-exception v0

    .line 406
    :try_start_dc
    monitor-exit v5
    :try_end_dd
    .catchall {:try_start_dc .. :try_end_dd} :catchall_db

    throw v0

    :catch_de
    move-exception v0

    .line 394
    const-string v1, "WifiAwareService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error on linkToDeath - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 396
    :try_start_f3
    invoke-interface {p4, v0}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onConnectFail(I)V
    :try_end_f6
    .catch Landroid/os/RemoteException; {:try_start_f3 .. :try_end_f6} :catch_f7

    goto :goto_fe

    .line 398
    :catch_f7
    const-string v0, "WifiAwareService"

    const-string v1, "Error on onConnectFail()"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_fe
    return-void

    :catchall_ff
    move-exception v0

    .line 369
    :try_start_100
    monitor-exit v2
    :try_end_101
    .catchall {:try_start_100 .. :try_end_101} :catchall_ff

    throw v0

    .line 329
    :cond_102
    const-string v0, "extras bundle must not be null"

    invoke-static {v0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 325
    :cond_108
    const-string v0, "Binder must not be null"

    invoke-static {v0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 322
    :cond_10e
    const-string v0, "Callback must not be null"

    invoke-static {v0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public disconnect(ILandroid/os/IBinder;)V
    .registers 7

    .line 414
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 415
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 417
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 418
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 419
    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_2c

    .line 420
    const-string v1, "WifiAwareService"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "disconnect: uid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", clientId="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2c
    if-eqz p2, :cond_55

    .line 427
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 428
    :try_start_31
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mDeathRecipientsByClientId:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder$DeathRecipient;

    if-eqz v1, :cond_47

    const/4 v2, 0x0

    .line 430
    invoke-interface {p2, v1, v2}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 431
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mDeathRecipientsByClientId:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->delete(I)V

    goto :goto_47

    :catchall_45
    move-exception p0

    goto :goto_53

    .line 433
    :cond_47
    :goto_47
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mUidByClientId:Landroid/util/SparseIntArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseIntArray;->delete(I)V

    .line 434
    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_31 .. :try_end_4d} :catchall_45

    .line 436
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->disconnect(I)V

    return-void

    .line 434
    :goto_53
    :try_start_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_53 .. :try_end_54} :catchall_45

    throw p0

    .line 424
    :cond_55
    const-string p0, "Binder must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 861
    const-string v0, "  mUidByClientId: "

    const-string v1, "  mDeathRecipientsByClientId: "

    const-string v2, "  mNextClientId: "

    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    const-string v4, "android.permission.DUMP"

    invoke-virtual {v3, v4}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_32

    .line 863
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Permission Denial: can\'t dump WifiAwareService from pid="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 864
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 863
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 867
    :cond_32
    const-string v3, "Wi-Fi Aware Service"

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 868
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 869
    :try_start_3a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mNextClientId:I

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 870
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mDeathRecipientsByClientId:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 871
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mUidByClientId:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 872
    monitor-exit v3
    :try_end_6e
    .catchall {:try_start_3a .. :try_end_6e} :catchall_74

    .line 873
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void

    :catchall_74
    move-exception p0

    .line 872
    :try_start_75
    monitor-exit v3
    :try_end_76
    .catchall {:try_start_75 .. :try_end_76} :catchall_74

    throw p0
.end method

.method public enableInstantCommunicationMode(Ljava/lang/String;Z)V
    .registers 5

    .line 214
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 215
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    const/16 v1, 0x7d0

    if-eq v0, v1, :cond_36

    if-eqz v0, :cond_36

    .line 217
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 218
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, p1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isSystem(Ljava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_36

    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 219
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result p1

    if-nez p1, :cond_36

    .line 220
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "enableInstantCommunicationMode not allowed for uid="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareService"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 224
    :cond_36
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->enableInstantCommunicationMode(Z)V

    return-void
.end method

.method public getAvailableAwareResources()Landroid/net/wifi/aware/AwareResources;
    .registers 4

    .line 200
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 201
    new-instance v0, Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    invoke-direct {v0, v1}, Lcom/android/server/wifi/WifiThreadRunner;-><init>(Landroid/os/Handler;)V

    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)V

    const/4 p0, 0x0

    const-string v2, "WifiAwareService#getAvailableAwareResources"

    .line 202
    invoke-virtual {v0, v1, p0, v2}, Lcom/android/server/wifi/WifiThreadRunner;->call(Ljava/util/function/Supplier;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/aware/AwareResources;

    return-object p0
.end method

.method public getCharacteristics()Landroid/net/wifi/aware/Characteristics;
    .registers 2

    .line 192
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 194
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCapabilities()Lcom/android/server/wifi/aware/Capabilities;

    move-result-object v0

    if-nez v0, :cond_d

    const/4 p0, 0x0

    return-object p0

    .line 195
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCapabilities()Lcom/android/server/wifi/aware/Capabilities;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/Capabilities;->toPublicCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object p0

    return-object p0
.end method

.method public getMasterPreference(ILandroid/os/IBinder;Landroid/net/wifi/IIntegerListener;)V
    .registers 6

    .line 469
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 470
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    if-eqz p2, :cond_3c

    .line 474
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result p2

    if-eqz p2, :cond_36

    .line 479
    iget-boolean p2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz p2, :cond_30

    .line 480
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "getMasterPreference: uid="

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", clientId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WifiAwareService"

    invoke-static {v0, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 482
    :cond_30
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getMasterPreference(ILandroid/net/wifi/IIntegerListener;)V

    return-void

    .line 475
    :cond_36
    const-string p0, "getMasterPreference requires OVERRIDE_WIFI_CONFIG permission"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline4;->m(Ljava/lang/String;)V

    return-void

    .line 472
    :cond_3c
    const-string p0, "Binder must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public getMockableCallingUid()I
    .registers 1

    .line 115
    invoke-static {}, Landroid/net/wifi/aware/IWifiAwareManager$Stub;->getCallingUid()I

    move-result p0

    return p0
.end method

.method public getPairedDevices(Ljava/lang/String;Landroid/net/wifi/IListListener;)V
    .registers 5

    if-eqz p2, :cond_14

    .line 277
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 278
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 279
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 280
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getPairedDevices(Ljava/lang/String;Landroid/net/wifi/IListListener;)V

    return-void

    .line 275
    :cond_14
    const-string p0, "listener should not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 11

    .line 854
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mShellCommand:Lcom/android/server/wifi/aware/WifiAwareShellCommand;

    .line 855
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v1, p0

    move-object v5, p4

    .line 854
    invoke-virtual/range {v0 .. v5}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public handleUserStop(I)V
    .registers 2

    .line 933
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->handleUserStop(I)V

    return-void
.end method

.method public handleUserSwitch(I)V
    .registers 2

    .line 919
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->handleUserSwitch(I)V

    return-void
.end method

.method public handleUserUnlock(I)V
    .registers 2

    .line 926
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->handleUserUnlock(I)V

    return-void
.end method

.method public initiateBootStrappingSetupRequest(IIII[B)V
    .registers 15

    .line 779
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 780
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 781
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object v2

    if-eqz v2, :cond_6e

    .line 785
    invoke-virtual {v2}, Landroid/net/wifi/aware/Characteristics;->isAwarePairingSupported()Z

    move-result v3

    if-eqz v3, :cond_68

    if-eqz p5, :cond_24

    .line 789
    array-length v3, p5

    invoke-virtual {v2}, Landroid/net/wifi/aware/Characteristics;->getMaxServiceSpecificInfoLength()I

    move-result v2

    if-gt v3, v2, :cond_1e

    goto :goto_24

    .line 790
    :cond_1e
    const-string v0, "serviceSpecificInfo length longer than supported by device characteristics"

    invoke-static {v0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 793
    :cond_24
    :goto_24
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v2

    .line 794
    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 795
    iget-boolean v3, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_5a

    .line 796
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "initiateBootStrappingSetupRequest: sessionId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", uid="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", clientId="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", peerId="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "WifiAwareService"

    invoke-static {v5, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 800
    :cond_5a
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v8, p5

    invoke-virtual/range {v0 .. v8}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->initiateBootStrappingSetupRequest(IIIIJ[B[B)V

    return-void

    .line 786
    :cond_68
    const-string v0, "NAN pairing is not supported"

    invoke-static {v0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 783
    :cond_6e
    const-string v0, "NAN characteristics are not available"

    invoke-static {v0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public initiateNanPairingSetupRequest(IIILjava/lang/String;Ljava/lang/String;I)V
    .registers 10

    .line 717
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 718
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 719
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/aware/Characteristics;->isAwarePairingSupported()Z

    move-result v0

    if-eqz v0, :cond_65

    if-eqz p5, :cond_5f

    const/16 v0, 0x10

    if-eq p6, v0, :cond_23

    const/16 v0, 0x20

    if-ne p6, v0, :cond_1d

    goto :goto_23

    .line 729
    :cond_1d
    const-string p0, "initiateNanPairingRequest: cipher suite is invalid"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 732
    :cond_23
    :goto_23
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 733
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 734
    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_59

    .line 735
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "initiateNanPairingRequest: sessionId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", clientId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", peerId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 739
    :cond_59
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual/range {p0 .. p6}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->initiateNanPairingSetupRequest(IIILjava/lang/String;Ljava/lang/String;I)V

    return-void

    .line 724
    :cond_5f
    const-string p0, "initiateNanPairingRequest: invalid pairingDeviceAlias - must be non-null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 720
    :cond_65
    const-string p0, "NAN pairing is not supported"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public isDeviceAttached()Z
    .registers 1

    .line 208
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 209
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isDeviceAttached()Z

    move-result p0

    return p0
.end method

.method public isInstantCommunicationModeEnabled()Z
    .registers 1

    .line 229
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 230
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isInstantCommModeGlobalEnable()Z

    move-result p0

    return p0
.end method

.method public isOpportunisticModeEnabled(Ljava/lang/String;Landroid/net/wifi/IBooleanListener;)V
    .registers 5

    if-eqz p2, :cond_14

    .line 305
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 306
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 307
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 308
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isOpportunistic(Ljava/lang/String;Landroid/net/wifi/IBooleanListener;)V

    return-void

    .line 303
    :cond_14
    const-string p0, "listener should not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public isSetChannelOnDataPathSupported()Z
    .registers 1

    .line 235
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 236
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isSetChannelOnDataPathSupported()Z

    move-result p0

    return p0
.end method

.method public isUsageEnabled()Z
    .registers 1

    .line 185
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 187
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isUsageEnabled()Z

    move-result p0

    return p0
.end method

.method public publish(Ljava/lang/String;Ljava/lang/String;ILandroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;Landroid/os/Bundle;)V
    .registers 15

    .line 505
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 506
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 508
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 509
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 512
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v5

    const-string v7, "Wifi Aware publish"

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, p6

    .line 511
    invoke-direct/range {v2 .. v7}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceNearbyOrLocationPermission(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/String;)V

    if-eqz p5, :cond_90

    if-eqz p4, :cond_8a

    .line 520
    iget-object p0, v2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object p0

    iget-object p1, v2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    .line 521
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string p2, "android.hardware.wifi.rtt"

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    .line 520
    invoke-virtual {p4, p0, p1}, Landroid/net/wifi/aware/PublishConfig;->assertValid(Landroid/net/wifi/aware/Characteristics;Z)V

    .line 523
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p0

    if-eqz p0, :cond_52

    invoke-virtual {p4}, Landroid/net/wifi/aware/PublishConfig;->isSuspendable()Z

    move-result p0

    if-eqz p0, :cond_52

    iget-object p0, v2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 524
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result p0

    if-eqz p0, :cond_4a

    goto :goto_52

    .line 525
    :cond_4a
    const-string p0, "App not allowed to use Aware suspension(uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 529
    :cond_52
    :goto_52
    invoke-direct {v2, v0, p3}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 530
    iget-boolean p0, v2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_84

    .line 531
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "publish: uid="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", clientId="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", publishConfig="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", callback="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareService"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 535
    :cond_84
    iget-object p0, v2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p3, p4, p5}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->publish(ILandroid/net/wifi/aware/PublishConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)V

    return-void

    .line 518
    :cond_8a
    const-string p0, "PublishConfig must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 515
    :cond_90
    const-string p0, "Callback must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public releaseDataPath(III)V
    .registers 6

    .line 703
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 704
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 705
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 706
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 707
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_34

    .line 708
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "releaseDataPath: clientId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 711
    :cond_34
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->releaseDataPathRequest(III)V

    return-void
.end method

.method public removePairedDevice(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 263
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 264
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 265
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 266
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2b

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removePairedDevice: callingPackage="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", alias="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    :cond_2b
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->removePairedDevice(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public requestDataPath(IIILandroid/net/wifi/aware/AwareDataPathRequest;)V
    .registers 7

    .line 671
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 672
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 673
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 674
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 675
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_3c

    .line 676
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "requestDataPath: clientId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", request="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    :cond_3c
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->requestDataPath(IIILandroid/net/wifi/aware/AwareDataPathRequest;)V

    return-void
.end method

.method public requestMacAddresses(I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V
    .registers 4

    .line 663
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceNetworkStackPermission()V

    .line 665
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->requestMacAddresses(I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V

    return-void
.end method

.method public resetPairedDevices(Ljava/lang/String;)V
    .registers 4

    .line 252
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 253
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 254
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 255
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_23

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resetPairedDevices: callingPackage="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    :cond_23
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->resetPairedDevices(Ljava/lang/String;)V

    return-void
.end method

.method public respondToDataPath(IIILandroid/net/wifi/aware/AwareDataPathRequest;Z)V
    .registers 8

    .line 687
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 688
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 689
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 690
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 691
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_44

    .line 692
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "requestDatapath: clientId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", request="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", accept="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 698
    :cond_44
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->respondToDataPathRequest(IIILandroid/net/wifi/aware/AwareDataPathRequest;Z)V

    return-void
.end method

.method public responseNanPairingSetupRequest(IIIILjava/lang/String;Ljava/lang/String;ZI)V
    .registers 12

    .line 747
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 748
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 749
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/aware/Characteristics;->isAwarePairingSupported()Z

    move-result v0

    if-eqz v0, :cond_67

    if-eqz p7, :cond_2b

    if-eqz p6, :cond_25

    const/16 v0, 0x10

    if-eq p8, v0, :cond_2b

    const/16 v0, 0x20

    if-ne p8, v0, :cond_1f

    goto :goto_2b

    .line 761
    :cond_1f
    const-string p0, "responseNanPairingSetupRequest: cipher suite is invalid"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 755
    :cond_25
    const-string p0, "responseNanPairingSetupRequest: invalid pairingDeviceAlias - must be non-null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 765
    :cond_2b
    :goto_2b
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 766
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 767
    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_61

    .line 768
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "responsePairingRequest: sessionId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", clientId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", peerId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 772
    :cond_61
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual/range {p0 .. p8}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->responseNanPairingSetupRequest(IIIILjava/lang/String;Ljava/lang/String;ZI)V

    return-void

    .line 750
    :cond_67
    const-string p0, "NAN pairing is not supported"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public resume(II)V
    .registers 5

    .line 829
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 830
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 832
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 833
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 834
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 839
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/aware/Characteristics;->isSuspensionSupported()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 843
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_40

    .line 844
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resume: clientId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 847
    :cond_40
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->resume(II)V

    return-void

    .line 840
    :cond_46
    const-string p0, "NAN suspension is not supported."

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-void

    .line 835
    :cond_4c
    const-string p0, "App not allowed to use Aware suspension(uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public sendMessage(III[BII)V
    .registers 16

    .line 632
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 633
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    if-eqz p6, :cond_b

    .line 636
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceNetworkStackPermission()V

    :cond_b
    if-eqz p4, :cond_21

    .line 639
    array-length v0, p4

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    .line 640
    invoke-virtual {v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/aware/Characteristics;->getMaxServiceSpecificInfoLength()I

    move-result v1

    if-gt v0, v1, :cond_1b

    goto :goto_21

    .line 641
    :cond_1b
    const-string p0, "Message length longer than supported by device characteristics"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    :cond_21
    :goto_21
    if-ltz p6, :cond_7b

    .line 644
    invoke-static {}, Landroid/net/wifi/aware/DiscoverySession;->getMaxSendRetryCount()I

    move-result v0

    if-gt p6, v0, :cond_7b

    .line 649
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v2

    .line 650
    invoke-direct {p0, v2, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 651
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_6f

    .line 652
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendMessage: sessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", clientId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", peerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", messageId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", retryCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 658
    :cond_6f
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    move v7, p5

    move v8, p6

    invoke-virtual/range {v1 .. v8}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->sendMessage(IIII[BII)V

    return-void

    .line 645
    :cond_7b
    const-string p0, "Invalid \'retryCount\' must be non-negative and <= DiscoverySession.MAX_SEND_RETRY_COUNT"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public setAwareParams(Landroid/net/wifi/aware/AwareParams;)V
    .registers 4

    .line 241
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 242
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 243
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 247
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->setAwareParams(Landroid/net/wifi/aware/AwareParams;)V

    return-void

    .line 244
    :cond_15
    const-string p0, "App not allowed to update Aware parameters (uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public setMasterPreference(ILandroid/os/IBinder;I)V
    .registers 6

    .line 441
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 442
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    if-eqz p2, :cond_53

    .line 446
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkConfigOverridePermission(I)Z

    move-result p2

    if-eqz p2, :cond_4d

    if-ltz p3, :cond_47

    const/4 p2, 0x1

    if-eq p3, p2, :cond_41

    const/16 p2, 0xff

    if-eq p3, p2, :cond_41

    if-gt p3, p2, :cond_41

    .line 460
    iget-boolean p2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz p2, :cond_3b

    .line 461
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "setMasterPreference: uid="

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", clientId="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WifiAwareService"

    invoke-static {v0, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    :cond_3b
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->setMasterPreference(II)V

    return-void

    .line 456
    :cond_41
    const-string p0, "Master Preference specification must not exceed 255 or use 1 or 255 (reserved values)"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 452
    :cond_47
    const-string p0, "Master Preference specification must be non-negative"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 447
    :cond_4d
    const-string p0, "setMasterPreference requires OVERRIDE_WIFI_CONFIG permission"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline4;->m(Ljava/lang/String;)V

    return-void

    .line 444
    :cond_53
    const-string p0, "Binder must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public setOpportunisticModeEnabled(Ljava/lang/String;Z)V
    .registers 5

    .line 285
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 286
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 287
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 288
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_2b

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setOpportunisticModeEnabled: callingPackage="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    :cond_2b
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->setOpportunisticPackage(Ljava/lang/String;Z)V

    return-void
.end method

.method public start(Landroid/os/HandlerThread;Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/aware/WifiAwareShellCommand;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/aware/WifiAwareNativeManager;Lcom/android/server/wifi/aware/WifiAwareNativeApi;Lcom/android/server/wifi/aware/WifiAwareNativeCallback;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/WifiLockManager;)V
    .registers 16

    .line 129
    const-string v0, "WifiAwareService"

    const-string v1, "Starting Wi-Fi Aware service"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    iput-object p5, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 132
    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    .line 133
    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mShellCommand:Lcom/android/server/wifi/aware/WifiAwareShellCommand;

    .line 134
    new-instance p2, Lcom/android/server/wifi/RunnerHandler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p3

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050021

    .line 135
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 136
    invoke-static {}, Lcom/android/server/wifi/WifiInjector;->getInstance()Lcom/android/server/wifi/WifiInjector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v1

    invoke-direct {p2, p3, v0, v1}, Lcom/android/server/wifi/RunnerHandler;-><init>(Landroid/os/Looper;ILcom/android/wifi/x/android/util/LocalLog;)V

    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    .line 137
    iput-object p8, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiAwareNativeManager:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    .line 138
    iput-object p9, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    .line 139
    iput-object p10, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiAwareNativeCallback:Lcom/android/server/wifi/aware/WifiAwareNativeCallback;

    move-object p10, p11

    move-object p11, p12

    move-object p12, p13

    move-object p13, p7

    move-object p7, p4

    .line 141
    new-instance p4, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;

    move-object p8, p5

    move-object p9, p6

    move-object p5, p0

    move-object p6, p1

    invoke-direct/range {p4 .. p13}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;Landroid/os/HandlerThread;Lcom/android/server/wifi/aware/WifiAwareMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/util/WifiPermissionsWrapper;Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/InterfaceConflictManager;Lcom/android/server/wifi/WifiLockManager;Lcom/android/server/wifi/WifiSettingsConfigStore;)V

    invoke-virtual {p2, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public startLate()V
    .registers 3

    .line 171
    const-string v0, "WifiAwareService"

    const-string v1, "Late initialization of Wi-Fi Aware service"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->updateVerboseLoggingEnabled()V

    .line 173
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mHandler:Lcom/android/server/wifi/RunnerHandler;

    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/aware/WifiAwareServiceImpl;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public subscribe(Ljava/lang/String;Ljava/lang/String;ILandroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;Landroid/os/Bundle;)V
    .registers 15

    .line 569
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 570
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 572
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 573
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 576
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v5

    const-string v7, "Wifi Aware subscribe"

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, p6

    .line 575
    invoke-direct/range {v2 .. v7}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceNearbyOrLocationPermission(Ljava/lang/String;Ljava/lang/String;ILandroid/os/Bundle;Ljava/lang/String;)V

    if-eqz p5, :cond_90

    if-eqz p4, :cond_8a

    .line 584
    iget-object p0, v2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object p0

    iget-object p1, v2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    .line 585
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string p2, "android.hardware.wifi.rtt"

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    .line 584
    invoke-virtual {p4, p0, p1}, Landroid/net/wifi/aware/SubscribeConfig;->assertValid(Landroid/net/wifi/aware/Characteristics;Z)V

    .line 587
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p0

    if-eqz p0, :cond_52

    invoke-virtual {p4}, Landroid/net/wifi/aware/SubscribeConfig;->isSuspendable()Z

    move-result p0

    if-eqz p0, :cond_52

    iget-object p0, v2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 588
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result p0

    if-eqz p0, :cond_4a

    goto :goto_52

    .line 589
    :cond_4a
    const-string p0, "App not allowed to use Aware suspension(uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 593
    :cond_52
    :goto_52
    invoke-direct {v2, v0, p3}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 594
    iget-boolean p0, v2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_84

    .line 595
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "subscribe: uid="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", clientId="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", config="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", callback="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareService"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 599
    :cond_84
    iget-object p0, v2, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p3, p4, p5}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->subscribe(ILandroid/net/wifi/aware/SubscribeConfig;Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;)V

    return-void

    .line 582
    :cond_8a
    const-string p0, "SubscribeConfig must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 579
    :cond_90
    const-string p0, "Callback must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public suspend(II)V
    .registers 5

    .line 806
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 807
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 809
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 810
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 811
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 816
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/aware/Characteristics;->isSuspensionSupported()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 820
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_40

    .line 821
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "suspend: clientId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 824
    :cond_40
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->suspend(II)V

    return-void

    .line 817
    :cond_46
    const-string p0, "NAN suspension is not supported."

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-void

    .line 812
    :cond_4c
    const-string p0, "App not allowed to use Aware suspension(uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public terminateSession(II)V
    .registers 6

    .line 488
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 489
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    .line 491
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 492
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 493
    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_34

    .line 494
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "terminateSession: sessionId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", clientId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    :cond_34
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->terminateSession(II)V

    return-void
.end method

.method public updatePublish(IILandroid/net/wifi/aware/PublishConfig;)V
    .registers 7

    .line 540
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 541
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    if-eqz p3, :cond_76

    .line 546
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    .line 547
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.hardware.wifi.rtt"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    .line 546
    invoke-virtual {p3, v0, v1}, Landroid/net/wifi/aware/PublishConfig;->assertValid(Landroid/net/wifi/aware/Characteristics;Z)V

    .line 549
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 550
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_3e

    invoke-virtual {p3}, Landroid/net/wifi/aware/PublishConfig;->isSuspendable()Z

    move-result v1

    if-eqz v1, :cond_3e

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 551
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_36

    goto :goto_3e

    .line 552
    :cond_36
    const-string p0, "App not allowed to use Aware suspension(uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 556
    :cond_3e
    :goto_3e
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 557
    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_70

    .line 558
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updatePublish: uid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", clientId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", sessionId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", config="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    :cond_70
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->updatePublish(IILandroid/net/wifi/aware/PublishConfig;)V

    return-void

    .line 544
    :cond_76
    const-string p0, "PublishConfig must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public updateSubscribe(IILandroid/net/wifi/aware/SubscribeConfig;)V
    .registers 7

    .line 604
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceAccessPermission()V

    .line 605
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceChangePermission()V

    if-eqz p3, :cond_76

    .line 610
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->getCharacteristics()Landroid/net/wifi/aware/Characteristics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mContext:Landroid/content/Context;

    .line 611
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.hardware.wifi.rtt"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    .line 610
    invoke-virtual {p3, v0, v1}, Landroid/net/wifi/aware/SubscribeConfig;->assertValid(Landroid/net/wifi/aware/Characteristics;Z)V

    .line 613
    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->getMockableCallingUid()I

    move-result v0

    .line 614
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_3e

    invoke-virtual {p3}, Landroid/net/wifi/aware/SubscribeConfig;->isSuspendable()Z

    move-result v1

    if-eqz v1, :cond_3e

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 615
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkManageWifiNetworkSelectionPermission(I)Z

    move-result v1

    if-eqz v1, :cond_36

    goto :goto_3e

    .line 616
    :cond_36
    const-string p0, "App not allowed to use Aware suspension(uid = "

    const-string p1, ")"

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;ILjava/lang/Object;)V

    return-void

    .line 620
    :cond_3e
    :goto_3e
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->enforceClientValidity(II)V

    .line 621
    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_70

    .line 622
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateSubscribe: uid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", clientId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", sessionId="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", config="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiAwareService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    :cond_70
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareServiceImpl;->mStateManager:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->updateSubscribe(IILandroid/net/wifi/aware/SubscribeConfig;)V

    return-void

    .line 608
    :cond_76
    const-string p0, "SubscribeConfig must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
