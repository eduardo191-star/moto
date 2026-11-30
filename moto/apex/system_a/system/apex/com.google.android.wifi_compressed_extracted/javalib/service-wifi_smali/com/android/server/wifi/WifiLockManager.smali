.class public Lcom/android/server/wifi/WifiLockManager;
.super Ljava/lang/Object;
.source "WifiLockManager.java"


# static fields
.field public static final DELAY_LOCK_RELEASE_MS:J = 0x3e8L


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mActivityManager:Landroid/app/ActivityManager;

.field private mAwareConnected:Z

.field private final mBatteryStats:Landroid/os/BatteryStatsManager;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private mCurrentOpMode:I

.field private mCurrentSessionStartTimeMs:J

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private mForceHiPerfMode:Z

.field private mForceLowLatencyMode:Z

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mFullHighPerfLocksAcquired:I

.field private mFullHighPerfLocksReleased:I

.field private mFullLowLatencyLocksAcquired:I

.field private mFullLowLatencyLocksReleased:I

.field private mHighPerfBlamedWorkSource:Landroid/os/WorkSource;

.field private mIsLowLatencyActivated:Z

.field private mLatencyModeSupport:I

.field private final mLock:Ljava/lang/Object;

.field private mLowLatencyBlamedWorkSource:Landroid/os/WorkSource;

.field private final mLowLatencyUidWatchList:Landroid/util/SparseArray;

.field private mP2pConnected:Z

.field private mScreenOn:Z

.field private mStaConnected:Z

.field private final mThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiLocks:Ljava/util/List;

