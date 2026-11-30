.class public Lcom/android/server/uwb/UwbInjector;
.super Ljava/lang/Object;
.source "UwbInjector.java"


# static fields
.field private static sOverridePackageImportance:Ljava/util/Map;


# instance fields
.field private final mContext:Lcom/android/server/uwb/UwbContext;

.field private mDefaultPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

.field private final mDeviceConfigFacade:Lcom/android/server/uwb/DeviceConfigFacade;

.field private final mLooper:Landroid/os/Looper;

.field private final mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

.field private final mPermissionManager:Landroid/permission/PermissionManager;

.field private final mPoseLock:Ljava/util/concurrent/locks/ReentrantLock;

.field private mPoseSourceRefCount:I

.field private final mProfileManager:Lcom/android/server/uwb/pm/ProfileManager;

.field private final mSystemBuildProperties:Lcom/android/server/uwb/SystemBuildProperties;

.field private final mTimesyncManager:Lcom/android/server/uwb/timesync/TimesyncManager;

.field private final mUciLogModeStore:Lcom/android/server/uwb/UciLogModeStore;

.field private final mUserManager:Landroid/os/UserManager;

.field private final mUwbConfigStore:Lcom/android/server/uwb/UwbConfigStore;

.field private final mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

.field private final mUwbDiagnostics:Lcom/android/server/uwb/UwbDiagnostics;

.field private final mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

.field private final mUwbMultichipData:Lcom/android/server/uwb/multchip/UwbMultichipData;

.field private final mUwbService:Lcom/android/server/uwb/UwbServiceCore;

.field private final mUwbSessionManager:Lcom/android/server/uwb/UwbSessionManager;

