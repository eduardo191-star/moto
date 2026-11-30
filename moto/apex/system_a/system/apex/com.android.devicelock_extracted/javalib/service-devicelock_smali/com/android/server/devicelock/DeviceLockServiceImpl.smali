.class final Lcom/android/server/devicelock/DeviceLockServiceImpl;
.super Landroid/devicelock/IDeviceLockService$Stub;
.source "DeviceLockServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;,
        Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;
    }
.end annotation


# static fields
.field private static final ACTION_DEVICE_LOCK_KEEPALIVE:Ljava/lang/String; = "com.android.devicelock.action.KEEPALIVE"

.field private static final LAST_DEVICE_ID_TYPE:I = 0x1

.field static final MANAGE_DEVICE_LOCK_SERVICE_FROM_CONTROLLER:Ljava/lang/String; = "com.android.devicelockcontroller.permission.MANAGE_DEVICE_LOCK_SERVICE_FROM_CONTROLLER"

.field private static final MAX_ADD_ROLE_HOLDER_TRIES:I = 0x4

.field static final OPSTR_SYSTEM_EXEMPT_FROM_ACTIVITY_BG_START_RESTRICTION:Ljava/lang/String; = "android:system_exempt_from_activity_bg_start_restriction"

.field static final OPSTR_SYSTEM_EXEMPT_FROM_DISMISSIBLE_NOTIFICATIONS:Ljava/lang/String; = "android:system_exempt_from_dismissible_notifications"

.field static final OPSTR_SYSTEM_EXEMPT_FROM_POWER_RESTRICTIONS:Ljava/lang/String; = "android:system_exempt_from_power_restrictions"

.field private static final POLICY_ALLOW_METERED_BACKGROUND:I = 0x4

.field private static final POLICY_NONE:I = 0x0

.field private static final TAG:Ljava/lang/String; = "DeviceLockServiceImpl"


# instance fields
.field private final mAppOpsManager:Landroid/app/AppOpsManager;

.field private final mContext:Landroid/content/Context;

.field private final mControllerKeepaliveServiceConnections:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mDeviceLockControllerConnectorStub:Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;

.field private final mDeviceLockControllerConnectors:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/server/devicelock/DeviceLockControllerConnector;",
            ">;"
        }
    .end annotation
.end field

.field private final mExecutorService:Ljava/util/concurrent/ExecutorService;

.field private final mKioskKeepaliveServiceConnections:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;",
            ">;"
        }
    .end annotation
.end field

.field private final mPackageUtils:Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;

.field private final mPersistentStore:Lcom/android/server/devicelock/DeviceLockPersistentStore;

.field private final mRoleManager:Landroid/app/role/RoleManager;

.field private final mServiceInfo:Landroid/content/pm/ServiceInfo;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mUserManager:Landroid/os/UserManager;