.field private final mWifiLowLatencyLockListeners:Landroid/os/RemoteCallbackList;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method public static synthetic $r8$lambda$5D7FhkktTLAIMvG97r_36hMEnxE(Lcom/android/server/wifi/WifiLockManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->updateOpMode()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$AwvXXtbmja8lz9airjdxxb4V_bE(Lcom/android/server/wifi/WifiLockManager;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiLockManager;->lambda$onAppForeground$0(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$C2Eav5t7gpn3x6YgO2xpp_Sx5sE(Lcom/android/server/wifi/ClientModeManager;)Z
    .registers 1

    .line 458
    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->isConnected()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$y1NUM0U-ad2NSDJ8zFUoeblG0PE(Ljava/lang/Integer;)I
    .registers 1

    .line 1000
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/WifiLockManager;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmThreadRunner(Lcom/android/server/wifi/WifiLockManager;)Lcom/android/server/wifi/WifiThreadRunner;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager;->mThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiLockManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->handleScreenStateChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monAppForeground(Lcom/android/server/wifi/WifiLockManager;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiLockManager;->onAppForeground(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreleaseLock(Lcom/android/server/wifi/WifiLockManager;Landroid/os/IBinder;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->releaseLock(Landroid/os/IBinder;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/BatteryStatsManager;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/FrameworkFacade;Lcom/android/server/wifi/WifiThreadRunner;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V
    .registers 13

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 66
    iput v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLatencyModeSupport:I

    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    .line 79
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLocks:Ljava/util/List;

    .line 81
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    .line 83
    iput v0, p0, Lcom/android/server/wifi/WifiLockManager;->mCurrentOpMode:I

    .line 84
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mScreenOn:Z

    .line 85
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mStaConnected:Z

    .line 86
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mP2pConnected:Z

    .line 87
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mAwareConnected:Z

    .line 90
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mForceHiPerfMode:Z

    .line 91
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mForceLowLatencyMode:Z

    .line 101
    new-instance v1, Landroid/os/RemoteCallbackList;

    invoke-direct {v1}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLowLatencyLockListeners:Landroid/os/RemoteCallbackList;

    .line 103
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mIsLowLatencyActivated:Z

    .line 104
    new-instance v0, Landroid/os/WorkSource;

    invoke-direct {v0}, Landroid/os/WorkSource;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyBlamedWorkSource:Landroid/os/WorkSource;

    .line 105
    new-instance v0, Landroid/os/WorkSource;

    invoke-direct {v0}, Landroid/os/WorkSource;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mHighPerfBlamedWorkSource:Landroid/os/WorkSource;

    .line 106
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLock:Ljava/lang/Object;

    .line 119
    iput-object p1, p0, Lcom/android/server/wifi/WifiLockManager;->mContext:Landroid/content/Context;

    .line 120
    iput-object p2, p0, Lcom/android/server/wifi/WifiLockManager;->mBatteryStats:Landroid/os/BatteryStatsManager;

    .line 121
    iput-object p3, p0, Lcom/android/server/wifi/WifiLockManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 122
    iput-object p4, p0, Lcom/android/server/wifi/WifiLockManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 123
    const-string p2, "activity"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    iput-object p1, p0, Lcom/android/server/wifi/WifiLockManager;->mActivityManager:Landroid/app/ActivityManager;

    .line 124
    iput-object p5, p0, Lcom/android/server/wifi/WifiLockManager;->mThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    .line 125
    iput-object p6, p0, Lcom/android/server/wifi/WifiLockManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 126
    iput-object p7, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 127
    iput-object p8, p0, Lcom/android/server/wifi/WifiLockManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 128
    iput-object p9, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 130
    new-instance p1, Lcom/android/server/wifi/WifiLockManager$1;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/WifiLockManager$1;-><init>(Lcom/android/server/wifi/WifiLockManager;)V

    invoke-virtual {p10, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->registerStateChangeCallback(Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;)V

    .line 139
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->registerUidImportanceTransitions()V

    return-void
.end method

.method private declared-synchronized addLock(Lcom/android/server/wifi/WifiLockManager$WifiLock;)Z
    .registers 5

    const-string v0, "addLock: "

    monitor-enter p0

    .line 697
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_1b

    .line 698
    const-string v1, "WifiLockManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1b

    :catchall_19
    move-exception p1

    goto :goto_6b

    .line 701
    :cond_1b
    :goto_1b
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLockManager;->findLockByBinder(Landroid/os/IBinder;)Lcom/android/server/wifi/WifiLockManager$WifiLock;

    move-result-object v0

    if-eqz v0, :cond_33

    .line 702
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_30

    .line 703
    const-string p1, "WifiLockManager"

    const-string v0, "attempted to add a lock when already holding one"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_19

    .line 705
    :cond_30
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    .line 708
    :cond_33
    :try_start_33
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLocks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 710
    iget v0, p1, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mMode:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-eq v0, v1, :cond_4f

    const/4 v1, 0x4

    if-eq v0, v1, :cond_42

    goto :goto_5f

    .line 719
    :cond_42
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->getWorkSource()Landroid/os/WorkSource;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->addWsToLlWatchList(Landroid/os/WorkSource;)V

    .line 720
    iget p1, p0, Lcom/android/server/wifi/WifiLockManager;->mFullLowLatencyLocksAcquired:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/android/server/wifi/WifiLockManager;->mFullLowLatencyLocksAcquired:I

    goto :goto_5f

    .line 712
    :cond_4f
    iget v0, p0, Lcom/android/server/wifi/WifiLockManager;->mFullHighPerfLocksAcquired:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/android/server/wifi/WifiLockManager;->mFullHighPerfLocksAcquired:I

    .line 714
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->canActivateHighPerfLock()Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 715
    iget-object p1, p1, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/WifiLockManager;->setBlameHiPerfWs(Landroid/os/WorkSource;Z)V

    .line 728
    :cond_5f
    :goto_5f
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->updateOpMode()Z

    .line 729
    iget-object p1, p0, Lcom/android/server/wifi/WifiLockManager;->mThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLock:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiThreadRunner;->removeCallbacks(Ljava/lang/Object;)V
    :try_end_69
    .catchall {:try_start_33 .. :try_end_69} :catchall_19

    .line 730
    monitor-exit p0

    return v2

    :goto_6b
    :try_start_6b
    monitor-exit p0
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_19

    throw p1
.end method

.method private addUidToLlWatchList(I)V
    .registers 6

    .line 610
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiLockManager$UidRec;

    const/4 v1, 0x1

    if-eqz v0, :cond_11

    .line 612
    iget p0, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mLockCount:I

    add-int/2addr p0, v1

    iput p0, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mLockCount:I

    return-void

    .line 614
    :cond_11
    new-instance v0, Lcom/android/server/wifi/WifiLockManager$UidRec;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/WifiLockManager$UidRec;-><init>(Lcom/android/server/wifi/WifiLockManager;I)V

    .line 615
    iput v1, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mLockCount:I

    .line 616
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 617
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->notifyLowLatencyOwnershipChanged()V

    .line 619
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mContext:Landroid/content/Context;

    const-class v3, Landroid/app/ActivityManager;

    .line 620
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    invoke-virtual {v2, p1}, Landroid/app/ActivityManager;->getUidImportance(I)I

    move-result v2

    .line 619
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/WifiLockManager;->isAppForeground(II)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFg:Z

    const/16 v2, 0x64

    .line 622
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/WifiLockManager;->isAppExemptedFromImportance(II)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFgExempted:Z

    .line 624
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->isAppExemptedFromScreenOn(I)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsScreenOnExempted:Z

    .line 626
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->doesD2dSatisfyConnectionRequirementForApp(I)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mD2dSatisfiesConnectionRequirement:Z

    .line 628
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLockManager;->canAppActivateLowLatencyLock(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z

    move-result v0

    if-eqz v0, :cond_54

    .line 630
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/WifiLockManager;->setBlameLowLatencyUid(IZ)V

    .line 631
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->notifyLowLatencyActiveUsersChanged()V

    :cond_54
    return-void
.end method

.method private addWsToLlWatchList(Landroid/os/WorkSource;)V
    .registers 6

    .line 663
    invoke-virtual {p1}, Landroid/os/WorkSource;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-ge v2, v0, :cond_12

    .line 665
    invoke-virtual {p1, v2}, Landroid/os/WorkSource;->getUid(I)I

    move-result v3

    .line 666
    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiLockManager;->addUidToLlWatchList(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 669
    :cond_12
    invoke-virtual {p1}, Landroid/os/WorkSource;->getWorkChains()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2e

    .line 671
    :goto_18
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2e

    .line 672
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/WorkSource$WorkChain;

    .line 673
    invoke-virtual {v0}, Landroid/os/WorkSource$WorkChain;->getAttributionUid()I

    move-result v0

    .line 674
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLockManager;->addUidToLlWatchList(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    :cond_2e
    return-void
.end method

.method private canActivateHighPerfLock()Z
    .registers 1

    .line 150
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiLockManager;->mStaConnected:Z

    return p0
.end method

.method private canAppActivateLowLatencyLock(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z
    .registers 3

    .line 155
    iget-boolean v0, p1, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFg:Z

    if-eqz v0, :cond_12

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->isScreenStateValidForApp(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 156
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->isConnectionRequirementSatisfiedForApp(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method private canDisableChipPowerSave()Z
    .registers 2

    .line 143
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f020037

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method private countFgLowLatencyUids(Z)I
    .registers 7

    .line 1100
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-ge v1, v0, :cond_21

    .line 1102
    iget-object v3, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiLockManager$UidRec;

    .line 1103
    iget-boolean v4, v3, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFg:Z

    if-eqz v4, :cond_1e

    if-eqz p1, :cond_1c

    .line 1105
    iget-boolean v3, v3, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsScreenOnExempted:Z

    if-eqz v3, :cond_1e

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_21
    return v2
.end method

.method private doesD2dSatisfyConnectionRequirementForAnyApp()Z
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 600
    :goto_2
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1b

    .line 601
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiLockManager$UidRec;

    .line 602
    iget-boolean v2, v2, Lcom/android/server/wifi/WifiLockManager$UidRec;->mD2dSatisfiesConnectionRequirement:Z

    if-eqz v2, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1b
    return v0
.end method

.method private doesD2dSatisfyConnectionRequirementForApp(I)Z
    .registers 2

    .line 592
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkRequestCompanionProfileNearbyDeviceStreamingPermission(I)Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method private declared-synchronized findLockByBinder(Landroid/os/IBinder;)Lcom/android/server/wifi/WifiLockManager$WifiLock;
    .registers 5

    monitor-enter p0

    .line 1090
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLocks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiLockManager$WifiLock;

    .line 1091
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->getBinder()Landroid/os/IBinder;

    move-result-object v2
    :try_end_17
    .catchall {:try_start_1 .. :try_end_17} :catchall_1b

    if-ne v2, p1, :cond_7

    .line 1092
    monitor-exit p0

    return-object v1

    :catchall_1b
    move-exception p1

    goto :goto_20

    .line 1095
    :cond_1d
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    :goto_20
    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1b

    throw p1
.end method

.method private getLowLatencyActiveUsers()[I
    .registers 4

    .line 993
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mIsLowLatencyActivated:Z

    const/4 v1, 0x0

    if-nez v0, :cond_8

    new-array p0, v1, [I

    return-object p0

    .line 994
    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 995
    :goto_d
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_35

    .line 996
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiLockManager$UidRec;

    iget-boolean v2, v2, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFg:Z

    if-eqz v2, :cond_32

    .line 997
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiLockManager$UidRec;

    iget v2, v2, Lcom/android/server/wifi/WifiLockManager$UidRec;->mUid:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 1000
    :cond_35
    invoke-virtual {v0}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/WifiLockManager$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiLockManager$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object p0

    return-object p0
.end method

.method private getLowLatencyLockOwners()[I
    .registers 4

    .line 983
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 984
    :goto_9
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_20

    .line 985
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiLockManager$UidRec;

    iget v2, v2, Lcom/android/server/wifi/WifiLockManager$UidRec;->mUid:I

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_20
    return-object v0
.end method

.method private getLowLatencyModeSupport()I
    .registers 4

    .line 928
    iget v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLatencyModeSupport:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    return v0

    .line 932
    :cond_6
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 933
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object v0

    .line 934
    invoke-virtual {v0}, Ljava/util/BitSet;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_17

    return v1

    :cond_17
    const/16 v1, 0x1e

    .line 938
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_23

    const/4 v0, 0x1

    .line 939
    iput v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLatencyModeSupport:I

    goto :goto_26

    :cond_23
    const/4 v0, 0x0

    .line 941
    iput v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLatencyModeSupport:I

    .line 943
    :goto_26
    iget p0, p0, Lcom/android/server/wifi/WifiLockManager;->mLatencyModeSupport:I

    return p0
.end method

.method private getNumActiveConnectionTypes(Z)I
    .registers 3

    .line 241
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mStaConnected:Z

    if-eqz p1, :cond_10

    .line 243
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mP2pConnected:Z

    if-eqz p1, :cond_a

    add-int/lit8 v0, v0, 0x1

    .line 244
    :cond_a
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiLockManager;->mAwareConnected:Z

    if-eqz p0, :cond_10

    add-int/lit8 v0, v0, 0x1

    :cond_10
    return v0
.end method

.method private handleConnectionChanged(ZZ)V
    .registers 6

    .line 427
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->doesD2dSatisfyConnectionRequirementForAnyApp()Z

    move-result v0

    if-nez p1, :cond_9

    if-nez v0, :cond_9

    goto :goto_1c

    :cond_9
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_18

    .line 434
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiLockManager;->getNumActiveConnectionTypes(Z)I

    move-result v0

    if-eqz v0, :cond_17

    if-eqz p2, :cond_18

    if-ne v0, v2, :cond_18

    :cond_17
    move v1, v2

    :cond_18
    if-nez p1, :cond_1d

    if-nez v1, :cond_1d

    :goto_1c
    return-void

    .line 444
    :cond_1d
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiLockManager;->countFgLowLatencyUids(Z)I

    move-result p2

    if-lez p2, :cond_24

    goto :goto_28

    .line 445
    :cond_24
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiLockManager;->mScreenOn:Z

    if-eqz p2, :cond_2b

    .line 446
    :goto_28
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/WifiLockManager;->updateBlameForConnectionStateChange(ZZ)V

    .line 448
    :cond_2b
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->updateOpMode()Z

    return-void
.end method

.method private handleScreenStateChanged(Z)V
    .registers 4

    .line 404
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 405
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleScreenStateChanged: screenOn = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiLockManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    :cond_17
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mScreenOn:Z

    .line 411
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->isWifiConnectionActive()Z

    move-result p1

    if-eqz p1, :cond_25

    .line 413
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->updateOpMode()Z

    .line 415
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->updateBlameForScreenStateChange()V

    :cond_25
    return-void
.end method

.method private isAnyLowLatencyAppExemptedFromForeground([I)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 530
    :cond_4
    array-length v1, p1

    move v2, v0

    :goto_6
    if-ge v2, v1, :cond_1d

    aget v3, p1, v2

    .line 531
    iget-object v4, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiLockManager$UidRec;

    if-eqz v3, :cond_1a

    .line 532
    iget-boolean v3, v3, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFgExempted:Z

    if-eqz v3, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_1d
    return v0
.end method

.method private isAnyLowLatencyAppExemptedFromScreenOn([I)Z
    .registers 7

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 566
    :cond_4
    array-length v1, p1

    move v2, v0

    :goto_6
    if-ge v2, v1, :cond_1d

    aget v3, p1, v2

    .line 567
    iget-object v4, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/WifiLockManager$UidRec;

    if-eqz v3, :cond_1a

    .line 568
    iget-boolean v3, v3, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsScreenOnExempted:Z

    if-eqz v3, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_1d
    return v0
.end method

.method private isAppExemptedFromImportance(II)Z
    .registers 5

    .line 541
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkRequestCompanionProfileAutomotiveProjectionPermission(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_e

    const/16 v0, 0x7d

    if-gt p2, v0, :cond_e

    return v1

    .line 547
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkRequestCompanionProfileNearbyDeviceStreamingPermission(I)Z

    move-result p0

    if-eqz p0, :cond_1b

    const/16 p0, 0x12c

    if-gt p2, p0, :cond_1b

    return v1

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method private isAppExemptedFromScreenOn(I)Z
    .registers 4

    .line 577
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkRequestCompanionProfileAutomotiveProjectionPermission(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    .line 581
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkRequestCompanionProfileNearbyDeviceStreamingPermission(I)Z

    move-result p0

    if-eqz p0, :cond_13

    return v1

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method private isAppForeground(II)Z
    .registers 4

    const/16 v0, 0x64

    if-ne p2, v0, :cond_6

    const/4 p0, 0x1

    return p0

    .line 561
    :cond_6
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiLockManager;->isAppExemptedFromImportance(II)Z

    move-result p0

    return p0
.end method

.method private isConnectionRequirementSatisfiedForApp(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z
    .registers 3

    .line 257
    iget-boolean p1, p1, Lcom/android/server/wifi/WifiLockManager$UidRec;->mD2dSatisfiesConnectionRequirement:Z

    .line 260
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mStaConnected:Z

    if-eqz p1, :cond_15

    if-nez v0, :cond_13

    .line 258
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mP2pConnected:Z

    if-nez p1, :cond_13

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiLockManager;->mAwareConnected:Z

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0

    :cond_15
    return v0
.end method

.method private isScreenStateValidForApp(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z
    .registers 2

    .line 264
    iget-boolean p1, p1, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsScreenOnExempted:Z

    if-eqz p1, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiLockManager;->mScreenOn:Z

    return p0
.end method

.method public static isValidLockMode(I)Z
    .registers 3

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-eq p0, v1, :cond_e

    const/4 v1, 0x3

    if-eq p0, v1, :cond_e

    const/4 v1, 0x4

    if-eq p0, v1, :cond_e

    const/4 p0, 0x0

    return p0

    :cond_e
    return v0
.end method

.method private isWifiConnectionActive()Z
    .registers 3

    .line 250
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->doesD2dSatisfyConnectionRequirementForAnyApp()Z

    move-result v0

    .line 253
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiLockManager;->mStaConnected:Z

    if-eqz v0, :cond_17

    if-nez v1, :cond_15

    .line 251
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mP2pConnected:Z

    if-nez v0, :cond_15

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiLockManager;->mAwareConnected:Z

    if-eqz p0, :cond_13

    goto :goto_15

    :cond_13
    const/4 p0, 0x0

    return p0

    :cond_15
    :goto_15
    const/4 p0, 0x1

    return p0

    :cond_17
    return v1
.end method

.method private synthetic lambda$onAppForeground$0(II)V
    .registers 5

    .line 161
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiLockManager$UidRec;

    if-nez v0, :cond_b

    goto :goto_2d

    .line 167
    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiLockManager;->isAppForeground(II)Z

    move-result p2

    .line 168
    iget-boolean v1, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFg:Z

    if-ne v1, p2, :cond_14

    goto :goto_2d

    .line 172
    :cond_14
    iput-boolean p2, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFg:Z

    .line 173
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->updateOpMode()Z

    .line 177
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLockManager;->isConnectionRequirementSatisfiedForApp(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z

    move-result p2

    .line 178
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLockManager;->isScreenStateValidForApp(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z

    move-result v1

    if-eqz p2, :cond_2d

    if-eqz v1, :cond_2d

    .line 180
    iget-boolean p2, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFg:Z

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiLockManager;->setBlameLowLatencyUid(IZ)V

    .line 181
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->notifyLowLatencyActiveUsersChanged()V

    :cond_2d
    :goto_2d
    return-void
.end method

.method private notifyLowLatencyActivated()V
    .registers 7

    .line 1033
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLowLatencyLockListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1034
    iget-boolean v1, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    const-string v2, "WifiLockManager"

    if-eqz v1, :cond_1f

    .line 1035
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Broadcasting IWifiLowLatencyLockListener#onActivatedStateChanged activated="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, p0, Lcom/android/server/wifi/WifiLockManager;->mIsLowLatencyActivated:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    const/4 v1, 0x0

    .line 1048
    :goto_20
    iget-object v3, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLowLatencyLockListeners:Landroid/os/RemoteCallbackList;

    if-ge v1, v0, :cond_45

    .line 1040
    :try_start_24
    invoke-virtual {v3, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/IWifiLowLatencyLockListener;

    iget-boolean v4, p0, Lcom/android/server/wifi/WifiLockManager;->mIsLowLatencyActivated:Z

    invoke-interface {v3, v4}, Landroid/net/wifi/IWifiLowLatencyLockListener;->onActivatedStateChanged(Z)V
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_2f} :catch_30

    goto :goto_42

    :catch_30
    move-exception v3

    .line 1043
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failure broadcasting IWifiLowLatencyLockListener#onActivatedStateChanged"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 1048
    :cond_45
    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1049
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiLockManager;->mIsLowLatencyActivated:Z

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiMetrics;->setLowLatencyState(Z)V

    return-void
.end method

.method private notifyLowLatencyActiveUsersChanged()V
    .registers 8

    .line 1071
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mIsLowLatencyActivated:Z

    if-nez v0, :cond_5

    return-void

    .line 1072
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLowLatencyLockListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1073
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->getLowLatencyActiveUsers()[I

    move-result-object v1

    .line 1074
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    const-string v3, "WifiLockManager"

    if-eqz v2, :cond_2a

    .line 1075
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Broadcasting IWifiLowLatencyLockListener#onActiveUsersChanged: UIDs "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1076
    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1075
    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2a
    const/4 v2, 0x0

    .line 1086
    :goto_2b
    iget-object v4, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLowLatencyLockListeners:Landroid/os/RemoteCallbackList;

    if-ge v2, v0, :cond_4e

    .line 1080
    :try_start_2f
    invoke-virtual {v4, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/IWifiLowLatencyLockListener;

    invoke-interface {v4, v1}, Landroid/net/wifi/IWifiLowLatencyLockListener;->onActiveUsersChanged([I)V
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_2f .. :try_end_38} :catch_39

    goto :goto_4b

    :catch_39
    move-exception v4

    .line 1082
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failure broadcasting IWifiLowLatencyLockListener#onActiveUsersChanged"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4b
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 1086
    :cond_4e
    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private notifyLowLatencyOwnershipChanged()V
    .registers 8

    .line 1053
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLowLatencyLockListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1054
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->getLowLatencyLockOwners()[I

    move-result-object v1

    .line 1055
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    const-string v3, "WifiLockManager"

    if-eqz v2, :cond_25

    .line 1056
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Broadcasting IWifiLowLatencyLockListener#onOwnershipChanged: UIDs "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1057
    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1056
    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    const/4 v2, 0x0

    .line 1067
    :goto_26
    iget-object v4, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLowLatencyLockListeners:Landroid/os/RemoteCallbackList;

    if-ge v2, v0, :cond_49

    .line 1061
    :try_start_2a
    invoke-virtual {v4, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/IWifiLowLatencyLockListener;

    invoke-interface {v4, v1}, Landroid/net/wifi/IWifiLowLatencyLockListener;->onOwnershipChanged([I)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2a .. :try_end_33} :catch_34

    goto :goto_46

    :catch_34
    move-exception v4

    .line 1063
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failure broadcasting IWifiLowLatencyLockListener#onOwnershipChanged"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_46
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    .line 1067
    :cond_49
    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    return-void
.end method

.method private onAppForeground(II)V
    .registers 5

    .line 160
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v1, Lcom/android/server/wifi/WifiLockManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/WifiLockManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiLockManager;II)V

    const-string p0, "WifiLockManager#onAppForeground"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method private registerUidImportanceTransitions()V
    .registers 4

    .line 190
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mActivityManager:Landroid/app/ActivityManager;

    new-instance v1, Lcom/android/server/wifi/WifiLockManager$2;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiLockManager$2;-><init>(Lcom/android/server/wifi/WifiLockManager;)V

    const/16 v2, 0x64

    invoke-virtual {v0, v1, v2}, Landroid/app/ActivityManager;->addOnUidImportanceListener(Landroid/app/ActivityManager$OnUidImportanceListener;I)V

    .line 196
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mActivityManager:Landroid/app/ActivityManager;

    new-instance v1, Lcom/android/server/wifi/WifiLockManager$3;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiLockManager$3;-><init>(Lcom/android/server/wifi/WifiLockManager;)V

    const/16 p0, 0x7d

    invoke-virtual {v0, v1, p0}, Landroid/app/ActivityManager;->addOnUidImportanceListener(Landroid/app/ActivityManager$OnUidImportanceListener;I)V

    return-void
.end method

.method private declared-synchronized releaseLock(Landroid/os/IBinder;)Z
    .registers 20

    move-object/from16 v1, p0

    const-string v0, "releaseLock: "

    monitor-enter p0

    .line 743
    :try_start_5
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wifi/WifiLockManager;->removeLock(Landroid/os/IBinder;)Lcom/android/server/wifi/WifiLockManager$WifiLock;

    move-result-object v2
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_24

    const/4 v3, 0x0

    if-nez v2, :cond_e

    .line 746
    monitor-exit p0

    return v3

    .line 749
    :cond_e
    :try_start_e
    iget-boolean v4, v1, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    if-eqz v4, :cond_27

    .line 750
    const-string v4, "WifiLockManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_27

    :catchall_24
    move-exception v0

    goto/16 :goto_d9

    .line 753
    :cond_27
    :goto_27
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->getWorkSource()Landroid/os/WorkSource;

    move-result-object v0

    .line 754
    invoke-static {v0}, Lcom/android/server/wifi/util/WorkSourceUtil;->getUidsAndTagsForWs(Landroid/os/WorkSource;)Landroid/util/Pair;

    move-result-object v4

    .line 756
    iget v5, v2, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mMode:I

    const/4 v6, 0x3

    const/4 v7, 0x1

    if-eq v5, v6, :cond_85

    const/4 v6, 0x4

    if-eq v5, v6, :cond_3a

    goto/16 :goto_c7

    .line 776
    :cond_3a
    iget-object v8, v1, Lcom/android/server/wifi/WifiLockManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v10, v5

    check-cast v10, [I

    iget-object v5, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v11, v5

    check-cast v11, [Ljava/lang/String;

    iget-object v5, v1, Lcom/android/server/wifi/WifiLockManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 779
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->getUid()I

    move-result v6

    .line 780
    invoke-virtual {v0, v3}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object v0

    .line 779
    invoke-virtual {v5, v6, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->getWifiCallerType(ILjava/lang/String;)I

    move-result v12

    iget-object v0, v1, Lcom/android/server/wifi/WifiLockManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 781
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v5

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->getAcqTimestamp()J

    move-result-wide v13

    sub-long v13, v5, v13

    .line 782
    invoke-direct {v1}, Lcom/android/server/wifi/WifiLockManager;->canDisableChipPowerSave()Z

    move-result v15

    iget-object v0, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, [I

    .line 783
    invoke-direct {v1, v0}, Lcom/android/server/wifi/WifiLockManager;->isAnyLowLatencyAppExemptedFromScreenOn([I)Z

    move-result v16

    iget-object v0, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, [I

    .line 784
    invoke-direct {v1, v0}, Lcom/android/server/wifi/WifiLockManager;->isAnyLowLatencyAppExemptedFromForeground([I)Z

    move-result v17

    const/4 v9, 0x4

    .line 776
    invoke-virtual/range {v8 .. v17}, Lcom/android/server/wifi/WifiMetrics;->addWifiLockManagerAcqSession(I[I[Ljava/lang/String;IJZZZ)V

    .line 785
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->getWorkSource()Landroid/os/WorkSource;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/server/wifi/WifiLockManager;->removeWsFromLlWatchList(Landroid/os/WorkSource;)V

    .line 786
    iget v0, v1, Lcom/android/server/wifi/WifiLockManager;->mFullLowLatencyLocksReleased:I

    add-int/2addr v0, v7

    iput v0, v1, Lcom/android/server/wifi/WifiLockManager;->mFullLowLatencyLocksReleased:I

    goto :goto_c7

    .line 758
    :cond_85
    iget-object v8, v1, Lcom/android/server/wifi/WifiLockManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v10, v5

    check-cast v10, [I

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v11, v4

    check-cast v11, [Ljava/lang/String;

    iget-object v4, v1, Lcom/android/server/wifi/WifiLockManager;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 761
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->getUid()I

    move-result v5

    .line 762
    invoke-virtual {v0, v3}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object v0

    .line 761
    invoke-virtual {v4, v5, v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->getWifiCallerType(ILjava/lang/String;)I

    move-result v12

    iget-object v0, v1, Lcom/android/server/wifi/WifiLockManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 763
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v4

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->getAcqTimestamp()J

    move-result-wide v13

    sub-long v13, v4, v13

    .line 764
    invoke-direct {v1}, Lcom/android/server/wifi/WifiLockManager;->canDisableChipPowerSave()Z

    move-result v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v9, 0x3

    .line 758
    invoke-virtual/range {v8 .. v17}, Lcom/android/server/wifi/WifiMetrics;->addWifiLockManagerAcqSession(I[I[Ljava/lang/String;IJZZZ)V

    .line 767
    iget v0, v1, Lcom/android/server/wifi/WifiLockManager;->mFullHighPerfLocksReleased:I

    add-int/2addr v0, v7

    iput v0, v1, Lcom/android/server/wifi/WifiLockManager;->mFullHighPerfLocksReleased:I

    .line 771
    invoke-direct {v1}, Lcom/android/server/wifi/WifiLockManager;->canActivateHighPerfLock()Z

    move-result v0

    if-eqz v0, :cond_c7

    .line 772
    iget-object v0, v2, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    invoke-direct {v1, v0, v3}, Lcom/android/server/wifi/WifiLockManager;->setBlameHiPerfWs(Landroid/os/WorkSource;Z)V

    .line 793
    :cond_c7
    :goto_c7
    iget-object v8, v1, Lcom/android/server/wifi/WifiLockManager;->mThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    new-instance v9, Lcom/android/server/wifi/WifiLockManager$$ExternalSyntheticLambda1;

    invoke-direct {v9, v1}, Lcom/android/server/wifi/WifiLockManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiLockManager;)V

    const-string v12, "WifiLockManager#updateOpMode"

    iget-object v13, v1, Lcom/android/server/wifi/WifiLockManager;->mLock:Ljava/lang/Object;

    const-wide/16 v10, 0x3e8

    invoke-virtual/range {v8 .. v13}, Lcom/android/server/wifi/WifiThreadRunner;->postDelayed(Ljava/lang/Runnable;JLjava/lang/String;Ljava/lang/Object;)Z
    :try_end_d7
    .catchall {:try_start_e .. :try_end_d7} :catchall_24

    .line 795
    monitor-exit p0

    return v7

    :goto_d9
    :try_start_d9
    monitor-exit p0
    :try_end_da
    .catchall {:try_start_d9 .. :try_end_da} :catchall_24

    throw v0
.end method

.method private declared-synchronized removeLock(Landroid/os/IBinder;)Lcom/android/server/wifi/WifiLockManager$WifiLock;
    .registers 3

    monitor-enter p0

    .line 734
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->findLockByBinder(Landroid/os/IBinder;)Lcom/android/server/wifi/WifiLockManager$WifiLock;

    move-result-object p1

    if-eqz p1, :cond_12

    .line 736
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLocks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 737
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->unlinkDeathRecipient()V
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_10

    goto :goto_12

    :catchall_10
    move-exception p1

    goto :goto_14

    .line 739
    :cond_12
    :goto_12
    monitor-exit p0

    return-object p1

    :goto_14
    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_10

    throw p1
.end method

.method private removeUidFromLlWatchList(I)V
    .registers 5

    .line 637
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiLockManager$UidRec;

    .line 638
    const-string v1, "WifiLockManager"

    if-nez v0, :cond_12

    .line 639
    const-string p0, "Failed to find uid in low-latency watch list"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 643
    :cond_12
    iget v2, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mLockCount:I

    if-lez v2, :cond_1b

    add-int/lit8 v2, v2, -0x1

    .line 644
    iput v2, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mLockCount:I

    goto :goto_20

    .line 646
    :cond_1b
    const-string v2, "Error, uid record contains no locks"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    :goto_20
    iget v1, v0, Lcom/android/server/wifi/WifiLockManager$UidRec;->mLockCount:I

    if-nez v1, :cond_39

    .line 649
    iget-object v1, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 650
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->notifyLowLatencyOwnershipChanged()V

    .line 655
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLockManager;->canAppActivateLowLatencyLock(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z

    move-result v0

    if-eqz v0, :cond_39

    const/4 v0, 0x0

    .line 656
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiLockManager;->setBlameLowLatencyUid(IZ)V

    .line 657
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->notifyLowLatencyActiveUsersChanged()V

    :cond_39
    return-void
.end method

.method private removeWsFromLlWatchList(Landroid/os/WorkSource;)V
    .registers 6

    .line 680
    invoke-virtual {p1}, Landroid/os/WorkSource;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-ge v2, v0, :cond_12

    .line 682
    invoke-virtual {p1, v2}, Landroid/os/WorkSource;->getUid(I)I

    move-result v3

    .line 683
    invoke-direct {p0, v3}, Lcom/android/server/wifi/WifiLockManager;->removeUidFromLlWatchList(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 686
    :cond_12
    invoke-virtual {p1}, Landroid/os/WorkSource;->getWorkChains()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2e

    .line 688
    :goto_18
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2e

    .line 689
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/WorkSource$WorkChain;

    .line 690
    invoke-virtual {v0}, Landroid/os/WorkSource$WorkChain;->getAttributionUid()I

    move-result v0

    .line 691
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLockManager;->removeUidFromLlWatchList(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    :cond_2e
    return-void
.end method

.method private resetCurrentMode(Lcom/android/server/wifi/ClientModeManager;)Z
    .registers 16

    .line 805
    iget v0, p0, Lcom/android/server/wifi/WifiLockManager;->mCurrentOpMode:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    const-string v3, "WifiLockManager"

    const/4 v4, 0x0

    if-eq v0, v1, :cond_54

    const/4 v1, 0x4

    if-eq v0, v1, :cond_e

    goto/16 :goto_8c

    .line 824
    :cond_e
    invoke-direct {p0, p1, v4}, Lcom/android/server/wifi/WifiLockManager;->setLowLatencyMode(Lcom/android/server/wifi/ClientModeManager;Z)Z

    move-result p1

    if-nez p1, :cond_1a

    .line 825
    const-string p0, "Failed to reset the OpMode from low-latency to Normal"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 828
    :cond_1a
    iget-object p1, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyBlamedWorkSource:Landroid/os/WorkSource;

    invoke-static {p1}, Lcom/android/server/wifi/util/WorkSourceUtil;->getUidsAndTagsForWs(Landroid/os/WorkSource;)Landroid/util/Pair;

    move-result-object p1

    .line 829
    iget-object v5, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, [I

    iget-object v0, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, [Ljava/lang/String;

    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 832
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iget-wide v9, p0, Lcom/android/server/wifi/WifiLockManager;->mCurrentSessionStartTimeMs:J

    sub-long v9, v0, v9

    .line 833
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->canDisableChipPowerSave()Z

    move-result v11

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, [I

    .line 834
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLockManager;->isAnyLowLatencyAppExemptedFromScreenOn([I)Z

    move-result v12

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, [I

    .line 835
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->isAnyLowLatencyAppExemptedFromForeground([I)Z

    move-result v13

    const/4 v6, 0x4

    .line 829
    invoke-virtual/range {v5 .. v13}, Lcom/android/server/wifi/WifiMetrics;->addWifiLockManagerActiveSession(I[I[Ljava/lang/String;JZZZ)V

    .line 836
    iget-object p1, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyBlamedWorkSource:Landroid/os/WorkSource;

    invoke-virtual {p1}, Landroid/os/WorkSource;->clear()V

    goto :goto_8c

    :cond_54
    const/4 v0, 0x2

    .line 807
    invoke-direct {p0, p1, v0, v2}, Lcom/android/server/wifi/WifiLockManager;->setPowerSave(Lcom/android/server/wifi/ClientModeManager;IZ)Z

    move-result p1

    if-nez p1, :cond_61

    .line 809
    const-string p0, "Failed to reset the OpMode from hi-perf to Normal"

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 812
    :cond_61
    iget-object p1, p0, Lcom/android/server/wifi/WifiLockManager;->mHighPerfBlamedWorkSource:Landroid/os/WorkSource;

    invoke-static {p1}, Lcom/android/server/wifi/util/WorkSourceUtil;->getUidsAndTagsForWs(Landroid/os/WorkSource;)Landroid/util/Pair;

    move-result-object p1

    .line 813
    iget-object v5, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, [I

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v8, p1

    check-cast v8, [Ljava/lang/String;

    iget-object p1, p0, Lcom/android/server/wifi/WifiLockManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 816
    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iget-wide v9, p0, Lcom/android/server/wifi/WifiLockManager;->mCurrentSessionStartTimeMs:J

    sub-long v9, v0, v9

    .line 817
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->canDisableChipPowerSave()Z

    move-result v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v6, 0x3

    .line 813
    invoke-virtual/range {v5 .. v13}, Lcom/android/server/wifi/WifiMetrics;->addWifiLockManagerActiveSession(I[I[Ljava/lang/String;JZZZ)V

    .line 820
    iget-object p1, p0, Lcom/android/server/wifi/WifiLockManager;->mHighPerfBlamedWorkSource:Landroid/os/WorkSource;

    invoke-virtual {p1}, Landroid/os/WorkSource;->clear()V

    .line 846
    :goto_8c
    iput v4, p0, Lcom/android/server/wifi/WifiLockManager;->mCurrentOpMode:I

    return v2
.end method

.method private declared-synchronized setBlameHiPerfLocks(Z)V
    .registers 6

    monitor-enter p0

    .line 505
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLocks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiLockManager$WifiLock;

    .line 506
    iget v2, v1, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mMode:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_7

    .line 507
    invoke-virtual {v1}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->getWorkSource()Landroid/os/WorkSource;

    move-result-object v1

    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/WifiLockManager;->setBlameHiPerfWs(Landroid/os/WorkSource;Z)V
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_20

    goto :goto_7

    :catchall_20
    move-exception p1

    goto :goto_24

    .line 510
    :cond_22
    monitor-exit p0

    return-void

    :goto_24
    :try_start_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_20

    throw p1
.end method

.method private setBlameHiPerfWs(Landroid/os/WorkSource;Z)V
    .registers 8

    .line 1115
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1116
    invoke-static {p1}, Lcom/android/server/wifi/util/WorkSourceUtil;->getUidsAndTagsForWs(Landroid/os/WorkSource;)Landroid/util/Pair;

    move-result-object v2

    const/4 v3, 0x3

    const/16 v4, 0x25

    if-eqz p2, :cond_26

    .line 1119
    :try_start_d
    iget-object p2, p0, Lcom/android/server/wifi/WifiLockManager;->mHighPerfBlamedWorkSource:Landroid/os/WorkSource;

    invoke-virtual {p2, p1}, Landroid/os/WorkSource;->add(Landroid/os/WorkSource;)Z

    .line 1120
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager;->mBatteryStats:Landroid/os/BatteryStatsManager;

    invoke-virtual {p0, p1}, Landroid/os/BatteryStatsManager;->reportFullWifiLockAcquiredFromSource(Landroid/os/WorkSource;)V

    .line 1121
    iget-object p0, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, [I

    iget-object p1, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/String;

    const/4 p2, 0x1

    invoke-static {v4, p0, p1, p2, v3}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(I[I[Ljava/lang/String;II)V

    goto :goto_37

    :catchall_24
    move-exception p0

    goto :goto_3b

    .line 1126
    :cond_26
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager;->mBatteryStats:Landroid/os/BatteryStatsManager;

    invoke-virtual {p0, p1}, Landroid/os/BatteryStatsManager;->reportFullWifiLockReleasedFromSource(Landroid/os/WorkSource;)V

    .line 1127
    iget-object p0, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p0, [I

    iget-object p1, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/String;

    const/4 p2, 0x0

    invoke-static {v4, p0, p1, p2, v3}, Lcom/android/server/wifi/proto/WifiStatsLog;->write(I[I[Ljava/lang/String;II)V
    :try_end_37
    .catchall {:try_start_d .. :try_end_37} :catchall_24

    .line 1133
    :goto_37
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_3b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1134
    throw p0
.end method

.method private setBlameLowLatencyUid(IZ)V
    .registers 9

    .line 1138
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/16 v4, 0x25

    if-eqz p2, :cond_25

    .line 1141
    :try_start_a
    iget-object p2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyBlamedWorkSource:Landroid/os/WorkSource;

    new-instance v5, Landroid/os/WorkSource;

    invoke-direct {v5, p1}, Landroid/os/WorkSource;-><init>(I)V

    invoke-virtual {p2, v5}, Landroid/os/WorkSource;->add(Landroid/os/WorkSource;)Z

    .line 1142
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager;->mBatteryStats:Landroid/os/BatteryStatsManager;

    new-instance p2, Landroid/os/WorkSource;

    invoke-direct {p2, p1}, Landroid/os/WorkSource;-><init>(I)V

    invoke-virtual {p0, p2}, Landroid/os/BatteryStatsManager;->reportFullWifiLockAcquiredFromSource(Landroid/os/WorkSource;)V

    const/4 p0, 0x1

    .line 1143
    invoke-static {v4, p1, v3, p0, v2}, Lcom/android/server/wifi/proto/WifiStatsLog;->write_non_chained(IILjava/lang/String;II)V

    goto :goto_33

    :catchall_23
    move-exception p0

    goto :goto_37

    .line 1147
    :cond_25
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager;->mBatteryStats:Landroid/os/BatteryStatsManager;

    new-instance p2, Landroid/os/WorkSource;

    invoke-direct {p2, p1}, Landroid/os/WorkSource;-><init>(I)V

    invoke-virtual {p0, p2}, Landroid/os/BatteryStatsManager;->reportFullWifiLockReleasedFromSource(Landroid/os/WorkSource;)V

    const/4 p0, 0x0

    .line 1148
    invoke-static {v4, p1, v3, p0, v2}, Lcom/android/server/wifi/proto/WifiStatsLog;->write_non_chained(IILjava/lang/String;II)V
    :try_end_33
    .catchall {:try_start_a .. :try_end_33} :catchall_23

    .line 1153
    :goto_33
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_37
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1154
    throw p0
.end method

.method private setLowLatencyMode(Lcom/android/server/wifi/ClientModeManager;Z)Z
    .registers 9

    .line 947
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->getLowLatencyModeSupport()I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_9

    return v2

    .line 954
    :cond_9
    const-string v1, "Failed to set power save mode"

    const/4 v3, 0x2

    const-string v4, "WifiLockManager"

    const/4 v5, 0x1

    if-ne v0, v5, :cond_2e

    .line 955
    invoke-interface {p1, p2}, Lcom/android/server/wifi/ClientMode;->setLowLatencyMode(Z)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 956
    const-string p0, "Failed to set low latency mode"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_1d
    xor-int/lit8 v0, p2, 0x1

    .line 960
    invoke-direct {p0, p1, v3, v0}, Lcom/android/server/wifi/WifiLockManager;->setPowerSave(Lcom/android/server/wifi/ClientModeManager;IZ)Z

    move-result v0

    if-nez v0, :cond_3c

    .line 962
    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    xor-int/lit8 p0, p2, 0x1

    .line 964
    invoke-interface {p1, p0}, Lcom/android/server/wifi/ClientMode;->setLowLatencyMode(Z)Z

    return v2

    :cond_2e
    if-nez v0, :cond_3c

    xor-int/lit8 v0, p2, 0x1

    .line 969
    invoke-direct {p0, p1, v3, v0}, Lcom/android/server/wifi/WifiLockManager;->setPowerSave(Lcom/android/server/wifi/ClientModeManager;IZ)Z

    move-result p1

    if-nez p1, :cond_3c

    .line 971
    invoke-static {v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 976
    :cond_3c
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiLockManager;->mIsLowLatencyActivated:Z

    .line 977
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->notifyLowLatencyActivated()V

    .line 978
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->notifyLowLatencyActiveUsersChanged()V

    return v5
.end method

.method private setNewMode(Lcom/android/server/wifi/ClientModeManager;I)Z
    .registers 7

    const/4 v0, 0x1

    if-eqz p2, :cond_48

    const/4 v1, 0x3

    .line 869
    const-string v2, "WifiLockManager"

    const/4 v3, 0x0

    if-eq p2, v1, :cond_33

    const/4 v1, 0x4

    if-eq p2, v1, :cond_1e

    .line 893
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid new opMode: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 880
    :cond_1e
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiLockManager;->setLowLatencyMode(Lcom/android/server/wifi/ClientModeManager;Z)Z

    move-result p1

    if-nez p1, :cond_2a

    .line 881
    const-string p0, "Failed to set the OpMode to low-latency"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 884
    :cond_2a
    iget-object p1, p0, Lcom/android/server/wifi/WifiLockManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLockManager;->mCurrentSessionStartTimeMs:J

    goto :goto_48

    :cond_33
    const/4 v1, 0x2

    .line 871
    invoke-direct {p0, p1, v1, v3}, Lcom/android/server/wifi/WifiLockManager;->setPowerSave(Lcom/android/server/wifi/ClientModeManager;IZ)Z

    move-result p1

    if-nez p1, :cond_40

    .line 873
    const-string p0, "Failed to set the OpMode to hi-perf"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v3

    .line 876
    :cond_40
    iget-object p1, p0, Lcom/android/server/wifi/WifiLockManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLockManager;->mCurrentSessionStartTimeMs:J

    .line 898
    :cond_48
    :goto_48
    iput p2, p0, Lcom/android/server/wifi/WifiLockManager;->mCurrentOpMode:I

    return v0
.end method

.method private setPowerSave(Lcom/android/server/wifi/ClientModeManager;IZ)Z
    .registers 4

    .line 857
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->canDisableChipPowerSave()Z

    move-result p0

    if-eqz p0, :cond_b

    .line 858
    invoke-interface {p1, p2, p3}, Lcom/android/server/wifi/ClientMode;->setPowerSave(IZ)Z

    move-result p0

    return p0

    :cond_b
    const/4 p0, 0x1

    return p0
.end method

.method private updateBlameForConnectionStateChange(ZZ)V
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    .line 1160
    :goto_2
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_33

    .line 1161
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiLockManager$UidRec;

    .line 1162
    iget-boolean v3, v2, Lcom/android/server/wifi/WifiLockManager$UidRec;->mD2dSatisfiesConnectionRequirement:Z

    if-eqz v3, :cond_18

    move v3, p1

    goto :goto_19

    :cond_18
    move v3, p2

    :goto_19
    if-nez v3, :cond_1c

    goto :goto_30

    .line 1168
    :cond_1c
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiLockManager;->isScreenStateValidForApp(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z

    move-result v3

    if-eqz v3, :cond_30

    .line 1169
    iget-boolean v3, v2, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFg:Z

    if-eqz v3, :cond_30

    .line 1170
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiLockManager;->isConnectionRequirementSatisfiedForApp(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z

    move-result v1

    .line 1171
    iget v2, v2, Lcom/android/server/wifi/WifiLockManager$UidRec;->mUid:I

    invoke-direct {p0, v2, v1}, Lcom/android/server/wifi/WifiLockManager;->setBlameLowLatencyUid(IZ)V

    const/4 v1, 0x1

    :cond_30
    :goto_30
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_33
    if-eqz v1, :cond_38

    .line 1176
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->notifyLowLatencyActiveUsersChanged()V

    :cond_38
    return-void
.end method

.method private updateBlameForScreenStateChange()V
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 1182
    :goto_2
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_2c

    .line 1184
    iget-object v2, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/WifiLockManager$UidRec;

    .line 1185
    iget-boolean v3, v2, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsScreenOnExempted:Z

    if-eqz v3, :cond_17

    goto :goto_29

    .line 1189
    :cond_17
    invoke-direct {p0, v2}, Lcom/android/server/wifi/WifiLockManager;->isConnectionRequirementSatisfiedForApp(Lcom/android/server/wifi/WifiLockManager$UidRec;)Z

    move-result v3

    if-eqz v3, :cond_29

    .line 1190
    iget-boolean v3, v2, Lcom/android/server/wifi/WifiLockManager$UidRec;->mIsFg:Z

    if-eqz v3, :cond_29

    .line 1191
    iget v1, v2, Lcom/android/server/wifi/WifiLockManager$UidRec;->mUid:I

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiLockManager;->mScreenOn:Z

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/WifiLockManager;->setBlameLowLatencyUid(IZ)V

    const/4 v1, 0x1

    :cond_29
    :goto_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2c
    if-eqz v1, :cond_31

    .line 1196
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->notifyLowLatencyActiveUsersChanged()V

    :cond_31
    return-void
.end method

.method private declared-synchronized updateOpMode()Z
    .registers 5

    const-string v0, "Current opMode: "

    monitor-enter p0

    .line 903
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiLockManager;->getStrongestLockMode()I

    move-result v1

    .line 905
    iget v2, p0, Lcom/android/server/wifi/WifiLockManager;->mCurrentOpMode:I
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_2e

    if-ne v1, v2, :cond_e

    .line 907
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 910
    :cond_e
    :try_start_e
    iget-boolean v2, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_30

    .line 911
    const-string v2, "WifiLockManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/wifi/WifiLockManager;->mCurrentOpMode:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " New LockMode: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_30

    :catchall_2e
    move-exception v0

    goto :goto_45

    .line 915
    :cond_30
    :goto_30
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    .line 918
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLockManager;->resetCurrentMode(Lcom/android/server/wifi/ClientModeManager;)Z

    move-result v2
    :try_end_3a
    .catchall {:try_start_e .. :try_end_3a} :catchall_2e

    if-nez v2, :cond_3f

    .line 919
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    .line 923
    :cond_3f
    :try_start_3f
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WifiLockManager;->setNewMode(Lcom/android/server/wifi/ClientModeManager;I)Z

    move-result v0
    :try_end_43
    .catchall {:try_start_3f .. :try_end_43} :catchall_2e

    monitor-exit p0

    return v0

    :goto_45
    :try_start_45
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_2e

    throw v0
.end method


# virtual methods
.method public acquireWifiLock(ILjava/lang/String;Landroid/os/IBinder;Landroid/os/WorkSource;)Z
    .registers 11

    .line 219
    new-instance v5, Landroid/os/WorkSource;

    invoke-direct {v5, p4}, Landroid/os/WorkSource;-><init>(Landroid/os/WorkSource;)V

    .line 222
    iget-object p4, p0, Lcom/android/server/wifi/WifiLockManager;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {p4}, Lcom/android/server/wifi/DeviceConfigFacade;->isHighPerfLockDeprecated()Z

    move-result p4

    if-eqz p4, :cond_17

    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p4

    if-eqz p4, :cond_17

    const/4 p4, 0x3

    if-ne p1, p4, :cond_17

    const/4 p1, 0x4

    :cond_17
    move v2, p1

    .line 226
    new-instance v0, Lcom/android/server/wifi/WifiLockManager$WifiLock;

    move-object v1, p0

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/WifiLockManager$WifiLock;-><init>(Lcom/android/server/wifi/WifiLockManager;ILjava/lang/String;Landroid/os/IBinder;Landroid/os/WorkSource;)V

    invoke-direct {v1, v0}, Lcom/android/server/wifi/WifiLockManager;->addLock(Lcom/android/server/wifi/WifiLockManager$WifiLock;)Z

    move-result p0

    return p0
.end method

.method public addWifiLowLatencyLockListener(Landroid/net/wifi/IWifiLowLatencyLockListener;)Z
    .registers 3

    .line 1008
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLowLatencyLockListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 1013
    :cond_a
    :try_start_a
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mIsLowLatencyActivated:Z

    invoke-interface {p1, v0}, Landroid/net/wifi/IWifiLowLatencyLockListener;->onActivatedStateChanged(Z)V

    .line 1014
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->getLowLatencyLockOwners()[I

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/net/wifi/IWifiLowLatencyLockListener;->onOwnershipChanged([I)V

    .line 1015
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mIsLowLatencyActivated:Z

    if-eqz v0, :cond_36

    .line 1016
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->getLowLatencyActiveUsers()[I

    move-result-object p0

    invoke-interface {p1, p0}, Landroid/net/wifi/IWifiLowLatencyLockListener;->onActiveUsersChanged([I)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_21} :catch_22

    goto :goto_36

    :catch_22
    move-exception p0

    .line 1019
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "addWifiLowLatencyLockListener: Failure notifying listener"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiLockManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_36
    :goto_36
    const/4 p0, 0x1

    return p0
.end method

.method protected declared-synchronized dump(Ljava/io/PrintWriter;)V
    .registers 8

    const-string v0, "Current operation mode: "

    const-string v1, "Screen state: "

    const-string v2, "Connection state: STA="

    const-string v3, "Locks released: "

    const-string v4, "Locks acquired: "

    monitor-enter p0

    .line 1201
    :try_start_b
    const-string v5, "Dump of WifiLockManager"

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1202
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/android/server/wifi/WifiLockManager;->mFullHighPerfLocksAcquired:I

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " full high perf, "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/server/wifi/WifiLockManager;->mFullLowLatencyLocksAcquired:I

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " full low latency"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1205
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/WifiLockManager;->mFullHighPerfLocksReleased:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " full high perf, "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/android/server/wifi/WifiLockManager;->mFullLowLatencyLocksReleased:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " full low latency"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1208
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiLockManager;->mStaConnected:Z

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", P2P="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiLockManager;->mP2pConnected:Z

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", Aware="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/WifiLockManager;->mAwareConnected:Z

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1210
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiLockManager;->mScreenOn:Z

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1211
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/wifi/WifiLockManager;->mCurrentOpMode:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1213
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 1214
    const-string v0, "Locks held:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1215
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLocks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiLockManager$WifiLock;

    .line 1217
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "    "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_a5

    :catchall_c6
    move-exception p1

    goto :goto_fa

    .line 1220
    :cond_c8
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 1221
    const-string v0, "Low-latency uid watchlist:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1222
    :goto_d1
    iget-object v1, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_f8

    .line 1223
    iget-object v1, p0, Lcom/android/server/wifi/WifiLockManager;->mLowLatencyUidWatchList:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiLockManager$UidRec;

    .line 1224
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "    "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_f5
    .catchall {:try_start_b .. :try_end_f5} :catchall_c6

    add-int/lit8 v0, v0, 0x1

    goto :goto_d1

    .line 1226
    :cond_f8
    monitor-exit p0

    return-void

    :goto_fa
    :try_start_fa
    monitor-exit p0
    :try_end_fb
    .catchall {:try_start_fa .. :try_end_fb} :catchall_c6

    throw p1
.end method

.method protected enableVerboseLogging(Z)V
    .registers 2

    .line 1229
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public forceHiPerfMode(Z)Z
    .registers 4

    .line 373
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mForceHiPerfMode:Z

    const/4 p1, 0x0

    .line 374
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mForceLowLatencyMode:Z

    .line 375
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->updateOpMode()Z

    move-result v0

    if-nez v0, :cond_15

    .line 376
    const-string v0, "WifiLockManager"

    const-string v1, "Failed to force hi-perf mode, returning to normal mode"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mForceHiPerfMode:Z

    return p1

    :cond_15
    const/4 p0, 0x1

    return p0
.end method

.method public forceLowLatencyMode(Z)Z
    .registers 4

    .line 390
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mForceLowLatencyMode:Z

    const/4 p1, 0x0

    .line 391
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mForceHiPerfMode:Z

    .line 392
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->updateOpMode()Z

    move-result v0

    if-nez v0, :cond_15

    .line 393
    const-string v0, "WifiLockManager"

    const-string v1, "Failed to force low-latency mode, returning to normal mode"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mForceLowLatencyMode:Z

    return p1

    :cond_15
    const/4 p0, 0x1

    return p0
.end method

.method declared-synchronized getStrongestLockMode()I
    .registers 5

    monitor-enter p0

    .line 277
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->isWifiConnectionActive()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_24

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 278
    monitor-exit p0

    return v1

    .line 282
    :cond_a
    :try_start_a
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mForceHiPerfMode:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_24

    const/4 v2, 0x3

    if-eqz v0, :cond_11

    .line 283
    monitor-exit p0

    return v2

    .line 287
    :cond_11
    :try_start_11
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mForceLowLatencyMode:Z
    :try_end_13
    .catchall {:try_start_11 .. :try_end_13} :catchall_24

    const/4 v3, 0x4

    if-eqz v0, :cond_18

    .line 288
    monitor-exit p0

    return v3

    .line 291
    :cond_18
    :try_start_18
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mScreenOn:Z

    if-eqz v0, :cond_26

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiLockManager;->countFgLowLatencyUids(Z)I

    move-result v0
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_24

    if-lez v0, :cond_26

    .line 292
    monitor-exit p0

    return v3

    :catchall_24
    move-exception v0

    goto :goto_3d

    .line 295
    :cond_26
    :try_start_26
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mScreenOn:Z

    if-nez v0, :cond_33

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiLockManager;->countFgLowLatencyUids(Z)I

    move-result v0
    :try_end_2f
    .catchall {:try_start_26 .. :try_end_2f} :catchall_24

    if-lez v0, :cond_33

    .line 296
    monitor-exit p0

    return v3

    .line 299
    :cond_33
    :try_start_33
    iget v0, p0, Lcom/android/server/wifi/WifiLockManager;->mFullHighPerfLocksAcquired:I

    iget v3, p0, Lcom/android/server/wifi/WifiLockManager;->mFullHighPerfLocksReleased:I
    :try_end_37
    .catchall {:try_start_33 .. :try_end_37} :catchall_24

    if-le v0, v3, :cond_3b

    .line 300
    monitor-exit p0

    return v2

    .line 303
    :cond_3b
    monitor-exit p0

    return v1

    :goto_3d
    :try_start_3d
    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_24

    throw v0
.end method

.method public releaseWifiLock(Landroid/os/IBinder;)Z
    .registers 2

    .line 236
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->releaseLock(Landroid/os/IBinder;)Z

    move-result p0

    return p0
.end method

.method public removeWifiLowLatencyLockListener(Landroid/net/wifi/IWifiLowLatencyLockListener;)Z
    .registers 2

    .line 1029
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager;->mWifiLowLatencyLockListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    move-result p0

    return p0
.end method

.method public updateAwareConnected(Z)V
    .registers 4

    .line 494
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mAwareConnected:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 497
    :cond_5
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1c

    .line 498
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Updating Aware connected state to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiLockManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    :cond_1c
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mAwareConnected:Z

    const/4 v0, 0x0

    .line 501
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiLockManager;->handleConnectionChanged(ZZ)V

    return-void
.end method

.method public updateP2pConnected(Z)V
    .registers 4

    .line 480
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mP2pConnected:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 483
    :cond_5
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_1c

    .line 484
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Updating P2P connected state to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiLockManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    :cond_1c
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiLockManager;->mP2pConnected:Z

    const/4 v0, 0x0

    .line 487
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiLockManager;->handleConnectionChanged(ZZ)V

    return-void
.end method

.method public updateWifiClientConnected(Lcom/android/server/wifi/ClientModeManager;Z)V
    .registers 5

    const/4 p1, 0x1

    if-nez p2, :cond_1b

    .line 456
    iget-object p2, p0, Lcom/android/server/wifi/WifiLockManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 457
    invoke-virtual {p2}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiLockManager$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiLockManager$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p2

    if-eqz p2, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p2, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    move p2, p1

    .line 459
    :goto_1c
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_33

    .line 460
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateWifiClientConnected hasAtLeastOneConnection="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiLockManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    :cond_33
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiLockManager;->mStaConnected:Z

    if-ne v0, p2, :cond_38

    return-void

    .line 467
    :cond_38
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiLockManager;->mStaConnected:Z

    .line 472
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiLockManager;->setBlameHiPerfLocks(Z)V

    .line 473
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiLockManager;->mStaConnected:Z

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiLockManager;->handleConnectionChanged(ZZ)V

    return-void
.end method

.method public declared-synchronized updateWifiLockWorkSource(Landroid/os/IBinder;Landroid/os/WorkSource;)V
    .registers 6

    const-string v0, "updateWifiLockWakeSource: "

    monitor-enter p0

    .line 326
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->findLockByBinder(Landroid/os/IBinder;)Lcom/android/server/wifi/WifiLockManager$WifiLock;

    move-result-object p1

    if-eqz p1, :cond_57

    .line 334
    new-instance v1, Landroid/os/WorkSource;

    invoke-direct {v1, p2}, Landroid/os/WorkSource;-><init>(Landroid/os/WorkSource;)V

    .line 336
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiLockManager;->mVerboseLoggingEnabled:Z

    if-eqz p2, :cond_2e

    .line 337
    const-string p2, "WifiLockManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", newWorkSource="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2e

    :catchall_2c
    move-exception p1

    goto :goto_5f

    .line 345
    :cond_2e
    :goto_2e
    iget p2, p1, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mMode:I

    const/4 v0, 0x3

    if-eq p2, v0, :cond_43

    const/4 v0, 0x4

    if-eq p2, v0, :cond_37

    goto :goto_53

    .line 354
    :cond_37
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiLockManager;->addWsToLlWatchList(Landroid/os/WorkSource;)V

    .line 355
    iget-object p2, p1, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiLockManager;->removeWsFromLlWatchList(Landroid/os/WorkSource;)V

    .line 356
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->updateOpMode()Z

    goto :goto_53

    .line 348
    :cond_43
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager;->canActivateHighPerfLock()Z

    move-result p2

    if-eqz p2, :cond_53

    const/4 p2, 0x1

    .line 349
    invoke-direct {p0, v1, p2}, Lcom/android/server/wifi/WifiLockManager;->setBlameHiPerfWs(Landroid/os/WorkSource;Z)V

    .line 350
    iget-object p2, p1, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/WifiLockManager;->setBlameHiPerfWs(Landroid/os/WorkSource;Z)V

    .line 363
    :cond_53
    :goto_53
    iput-object v1, p1, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;
    :try_end_55
    .catchall {:try_start_3 .. :try_end_55} :catchall_2c

    .line 364
    monitor-exit p0

    return-void

    .line 328
    :cond_57
    :try_start_57
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Wifi lock not active"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 364
    :goto_5f
    monitor-exit p0
    :try_end_60
    .catchall {:try_start_57 .. :try_end_60} :catchall_2c

    throw p1
.end method
