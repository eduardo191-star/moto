.class public Lcom/android/server/scheduling/RebootReadinessManagerService;
.super Landroid/scheduling/IRebootReadinessManager$Stub;
.source "RebootReadinessManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/scheduling/RebootReadinessManagerService$Lifecycle;
    }
.end annotation


# static fields
.field private static final DEFAULT_ALARM_CLOCK_THRESHOLD_MS:J

.field private static final DEFAULT_INTERACTIVITY_THRESHOLD_MS:J

.field private static final DEFAULT_LOGGING_BLOCKING_ENTITY_THRESHOLD_MS:J

.field private static final DEFAULT_POLLING_INTERVAL_WHILE_ACTIVE_MS:J


# instance fields
.field private mActivePollingIntervalMs:J

.field private final mActivityManager:Landroid/app/ActivityManager;

.field private mAlarmClockThresholdMs:J

.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private mBlockedByTethering:Z

.field private final mCallbacks:Landroid/os/RemoteCallbackList;

.field private final mCallingUidToPackageMap:Landroid/util/SparseArray;

.field private mCanceled:Z

.field private final mContext:Landroid/content/Context;

.field private mDisableAppActivityCheck:Z

.field private mDisableInteractivityCheck:Z

.field private mDisableSubsystemsCheck:Z

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mHandler:Landroid/os/Handler;

.field private mInteractivityThresholdMs:J

.field private mLastTimeNotInteractiveMs:J

.field private final mLock:Ljava/lang/Object;

.field private mLoggingBlockingEntityThresholdMs:J

.field private final mPollStateListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mPollingStartTimeMs:J

.field private mReadyToReboot:Z

.field private final mRebootReadinessLogger:Lcom/android/server/scheduling/RebootReadinessLogger;

.field private final mTetheringEventCallback:Landroid/net/TetheringManager$TetheringEventCallback;

.field private mTimesBlockedByAppActivity:I

.field private mTimesBlockedByInteractivity:I

.field private mTimesBlockedBySubsystems:I