# direct methods
.method public static synthetic $r8$lambda$-i-jfOME7KmszCqoXPcWy7nG7cc(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->lambda$disableDlcIfNeeded$1(Landroid/os/UserHandle;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$GSgzBnKfJu4BUx47wyynKkDcQOQ(Lcom/android/server/devicelock/DeviceLockServiceImpl;IJLandroid/os/RemoteCallback;Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/Boolean;)V
    .registers 8

    invoke-direct/range {p0 .. p7}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->lambda$addFinancedDeviceKioskRoleInternal$3(IJLandroid/os/RemoteCallback;Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dKrHN7pYx3b-tKQan-ommcODugY(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->lambda$enableDlcIfNeeded$0(Landroid/os/UserHandle;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$mUWnLTVePY2FYV4Kw-ABN1awRhg(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->lambda$onUserUnlocked$2(Landroid/os/UserHandle;Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$qd-2zt_yp98_ty5AJZ1s6AgD_HA(Lcom/android/server/devicelock/DeviceLockServiceImpl;JLandroid/os/RemoteCallback;Ljava/lang/Boolean;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->lambda$removeFinancedDeviceKioskRole$4(JLandroid/os/RemoteCallback;Ljava/lang/Boolean;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/devicelock/DeviceLockServiceImpl;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetDeviceLockControllerConnector(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;)Lcom/android/server/devicelock/DeviceLockControllerConnector;
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceLockControllerConnector(Landroid/os/UserHandle;)Lcom/android/server/devicelock/DeviceLockControllerConnector;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetParcelableException(Lcom/android/server/devicelock/DeviceLockServiceImpl;Ljava/lang/Exception;)Landroid/devicelock/ParcelableException;
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getParcelableException(Ljava/lang/Exception;)Landroid/devicelock/ParcelableException;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mreportDeviceLockedUnlocked(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/devicelock/ILockUnlockDeviceCallback;Ljava/lang/Exception;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->reportDeviceLockedUnlocked(Landroid/devicelock/ILockUnlockDeviceCallback;Ljava/lang/Exception;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 219
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 220
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 221
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v2

    .line 219
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;-><init>(Landroid/content/Context;Landroid/telephony/TelephonyManager;Ljava/util/concurrent/ExecutorService;Ljava/io/File;)V

    .line 222
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/telephony/TelephonyManager;Ljava/util/concurrent/ExecutorService;Ljava/io/File;)V
    .registers 14
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "telephonyManager"    # Landroid/telephony/TelephonyManager;
    .param p3, "executorService"    # Ljava/util/concurrent/ExecutorService;
    .param p4, "dataDirectory"    # Ljava/io/File;

    .line 226
    invoke-direct {p0}, Landroid/devicelock/IDeviceLockService$Stub;-><init>()V

    .line 112
    new-instance v0, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;

    invoke-direct {v0}, Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;-><init>()V

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mDeviceLockControllerConnectorStub:Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;

    .line 227
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    .line 228
    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 229
    iput-object p3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 231
    const-class v0, Landroid/app/role/RoleManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/role/RoleManager;

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mRoleManager:Landroid/app/role/RoleManager;

    .line 232
    const-class v0, Landroid/app/AppOpsManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 233
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mUserManager:Landroid/os/UserManager;

    .line 235
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mDeviceLockControllerConnectors:Landroid/util/ArrayMap;

    .line 237
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mKioskKeepaliveServiceConnections:Landroid/util/ArrayMap;

    .line 238
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mControllerKeepaliveServiceConnections:Landroid/util/ArrayMap;

    .line 240
    new-instance v0, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;

    invoke-direct {v0, p1}, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mPackageUtils:Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;

    .line 242
    new-instance v0, Lcom/android/server/devicelock/DeviceLockPersistentStore;

    invoke-direct {v0, p3, p4}, Lcom/android/server/devicelock/DeviceLockPersistentStore;-><init>(Ljava/util/concurrent/Executor;Ljava/io/File;)V

    iput-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mPersistentStore:Lcom/android/server/devicelock/DeviceLockPersistentStore;

    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 245
    .local v0, "errorMessage":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mPackageUtils:Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;

    invoke-virtual {v1, v0}, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->findService(Ljava/lang/StringBuilder;)Landroid/content/pm/ServiceInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    .line 247
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    if-eqz v1, :cond_83

    .line 251
    sget-object v1, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-direct {p0, v1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->enableDlcIfNeeded(Landroid/os/UserHandle;)V

    .line 253
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.android.devicelock.intent.action.CLEAR"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 255
    .local v1, "intentFilter":Landroid/content/IntentFilter;
    const/16 v2, 0x3e8

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 256
    new-instance v4, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;

    const/4 v2, 0x0

    invoke-direct {v4, p0, v2}, Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Lcom/android/server/devicelock/DeviceLockServiceImpl$DeviceLockClearReceiver-IA;)V

    const/4 v7, 0x0

    const/4 v8, 0x2

    const-string v6, "android.permission.MANAGE_DEVICE_LOCK_STATE"

    move-object v3, p1

    move-object v5, v1

    invoke-virtual/range {v3 .. v8}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 259
    return-void

    .line 248
    .end local v1    # "intentFilter":Landroid/content/IntentFilter;
    :cond_83
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private addFinancedDeviceKioskRoleInternal(Ljava/lang/String;Landroid/os/RemoteCallback;Landroid/os/UserHandle;JI)V
    .registers 19
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "remoteCallback"    # Landroid/os/RemoteCallback;
    .param p3, "userHandle"    # Landroid/os/UserHandle;
    .param p4, "identity"    # J
    .param p6, "remainingTries"    # I

    .line 721
    move-object v8, p0

    iget-object v9, v8, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mRoleManager:Landroid/app/role/RoleManager;

    iget-object v0, v8, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    .line 722
    invoke-virtual {v0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v10

    new-instance v11, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;

    move-object v0, v11

    move-object v1, p0

    move/from16 v2, p6

    move-wide/from16 v3, p4

    move-object v5, p2

    move-object v6, p1

    move-object v7, p3

    invoke-direct/range {v0 .. v7}, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;IJLandroid/os/RemoteCallback;Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 721
    const-string v1, "android.app.role.FINANCED_DEVICE_KIOSK"

    const/4 v3, 0x1

    move-object v0, v9

    move-object v2, p1

    move-object v4, p3

    move-object v5, v10

    move-object v6, v11

    invoke-virtual/range {v0 .. v6}, Landroid/app/role/RoleManager;->addRoleHolderAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 734
    return-void
.end method

.method private canDlcBeDisabledForFinalizedUser(Landroid/os/UserHandle;)Z
    .registers 10
    .param p1, "userHandle"    # Landroid/os/UserHandle;

    .line 308
    invoke-virtual {p1}, Landroid/os/UserHandle;->isSystem()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    .line 309
    return v1

    .line 314
    :cond_8
    const/4 v0, 0x1

    .line 315
    .local v0, "allNonSystemUsersFinalized":Z
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 316
    .local v2, "identity":J
    iget-object v4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {v4, v1}, Landroid/os/UserManager;->getUserHandles(Z)Ljava/util/List;

    move-result-object v1

    .line 317
    .local v1, "users":Ljava/util/List;, "Ljava/util/List<Landroid/os/UserHandle;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_14
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_50

    .line 318
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/UserHandle;

    .line 319
    .local v5, "user":Landroid/os/UserHandle;
    invoke-virtual {v5}, Landroid/os/UserHandle;->isSystem()Z

    move-result v6

    if-eqz v6, :cond_27

    .line 320
    goto :goto_4d

    .line 322
    :cond_27
    invoke-direct {p0, v5}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->isDlcPackageEnabledForUser(Landroid/os/UserHandle;)Z

    move-result v6

    if-eqz v6, :cond_4d

    .line 323
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Cannot disable DLC for system user. User "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " is not finalized."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "DeviceLockServiceImpl"

    invoke-static {v7, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    const/4 v0, 0x0

    .line 326
    goto :goto_50

    .line 317
    .end local v5    # "user":Landroid/os/UserHandle;
    :cond_4d
    :goto_4d
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    .line 329
    .end local v4    # "i":I
    :cond_50
    :goto_50
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 330
    return v0
.end method

.method private checkCallerPermission()Z
    .registers 3

    .line 459
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.MANAGE_DEVICE_LOCK_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private checkDeviceLockControllerPermission(Landroid/os/RemoteCallback;)Z
    .registers 4
    .param p1, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 700
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "com.android.devicelockcontroller.permission.MANAGE_DEVICE_LOCK_SERVICE_FROM_CONTROLLER"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_f

    .line 702
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->reportErrorToCaller(Landroid/os/RemoteCallback;)V

    .line 703
    const/4 v0, 0x0

    return v0

    .line 706
    :cond_f
    const/4 v0, 0x1

    return v0
.end method

.method private disableDlcIfNeeded(Landroid/os/UserHandle;)V
    .registers 5
    .param p1, "userHandle"    # Landroid/os/UserHandle;

    .line 291
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mPersistentStore:Lcom/android/server/devicelock/DeviceLockPersistentStore;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;)V

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    .line 297
    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 291
    invoke-virtual {v0, v1, v2}, Lcom/android/server/devicelock/DeviceLockPersistentStore;->readFinalizedState(Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;Ljava/util/concurrent/Executor;)V

    .line 298
    return-void
.end method

.method private disableKeepalive(ZLandroid/os/RemoteCallback;)V
    .registers 11
    .param p1, "isKiosk"    # Z
    .param p2, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 1042
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 1043
    .local v0, "controllerUserHandle":Landroid/os/UserHandle;
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    .line 1046
    .local v1, "controllerUserId":I
    if-eqz p1, :cond_d

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mKioskKeepaliveServiceConnections:Landroid/util/ArrayMap;

    goto :goto_f

    .line 1047
    :cond_d
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mControllerKeepaliveServiceConnections:Landroid/util/ArrayMap;

    :goto_f
    nop

    .line 1049
    .local v2, "keepaliveServiceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;>;"
    monitor-enter p0

    .line 1050
    :try_start_11
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;

    .line 1051
    .local v3, "serviceConnection":Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_11 .. :try_end_1c} :catchall_67

    .line 1053
    if-eqz v3, :cond_2b

    .line 1054
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    .line 1055
    .local v4, "identity":J
    iget-object v6, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v6, v3}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 1056
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1057
    .end local v4    # "identity":J
    goto :goto_54

    .line 1058
    :cond_2b
    if-eqz p1, :cond_30

    const-string v4, "kiosk"

    goto :goto_32

    :cond_30
    const-string v4, "controller"

    .line 1059
    .local v4, "target":Ljava/lang/String;
    :goto_32
    const-string v5, "DeviceLockServiceImpl"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "disableKeepalive: Service connection to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " not found for user: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1065
    .end local v4    # "target":Ljava/lang/String;
    :goto_54
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 1066
    .local v4, "result":Landroid/os/Bundle;
    const-string v5, "KEY_REMOTE_CALLBACK_RESULT"

    if-eqz v3, :cond_5f

    const/4 v6, 0x1

    goto :goto_60

    :cond_5f
    const/4 v6, 0x0

    :goto_60
    invoke-virtual {v4, v5, v6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1067
    invoke-virtual {p2, v4}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 1068
    return-void

    .line 1051
    .end local v3    # "serviceConnection":Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;
    .end local v4    # "result":Landroid/os/Bundle;
    :catchall_67
    move-exception v3

    :try_start_68
    monitor-exit p0
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_67

    throw v3
.end method

.method private enableDlcIfNeeded(Landroid/os/UserHandle;)V
    .registers 5
    .param p1, "userHandle"    # Landroid/os/UserHandle;

    .line 272
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mPersistentStore:Lcom/android/server/devicelock/DeviceLockPersistentStore;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;)V

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    .line 278
    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 272
    invoke-virtual {v0, v1, v2}, Lcom/android/server/devicelock/DeviceLockPersistentStore;->readFinalizedState(Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;Ljava/util/concurrent/Executor;)V

    .line 279
    return-void
.end method

.method private enableKeepalive(ZLjava/lang/String;Landroid/os/RemoteCallback;)V
    .registers 14
    .param p1, "forKiosk"    # Z
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 1008
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 1009
    .local v0, "controllerUserHandle":Landroid/os/UserHandle;
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    .line 1010
    .local v1, "controllerUserId":I
    const/4 v2, 0x0

    .line 1012
    .local v2, "keepaliveEnabled":Z
    if-eqz p1, :cond_e

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mKioskKeepaliveServiceConnections:Landroid/util/ArrayMap;

    goto :goto_10

    .line 1013
    :cond_e
    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mControllerKeepaliveServiceConnections:Landroid/util/ArrayMap;

    :goto_10
    nop

    .line 1015
    .local v3, "keepaliveServiceConnections":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/Integer;Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;>;"
    monitor-enter p0

    .line 1016
    :try_start_12
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_5f

    .line 1017
    new-instance v4, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;

    invoke-direct {v4, p0, p1, p2, v0}, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;ZLjava/lang/String;Landroid/os/UserHandle;)V

    .line 1020
    .local v4, "serviceConnection":Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5

    .line 1021
    .local v5, "identity":J
    invoke-static {v4}, Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;->-$$Nest$mbind(Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;)Z

    move-result v7

    if-eqz v7, :cond_34

    .line 1022
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1023
    const/4 v2, 0x1

    goto :goto_5b

    .line 1025
    :cond_34
    const-string v7, "DeviceLockServiceImpl"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "enableKeepalive: failed to bind to keepalive service  for package: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " user:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1027
    iget-object v7, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v7, v4}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 1029
    :goto_5b
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1030
    .end local v4    # "serviceConnection":Lcom/android/server/devicelock/DeviceLockServiceImpl$KeepaliveServiceConnection;
    .end local v5    # "identity":J
    goto :goto_60

    .line 1032
    :cond_5f
    const/4 v2, 0x1

    .line 1034
    :goto_60
    monitor-exit p0
    :try_end_61
    .catchall {:try_start_12 .. :try_end_61} :catchall_6f

    .line 1036
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 1037
    .local v4, "result":Landroid/os/Bundle;
    const-string v5, "KEY_REMOTE_CALLBACK_RESULT"

    invoke-virtual {v4, v5, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1038
    invoke-virtual {p3, v4}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 1039
    return-void

    .line 1034
    .end local v4    # "result":Landroid/os/Bundle;
    :catchall_6f
    move-exception v4

    :try_start_70
    monitor-exit p0
    :try_end_71
    .catchall {:try_start_70 .. :try_end_71} :catchall_6f

    throw v4
.end method

.method private getDeviceLockControllerConnector()Lcom/android/server/devicelock/DeviceLockControllerConnector;
    .registers 3

    .line 214
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 215
    .local v0, "userHandle":Landroid/os/UserHandle;
    invoke-direct {p0, v0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceLockControllerConnector(Landroid/os/UserHandle;)Lcom/android/server/devicelock/DeviceLockControllerConnector;

    move-result-object v1

    return-object v1
.end method

.method private getDeviceLockControllerConnector(Landroid/os/UserHandle;)Lcom/android/server/devicelock/DeviceLockControllerConnector;
    .registers 7
    .param p1, "userHandle"    # Landroid/os/UserHandle;

    .line 193
    monitor-enter p0

    .line 194
    :try_start_1
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    .line 195
    .local v0, "userId":I
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mDeviceLockControllerConnectors:Landroid/util/ArrayMap;

    .line 196
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/devicelock/DeviceLockControllerConnector;

    .line 197
    .local v1, "deviceLockControllerConnector":Lcom/android/server/devicelock/DeviceLockControllerConnector;
    if-nez v1, :cond_3b

    .line 198
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->isDlcPackageEnabledForUser(Landroid/os/UserHandle;)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 199
    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v3, v3, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v4, v4, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    .local v2, "componentName":Landroid/content/ComponentName;
    new-instance v3, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;

    iget-object v4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4, v2, p1}, Lcom/android/server/devicelock/DeviceLockControllerConnectorImpl;-><init>(Landroid/content/Context;Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    move-object v1, v3

    .line 203
    .end local v2    # "componentName":Landroid/content/ComponentName;
    goto :goto_32

    .line 204
    :cond_2f
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mDeviceLockControllerConnectorStub:Lcom/android/server/devicelock/DeviceLockControllerConnectorStub;

    move-object v1, v2

    .line 206
    :goto_32
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mDeviceLockControllerConnectors:Landroid/util/ArrayMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    :cond_3b
    monitor-exit p0

    return-object v1

    .line 209
    .end local v0    # "userId":I
    .end local v1    # "deviceLockControllerConnector":Lcom/android/server/devicelock/DeviceLockControllerConnector;
    :catchall_3d
    move-exception v0

    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_1 .. :try_end_3f} :catchall_3d

    throw v0
.end method

.method private getLockUnlockOutcomeReceiver(Landroid/devicelock/ILockUnlockDeviceCallback;Ljava/lang/String;)Landroid/os/OutcomeReceiver;
    .registers 4
    .param p1, "callback"    # Landroid/devicelock/ILockUnlockDeviceCallback;
    .param p2, "successMessage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/devicelock/ILockUnlockDeviceCallback;",
            "Ljava/lang/String;",
            ")",
            "Landroid/os/OutcomeReceiver<",
            "Ljava/lang/Void;",
            "Ljava/lang/Exception;",
            ">;"
        }
    .end annotation

    .line 478
    new-instance v0, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;

    invoke-direct {v0, p0, p2, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$5;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Ljava/lang/String;Landroid/devicelock/ILockUnlockDeviceCallback;)V

    return-object v0
.end method

.method private getParcelableException(Ljava/lang/Exception;)Landroid/devicelock/ParcelableException;
    .registers 3
    .param p1, "exception"    # Ljava/lang/Exception;

    .line 494
    instance-of v0, p1, Landroid/devicelock/ParcelableException;

    if-eqz v0, :cond_8

    move-object v0, p1

    check-cast v0, Landroid/devicelock/ParcelableException;

    goto :goto_d

    .line 495
    :cond_8
    new-instance v0, Landroid/devicelock/ParcelableException;

    invoke-direct {v0, p1}, Landroid/devicelock/ParcelableException;-><init>(Ljava/lang/Exception;)V

    .line 494
    :goto_d
    return-object v0
.end method

.method private hasCdma()Z
    .registers 3

    .line 568
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.telephony.cdma"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private hasGsm()Z
    .registers 3

    .line 563
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.telephony.gsm"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private isDlcPackageEnabledForUser(Landroid/os/UserHandle;)Z
    .registers 8
    .param p1, "userHandle"    # Landroid/os/UserHandle;

    .line 334
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 337
    .local v0, "controllerPackageName":Ljava/lang/String;
    const/4 v1, 0x0

    :try_start_5
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v0, v1, p1}, Landroid/content/Context;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v2
    :try_end_b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_b} :catch_1d

    .line 342
    .local v2, "controllerContext":Landroid/content/Context;
    nop

    .line 343
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 344
    .local v3, "controllerPackageManager":Landroid/content/pm/PackageManager;
    nop

    .line 345
    invoke-virtual {v3, v0}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I

    move-result v4

    .line 346
    .local v4, "enabledState":I
    const/4 v5, 0x2

    if-eq v4, v5, :cond_1c

    const/4 v5, 0x3

    if-eq v4, v5, :cond_1c

    const/4 v1, 0x1

    :cond_1c
    return v1

    .line 339
    .end local v2    # "controllerContext":Landroid/content/Context;
    .end local v3    # "controllerPackageManager":Landroid/content/pm/PackageManager;
    .end local v4    # "enabledState":I
    :catch_1d
    move-exception v2

    .line 340
    .local v2, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot create package context for: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "DeviceLockServiceImpl"

    invoke-static {v4, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 341
    return v1
.end method

.method private synthetic lambda$addFinancedDeviceKioskRoleInternal$3(IJLandroid/os/RemoteCallback;Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/Boolean;)V
    .registers 19
    .param p1, "remainingTries"    # I
    .param p2, "identity"    # J
    .param p4, "remoteCallback"    # Landroid/os/RemoteCallback;
    .param p5, "packageName"    # Ljava/lang/String;
    .param p6, "userHandle"    # Landroid/os/UserHandle;
    .param p7, "accepted"    # Ljava/lang/Boolean;

    .line 724
    move v0, p1

    invoke-virtual/range {p7 .. p7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_3c

    const/4 v1, 0x1

    if-ne v0, v1, :cond_b

    goto :goto_3c

    .line 727
    :cond_b
    rsub-int/lit8 v2, v0, 0x4

    add-int/2addr v2, v1

    .line 728
    .local v2, "retryNumber":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Retrying adding financed device role to kiosk app (retry "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "DeviceLockServiceImpl"

    invoke-static {v3, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 730
    add-int/lit8 v10, v0, -0x1

    move-object v4, p0

    move-object/from16 v5, p5

    move-object v6, p4

    move-object/from16 v7, p6

    move-wide v8, p2

    invoke-direct/range {v4 .. v10}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->addFinancedDeviceKioskRoleInternal(Ljava/lang/String;Landroid/os/RemoteCallback;Landroid/os/UserHandle;JI)V

    move-object v2, p0

    move-wide v3, p2

    move-object v5, p4

    goto :goto_46

    .line 725
    .end local v2    # "retryNumber":I
    :cond_3c
    :goto_3c
    invoke-virtual/range {p7 .. p7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    move-object v2, p0

    move-wide v3, p2

    move-object v5, p4

    invoke-direct {p0, v1, p2, p3, p4}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->reportResult(ZJLandroid/os/RemoteCallback;)V

    .line 733
    :goto_46
    return-void
.end method

.method private synthetic lambda$disableDlcIfNeeded$1(Landroid/os/UserHandle;Z)V
    .registers 4
    .param p1, "userHandle"    # Landroid/os/UserHandle;
    .param p2, "isFinalized"    # Z

    .line 293
    if-eqz p2, :cond_c

    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->canDlcBeDisabledForFinalizedUser(Landroid/os/UserHandle;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 294
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->setDeviceLockControllerPackageEnabledState(Landroid/os/UserHandle;Z)V

    .line 296
    :cond_c
    return-void
.end method

.method private synthetic lambda$enableDlcIfNeeded$0(Landroid/os/UserHandle;Z)V
    .registers 4
    .param p1, "userHandle"    # Landroid/os/UserHandle;
    .param p2, "isFinalized"    # Z

    .line 274
    if-eqz p2, :cond_8

    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->canDlcBeDisabledForFinalizedUser(Landroid/os/UserHandle;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 275
    :cond_8
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->setDeviceLockControllerPackageEnabledState(Landroid/os/UserHandle;Z)V

    .line 277
    :cond_c
    return-void
.end method

.method private synthetic lambda$onUserUnlocked$2(Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 5
    .param p1, "userHandle"    # Landroid/os/UserHandle;
    .param p2, "userContext"    # Landroid/content/Context;

    .line 412
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceLockControllerConnector(Landroid/os/UserHandle;)Lcom/android/server/devicelock/DeviceLockControllerConnector;

    move-result-object v0

    new-instance v1, Lcom/android/server/devicelock/DeviceLockServiceImpl$2;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$2;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;)V

    invoke-interface {v0, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnector;->onUserUnlocked(Landroid/os/OutcomeReceiver;)V

    .line 424
    invoke-direct {p0, p2, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->registerUserSetupCompleteListener(Landroid/content/Context;Landroid/os/UserHandle;)V

    .line 425
    return-void
.end method

.method private synthetic lambda$removeFinancedDeviceKioskRole$4(JLandroid/os/RemoteCallback;Ljava/lang/Boolean;)V
    .registers 6
    .param p1, "identity"    # J
    .param p3, "remoteCallback"    # Landroid/os/RemoteCallback;
    .param p4, "accepted"    # Ljava/lang/Boolean;

    .line 771
    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->reportResult(ZJLandroid/os/RemoteCallback;)V

    return-void
.end method

.method private registerUserSetupCompleteListener(Landroid/content/Context;Landroid/os/UserHandle;)V
    .registers 12
    .param p1, "userContext"    # Landroid/content/Context;
    .param p2, "userHandle"    # Landroid/os/UserHandle;

    .line 429
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    .line 430
    .local v6, "contentResolver":Landroid/content/ContentResolver;
    const-string v0, "user_setup_complete"

    invoke-static {v0}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    .line 431
    .local v7, "setupCompleteUri":Landroid/net/Uri;
    new-instance v8, Lcom/android/server/devicelock/DeviceLockServiceImpl$3;

    const/4 v2, 0x0

    move-object v0, v8

    move-object v1, p0

    move-object v3, v7

    move-object v4, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/server/devicelock/DeviceLockServiceImpl$3;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/Handler;Landroid/net/Uri;Landroid/content/ContentResolver;Landroid/os/UserHandle;)V

    const/4 v0, 0x0

    invoke-virtual {v6, v7, v0, v8}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 442
    return-void
.end method

.method private reportDeviceLockedUnlocked(Landroid/devicelock/ILockUnlockDeviceCallback;Ljava/lang/Exception;)V
    .registers 6
    .param p1, "callback"    # Landroid/devicelock/ILockUnlockDeviceCallback;
    .param p2, "exception"    # Ljava/lang/Exception;

    .line 466
    if-nez p2, :cond_6

    .line 467
    :try_start_2
    invoke-interface {p1}, Landroid/devicelock/ILockUnlockDeviceCallback;->onDeviceLockedUnlocked()V

    goto :goto_d

    .line 469
    :cond_6
    invoke-direct {p0, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getParcelableException(Ljava/lang/Exception;)Landroid/devicelock/ParcelableException;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/devicelock/ILockUnlockDeviceCallback;->onError(Landroid/devicelock/ParcelableException;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_d} :catch_e

    .line 473
    :goto_d
    goto :goto_16

    .line 471
    :catch_e
    move-exception v0

    .line 472
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "DeviceLockServiceImpl"

    const-string v2, "Unable to send result to the callback"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 474
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_16
    return-void
.end method

.method private reportErrorToCaller(Landroid/os/RemoteCallback;)V
    .registers 5
    .param p1, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 694
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 695
    .local v0, "result":Landroid/os/Bundle;
    const-string v1, "KEY_REMOTE_CALLBACK_RESULT"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 696
    invoke-virtual {p1, v0}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 697
    return-void
.end method

.method private reportResult(ZJLandroid/os/RemoteCallback;)V
    .registers 7
    .param p1, "accepted"    # Z
    .param p2, "identity"    # J
    .param p4, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 711
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 713
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 714
    .local v0, "result":Landroid/os/Bundle;
    const-string v1, "KEY_REMOTE_CALLBACK_RESULT"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 715
    invoke-virtual {p4, v0}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 716
    return-void
.end method

.method private setAppOpsModes(ILjava/lang/String;[Ljava/lang/String;Z)Z
    .registers 12
    .param p1, "uid"    # I
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "appOps"    # [Ljava/lang/String;
    .param p4, "allowed"    # Z

    .line 787
    const/4 v0, 0x0

    if-eqz p4, :cond_5

    move v1, v0

    goto :goto_6

    :cond_5
    const/4 v1, 0x3

    .line 789
    .local v1, "mode":I
    :goto_6
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 790
    .local v2, "identity":J
    array-length v4, p3

    :goto_b
    if-ge v0, v4, :cond_17

    aget-object v5, p3, v0

    .line 791
    .local v5, "appOp":Ljava/lang/String;
    iget-object v6, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mAppOpsManager:Landroid/app/AppOpsManager;

    invoke-virtual {v6, v5, p1, p2, v1}, Landroid/app/AppOpsManager;->setMode(Ljava/lang/String;ILjava/lang/String;I)V

    .line 790
    .end local v5    # "appOp":Ljava/lang/String;
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 793
    :cond_17
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 794
    const/4 v0, 0x1

    return v0
.end method

.method private setDeviceLockControllerPackageEnabledState(Landroid/os/UserHandle;Z)V
    .registers 10
    .param p1, "userHandle"    # Landroid/os/UserHandle;
    .param p2, "enabled"    # Z

    .line 352
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 356
    .local v0, "controllerPackageName":Ljava/lang/String;
    :try_start_4
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2, p1}, Landroid/content/Context;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v1
    :try_end_b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_b} :catch_35

    .line 362
    .local v1, "controllerContext":Landroid/content/Context;
    nop

    .line 364
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 367
    .local v3, "controllerPackageManager":Landroid/content/pm/PackageManager;
    if-eqz p2, :cond_14

    move v4, v2

    goto :goto_15

    :cond_14
    const/4 v4, 0x2

    .line 373
    .local v4, "enableState":I
    :goto_15
    nop

    .line 374
    if-eqz p2, :cond_19

    const/4 v2, 0x1

    .line 373
    :cond_19
    :try_start_19
    invoke-virtual {v3, v0, v4, v2}, Landroid/content/pm/PackageManager;->setApplicationEnabledSetting(Ljava/lang/String;II)V
    :try_end_1c
    .catch Ljava/lang/SecurityException; {:try_start_19 .. :try_end_1c} :catch_1d

    .line 381
    goto :goto_1e

    .line 375
    :catch_1d
    move-exception v2

    .line 382
    :goto_1e
    monitor-enter p0

    .line 384
    :try_start_1f
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mDeviceLockControllerConnectors:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceLockControllerConnector(Landroid/os/UserHandle;)Lcom/android/server/devicelock/DeviceLockControllerConnector;

    .line 386
    monitor-exit p0

    .line 387
    return-void

    .line 386
    :catchall_32
    move-exception v2

    monitor-exit p0
    :try_end_34
    .catchall {:try_start_1f .. :try_end_34} :catchall_32

    throw v2

    .line 358
    .end local v1    # "controllerContext":Landroid/content/Context;
    .end local v3    # "controllerPackageManager":Landroid/content/pm/PackageManager;
    .end local v4    # "enableState":I
    :catch_35
    move-exception v1

    .line 359
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v2, "DeviceLockServiceImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot create package context for: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 361
    return-void
.end method

.method private setNetworkPolicyForUid(IZ)Z
    .registers 12
    .param p1, "uid"    # I
    .param p2, "allow"    # Z

    .line 843
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 846
    .local v0, "caller":J
    :try_start_4
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    const-class v3, Landroid/net/NetworkPolicyManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkPolicyManager;

    .line 848
    .local v2, "networkPolicyManager":Landroid/net/NetworkPolicyManager;
    const-class v3, Landroid/net/NetworkPolicyManager;

    const-string v4, "setUidPolicy"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 849
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 850
    if-eqz p2, :cond_2a

    const/4 v7, 0x4

    :cond_2a
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 849
    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_35} :catch_37
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_4 .. :try_end_35} :catch_37
    .catch Ljava/lang/IllegalAccessException; {:try_start_4 .. :try_end_35} :catch_37

    .line 851
    const/4 v2, 0x1

    .line 855
    .local v2, "result":Z
    goto :goto_52

    .line 852
    .end local v2    # "result":Z
    :catch_37
    move-exception v2

    .line 853
    .local v2, "e":Ljava/lang/ReflectiveOperationException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to exempt data usage for given uid: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "DeviceLockServiceImpl"

    invoke-static {v4, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 854
    const/4 v3, 0x0

    move v2, v3

    .line 856
    .local v2, "result":Z
    :goto_52
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 857
    return v2
.end method

.method private setPowerExemptionForPackage(Ljava/lang/String;Z)Z
    .registers 11
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "allow"    # Z

    .line 862
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 865
    .local v0, "caller":J
    :try_start_4
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    const-class v3, Landroid/os/PowerExemptionManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerExemptionManager;

    .line 867
    .local v2, "powerExemptionManager":Landroid/os/PowerExemptionManager;
    if-eqz p2, :cond_13

    const-string v3, "addToPermanentAllowList"

    goto :goto_15

    :cond_13
    const-string v3, "removeFromPermanentAllowList"

    .line 868
    .local v3, "methodName":Ljava/lang/String;
    :goto_15
    const-class v4, Landroid/os/PowerExemptionManager;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v4, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_4 .. :try_end_2a} :catch_2c
    .catch Ljava/lang/IllegalAccessException; {:try_start_4 .. :try_end_2a} :catch_2c
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_2a} :catch_2c

    .line 870
    const/4 v2, 0x1

    .line 874
    .end local v3    # "methodName":Ljava/lang/String;
    .local v2, "result":Z
    goto :goto_47

    .line 871
    .end local v2    # "result":Z
    :catch_2c
    move-exception v2

    .line 872
    .local v2, "e":Ljava/lang/ReflectiveOperationException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to exempt power usage for given package: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "DeviceLockServiceImpl"

    invoke-static {v4, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 873
    const/4 v3, 0x0

    move v2, v3

    .line 875
    .local v2, "result":Z
    :goto_47
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 876
    return v2
.end method


# virtual methods
.method public addFinancedDeviceKioskRole(Ljava/lang/String;Landroid/os/RemoteCallback;)V
    .registers 13
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 739
    invoke-direct {p0, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->checkDeviceLockControllerPermission(Landroid/os/RemoteCallback;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 740
    return-void

    .line 743
    :cond_7
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 744
    .local v0, "userHandle":Landroid/os/UserHandle;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v8

    .line 746
    .local v8, "identity":J
    const/4 v7, 0x4

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, v0

    move-wide v5, v8

    invoke-direct/range {v1 .. v7}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->addFinancedDeviceKioskRoleInternal(Ljava/lang/String;Landroid/os/RemoteCallback;Landroid/os/UserHandle;JI)V

    .line 749
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 750
    return-void
.end method

.method public disableControllerKeepalive(Landroid/os/RemoteCallback;)V
    .registers 3
    .param p1, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 1003
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->disableKeepalive(ZLandroid/os/RemoteCallback;)V

    .line 1004
    return-void
.end method

.method public disableKioskKeepalive(Landroid/os/RemoteCallback;)V
    .registers 3
    .param p1, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 993
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->disableKeepalive(ZLandroid/os/RemoteCallback;)V

    .line 994
    return-void
.end method

.method public enableControllerKeepalive(Landroid/os/RemoteCallback;)V
    .registers 4
    .param p1, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 998
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->enableKeepalive(ZLjava/lang/String;Landroid/os/RemoteCallback;)V

    .line 999
    return-void
.end method

.method public enableKioskKeepalive(Ljava/lang/String;Landroid/os/RemoteCallback;)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 988
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->enableKeepalive(ZLjava/lang/String;Landroid/os/RemoteCallback;)V

    .line 989
    return-void
.end method

.method public getDeviceId(Landroid/devicelock/IGetDeviceIdCallback;)V
    .registers 9
    .param p1, "callback"    # Landroid/devicelock/IGetDeviceIdCallback;

    .line 645
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->checkCallerPermission()Z

    move-result v0

    const-string v1, "DeviceLockServiceImpl"

    if-nez v0, :cond_1d

    .line 647
    :try_start_8
    new-instance v0, Landroid/devicelock/ParcelableException;

    new-instance v2, Ljava/lang/SecurityException;

    invoke-direct {v2}, Ljava/lang/SecurityException;-><init>()V

    invoke-direct {v0, v2}, Landroid/devicelock/ParcelableException;-><init>(Ljava/lang/Exception;)V

    invoke-interface {p1, v0}, Landroid/devicelock/IGetDeviceIdCallback;->onError(Landroid/devicelock/ParcelableException;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_15} :catch_16

    .line 650
    goto :goto_1c

    .line 648
    :catch_16
    move-exception v0

    .line 649
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "getDeviceId() - Unable to send error to the callback"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 651
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1c
    return-void

    .line 654
    :cond_1d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 656
    .local v0, "errorBuilder":Ljava/lang/StringBuilder;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 657
    .local v2, "identity":J
    iget-object v4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mPackageUtils:Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;

    invoke-virtual {v4, v0}, Lcom/android/server/devicelock/DeviceLockControllerPackageUtils;->getDeviceIdTypeBitmap(Ljava/lang/StringBuilder;)I

    move-result v4

    .line 658
    .local v4, "deviceIdTypeBitmap":I
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 660
    if-gez v4, :cond_47

    .line 661
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getDeviceId: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    :cond_47
    invoke-virtual {p0, p1, v4}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceId(Landroid/devicelock/IGetDeviceIdCallback;I)V

    .line 665
    return-void
.end method

.method getDeviceId(Landroid/devicelock/IGetDeviceIdCallback;I)V
    .registers 9
    .param p1, "callback"    # Landroid/devicelock/IGetDeviceIdCallback;
    .param p2, "deviceIdTypeBitmap"    # I

    .line 575
    if-ltz p2, :cond_7

    const/4 v0, 0x4

    if-lt p2, v0, :cond_6

    goto :goto_7

    .line 581
    :cond_6
    goto :goto_1a

    .line 576
    :cond_7
    :goto_7
    :try_start_7
    new-instance v0, Landroid/devicelock/ParcelableException;

    const-string v1, "Invalid device type"

    invoke-direct {v0, v1}, Landroid/devicelock/ParcelableException;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Landroid/devicelock/IGetDeviceIdCallback;->onError(Landroid/devicelock/ParcelableException;)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_11} :catch_12

    .line 577
    return-void

    .line 579
    :catch_12
    move-exception v0

    .line 580
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "DeviceLockServiceImpl"

    const-string v2, "getDeviceId() - Unable to send result to the callback"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 583
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1a
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v0

    .line 584
    .local v0, "activeModemCount":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 585
    .local v1, "imeiList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 587
    .local v2, "meidList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->hasGsm()Z

    move-result v3

    if-eqz v3, :cond_49

    and-int/lit8 v3, p2, 0x1

    if-eqz v3, :cond_49

    .line 588
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_35
    if-ge v3, v0, :cond_49

    .line 589
    iget-object v4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v4, v3}, Landroid/telephony/TelephonyManager;->getImei(I)Ljava/lang/String;

    move-result-object v4

    .line 590
    .local v4, "imei":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_46

    .line 591
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 588
    .end local v4    # "imei":Ljava/lang/String;
    :cond_46
    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    .line 596
    .end local v3    # "i":I
    :cond_49
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->hasCdma()Z

    move-result v3

    if-eqz v3, :cond_68

    and-int/lit8 v3, p2, 0x2

    if-eqz v3, :cond_68

    .line 597
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_54
    if-ge v3, v0, :cond_68

    .line 598
    iget-object v4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v4, v3}, Landroid/telephony/TelephonyManager;->getMeid(I)Ljava/lang/String;

    move-result-object v4

    .line 599
    .local v4, "meid":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_65

    .line 600
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 597
    .end local v4    # "meid":Ljava/lang/String;
    :cond_65
    add-int/lit8 v3, v3, 0x1

    goto :goto_54

    .line 605
    .end local v3    # "i":I
    :cond_68
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceLockControllerConnector()Lcom/android/server/devicelock/DeviceLockControllerConnector;

    move-result-object v3

    new-instance v4, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;

    invoke-direct {v4, p0, v2, p1, v1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$7;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Ljava/util/List;Landroid/devicelock/IGetDeviceIdCallback;Ljava/util/List;)V

    invoke-interface {v3, v4}, Lcom/android/server/devicelock/DeviceLockControllerConnector;->getDeviceId(Landroid/os/OutcomeReceiver;)V

    .line 641
    return-void
.end method

.method public getKioskApps(Landroid/devicelock/IGetKioskAppsCallback;)V
    .registers 9
    .param p1, "callback"    # Landroid/devicelock/IGetKioskAppsCallback;

    .line 671
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 673
    .local v0, "kioskApps":Landroid/util/ArrayMap;
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    .line 674
    .local v1, "userHandle":Landroid/os/UserHandle;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 676
    .local v2, "identity":J
    :try_start_d
    iget-object v4, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mRoleManager:Landroid/app/role/RoleManager;

    const-string v5, "android.app.role.FINANCED_DEVICE_KIOSK"

    invoke-virtual {v4, v5, v1}, Landroid/app/role/RoleManager;->getRoleHoldersAsUser(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v4

    .line 679
    .local v4, "roleHolders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_27

    .line 680
    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v6, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 683
    :cond_27
    invoke-interface {p1, v0}, Landroid/devicelock/IGetKioskAppsCallback;->onKioskAppsReceived(Ljava/util/Map;)V
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_2a} :catch_2d
    .catchall {:try_start_d .. :try_end_2a} :catchall_2b

    .line 687
    .end local v4    # "roleHolders":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_36

    :catchall_2b
    move-exception v4

    goto :goto_3b

    .line 684
    :catch_2d
    move-exception v4

    .line 685
    .local v4, "e":Landroid/os/RemoteException;
    :try_start_2e
    const-string v5, "DeviceLockServiceImpl"

    const-string v6, "getKioskApps() - Unable to send result to the callback"

    invoke-static {v5, v6, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_35
    .catchall {:try_start_2e .. :try_end_35} :catchall_2b

    .line 687
    nop

    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_36
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 688
    nop

    .line 689
    return-void

    .line 687
    :goto_3b
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 688
    throw v4
.end method

.method public isDeviceLocked(Landroid/devicelock/IIsDeviceLockedCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/devicelock/IIsDeviceLockedCallback;

    .line 530
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->checkCallerPermission()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 532
    :try_start_6
    new-instance v0, Landroid/devicelock/ParcelableException;

    new-instance v1, Ljava/lang/SecurityException;

    invoke-direct {v1}, Ljava/lang/SecurityException;-><init>()V

    invoke-direct {v0, v1}, Landroid/devicelock/ParcelableException;-><init>(Ljava/lang/Exception;)V

    invoke-interface {p1, v0}, Landroid/devicelock/IIsDeviceLockedCallback;->onError(Landroid/devicelock/ParcelableException;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_13} :catch_14

    .line 535
    goto :goto_1c

    .line 533
    :catch_14
    move-exception v0

    .line 534
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "DeviceLockServiceImpl"

    const-string v2, "isDeviceLocked() - Unable to send error to the callback"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 536
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1c
    return-void

    .line 539
    :cond_1d
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceLockControllerConnector()Lcom/android/server/devicelock/DeviceLockControllerConnector;

    move-result-object v0

    new-instance v1, Lcom/android/server/devicelock/DeviceLockServiceImpl$6;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$6;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/devicelock/IIsDeviceLockedCallback;)V

    invoke-interface {v0, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnector;->isDeviceLocked(Landroid/os/OutcomeReceiver;)V

    .line 560
    return-void
.end method

.method public lockDevice(Landroid/devicelock/ILockUnlockDeviceCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/devicelock/ILockUnlockDeviceCallback;

    .line 500
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->checkCallerPermission()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 502
    :try_start_6
    new-instance v0, Landroid/devicelock/ParcelableException;

    new-instance v1, Ljava/lang/SecurityException;

    invoke-direct {v1}, Ljava/lang/SecurityException;-><init>()V

    invoke-direct {v0, v1}, Landroid/devicelock/ParcelableException;-><init>(Ljava/lang/Exception;)V

    invoke-interface {p1, v0}, Landroid/devicelock/ILockUnlockDeviceCallback;->onError(Landroid/devicelock/ParcelableException;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_13} :catch_14

    .line 505
    goto :goto_1c

    .line 503
    :catch_14
    move-exception v0

    .line 504
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "DeviceLockServiceImpl"

    const-string v2, "lockDevice() - Unable to send error to the callback"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 506
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1c
    return-void

    .line 509
    :cond_1d
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceLockControllerConnector()Lcom/android/server/devicelock/DeviceLockControllerConnector;

    move-result-object v0

    .line 510
    const-string v1, "Device locked"

    invoke-direct {p0, p1, v1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getLockUnlockOutcomeReceiver(Landroid/devicelock/ILockUnlockDeviceCallback;Ljava/lang/String;)Landroid/os/OutcomeReceiver;

    move-result-object v1

    .line 509
    invoke-interface {v0, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnector;->lockDevice(Landroid/os/OutcomeReceiver;)V

    .line 511
    return-void
.end method

.method onUserAdded(Landroid/os/UserHandle;)V
    .registers 2
    .param p1, "userHandle"    # Landroid/os/UserHandle;

    .line 391
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->disableDlcIfNeeded(Landroid/os/UserHandle;)V

    .line 392
    return-void
.end method

.method onUserSetupCompleted(Landroid/os/UserHandle;)V
    .registers 4
    .param p1, "userHandle"    # Landroid/os/UserHandle;

    .line 445
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceLockControllerConnector(Landroid/os/UserHandle;)Lcom/android/server/devicelock/DeviceLockControllerConnector;

    move-result-object v0

    new-instance v1, Lcom/android/server/devicelock/DeviceLockServiceImpl$4;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$4;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;)V

    invoke-interface {v0, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnector;->onUserSetupCompleted(Landroid/os/OutcomeReceiver;)V

    .line 456
    return-void
.end method

.method onUserSwitching(Landroid/os/UserHandle;)V
    .registers 4
    .param p1, "userHandle"    # Landroid/os/UserHandle;

    .line 395
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->enableDlcIfNeeded(Landroid/os/UserHandle;)V

    .line 396
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceLockControllerConnector(Landroid/os/UserHandle;)Lcom/android/server/devicelock/DeviceLockControllerConnector;

    move-result-object v0

    new-instance v1, Lcom/android/server/devicelock/DeviceLockServiceImpl$1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$1;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;)V

    invoke-interface {v0, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnector;->onUserSwitching(Landroid/os/OutcomeReceiver;)V

    .line 407
    return-void
.end method

.method onUserUnlocked(Landroid/content/Context;Landroid/os/UserHandle;)V
    .registers 5
    .param p1, "userContext"    # Landroid/content/Context;
    .param p2, "userHandle"    # Landroid/os/UserHandle;

    .line 410
    invoke-direct {p0, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->enableDlcIfNeeded(Landroid/os/UserHandle;)V

    .line 411
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;Landroid/os/UserHandle;Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 426
    return-void
.end method

.method public removeFinancedDeviceKioskRole(Ljava/lang/String;Landroid/os/RemoteCallback;)V
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 755
    invoke-direct {p0, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->checkDeviceLockControllerPermission(Landroid/os/RemoteCallback;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 756
    return-void

    .line 759
    :cond_7
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 760
    .local v0, "userHandle":Landroid/os/UserHandle;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v8

    .line 765
    .local v8, "identity":J
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v10

    .line 766
    .local v10, "packageManager":Landroid/content/pm/PackageManager;
    const v4, 0x8000

    const/4 v5, 0x0

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    move-object v1, v10

    move-object v3, p1

    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/pm/PackageManager;->updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;)V

    .line 769
    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mRoleManager:Landroid/app/role/RoleManager;

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    .line 770
    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v6

    new-instance v7, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0, v8, v9, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/devicelock/DeviceLockServiceImpl;JLandroid/os/RemoteCallback;)V

    .line 769
    const-string v2, "android.app.role.FINANCED_DEVICE_KIOSK"

    const/4 v4, 0x1

    move-object v5, v0

    invoke-virtual/range {v1 .. v7}, Landroid/app/role/RoleManager;->removeRoleHolderAsUser(Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 773
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 774
    return-void
.end method

.method public setCallerAllowedToSendUndismissibleNotifications(ZLandroid/os/RemoteCallback;)V
    .registers 7
    .param p1, "allowed"    # Z
    .param p2, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 826
    invoke-direct {p0, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->checkDeviceLockControllerPermission(Landroid/os/RemoteCallback;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 827
    return-void

    .line 829
    :cond_7
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 830
    .local v0, "result":Landroid/os/Bundle;
    nop

    .line 831
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    const-string v3, "android:system_exempt_from_dismissible_notifications"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->setAppOpsModes(ILjava/lang/String;[Ljava/lang/String;Z)Z

    move-result v1

    .line 830
    const-string v2, "KEY_REMOTE_CALLBACK_RESULT"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 833
    invoke-virtual {p2, v0}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 834
    return-void
.end method

.method public setCallerExemptFromActivityBgStartRestrictionState(ZLandroid/os/RemoteCallback;)V
    .registers 7
    .param p1, "exempt"    # Z
    .param p2, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 807
    invoke-direct {p0, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->checkDeviceLockControllerPermission(Landroid/os/RemoteCallback;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 808
    return-void

    .line 810
    :cond_7
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 811
    .local v0, "result":Landroid/os/Bundle;
    nop

    .line 812
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    const-string v3, "android:system_exempt_from_activity_bg_start_restriction"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3, p1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->setAppOpsModes(ILjava/lang/String;[Ljava/lang/String;Z)Z

    move-result v1

    .line 811
    const-string v2, "KEY_REMOTE_CALLBACK_RESULT"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 815
    invoke-virtual {p2, v0}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 816
    return-void
.end method

.method public setDeviceFinalized(ZLandroid/os/RemoteCallback;)V
    .registers 7
    .param p1, "finalized"    # Z
    .param p2, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 1072
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mPersistentStore:Lcom/android/server/devicelock/DeviceLockPersistentStore;

    invoke-virtual {v0, p1}, Lcom/android/server/devicelock/DeviceLockPersistentStore;->scheduleWrite(Z)V

    .line 1073
    invoke-static {}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 1074
    .local v0, "user":Landroid/os/UserHandle;
    invoke-direct {p0, v0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->canDlcBeDisabledForFinalizedUser(Landroid/os/UserHandle;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 1075
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->setDeviceLockControllerPackageEnabledState(Landroid/os/UserHandle;Z)V

    .line 1076
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Device finalized for user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ". Disabling DLC."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DeviceLockServiceImpl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1079
    :cond_31
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 1080
    .local v1, "result":Landroid/os/Bundle;
    const-string v2, "KEY_REMOTE_CALLBACK_RESULT"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1081
    invoke-virtual {p2, v1}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 1082
    return-void
.end method

.method public setPostNotificationsSystemFixed(ZLandroid/os/RemoteCallback;)V
    .registers 14
    .param p1, "systemFixed"    # Z
    .param p2, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 1087
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v6

    .line 1088
    .local v6, "userHandle":Landroid/os/UserHandle;
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    .line 1089
    .local v7, "packageManager":Landroid/content/pm/PackageManager;
    const/16 v8, 0x10

    .line 1090
    .local v8, "permissionFlags":I
    if-eqz p1, :cond_11

    const/16 v0, 0x10

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    move v4, v0

    .line 1091
    .local v4, "newFlagValues":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v9

    .line 1093
    .local v9, "identity":J
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v7, v0, v1, v6}, Landroid/content/pm/PackageManager;->grantRuntimePermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 1095
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mServiceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v2, v0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    const/16 v3, 0x10

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    move-object v0, v7

    move-object v5, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/pm/PackageManager;->updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;)V

    .line 1098
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1100
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1101
    .local v0, "result":Landroid/os/Bundle;
    const-string v1, "KEY_REMOTE_CALLBACK_RESULT"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1102
    invoke-virtual {p2, v0}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 1103
    return-void
.end method

.method public setUidExemptFromRestrictionsState(IZLandroid/os/RemoteCallback;)V
    .registers 12
    .param p1, "uid"    # I
    .param p2, "exempt"    # Z
    .param p3, "remoteCallback"    # Landroid/os/RemoteCallback;

    .line 890
    invoke-direct {p0, p3}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->checkDeviceLockControllerPermission(Landroid/os/RemoteCallback;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 891
    return-void

    .line 893
    :cond_7
    const/4 v0, 0x0

    .line 894
    .local v0, "setAppOpsResult":Z
    const/4 v1, 0x0

    .line 896
    .local v1, "setPowerExemptionResult":Z
    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v2

    .line 897
    .local v2, "packageNames":[Ljava/lang/String;
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_30

    array-length v5, v2

    if-ge v5, v3, :cond_1b

    goto :goto_30

    .line 900
    :cond_1b
    aget-object v5, v2, v4

    const-string v6, "android:system_exempt_from_hibernation"

    const-string v7, "android:system_exempt_from_power_restrictions"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, p1, v5, v6, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->setAppOpsModes(ILjava/lang/String;[Ljava/lang/String;Z)Z

    move-result v0

    .line 903
    aget-object v5, v2, v4

    invoke-direct {p0, v5, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->setPowerExemptionForPackage(Ljava/lang/String;Z)Z

    move-result v1

    goto :goto_48

    .line 898
    :cond_30
    :goto_30
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Can not find package name for given uid: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "DeviceLockServiceImpl"

    invoke-static {v6, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 905
    :goto_48
    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->setNetworkPolicyForUid(IZ)Z

    move-result v5

    .line 906
    .local v5, "setNetworkPolicyResult":Z
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 907
    .local v6, "result":Landroid/os/Bundle;
    if-eqz v0, :cond_58

    if-eqz v1, :cond_58

    if-eqz v5, :cond_58

    goto :goto_59

    :cond_58
    move v3, v4

    :goto_59
    const-string v4, "KEY_REMOTE_CALLBACK_RESULT"

    invoke-virtual {v6, v4, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 909
    invoke-virtual {p3, v6}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 910
    return-void
.end method

.method public unlockDevice(Landroid/devicelock/ILockUnlockDeviceCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/devicelock/ILockUnlockDeviceCallback;

    .line 515
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->checkCallerPermission()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 517
    :try_start_6
    new-instance v0, Landroid/devicelock/ParcelableException;

    new-instance v1, Ljava/lang/SecurityException;

    invoke-direct {v1}, Ljava/lang/SecurityException;-><init>()V

    invoke-direct {v0, v1}, Landroid/devicelock/ParcelableException;-><init>(Ljava/lang/Exception;)V

    invoke-interface {p1, v0}, Landroid/devicelock/ILockUnlockDeviceCallback;->onError(Landroid/devicelock/ParcelableException;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_13} :catch_14

    .line 520
    goto :goto_1c

    .line 518
    :catch_14
    move-exception v0

    .line 519
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "DeviceLockServiceImpl"

    const-string v2, "unlockDevice() - Unable to send error to the callback"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 521
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1c
    return-void

    .line 524
    :cond_1d
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getDeviceLockControllerConnector()Lcom/android/server/devicelock/DeviceLockControllerConnector;

    move-result-object v0

    .line 525
    const-string v1, "Device unlocked"

    invoke-direct {p0, p1, v1}, Lcom/android/server/devicelock/DeviceLockServiceImpl;->getLockUnlockOutcomeReceiver(Landroid/devicelock/ILockUnlockDeviceCallback;Ljava/lang/String;)Landroid/os/OutcomeReceiver;

    move-result-object v1

    .line 524
    invoke-interface {v0, v1}, Lcom/android/server/devicelock/DeviceLockControllerConnector;->unlockDevice(Landroid/os/OutcomeReceiver;)V

    .line 526
    return-void
.end method
