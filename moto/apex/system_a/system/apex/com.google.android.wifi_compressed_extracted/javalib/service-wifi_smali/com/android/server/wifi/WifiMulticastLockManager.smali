.class public Lcom/android/server/wifi/WifiMulticastLockManager;
.super Ljava/lang/Object;
.source "WifiMulticastLockManager.java"


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mBatteryStats:Landroid/os/BatteryStatsManager;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private mFilterDisableSessionStartTime:J

.field private final mHandler:Landroid/os/Handler;

.field private mIsFilterDisableSessionActive:Z

.field private final mLock:Ljava/lang/Object;

.field private mMulticastDisabled:I

.field private mMulticastEnabled:I

.field private final mMulticasters:Ljava/util/List;

.field private final mNumLocksPerActiveOwner:Ljava/util/Map;

.field private final mNumLocksPerInactiveOwner:Ljava/util/Map;

.field private mPrimaryClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public static synthetic $r8$lambda$hJX8Bm2XTiYuKOJtimKvUAQb0ro(Lcom/android/server/wifi/WifiMulticastLockManager;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiMulticastLockManager;->lambda$handleImportanceChanged$0(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/WifiMulticastLockManager;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiMulticastLockManager;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/WifiMulticastLockManager;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMulticasters(Lcom/android/server/wifi/WifiMulticastLockManager;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticasters:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmPrimaryClientModeManager(Lcom/android/server/wifi/WifiMulticastLockManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mPrimaryClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleImportanceChanged(Lcom/android/server/wifi/WifiMulticastLockManager;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiMulticastLockManager;->handleImportanceChanged(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveMulticasterLocked(Lcom/android/server/wifi/WifiMulticastLockManager;IILjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiMulticastLockManager;->removeMulticasterLocked(IILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/BatteryStatsManager;Landroid/os/Looper;Landroid/content/Context;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;)V
    .registers 10

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticasters:Ljava/util/List;

    .line 50
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    .line 51
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerInactiveOwner:Ljava/util/Map;

    const/4 v0, 0x0

    .line 52
    iput v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticastEnabled:I

    .line 53
    iput v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticastDisabled:I

    .line 54
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mIsFilterDisableSessionActive:Z

    .line 57
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mLock:Ljava/lang/Object;

    .line 58
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mVerboseLoggingEnabled:Z

    .line 83
    iput-object p2, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mBatteryStats:Landroid/os/BatteryStatsManager;

    .line 84
    iput-object p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 85
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mHandler:Landroid/os/Handler;

    .line 86
    iput-object p5, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 87
    iput-object p6, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 88
    iput-object p7, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 90
    new-instance p2, Lcom/android/server/wifi/WifiMulticastLockManager$PrimaryClientModeManagerChangedCallback;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/android/server/wifi/WifiMulticastLockManager$PrimaryClientModeManagerChangedCallback;-><init>(Lcom/android/server/wifi/WifiMulticastLockManager;Lcom/android/server/wifi/WifiMulticastLockManager-IA;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->registerPrimaryClientModeManagerChangedCallback(Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;)V

    .line 93
    const-class p1, Landroid/app/ActivityManager;

    invoke-virtual {p4, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    .line 94
    new-instance p2, Lcom/android/server/wifi/WifiMulticastLockManager$1;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/WifiMulticastLockManager$1;-><init>(Lcom/android/server/wifi/WifiMulticastLockManager;)V

    const/16 p0, 0x190

    invoke-virtual {p1, p2, p0}, Landroid/app/ActivityManager;->addOnUidImportanceListener(Landroid/app/ActivityManager$OnUidImportanceListener;I)V

    return-void
.end method

.method private decrementNumLocksForUid(ILjava/util/Map;)V
    .registers 3

    .line 336
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    if-nez p0, :cond_1a

    .line 338
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 340
    :cond_1a
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private handleImportanceChanged(II)V
    .registers 5

    .line 192
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/WifiMulticastLockManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/WifiMulticastLockManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiMulticastLockManager;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$handleImportanceChanged$0(II)V
    .registers 9

    .line 193
    const-string v0, "Handling importance changed for uid="

    iget-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 194
    :try_start_5
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiMulticastLockManager;->uidIsLockOwner(I)Z

    move-result v2

    if-nez v2, :cond_f

    .line 195
    monitor-exit v1

    return-void

    :catchall_d
    move-exception p0

    goto :goto_55

    :cond_f
    const/16 v2, 0x190

    if-ge p2, v2, :cond_15

    const/4 v2, 0x1

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    .line 199
    :goto_16
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMulticastLockManager;->isMulticastEnabled()Z

    move-result v3

    .line 200
    const-string v4, "WifiMulticastLockManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", isNowActive="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", importance="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v2, :cond_41

    .line 203
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiMulticastLockManager;->transitionUidToActive(I)V

    goto :goto_44

    .line 205
    :cond_41
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiMulticastLockManager;->transitionUidToInactive(I)V

    .line 208
    :goto_44
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMulticastLockManager;->isMulticastEnabled()Z

    move-result p1

    if-eq v3, p1, :cond_53

    if-eqz p1, :cond_50

    .line 212
    invoke-direct {p0}, Lcom/android/server/wifi/WifiMulticastLockManager;->stopFilteringMulticastPackets()V

    goto :goto_53

    .line 214
    :cond_50
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMulticastLockManager;->startFilteringMulticastPackets()V

    .line 217
    :cond_53
    :goto_53
    monitor-exit v1

    return-void

    :goto_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_5 .. :try_end_56} :catchall_d

    throw p0
.end method

.method private removeMulticasterLocked(IILjava/lang/String;)V
    .registers 12

    .line 345
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticasters:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;

    if-eqz p1, :cond_2d

    .line 347
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->unlinkDeathRecipient()V

    .line 348
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 349
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    iget-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 350
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p2, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->getWifiCallerType(ILjava/lang/String;)I

    move-result v3

    iget-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 351
    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v4

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->getAcquireTime()J

    move-result-wide v6

    sub-long/2addr v4, v6

    move v1, p2

    .line 348
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/WifiMetrics;->addMulticastLockManagerAcqSession(ILjava/lang/String;IJ)V

    goto :goto_2e

    :cond_2d
    move v1, p2

    .line 354
    :goto_2e
    iget-object p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    .line 355
    iget-object p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/WifiMulticastLockManager;->decrementNumLocksForUid(ILjava/util/Map;)V

    goto :goto_51

    .line 356
    :cond_40
    iget-object p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerInactiveOwner:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_51

    .line 357
    iget-object p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerInactiveOwner:Ljava/util/Map;

    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/WifiMulticastLockManager;->decrementNumLocksForUid(ILjava/util/Map;)V

    .line 360
    :cond_51
    :goto_51
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMulticastLockManager;->isMulticastEnabled()Z

    move-result p1

    if-nez p1, :cond_5a

    .line 361
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMulticastLockManager;->startFilteringMulticastPackets()V

    .line 364
    :cond_5a
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p1

    .line 365
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mBatteryStats:Landroid/os/BatteryStatsManager;

    new-instance v0, Landroid/os/WorkSource;

    invoke-direct {v0, v1}, Landroid/os/WorkSource;-><init>(I)V

    invoke-virtual {p0, v0}, Landroid/os/BatteryStatsManager;->reportWifiMulticastDisabled(Landroid/os/WorkSource;)V

    const/4 p0, 0x0

    const/4 v0, 0x0

    const/16 v2, 0x35

    .line 366
    invoke-static {v2, v1, p0, v0, p3}, Lcom/android/server/wifi/proto/WifiStatsLog;->write_non_chained(IILjava/lang/String;ILjava/lang/String;)V

    .line 369
    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method private stopFilteringMulticastPackets()V
    .registers 4

    .line 260
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 261
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mIsFilterDisableSessionActive:Z

    if-nez v1, :cond_12

    .line 264
    iget-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mFilterDisableSessionStartTime:J

    goto :goto_12

    :catchall_10
    move-exception p0

    goto :goto_22

    .line 266
    :cond_12
    :goto_12
    iget-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mPrimaryClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    if-eqz v1, :cond_1d

    .line 268
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getMcastLockManagerFilterController()Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;

    move-result-object v1

    .line 269
    invoke-interface {v1}, Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;->stopFilteringMulticastPackets()V

    :cond_1d
    const/4 v1, 0x1

    .line 271
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mIsFilterDisableSessionActive:Z

    .line 272
    monitor-exit v0

    return-void

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_10

    throw p0
.end method

.method private transitionUidToActive(I)V
    .registers 6

    .line 178
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerInactiveOwner:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 179
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerInactiveOwner:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerInactiveOwner:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2a
    return-void
.end method

.method private transitionUidToInactive(I)V
    .registers 6

    .line 185
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 186
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerInactiveOwner:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2a
    return-void
.end method

.method private uidIsLockOwner(I)Z
    .registers 4

    .line 173
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerInactiveOwner:Ljava/util/Map;

    .line 174
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    return p0

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public acquireLock(ILandroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 16

    .line 285
    const-string v1, "Unable to create new multicaster "

    iget-object v2, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 289
    :try_start_5
    new-instance v3, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;

    move-object v4, p0

    move v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    invoke-direct/range {v3 .. v9}, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;-><init>(Lcom/android/server/wifi/WifiMulticastLockManager;ILandroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_10} :catch_6d
    .catchall {:try_start_5 .. :try_end_10} :catchall_20

    .line 296
    :try_start_10
    iget-object p0, v4, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerInactiveOwner:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_23

    .line 297
    invoke-direct {v4, v5}, Lcom/android/server/wifi/WifiMulticastLockManager;->transitionUidToActive(I)V

    goto :goto_23

    :catchall_20
    move-exception v0

    move-object p0, v0

    goto :goto_82

    .line 299
    :cond_23
    :goto_23
    iget-object p0, v4, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 300
    iget-object p1, v4, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x1

    add-int/2addr p0, p3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    iget-object p0, v4, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticasters:Ljava/util/List;

    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 302
    iget p0, v4, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticastEnabled:I

    add-int/2addr p0, p3

    iput p0, v4, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticastEnabled:I

    .line 308
    invoke-direct {v4}, Lcom/android/server/wifi/WifiMulticastLockManager;->stopFilteringMulticastPackets()V

    .line 309
    monitor-exit v2
    :try_end_55
    .catchall {:try_start_10 .. :try_end_55} :catchall_20

    .line 311
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p0

    .line 312
    iget-object p2, v4, Lcom/android/server/wifi/WifiMulticastLockManager;->mBatteryStats:Landroid/os/BatteryStatsManager;

    new-instance p4, Landroid/os/WorkSource;

    invoke-direct {p4, v5}, Landroid/os/WorkSource;-><init>(I)V

    invoke-virtual {p2, p4}, Landroid/os/BatteryStatsManager;->reportWifiMulticastEnabled(Landroid/os/WorkSource;)V

    const/16 p2, 0x35

    const/4 p4, 0x0

    .line 313
    invoke-static {p2, v5, p4, p3, v7}, Lcom/android/server/wifi/proto/WifiStatsLog;->write_non_chained(IILjava/lang/String;ILjava/lang/String;)V

    .line 316
    invoke-static {p0, p1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catch_6d
    move-exception v0

    move-object p0, v0

    .line 291
    :try_start_6f
    const-string p1, "WifiMulticastLockManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    monitor-exit v2

    return-void

    .line 309
    :goto_82
    monitor-exit v2
    :try_end_83
    .catchall {:try_start_6f .. :try_end_83} :catchall_20

    throw p0
.end method

.method protected dump(Ljava/io/PrintWriter;)V
    .registers 6

    .line 222
    const-string v0, "Inactive lock owners: "

    const-string v1, "Active lock owners: "

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mMulticastEnabled "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticastEnabled:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 223
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mMulticastDisabled "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticastDisabled:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 224
    iget-object v2, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 225
    :try_start_2d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 226
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerInactiveOwner:Ljava/util/Map;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 227
    const-string v0, "Multicast Locks held:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 228
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticasters:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_5a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_71

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;

    .line 229
    const-string v1, "    "

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 230
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_5a

    :catchall_6f
    move-exception p0

    goto :goto_73

    .line 232
    :cond_71
    monitor-exit v2

    return-void

    :goto_73
    monitor-exit v2
    :try_end_74
    .catchall {:try_start_2d .. :try_end_74} :catchall_6f

    throw p0
.end method

.method protected enableVerboseLogging(Z)V
    .registers 2

    .line 236
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public isMulticastEnabled()Z
    .registers 2

    .line 374
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 376
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mNumLocksPerActiveOwner:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    monitor-exit v0

    return p0

    :catchall_d
    move-exception p0

    .line 377
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public releaseLock(ILandroid/os/IBinder;Ljava/lang/String;)V
    .registers 8

    .line 321
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 322
    :try_start_3
    iget v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticastDisabled:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticastDisabled:I

    .line 323
    iget-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticasters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_11
    if-ltz v1, :cond_3c

    .line 325
    iget-object v2, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mMulticasters:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;

    if-eqz v2, :cond_39

    .line 326
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->getUid()I

    move-result v3

    if-ne v3, p1, :cond_39

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_39

    .line 327
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->getBinder()Landroid/os/IBinder;

    move-result-object v2

    if-ne v2, p2, :cond_39

    .line 328
    invoke-direct {p0, v1, p1, p3}, Lcom/android/server/wifi/WifiMulticastLockManager;->removeMulticasterLocked(IILjava/lang/String;)V

    goto :goto_3c

    :catchall_37
    move-exception p0

    goto :goto_3e

    :cond_39
    add-int/lit8 v1, v1, -0x1

    goto :goto_11

    .line 332
    :cond_3c
    :goto_3c
    monitor-exit v0

    return-void

    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3 .. :try_end_3f} :catchall_37

    throw p0
.end method

.method public startFilteringMulticastPackets()V
    .registers 7

    .line 241
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 242
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMulticastLockManager;->isMulticastEnabled()Z

    move-result v1

    if-nez v1, :cond_2c

    .line 243
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mIsFilterDisableSessionActive:Z

    if-eqz v1, :cond_1e

    .line 246
    iget-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v2, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 247
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mFilterDisableSessionStartTime:J

    sub-long/2addr v2, v4

    .line 246
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/WifiMetrics;->addMulticastLockManagerActiveSession(J)V

    goto :goto_1e

    :catchall_1c
    move-exception p0

    goto :goto_2e

    .line 249
    :cond_1e
    :goto_1e
    iget-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mPrimaryClientModeManager:Lcom/android/server/wifi/ConcreteClientModeManager;

    if-eqz v1, :cond_29

    .line 251
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getMcastLockManagerFilterController()Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;

    move-result-object v1

    .line 252
    invoke-interface {v1}, Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;->startFilteringMulticastPackets()V

    :cond_29
    const/4 v1, 0x0

    .line 254
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager;->mIsFilterDisableSessionActive:Z

    .line 256
    :cond_2c
    monitor-exit v0

    return-void

    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_1c

    throw p0
.end method