.field private final mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 436
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/uwb/UwbInjector;->sOverridePackageImportance:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/uwb/UwbContext;)V
    .registers 14

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseLock:Ljava/util/concurrent/locks/ReentrantLock;

    const/4 v0, 0x0

    .line 114
    iput v0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseSourceRefCount:I

    .line 120
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "UwbService"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 121
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 122
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v10

    iput-object v10, p0, Lcom/android/server/uwb/UwbInjector;->mLooper:Landroid/os/Looper;

    .line 124
    iput-object p1, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    .line 125
    const-class v0, Landroid/permission/PermissionManager;

    invoke-virtual {p1, v0}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/permission/PermissionManager;

    iput-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 126
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p1, v0}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    iput-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mUserManager:Landroid/os/UserManager;

    .line 127
    new-instance v0, Lcom/android/server/uwb/UwbConfigStore;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v10}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 128
    invoke-static {}, Lcom/android/server/uwb/UwbConfigStore;->createSharedFiles()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, p1, v1, p0, v2}, Lcom/android/server/uwb/UwbConfigStore;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/uwb/UwbInjector;Ljava/util/List;)V

    iput-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mUwbConfigStore:Lcom/android/server/uwb/UwbConfigStore;

    .line 129
    new-instance v1, Lcom/android/server/uwb/pm/ProfileManager;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2, v10}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v1, p1, v2, v0, p0}, Lcom/android/server/uwb/pm/ProfileManager;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/uwb/UwbConfigStore;Lcom/android/server/uwb/UwbInjector;)V

    iput-object v1, p0, Lcom/android/server/uwb/UwbInjector;->mProfileManager:Lcom/android/server/uwb/pm/ProfileManager;

    .line 131
    new-instance v0, Lcom/android/server/uwb/UwbSettingsStore;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v10}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Landroid/util/AtomicFile;

    new-instance v3, Ljava/io/File;

    .line 133
    invoke-static {}, Lcom/android/server/uwb/UwbInjector;->getDeviceProtectedDataDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "UwbSettingsStore.xml"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-direct {v0, p1, v1, v2, p0}, Lcom/android/server/uwb/UwbSettingsStore;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/util/AtomicFile;Lcom/android/server/uwb/UwbInjector;)V

    iput-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    .line 135
    new-instance v1, Lcom/android/server/uwb/multchip/UwbMultichipData;

    invoke-direct {v1, p1}, Lcom/android/server/uwb/multchip/UwbMultichipData;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/server/uwb/UwbInjector;->mUwbMultichipData:Lcom/android/server/uwb/multchip/UwbMultichipData;

    .line 136
    new-instance v2, Lcom/android/server/uwb/UciLogModeStore;

    invoke-direct {v2, v0}, Lcom/android/server/uwb/UciLogModeStore;-><init>(Lcom/android/server/uwb/UwbSettingsStore;)V

    iput-object v2, p0, Lcom/android/server/uwb/UwbInjector;->mUciLogModeStore:Lcom/android/server/uwb/UciLogModeStore;

    .line 137
    new-instance v4, Lcom/android/server/uwb/jni/NativeUwbManager;

    invoke-direct {v4, p0, v2, v1}, Lcom/android/server/uwb/jni/NativeUwbManager;-><init>(Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/UciLogModeStore;Lcom/android/server/uwb/multchip/UwbMultichipData;)V

    iput-object v4, p0, Lcom/android/server/uwb/UwbInjector;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 138
    new-instance v0, Lcom/android/server/uwb/UwbCountryCode;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v10}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p1, v4, v1, p0}, Lcom/android/server/uwb/UwbCountryCode;-><init>(Landroid/content/Context;Lcom/android/server/uwb/jni/NativeUwbManager;Landroid/os/Handler;Lcom/android/server/uwb/UwbInjector;)V

    iput-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    .line 140
    new-instance v5, Lcom/android/server/uwb/UwbMetrics;

    invoke-direct {v5, p0}, Lcom/android/server/uwb/UwbMetrics;-><init>(Lcom/android/server/uwb/UwbInjector;)V

    iput-object v5, p0, Lcom/android/server/uwb/UwbInjector;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    .line 141
    new-instance v1, Lcom/android/server/uwb/DeviceConfigFacade;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2, v10}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v1, v2, p1}, Lcom/android/server/uwb/DeviceConfigFacade;-><init>(Landroid/os/Handler;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/server/uwb/UwbInjector;->mDeviceConfigFacade:Lcom/android/server/uwb/DeviceConfigFacade;

    .line 142
    new-instance v3, Lcom/android/server/uwb/UwbConfigurationManager;

    invoke-direct {v3, v4, p0}, Lcom/android/server/uwb/UwbConfigurationManager;-><init>(Lcom/android/server/uwb/jni/NativeUwbManager;Lcom/android/server/uwb/UwbInjector;)V

    .line 144
    new-instance v7, Lcom/android/server/uwb/UwbSessionNotificationManager;

    invoke-direct {v7, p0}, Lcom/android/server/uwb/UwbSessionNotificationManager;-><init>(Lcom/android/server/uwb/UwbInjector;)V

    .line 146
    new-instance v6, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;

    invoke-direct {v6, p0, v1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;-><init>(Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/DeviceConfigFacade;)V

    .line 148
    new-instance v2, Lcom/android/server/uwb/UwbSessionManager;

    const-class v1, Landroid/app/AlarmManager;

    .line 151
    invoke-virtual {p1, v1}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/app/AlarmManager;

    const-class v1, Landroid/app/ActivityManager;

    .line 152
    invoke-virtual {p1, v1}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    move-object v8, p0

    move-object v11, v10

    move-object v10, v1

    invoke-direct/range {v2 .. v11}, Lcom/android/server/uwb/UwbSessionManager;-><init>(Lcom/android/server/uwb/UwbConfigurationManager;Lcom/android/server/uwb/jni/NativeUwbManager;Lcom/android/server/uwb/UwbMetrics;Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;Lcom/android/server/uwb/UwbSessionNotificationManager;Lcom/android/server/uwb/UwbInjector;Landroid/app/AlarmManager;Landroid/app/ActivityManager;Landroid/os/Looper;)V

    move-object v10, v11

    iput-object v2, v8, Lcom/android/server/uwb/UwbInjector;->mUwbSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    move-object v7, v2

    .line 154
    new-instance v2, Lcom/android/server/uwb/UwbServiceCore;

    move-object v6, v0

    move-object v9, v8

    move-object v8, v3

    move-object v3, p1

    invoke-direct/range {v2 .. v10}, Lcom/android/server/uwb/UwbServiceCore;-><init>(Landroid/content/Context;Lcom/android/server/uwb/jni/NativeUwbManager;Lcom/android/server/uwb/UwbMetrics;Lcom/android/server/uwb/UwbCountryCode;Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbConfigurationManager;Lcom/android/server/uwb/UwbInjector;Landroid/os/Looper;)V

    move-object v8, v9

    iput-object v2, v8, Lcom/android/server/uwb/UwbInjector;->mUwbService:Lcom/android/server/uwb/UwbServiceCore;

    .line 156
    new-instance p0, Lcom/android/server/uwb/SystemBuildProperties;

    invoke-direct {p0}, Lcom/android/server/uwb/SystemBuildProperties;-><init>()V

    iput-object p0, v8, Lcom/android/server/uwb/UwbInjector;->mSystemBuildProperties:Lcom/android/server/uwb/SystemBuildProperties;

    .line 157
    new-instance p1, Lcom/android/server/uwb/UwbDiagnostics;

    invoke-direct {p1, v3, v8, p0}, Lcom/android/server/uwb/UwbDiagnostics;-><init>(Landroid/content/Context;Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/SystemBuildProperties;)V

    iput-object p1, v8, Lcom/android/server/uwb/UwbInjector;->mUwbDiagnostics:Lcom/android/server/uwb/UwbDiagnostics;

    .line 158
    new-instance p0, Lcom/android/server/uwb/timesync/TimesyncManager;

    invoke-direct {p0, v3, v8}, Lcom/android/server/uwb/timesync/TimesyncManager;-><init>(Landroid/content/Context;Lcom/android/server/uwb/UwbInjector;)V

    iput-object p0, v8, Lcom/android/server/uwb/UwbInjector;->mTimesyncManager:Lcom/android/server/uwb/timesync/TimesyncManager;

    return-void
.end method

.method private createPackageContextAsUser(I)Landroid/content/Context;
    .registers 7

    .line 401
    const-string v0, "UwbInjector"

    const/4 v1, 0x0

    :try_start_3
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 402
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    const/4 v4, 0x0

    .line 401
    invoke-virtual {p0, v2, v4, v3}, Landroid/content/ContextWrapper;->createPackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object p0
    :try_end_12
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_12} :catch_27

    if-nez p0, :cond_26

    .line 408
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Unable to retrieve user context for "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_26
    return-object p0

    .line 404
    :catch_27
    const-string p0, "Unknown package name"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public static getCredentialProtectedDataDirForUser(I)Ljava/io/File;
    .registers 2

    .line 342
    const-string v0, "com.android.uwb"

    invoke-static {v0}, Landroid/content/ApexEnvironment;->getApexEnvironment(Ljava/lang/String;)Landroid/content/ApexEnvironment;

    move-result-object v0

    .line 343
    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/ApexEnvironment;->getCredentialProtectedDataDirForUser(Landroid/os/UserHandle;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public static getDeviceProtectedDataDir()Ljava/io/File;
    .registers 1

    .line 293
    const-string v0, "com.android.uwb"

    invoke-static {v0}, Landroid/content/ApexEnvironment;->getApexEnvironment(Ljava/lang/String;)Landroid/content/ApexEnvironment;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ApexEnvironment;->getDeviceProtectedDataDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private getPackageImportance(ILjava/lang/String;)I
    .registers 5

    .line 446
    sget-object v0, Lcom/android/server/uwb/UwbInjector;->sOverridePackageImportance:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "UwbInjector"

    if-eqz v0, :cond_1c

    .line 447
    const-string p0, "Overriding package importance for testing"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    sget-object p0, Lcom/android/server/uwb/UwbInjector;->sOverridePackageImportance:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 451
    :cond_1c
    :try_start_1c
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbInjector;->createPackageContextAsUser(I)Landroid/content/Context;

    move-result-object p0

    const-class p1, Landroid/app/ActivityManager;

    .line 452
    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 453
    invoke-virtual {p0, p2}, Landroid/app/ActivityManager;->getPackageImportance(Ljava/lang/String;)I

    move-result p0
    :try_end_2c
    .catch Ljava/lang/SecurityException; {:try_start_1c .. :try_end_2c} :catch_2d

    return p0

    :catch_2d
    move-exception p0

    .line 455
    const-string p1, "Failed to retrieve the app importance"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 p0, 0x3e8

    return p0
.end method

.method public static isForegroundAppOrServiceImportance(I)Z
    .registers 2

    .line 0
    const/16 v0, 0x7d

    if-gt p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private isPrivilegedApp(ILjava/lang/String;)Z
    .registers 3

    .line 520
    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbInjector;->isSystemApp(ILjava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_f

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbInjector;->isAppSignedWithPlatformKey(I)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method private static isValidCountryCode(Ljava/lang/String;)Z
    .registers 3

    if-eqz p0, :cond_1a

    .line 380
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1a

    .line 381
    invoke-virtual {p0}, Ljava/lang/String;->chars()Ljava/util/stream/IntStream;

    move-result-object p0

    new-instance v0, Lcom/android/server/uwb/UwbInjector$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/uwb/UwbInjector$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/IntStream;->allMatch(Ljava/util/function/IntPredicate;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public acquirePoseSource()Lcom/android/uwb/fusion/pose/PoseSourceBase;
    .registers 7

    .line 549
    const-string v0, "Unable to create the configured UWB pose source: "

    iget-object v1, p0, Lcom/android/server/uwb/UwbInjector;->mPoseLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 552
    :try_start_9
    iget v3, p0, Lcom/android/server/uwb/UwbInjector;->mPoseSourceRefCount:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/android/server/uwb/UwbInjector;->mPoseSourceRefCount:I

    .line 554
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnableFilters()Z

    move-result v3
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_16} :catch_53
    .catchall {:try_start_9 .. :try_end_16} :catchall_51

    if-nez v3, :cond_1e

    .line 588
    :goto_18
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v1

    .line 558
    :cond_1e
    :try_start_1e
    iget-object v3, p0, Lcom/android/server/uwb/UwbInjector;->mDefaultPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_20} :catch_53
    .catchall {:try_start_1e .. :try_end_20} :catchall_51

    if-eqz v3, :cond_28

    .line 588
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v3

    .line 563
    :cond_28
    :try_start_28
    sget-object v3, Lcom/android/server/uwb/UwbInjector$1;->$SwitchMap$com$android$server$uwb$DeviceConfigFacade$PoseSourceType:[I

    iget-object v4, p0, Lcom/android/server/uwb/UwbInjector;->mDeviceConfigFacade:Lcom/android/server/uwb/DeviceConfigFacade;

    invoke-virtual {v4}, Lcom/android/server/uwb/DeviceConfigFacade;->getPoseSourceType()Lcom/android/server/uwb/DeviceConfigFacade$PoseSourceType;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aget v3, v3, v4

    if-eq v3, v2, :cond_73

    const/4 v4, 0x2

    const/16 v5, 0x64

    if-eq v3, v4, :cond_69

    const/4 v4, 0x3

    if-eq v3, v4, :cond_5f

    const/4 v4, 0x4

    if-eq v3, v4, :cond_55

    const/4 v4, 0x5

    if-eq v3, v4, :cond_47

    goto :goto_75

    .line 577
    :cond_47
    new-instance v3, Lcom/android/uwb/fusion/pose/IntegPoseSource;

    iget-object v4, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-direct {v3, v4, v5}, Lcom/android/uwb/fusion/pose/IntegPoseSource;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lcom/android/server/uwb/UwbInjector;->mDefaultPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    goto :goto_75

    :catchall_51
    move-exception v0

    goto :goto_98

    :catch_53
    move-exception v3

    goto :goto_7d

    .line 574
    :cond_55
    new-instance v3, Lcom/android/uwb/fusion/pose/SixDofPoseSource;

    iget-object v4, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-direct {v3, v4, v5}, Lcom/android/uwb/fusion/pose/SixDofPoseSource;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lcom/android/server/uwb/UwbInjector;->mDefaultPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    goto :goto_75

    .line 571
    :cond_5f
    new-instance v3, Lcom/android/uwb/fusion/pose/GyroPoseSource;

    iget-object v4, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-direct {v3, v4, v5}, Lcom/android/uwb/fusion/pose/GyroPoseSource;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lcom/android/server/uwb/UwbInjector;->mDefaultPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    goto :goto_75

    .line 568
    :cond_69
    new-instance v3, Lcom/android/uwb/fusion/pose/RotationPoseSource;

    iget-object v4, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-direct {v3, v4, v5}, Lcom/android/uwb/fusion/pose/RotationPoseSource;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lcom/android/server/uwb/UwbInjector;->mDefaultPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    goto :goto_75

    .line 565
    :cond_73
    iput-object v1, p0, Lcom/android/server/uwb/UwbInjector;->mDefaultPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    .line 581
    :goto_75
    iget-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mDefaultPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_77} :catch_53
    .catchall {:try_start_28 .. :try_end_77} :catchall_51

    .line 588
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    .line 583
    :goto_7d
    :try_start_7d
    const-string v4, "UwbInjector"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 584
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 583
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 585
    iget v0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseSourceRefCount:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseSourceRefCount:I
    :try_end_97
    .catchall {:try_start_7d .. :try_end_97} :catchall_51

    goto :goto_18

    .line 588
    :goto_98
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 589
    throw v0
.end method

.method public checkUwbRangingPermissionForStartDataDelivery(Landroid/content/AttributionSource;Ljava/lang/String;)Z
    .registers 4

    .line 277
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v0, "android.permission.UWB_RANGING"

    invoke-virtual {p0, v0, p1, p2}, Landroid/permission/PermissionManager;->checkPermissionForStartDataDelivery(Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public createFilterEngine(Lcom/android/uwb/fusion/pose/PoseSourceBase;)Lcom/android/uwb/fusion/UwbFilterEngine;
    .registers 11

    .line 617
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object p0

    .line 618
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnableFilters()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    .line 624
    :cond_c
    :try_start_c
    new-instance v0, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter;

    .line 625
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getFilterAngleWindow()I

    move-result v2

    .line 626
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getFilterAngleInliersPercent()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    invoke-direct {v0, v2, v3}, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter;-><init>(IF)V

    .line 627
    new-instance v2, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter;

    .line 628
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getFilterAngleWindow()I

    move-result v3

    .line 629
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getFilterAngleInliersPercent()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    invoke-direct {v2, v3, v5}, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter;-><init>(IF)V

    .line 630
    new-instance v3, Lcom/android/uwb/fusion/filtering/MedAvgFilter;

    .line 631
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getFilterDistanceWindow()I

    move-result v5

    .line 632
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getFilterDistanceInliersPercent()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v4

    invoke-direct {v3, v5, v6}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;-><init>(IF)V

    .line 634
    new-instance v4, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;

    invoke-direct {v4, v0, v2, v3}, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;-><init>(Lcom/android/uwb/fusion/filtering/IFilter;Lcom/android/uwb/fusion/filtering/IFilter;Lcom/android/uwb/fusion/filtering/IFilter;)V

    .line 639
    new-instance v0, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    invoke-direct {v0}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;-><init>()V

    invoke-virtual {v0, v4}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->setFilter(Lcom/android/uwb/fusion/filtering/IPositionFilter;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    move-result-object v0

    if-eqz p1, :cond_52

    .line 642
    invoke-virtual {v0, p1}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->setPoseSource(Lcom/android/uwb/fusion/pose/PoseSourceBase;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    goto :goto_52

    :catch_4f
    move-exception v0

    move-object p0, v0

    goto :goto_b1

    .line 646
    :cond_52
    :goto_52
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnablePrimerEstElevation()Z

    move-result p1

    if-eqz p1, :cond_60

    .line 647
    new-instance p1, Lcom/android/uwb/fusion/primers/ElevationPrimer;

    invoke-direct {p1}, Lcom/android/uwb/fusion/primers/ElevationPrimer;-><init>()V

    invoke-virtual {v0, p1}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->addPrimer(Lcom/android/uwb/fusion/primers/IPrimer;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    .line 651
    :cond_60
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnablePrimerAoA()Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 652
    new-instance p1, Lcom/android/uwb/fusion/primers/AoaPrimer;

    invoke-direct {p1}, Lcom/android/uwb/fusion/primers/AoaPrimer;-><init>()V

    invoke-virtual {v0, p1}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->addPrimer(Lcom/android/uwb/fusion/primers/IPrimer;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    .line 656
    :cond_6e
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnablePrimerFov()Z

    move-result p1

    if-eqz p1, :cond_86

    .line 657
    new-instance p1, Lcom/android/uwb/fusion/primers/FovPrimer;

    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getPrimerFovDegree()I

    move-result v2

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    double-to-float v2, v2

    invoke-direct {p1, v2}, Lcom/android/uwb/fusion/primers/FovPrimer;-><init>(F)V

    invoke-virtual {v0, p1}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->addPrimer(Lcom/android/uwb/fusion/primers/IPrimer;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    .line 661
    :cond_86
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnableBackAzimuth()Z

    move-result p1

    if-eqz p1, :cond_ac

    .line 662
    new-instance v2, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;

    .line 663
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getFrontAzimuthRadiansPerSecond()F

    move-result v3

    .line 664
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getBackAzimuthRadiansPerSecond()F

    move-result v4

    .line 665
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getBackAzimuthWindow()I

    move-result v5

    .line 666
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->isEnableBackAzimuthMasking()Z

    move-result v6

    .line 667
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getMirrorScoreStdRadians()F

    move-result v7

    .line 668
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getBackNoiseInfluenceCoeff()F

    move-result v8

    invoke-direct/range {v2 .. v8}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;-><init>(FFIZFF)V

    .line 662
    invoke-virtual {v0, v2}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->addPrimer(Lcom/android/uwb/fusion/primers/IPrimer;)Lcom/android/uwb/fusion/UwbFilterEngine$Builder;

    .line 671
    :cond_ac
    invoke-virtual {v0}, Lcom/android/uwb/fusion/UwbFilterEngine$Builder;->build()Lcom/android/uwb/fusion/UwbFilterEngine;

    move-result-object p0
    :try_end_b0
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_b0} :catch_4f

    return-object p0

    .line 673
    :goto_b1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unable to create UWB filter engine: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UwbInjector"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public dataTransferPhaseConfig()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public enforceUwbRangingPermissionForPreflight(Landroid/content/AttributionSource;)V
    .registers 4

    .line 259
    invoke-virtual {p1}, Landroid/content/AttributionSource;->checkCallingUid()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 263
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v0, "android.permission.UWB_RANGING"

    invoke-virtual {p0, v0, p1}, Landroid/permission/PermissionManager;->checkPermissionForPreflight(Ljava/lang/String;Landroid/content/AttributionSource;)I

    move-result p0

    if-nez p0, :cond_11

    return-void

    .line 266
    :cond_11
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "Caller does not hold UWB_RANGING permission"

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 260
    :cond_19
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid attribution source "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 261
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    .line 260
    const-string v1, ", callingUid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public finishUwbRangingPermissionForDataDelivery(Landroid/content/AttributionSource;)V
    .registers 3

    .line 285
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mPermissionManager:Landroid/permission/PermissionManager;

    const-string v0, "android.permission.UWB_RANGING"

    invoke-virtual {p0, v0, p1}, Landroid/permission/PermissionManager;->finishDataDelivery(Ljava/lang/String;Landroid/content/AttributionSource;)V

    return-void
.end method

.method public getAnyNonPrivilegedAppInAttributionSource(Landroid/content/AttributionSource;)Landroid/content/AttributionSource;
    .registers 4

    :goto_0
    if-eqz p1, :cond_16

    .line 533
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getUid()I

    move-result v0

    .line 534
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 535
    invoke-direct {p0, v0, v1}, Lcom/android/server/uwb/UwbInjector;->isPrivilegedApp(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    return-object p1

    .line 538
    :cond_11
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getNext()Landroid/content/AttributionSource;

    move-result-object p1

    goto :goto_0

    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method public getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;
    .registers 1

    .line 209
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mDeviceConfigFacade:Lcom/android/server/uwb/DeviceConfigFacade;

    return-object p0
.end method

.method public getElapsedSinceBootMillis()J
    .registers 3

    .line 361
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getElapsedSinceBootNanos()J
    .registers 3

    .line 370
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v0

    return-wide v0
.end method

.method public getGlobalSettingsInt(Ljava/lang/String;)I
    .registers 2

    .line 302
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getGlobalSettingsInt(Ljava/lang/String;I)I
    .registers 3

    .line 309
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getGlobalSettingsString(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 317
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;
    .registers 1

    .line 213
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mUwbMultichipData:Lcom/android/server/uwb/multchip/UwbMultichipData;

    return-object p0
.end method

.method public getNativeUwbManager()Lcom/android/server/uwb/jni/NativeUwbManager;
    .registers 1

    .line 193
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    return-object p0
.end method

.method public getOemDefaultCountryCode()Ljava/lang/String;
    .registers 2

    .line 390
    const-string p0, "ro.boot.uwbcountrycode"

    invoke-static {p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 391
    invoke-static {p0}, Lcom/android/server/uwb/UwbInjector;->isValidCountryCode(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    const/4 p0, 0x0

    return-object p0
.end method

.method public getProfileManager()Lcom/android/server/uwb/pm/ProfileManager;
    .registers 1

    .line 181
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mProfileManager:Lcom/android/server/uwb/pm/ProfileManager;

    return-object p0
.end method

.method public getUciLogModeStore()Lcom/android/server/uwb/UciLogModeStore;
    .registers 1

    .line 201
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mUciLogModeStore:Lcom/android/server/uwb/UciLogModeStore;

    return-object p0
.end method

.method public getUserManager()Landroid/os/UserManager;
    .registers 1

    .line 170
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mUserManager:Landroid/os/UserManager;

    return-object p0
.end method

.method public getUwbConfigStore()Lcom/android/server/uwb/UwbConfigStore;
    .registers 1

    .line 185
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mUwbConfigStore:Lcom/android/server/uwb/UwbConfigStore;

    return-object p0
.end method

.method public getUwbCountryCode()Lcom/android/server/uwb/UwbCountryCode;
    .registers 1

    .line 197
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mUwbCountryCode:Lcom/android/server/uwb/UwbCountryCode;

    return-object p0
.end method

.method public getUwbDiagnostics()Lcom/android/server/uwb/UwbDiagnostics;
    .registers 1

    .line 221
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mUwbDiagnostics:Lcom/android/server/uwb/UwbDiagnostics;

    return-object p0
.end method

.method public getUwbMetrics()Lcom/android/server/uwb/UwbMetrics;
    .registers 1

    .line 205
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mUwbMetrics:Lcom/android/server/uwb/UwbMetrics;

    return-object p0
.end method

.method public getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;
    .registers 1

    .line 217
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mUwbService:Lcom/android/server/uwb/UwbServiceCore;

    return-object p0
.end method

.method public getUwbServiceLooper()Landroid/os/Looper;
    .registers 1

    .line 166
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mLooper:Landroid/os/Looper;

    return-object p0
.end method

.method public getUwbSessionManager()Lcom/android/server/uwb/UwbSessionManager;
    .registers 1

    .line 225
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mUwbSessionManager:Lcom/android/server/uwb/UwbSessionManager;

    return-object p0
.end method

.method public getUwbSettingsStore()Lcom/android/server/uwb/UwbSettingsStore;
    .registers 1

    .line 189
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mUwbSettingsStore:Lcom/android/server/uwb/UwbSettingsStore;

    return-object p0
.end method

.method public getWallClockMillis()J
    .registers 3

    .line 352
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public isAppSignedWithPlatformKey(I)Z
    .registers 3

    .line 432
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v0, 0x3e8

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->checkSignatures(II)I

    move-result p0

    if-nez p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public isCccSupportedTwoByteConfigIdLittleEndian()Z
    .registers 2

    .line 510
    iget-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 511
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f020005

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public isForegroundAppOrService(ILjava/lang/String;)Z
    .registers 5

    .line 467
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 469
    :try_start_4
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbInjector;->getPackageImportance(ILjava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lcom/android/server/uwb/UwbInjector;->isForegroundAppOrServiceImportance(I)Z

    move-result p0
    :try_end_c
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_c} :catch_12
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 474
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_10
    move-exception p0

    goto :goto_1f

    :catch_12
    move-exception p0

    .line 471
    :try_start_13
    const-string p1, "UwbInjector"

    const-string p2, "Failed to retrieve the app importance"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1a
    .catchall {:try_start_13 .. :try_end_1a} :catchall_10

    .line 474
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x0

    return p0

    :goto_1f
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 475
    throw p0
.end method

.method public isGeocoderPresent()Z
    .registers 1

    .line 249
    invoke-static {}, Landroid/location/Geocoder;->isPresent()Z

    move-result p0

    return p0
.end method

.method public isMulticastListNtfV2Supported()Z
    .registers 2

    .line 492
    iget-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 493
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f020010

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public isMulticastListRspV2Supported()Z
    .registers 2

    .line 501
    iget-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 502
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbContext;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f020011

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public isSystemApp(ILjava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 417
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbInjector;->createPackageContextAsUser(I)Landroid/content/Context;

    move-result-object p0

    .line 418
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 419
    invoke-virtual {p0, p2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 420
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_f} :catch_16

    and-int/lit16 p0, p0, 0x81

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    return v0

    :catch_16
    move-exception p0

    .line 425
    const-string p1, "UwbInjector"

    const-string p2, "Failed to get the app info"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method public makeGeocoder()Landroid/location/Geocoder;
    .registers 2

    .line 242
    new-instance v0, Landroid/location/Geocoder;

    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-direct {v0, p0}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public makeServiceProfileData(Lcom/android/server/uwb/data/ServiceProfileData$DataSource;)Lcom/android/server/uwb/data/ServiceProfileData;
    .registers 2

    .line 177
    new-instance p0, Lcom/android/server/uwb/data/ServiceProfileData;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/data/ServiceProfileData;-><init>(Lcom/android/server/uwb/data/ServiceProfileData$DataSource;)V

    return-object p0
.end method

.method public makeUwbShellCommand(Lcom/android/server/uwb/UwbServiceImpl;)Lcom/android/server/uwb/UwbShellCommand;
    .registers 4

    .line 234
    new-instance v0, Lcom/android/server/uwb/UwbShellCommand;

    iget-object v1, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-direct {v0, p0, p1, v1}, Lcom/android/server/uwb/UwbShellCommand;-><init>(Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/UwbServiceImpl;Landroid/content/Context;)V

    return-object v0
.end method

.method public registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    .registers 4

    .line 326
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mContext:Lcom/android/server/uwb/UwbContext;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method public releasePoseSource()V
    .registers 2

    .line 597
    iget-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 600
    :try_start_5
    iget v0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseSourceRefCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseSourceRefCount:I

    if-gtz v0, :cond_1a

    .line 601
    iget-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mDefaultPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    if-eqz v0, :cond_1a

    .line 602
    invoke-virtual {v0}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->close()V

    const/4 v0, 0x0

    .line 603
    iput-object v0, p0, Lcom/android/server/uwb/UwbInjector;->mDefaultPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_18

    goto :goto_1a

    :catchall_18
    move-exception v0

    goto :goto_20

    .line 606
    :cond_1a
    :goto_1a
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :goto_20
    iget-object p0, p0, Lcom/android/server/uwb/UwbInjector;->mPoseLock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 607
    throw v0
.end method

.method public resetOverridePackageImportance(Ljava/lang/String;)V
    .registers 2

    .line 441
    sget-object p0, Lcom/android/server/uwb/UwbInjector;->sOverridePackageImportance:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I
    .registers 5

    .line 481
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    .line 482
    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    int-to-long v0, p2

    .line 484
    :try_start_8
    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v0, v1, p2}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_14
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_8 .. :try_end_14} :catch_15

    return p0

    :catch_15
    move-exception p1

    .line 486
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 487
    throw p1
.end method

.method public setOverridePackageImportance(Ljava/lang/String;I)V
    .registers 3

    .line 438
    sget-object p0, Lcom/android/server/uwb/UwbInjector;->sOverridePackageImportance:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