.field private final mUserPresentReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$0hNN0I-fcXaxVKvsb0ry14cZbZ4(Lcom/android/server/scheduling/RebootReadinessManagerService;Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/scheduling/RebootReadinessManagerService;->lambda$new$1(Landroid/provider/DeviceConfig$Properties;)V

    return-void
.end method

.method public static synthetic $r8$lambda$4ckce_1AopXAd_a_iTC4K66Oq6E(Lcom/android/server/scheduling/RebootReadinessManagerService;Ljava/util/List;Landroid/scheduling/IRequestRebootReadinessStatusListener;Ljava/util/List;Ljava/util/concurrent/CountDownLatch;Landroid/os/Bundle;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/scheduling/RebootReadinessManagerService;->lambda$checkSystemComponentsState$3(Ljava/util/List;Landroid/scheduling/IRequestRebootReadinessStatusListener;Ljava/util/List;Ljava/util/concurrent/CountDownLatch;Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MeDFzj_xPTgXXDEXyzeNROqlqJs(Lcom/android/server/scheduling/RebootReadinessManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->pollRebootReadinessState()V

    return-void
.end method

.method public static synthetic $r8$lambda$OSkOLLy5YZMOT5O2q70NYqZlQW8(Lcom/android/server/scheduling/RebootReadinessManagerService;Landroid/scheduling/IRequestRebootReadinessStatusListener;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/scheduling/RebootReadinessManagerService;->lambda$addRequestRebootReadinessStatusListener$2(Landroid/scheduling/IRequestRebootReadinessStatusListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nODRGbqWrSBuu9sV86m4F1vkMiM(Lcom/android/server/scheduling/RebootReadinessManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/scheduling/RebootReadinessManagerService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmBlockedByTethering(Lcom/android/server/scheduling/RebootReadinessManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mBlockedByTethering:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUserPresent(Lcom/android/server/scheduling/RebootReadinessManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->handleUserPresent()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnoteInteractivityStateChanged(Lcom/android/server/scheduling/RebootReadinessManagerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/scheduling/RebootReadinessManagerService;->noteInteractivityStateChanged(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 104
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x5

    .line 105
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    sput-wide v1, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_POLLING_INTERVAL_WHILE_ACTIVE_MS:J

    const-wide/16 v1, 0x1e

    .line 106
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v1

    sput-wide v1, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_INTERACTIVITY_THRESHOLD_MS:J

    const-wide/16 v1, 0xa

    .line 107
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_ALARM_CLOCK_THRESHOLD_MS:J

    .line 108
    sget-object v0, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    .line 109
    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_LOGGING_BLOCKING_ENTITY_THRESHOLD_MS:J

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 194
    new-instance v0, Lcom/android/server/scheduling/RebootReadinessLogger;

    invoke-direct {v0, p1}, Lcom/android/server/scheduling/RebootReadinessLogger;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1, v0}, Lcom/android/server/scheduling/RebootReadinessManagerService;-><init>(Landroid/content/Context;Lcom/android/server/scheduling/RebootReadinessLogger;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/scheduling/RebootReadinessLogger;)V
    .registers 10

    .line 198
    invoke-direct {p0}, Landroid/scheduling/IRebootReadinessManager$Stub;-><init>()V

    .line 73
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    .line 78
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    .line 111
    sget-wide v0, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_POLLING_INTERVAL_WHILE_ACTIVE_MS:J

    iput-wide v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mActivePollingIntervalMs:J

    .line 114
    sget-wide v0, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_INTERACTIVITY_THRESHOLD_MS:J

    iput-wide v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mInteractivityThresholdMs:J

    const/4 v0, 0x0

    .line 117
    iput-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mDisableInteractivityCheck:Z

    .line 120
    iput-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mReadyToReboot:Z

    .line 123
    iput-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mDisableAppActivityCheck:Z

    .line 126
    iput-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mDisableSubsystemsCheck:Z

    .line 129
    sget-wide v1, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_ALARM_CLOCK_THRESHOLD_MS:J

    iput-wide v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mAlarmClockThresholdMs:J

    .line 132
    sget-wide v1, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_LOGGING_BLOCKING_ENTITY_THRESHOLD_MS:J

    iput-wide v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLoggingBlockingEntityThresholdMs:J

    .line 137
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    .line 141
    iput-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCanceled:Z

    const-wide v1, 0x7fffffffffffffffL

    .line 146
    iput-wide v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLastTimeNotInteractiveMs:J

    .line 164
    iput-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mBlockedByTethering:Z

    .line 167
    new-instance v0, Lcom/android/server/scheduling/RebootReadinessManagerService$1;

    invoke-direct {v0, p0}, Lcom/android/server/scheduling/RebootReadinessManagerService$1;-><init>(Lcom/android/server/scheduling/RebootReadinessManagerService;)V

    iput-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTetheringEventCallback:Landroid/net/TetheringManager$TetheringEventCallback;

    .line 176
    new-instance v1, Lcom/android/server/scheduling/RebootReadinessManagerService$2;

    invoke-direct {v1, p0}, Lcom/android/server/scheduling/RebootReadinessManagerService$2;-><init>(Lcom/android/server/scheduling/RebootReadinessManagerService;)V

    iput-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mUserPresentReceiver:Landroid/content/BroadcastReceiver;

    .line 183
    new-instance v2, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/scheduling/RebootReadinessManagerService;)V

    iput-object v2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mPollStateListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 200
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mHandler:Landroid/os/Handler;

    .line 201
    new-instance v3, Lcom/android/scheduling/HandlerExecutor;

    invoke-direct {v3, v2}, Lcom/android/scheduling/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iput-object v3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mExecutor:Ljava/util/concurrent/Executor;

    .line 202
    iput-object p2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mRebootReadinessLogger:Lcom/android/server/scheduling/RebootReadinessLogger;

    .line 203
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->updateConfigs()V

    .line 204
    new-instance v4, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0}, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/scheduling/RebootReadinessManagerService;)V

    const-string v5, "reboot_readiness"

    invoke-static {v5, v3, v4}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 206
    new-instance v4, Lcom/android/server/scheduling/RebootReadinessManagerService$3;

    invoke-direct {v4, p0}, Lcom/android/server/scheduling/RebootReadinessManagerService$3;-><init>(Lcom/android/server/scheduling/RebootReadinessManagerService;)V

    .line 217
    new-instance v5, Landroid/content/IntentFilter;

    invoke-direct {v5}, Landroid/content/IntentFilter;-><init>()V

    .line 218
    const-string v6, "android.intent.action.SCREEN_ON"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 219
    const-string v6, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v5, v6}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 220
    invoke-virtual {p1, v4, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 221
    const-class v4, Landroid/os/PowerManager;

    invoke-virtual {p1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PowerManager;

    if-eqz v4, :cond_9a

    .line 223
    invoke-virtual {v4}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v4

    invoke-direct {p0, v4}, Lcom/android/server/scheduling/RebootReadinessManagerService;->noteInteractivityStateChanged(Z)V

    .line 226
    :cond_9a
    new-instance v4, Landroid/content/IntentFilter;

    invoke-direct {v4}, Landroid/content/IntentFilter;-><init>()V

    .line 227
    const-string v5, "android.intent.action.USER_PRESENT"

    invoke-virtual {v4, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 228
    invoke-virtual {p1, v1, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 229
    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    iput-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mActivityManager:Landroid/app/ActivityManager;

    .line 230
    const-class v1, Landroid/app/AlarmManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    iput-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mAlarmManager:Landroid/app/AlarmManager;

    .line 231
    const-class v1, Landroid/net/TetheringManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/TetheringManager;

    if-eqz v1, :cond_c8

    .line 233
    invoke-virtual {v1, v3, v0}, Landroid/net/TetheringManager;->registerTetheringEventCallback(Ljava/util/concurrent/Executor;Landroid/net/TetheringManager$TetheringEventCallback;)V

    .line 235
    :cond_c8
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2}, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/scheduling/RebootReadinessLogger;)V

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 236
    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mContext:Landroid/content/Context;

    return-void
.end method

.method private getRebootReadinessLocked()Z
    .registers 4

    .line 372
    iget-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mDisableInteractivityCheck:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_19

    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->checkDeviceInteractivity()Z

    move-result v0

    if-nez v0, :cond_19

    .line 373
    iget v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedByInteractivity:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedByInteractivity:I

    .line 374
    const-string p0, "RebootReadinessManager"

    const-string v0, "Reboot blocked by device interactivity"

    invoke-static {p0, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 378
    :cond_19
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->checkSystemComponentsState()Z

    move-result v0

    if-nez v0, :cond_25

    .line 379
    iget v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedBySubsystems:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedBySubsystems:I

    return v1

    .line 383
    :cond_25
    iget-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mDisableAppActivityCheck:Z

    if-nez v0, :cond_35

    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->checkBackgroundAppActivity()Z

    move-result v0

    if-nez v0, :cond_35

    .line 384
    iget v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedByAppActivity:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedByAppActivity:I

    return v1

    :cond_35
    return v2
.end method

.method private handleUserPresent()V
    .registers 3

    .line 574
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mUserPresentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 575
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mRebootReadinessLogger:Lcom/android/server/scheduling/RebootReadinessLogger;

    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootReadinessLogger;->writePostRebootMetrics()V

    return-void
.end method

.method private synthetic lambda$addRequestRebootReadinessStatusListener$2(Landroid/scheduling/IRequestRebootReadinessStatusListener;)V
    .registers 2

    .line 340
    invoke-virtual {p0, p1}, Lcom/android/server/scheduling/RebootReadinessManagerService;->removeRequestRebootReadinessStatusListener(Landroid/scheduling/IRequestRebootReadinessStatusListener;)V

    return-void
.end method

.method private synthetic lambda$checkSystemComponentsState$3(Ljava/util/List;Landroid/scheduling/IRequestRebootReadinessStatusListener;Ljava/util/List;Ljava/util/concurrent/CountDownLatch;Landroid/os/Bundle;)V
    .registers 8

    .line 417
    const-string v0, "IS_REBOOT_READY"

    invoke-virtual {p5, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 419
    const-string v1, "SUBSYSTEM_NAME"

    invoke-virtual {p5, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    if-nez v0, :cond_20

    .line 421
    iget-boolean p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mDisableSubsystemsCheck:Z

    if-eqz p0, :cond_1a

    const-string p0, "TESTCOMPONENT"

    .line 422
    invoke-virtual {p5, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_20

    .line 423
    :cond_1a
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 424
    invoke-interface {p3, p5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 426
    :cond_20
    invoke-virtual {p4}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method private synthetic lambda$new$0()V
    .registers 3

    .line 184
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 185
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCanceled:Z

    if-nez v1, :cond_d

    .line 186
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->pollRebootReadinessState()V

    goto :goto_14

    :catchall_b
    move-exception p0

    goto :goto_16

    .line 188
    :cond_d
    const-string p0, "RebootReadinessManager"

    const-string v1, "Received poll state callback while canceled."

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    :goto_14
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_b

    throw p0
.end method

.method private synthetic lambda$new$1(Landroid/provider/DeviceConfig$Properties;)V
    .registers 2

    .line 205
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->updateConfigs()V

    return-void
.end method

.method private noteInteractivityStateChanged(Z)V
    .registers 5

    .line 560
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_21

    const-wide v1, 0x7fffffffffffffffL

    .line 562
    :try_start_a
    iput-wide v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLastTimeNotInteractiveMs:J

    .line 563
    iget-boolean p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCanceled:Z

    if-nez p1, :cond_27

    iget-boolean p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mReadyToReboot:Z

    if-eqz p1, :cond_27

    .line 564
    const-string p1, "RebootReadinessManager"

    const-string v1, "Device became interactive while reboot-ready"

    invoke-static {p1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->pollRebootReadinessState()V

    goto :goto_27

    :catchall_1f
    move-exception p0

    goto :goto_29

    .line 568
    :cond_21
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLastTimeNotInteractiveMs:J

    .line 570
    :cond_27
    :goto_27
    monitor-exit v0

    return-void

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_a .. :try_end_2a} :catchall_1f

    throw p0
.end method

.method private noteRebootReadinessStateChanged(Z)V
    .registers 15

    .line 485
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 486
    :try_start_3
    const-string v0, "RebootReadinessManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Reboot readiness state changed to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 487
    iput-boolean p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mReadyToReboot:Z

    const/4 v0, 0x0

    move v2, v0

    .line 490
    :goto_1d
    iget-object v3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_50

    .line 491
    iget-object v3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    invoke-static {v3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    .line 492
    iget-object v4, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/ArraySet;

    move v5, v0

    .line 493
    :goto_38
    invoke-virtual {v4}, Landroid/util/ArraySet;->size()I

    move-result v6

    if-ge v5, v6, :cond_4d

    .line 494
    invoke-virtual {v4, v5}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-direct {p0, v6, v3, p1}, Lcom/android/server/scheduling/RebootReadinessManagerService;->sendRebootReadyBroadcast(Ljava/lang/String;Landroid/os/UserHandle;Z)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_38

    :catchall_4a
    move-exception v0

    move-object p0, v0

    goto :goto_9a

    :cond_4d
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    .line 497
    :cond_50
    iget-boolean p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mReadyToReboot:Z

    if-eqz p1, :cond_93

    .line 498
    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mRebootReadinessLogger:Lcom/android/server/scheduling/RebootReadinessLogger;

    iget-wide v3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mPollingStartTimeMs:J

    .line 499
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget v7, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedByInteractivity:I

    iget v8, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedBySubsystems:I

    iget v9, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedByAppActivity:I

    .line 498
    invoke-virtual/range {v2 .. v9}, Lcom/android/server/scheduling/RebootReadinessLogger;->writeAfterRebootReadyBroadcast(JJIII)V

    .line 503
    iget-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mAlarmManager:Landroid/app/AlarmManager;

    invoke-virtual {p1}, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;

    move-result-object p1

    if-eqz p1, :cond_98

    .line 508
    invoke-virtual {p1}, Landroid/app/AlarmManager$AlarmClockInfo;->getTriggerTime()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mAlarmClockThresholdMs:J

    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x1

    .line 509
    invoke-virtual {p1, v6, v7}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v6

    sub-long/2addr v4, v6

    sub-long v8, v2, v4

    .line 510
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long p1, v8, v2

    if-lez p1, :cond_98

    .line 511
    iget-object v6, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mAlarmManager:Landroid/app/AlarmManager;

    const-string v10, "poll_reboot_readiness"

    iget-object v11, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mPollStateListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v12, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mHandler:Landroid/os/Handler;

    const/4 v7, 0x0

    invoke-virtual/range {v6 .. v12}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    goto :goto_98

    .line 517
    :cond_93
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mRebootReadinessLogger:Lcom/android/server/scheduling/RebootReadinessLogger;

    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootReadinessLogger;->writeAfterNotRebootReadyBroadcast()V

    .line 519
    :cond_98
    :goto_98
    monitor-exit v1

    return-void

    :goto_9a
    monitor-exit v1
    :try_end_9b
    .catchall {:try_start_3 .. :try_end_9b} :catchall_4a

    throw p0
.end method

.method private pollRebootReadinessState()V
    .registers 11

    .line 355
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 356
    :try_start_3
    iget-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mReadyToReboot:Z

    .line 357
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->getRebootReadinessLocked()Z

    move-result v2

    if-eq v0, v2, :cond_12

    .line 359
    invoke-direct {p0, v2}, Lcom/android/server/scheduling/RebootReadinessManagerService;->noteRebootReadinessStateChanged(Z)V

    goto :goto_12

    :catchall_f
    move-exception v0

    move-object p0, v0

    goto :goto_2e

    .line 361
    :cond_12
    :goto_12
    iget-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCanceled:Z

    if-nez v0, :cond_2c

    if-nez v2, :cond_2c

    .line 362
    iget-object v3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mAlarmManager:Landroid/app/AlarmManager;

    .line 363
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mActivePollingIntervalMs:J

    add-long v5, v4, v6

    const-string v7, "poll_reboot_readiness"

    iget-object v8, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mPollStateListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object v9, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x0

    .line 362
    invoke-virtual/range {v3 .. v9}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    .line 367
    :cond_2c
    monitor-exit v1

    return-void

    :goto_2e
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_f

    throw p0
.end method

.method private resetMetrics()V
    .registers 3

    .line 580
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mPollingStartTimeMs:J

    const/4 v0, 0x0

    .line 581
    iput v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedByInteractivity:I

    .line 582
    iput v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedBySubsystems:I

    .line 583
    iput v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mTimesBlockedByAppActivity:I

    return-void
.end method

.method private sendRebootReadyBroadcast(Ljava/lang/String;Landroid/os/UserHandle;Z)V
    .registers 6

    .line 525
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Sending REBOOT_READY broadcast to package "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " for user "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 526
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 525
    const-string v1, "RebootReadinessManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.scheduling.action.REBOOT_READY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 528
    const-string v1, "android.scheduling.extra.IS_READY_TO_REBOOT"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 529
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 530
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mContext:Landroid/content/Context;

    const-string p1, "android.permission.REBOOT"

    invoke-virtual {p0, v0, p2, p1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    return-void
.end method

.method private updateConfigs()V
    .registers 6

    .line 534
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 535
    :try_start_3
    const-string v1, "reboot_readiness"

    const-string v2, "active_polling_interval_ms"

    sget-wide v3, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_POLLING_INTERVAL_WHILE_ACTIVE_MS:J

    invoke-static {v1, v2, v3, v4}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mActivePollingIntervalMs:J

    .line 537
    const-string v1, "reboot_readiness"

    const-string v2, "interactivity_threshold_ms"

    sget-wide v3, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_INTERACTIVITY_THRESHOLD_MS:J

    invoke-static {v1, v2, v3, v4}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mInteractivityThresholdMs:J

    .line 540
    const-string v1, "reboot_readiness"

    const-string v2, "disable_interactivity_check"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mDisableInteractivityCheck:Z

    .line 543
    const-string v1, "reboot_readiness"

    const-string v2, "disable_app_activity_check"

    invoke-static {v1, v2, v3}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mDisableAppActivityCheck:Z

    .line 546
    const-string v1, "reboot_readiness"

    const-string v2, "disable_subsystems_check"

    invoke-static {v1, v2, v3}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mDisableSubsystemsCheck:Z

    .line 549
    const-string v1, "reboot_readiness"

    const-string v2, "alarm_clock_threshold_ms"

    sget-wide v3, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_ALARM_CLOCK_THRESHOLD_MS:J

    invoke-static {v1, v2, v3, v4}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mAlarmClockThresholdMs:J

    .line 552
    const-string v1, "reboot_readiness"

    const-string v2, "logging_blocking_entity_threshold_ms"

    sget-wide v3, Lcom/android/server/scheduling/RebootReadinessManagerService;->DEFAULT_LOGGING_BLOCKING_ENTITY_THRESHOLD_MS:J

    invoke-static {v1, v2, v3, v4}, Landroid/provider/DeviceConfig;->getLong(Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLoggingBlockingEntityThresholdMs:J

    .line 556
    monitor-exit v0

    return-void

    :catchall_54
    move-exception p0

    monitor-exit v0
    :try_end_56
    .catchall {:try_start_3 .. :try_end_56} :catchall_54

    throw p0
.end method


# virtual methods
.method public addRequestRebootReadinessStatusListener(Landroid/scheduling/IRequestRebootReadinessStatusListener;)V
    .registers 5

    .line 335
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.SIGNAL_REBOOT_READINESS"

    const-string v2, "Caller does not have SIGNAL_REBOOT_READINESS permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 339
    :try_start_e
    invoke-interface {p1}, Landroid/scheduling/IRequestRebootReadinessStatusListener;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    new-instance v1, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/scheduling/RebootReadinessManagerService;Landroid/scheduling/IRequestRebootReadinessStatusListener;)V

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_1b} :catch_1c

    return-void

    .line 342
    :catch_1c
    invoke-virtual {p0, p1}, Lcom/android/server/scheduling/RebootReadinessManagerService;->removeRequestRebootReadinessStatusListener(Landroid/scheduling/IRequestRebootReadinessStatusListener;)V

    return-void
.end method

.method public cancelPendingReboot(Ljava/lang/String;)V
    .registers 8

    .line 289
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.REBOOT"

    const-string v2, "Caller does not have REBOOT permission"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 292
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 293
    :try_start_10
    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    new-instance v3, Landroid/util/ArraySet;

    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    .line 294
    invoke-virtual {v2, v0, v3}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/ArraySet;

    .line 295
    invoke-virtual {v2, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6f

    .line 296
    const-string v3, "RebootReadinessManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Canceling reboot readiness checks for package: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    invoke-virtual {v2, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 298
    invoke-virtual {v2}, Landroid/util/ArraySet;->size()I

    move-result p1

    if-nez p1, :cond_4a

    .line 300
    iget-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_4a

    :catchall_48
    move-exception p0

    goto :goto_8c

    .line 305
    :cond_4a
    :goto_4a
    iget-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-nez p1, :cond_8a

    .line 306
    iget-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 307
    iget-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mPollStateListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {p1, v0}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    const/4 p1, 0x1

    .line 308
    iput-boolean p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCanceled:Z

    .line 311
    iget-boolean p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mReadyToReboot:Z

    if-eqz p1, :cond_6b

    .line 312
    iget-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mRebootReadinessLogger:Lcom/android/server/scheduling/RebootReadinessLogger;

    invoke-virtual {p1}, Lcom/android/server/scheduling/RebootReadinessLogger;->deleteLoggingInformation()V

    :cond_6b
    const/4 p1, 0x0

    .line 314
    iput-boolean p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mReadyToReboot:Z

    goto :goto_8a

    .line 317
    :cond_6f
    const-string p0, "RebootReadinessManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Package "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " tried to cancel reboot readiness checks but was not a client of this service."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    :cond_8a
    :goto_8a
    monitor-exit v1

    return-void

    :goto_8c
    monitor-exit v1
    :try_end_8d
    .catchall {:try_start_10 .. :try_end_8d} :catchall_48

    throw p0
.end method

.method checkBackgroundAppActivity()Z
    .registers 7

    .line 463
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mActivityManager:Landroid/app/ActivityManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_58

    const v2, 0x7fffffff

    .line 465
    invoke-virtual {v0, v2}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object v0

    .line 466
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move v3, v1

    .line 467
    :goto_12
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2e

    .line 468
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager$RunningServiceInfo;

    .line 469
    iget-boolean v5, v4, Landroid/app/ActivityManager$RunningServiceInfo;->foreground:Z

    if-eqz v5, :cond_2b

    .line 470
    iget v4, v4, Landroid/app/ActivityManager$RunningServiceInfo;->uid:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 473
    :cond_2e
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mRebootReadinessLogger:Lcom/android/server/scheduling/RebootReadinessLogger;

    iget-wide v3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLoggingBlockingEntityThresholdMs:J

    invoke-virtual {v0, v2, v3, v4}, Lcom/android/server/scheduling/RebootReadinessLogger;->maybeLogLongBlockingApps(Ljava/util/List;J)V

    .line 475
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_56

    .line 476
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Reboot blocked by app uids: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "RebootReadinessManager"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_56
    const/4 p0, 0x1

    return p0

    :cond_58
    return v1
.end method

.method checkDeviceInteractivity()Z
    .registers 6

    .line 451
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 452
    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 453
    :try_start_7
    iget-wide v3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLastTimeNotInteractiveMs:J

    sub-long/2addr v0, v3

    iget-wide v3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mInteractivityThresholdMs:J

    cmp-long p0, v0, v3

    if-lez p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    monitor-exit v2

    return p0

    :catchall_15
    move-exception p0

    .line 454
    monitor-exit v2
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_15

    throw p0
.end method

.method checkSystemComponentsState()Z
    .registers 12

    .line 394
    iget-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mDisableSubsystemsCheck:Z

    const/4 v1, 0x0

    if-nez v0, :cond_22

    .line 395
    iget-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mBlockedByTethering:Z

    if-eqz v0, :cond_a

    return v1

    .line 399
    :cond_a
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mAlarmManager:Landroid/app/AlarmManager;

    invoke-virtual {v0}, Landroid/app/AlarmManager;->getNextAlarmClock()Landroid/app/AlarmManager$AlarmClockInfo;

    move-result-object v0

    .line 400
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    if-eqz v0, :cond_22

    .line 402
    invoke-virtual {v0}, Landroid/app/AlarmManager$AlarmClockInfo;->getTriggerTime()J

    move-result-wide v4

    sub-long/2addr v4, v2

    iget-wide v2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mAlarmClockThresholdMs:J

    cmp-long v0, v4, v2

    if-gez v0, :cond_22

    return v1

    .line 407
    :cond_22
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 408
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 409
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 410
    new-instance v7, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v7, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 411
    :goto_37
    const-string v8, "RebootReadinessManager"

    if-lez v0, :cond_6d

    add-int/lit8 v0, v0, -0x1

    .line 413
    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v0}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/scheduling/IRequestRebootReadinessStatusListener;

    .line 415
    :try_start_46
    new-instance v9, Landroid/os/RemoteCallback;

    new-instance v2, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/scheduling/RebootReadinessManagerService;Ljava/util/List;Landroid/scheduling/IRequestRebootReadinessStatusListener;Ljava/util/List;Ljava/util/concurrent/CountDownLatch;)V

    invoke-direct {v9, v2}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 429
    invoke-interface {v5, v9}, Landroid/scheduling/IRequestRebootReadinessStatusListener;->onRequestRebootReadinessStatus(Landroid/os/RemoteCallback;)V
    :try_end_54
    .catch Landroid/os/RemoteException; {:try_start_46 .. :try_end_54} :catch_56

    move-object p0, v3

    goto :goto_37

    :catch_56
    move-exception v0

    move-object p0, v0

    .line 431
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not resolve state of RebootReadinessCallback: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_6d
    move-object v3, p0

    .line 436
    :try_start_6e
    sget-object p0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v9, 0x1

    invoke-virtual {v7, v9, v10, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_75
    .catch Ljava/lang/InterruptedException; {:try_start_6e .. :try_end_75} :catch_75

    .line 439
    :catch_75
    iget-object p0, v3, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 440
    iget-object p0, v3, Lcom/android/server/scheduling/RebootReadinessManagerService;->mRebootReadinessLogger:Lcom/android/server/scheduling/RebootReadinessLogger;

    iget-wide v2, v3, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLoggingBlockingEntityThresholdMs:J

    invoke-virtual {p0, v6, v2, v3}, Lcom/android/server/scheduling/RebootReadinessLogger;->maybeLogLongBlockingComponents(Ljava/util/List;J)V

    .line 442
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_a2

    .line 443
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Reboot blocked by subsystems: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-static {v0, v6}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_a2
    const/4 p0, 0x1

    return p0
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 595
    iget-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mContext:Landroid/content/Context;

    const-string p3, "android.permission.DUMP"

    invoke-virtual {p1, p3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_b

    return-void

    .line 600
    :cond_b
    iget-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 601
    :try_start_e
    iget-object p3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mRebootReadinessLogger:Lcom/android/server/scheduling/RebootReadinessLogger;

    invoke-virtual {p3, p2}, Lcom/android/server/scheduling/RebootReadinessLogger;->dump(Ljava/io/PrintWriter;)V

    .line 602
    iget-object p3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    invoke-virtual {p3}, Landroid/util/SparseArray;->size()I

    move-result p3

    if-lez p3, :cond_74

    .line 603
    const-string p3, "Packages awaiting REBOOT_READY broadcast:"

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const/4 p3, 0x0

    move v0, p3

    .line 604
    :goto_22
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_5b

    .line 605
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/ArraySet;

    move v2, p3

    .line 606
    :goto_33
    invoke-virtual {v1}, Landroid/util/ArraySet;->size()I

    move-result v3

    if-ge v2, v3, :cond_58

    .line 607
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    :catchall_56
    move-exception p0

    goto :goto_76

    :cond_58
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 610
    :cond_5b
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 611
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Current reboot readiness state: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mReadyToReboot:Z

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 613
    :cond_74
    monitor-exit p1

    return-void

    :goto_76
    monitor-exit p1
    :try_end_77
    .catchall {:try_start_e .. :try_end_77} :catchall_56

    throw p0
.end method

.method getCallingPackages()Landroid/util/SparseArray;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 588
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 589
    :try_start_3
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    monitor-exit v0

    return-object p0

    :catchall_7
    move-exception p0

    .line 590
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 11

    .line 242
    new-instance v0, Lcom/android/server/scheduling/RebootReadinessShellCommand;

    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/android/server/scheduling/RebootReadinessShellCommand;-><init>(Lcom/android/server/scheduling/RebootReadinessManagerService;Landroid/content/Context;)V

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    .line 243
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v1, p0

    move-object v5, p4

    .line 242
    invoke-virtual/range {v0 .. v5}, Lcom/android/scheduling/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public isReadyToReboot()Z
    .registers 4

    .line 325
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.REBOOT"

    const-string v2, "Caller does not have REBOOT permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 328
    :try_start_c
    iget-boolean p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mReadyToReboot:Z

    monitor-exit v0

    return p0

    :catchall_10
    move-exception p0

    .line 329
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_10

    throw p0
.end method

.method public markRebootPending(Ljava/lang/String;)V
    .registers 6

    .line 265
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.REBOOT"

    const-string v2, "Caller does not have REBOOT permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 268
    :try_start_c
    const-string v1, "RebootReadinessManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Starting reboot readiness checks for package: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-nez v1, :cond_43

    const/4 v1, 0x0

    .line 272
    iput-boolean v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCanceled:Z

    .line 273
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->resetMetrics()V

    .line 274
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 275
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/scheduling/RebootReadinessManagerService;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4c

    :catchall_41
    move-exception p0

    goto :goto_6b

    .line 278
    :cond_43
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mReadyToReboot:Z

    .line 277
    invoke-direct {p0, p1, v1, v2}, Lcom/android/server/scheduling/RebootReadinessManagerService;->sendRebootReadyBroadcast(Ljava/lang/String;Landroid/os/UserHandle;Z)V

    .line 280
    :goto_4c
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    .line 281
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    new-instance v3, Landroid/util/ArraySet;

    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    invoke-virtual {v1, v2, v3}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/ArraySet;

    .line 282
    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 283
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallingUidToPackageMap:Landroid/util/SparseArray;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 284
    monitor-exit v0

    return-void

    :goto_6b
    monitor-exit v0
    :try_end_6c
    .catchall {:try_start_c .. :try_end_6c} :catchall_41

    throw p0
.end method

.method public removeRequestRebootReadinessStatusListener(Landroid/scheduling/IRequestRebootReadinessStatusListener;)V
    .registers 5

    .line 349
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.SIGNAL_REBOOT_READINESS"

    const-string v2, "Caller does not have SIGNAL_REBOOT_READINESS permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method

.method writeBlockingSubsystems(Ljava/io/PrintWriter;)V
    .registers 2

    .line 623
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mRebootReadinessLogger:Lcom/android/server/scheduling/RebootReadinessLogger;

    invoke-virtual {p0, p1}, Lcom/android/server/scheduling/RebootReadinessLogger;->writeBlockingSubsystems(Ljava/io/PrintWriter;)V

    return-void
.end method

.method writeBlockingUids(Ljava/io/PrintWriter;)V
    .registers 2

    .line 618
    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService;->mRebootReadinessLogger:Lcom/android/server/scheduling/RebootReadinessLogger;

    invoke-virtual {p0, p1}, Lcom/android/server/scheduling/RebootReadinessLogger;->writeBlockingUids(Ljava/io/PrintWriter;)V

    return-void
.end method
