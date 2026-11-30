.class public Lcom/android/server/wifi/MakeBeforeBreakManager;
.super Ljava/lang/Object;
.source "MakeBeforeBreakManager.java"


# static fields
.field static final MBB_STATE_CAPTIVE_PORTAL_DETECTED:I = 0x2

.field static final MBB_STATE_INTERNET_VALIDATED:I = 0x3

.field static final MBB_STATE_NONE:I = 0x0

.field static final MBB_STATE_ROLES_BEING_SWITCHED_BOTH_SECONDARY_TRANSIENT:I = 0x5

.field static final MBB_STATE_ROLE_SWITCH_COMPLETE:I = 0x6

.field static final MBB_STATE_SECONDARY_TRANSIENT_CREATED:I = 0x1

.field static final MBB_STATE_VALIDATION_FAILED:I = 0x4


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

.field private final mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

.field private final mContext:Landroid/content/Context;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mInternalState:I

.field private mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

.field private final mOnAllSecondaryTransientCmmsStoppedListeners:Ljava/util/List;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MakeBeforeBreakManager;)Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInternalState(Lcom/android/server/wifi/MakeBeforeBreakManager;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mInternalState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMakeBeforeBreakInfo(Lcom/android/server/wifi/MakeBeforeBreakManager;)Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/MakeBeforeBreakManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmMakeBeforeBreakInfo(Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeContinueMakeBeforeBreak(Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->maybeContinueMakeBeforeBreak(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monCaptivePortalDetected(Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->onCaptivePortalDetected(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monInternetValidated(Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->onInternetValidated(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrecoverPrimary(Lcom/android/server/wifi/MakeBeforeBreakManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->recoverPrimary()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtransitionToState(Lcom/android/server/wifi/MakeBeforeBreakManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->transitionToState(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtriggerOnStoppedListenersIfNoMoreSecondaryTransientCmms(Lcom/android/server/wifi/MakeBeforeBreakManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->triggerOnStoppedListenersIfNoMoreSecondaryTransientCmms()V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/FrameworkFacade;Landroid/content/Context;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Lcom/android/server/wifi/WifiMetrics;)V
    .registers 8

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mOnAllSecondaryTransientCmmsStoppedListeners:Ljava/util/List;

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mVerboseLoggingEnabled:Z

    .line 54
    iput v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mInternalState:I

    const/4 v0, 0x0

    .line 120
    iput-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    .line 130
    iput-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 131
    iput-object p2, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 132
    iput-object p3, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mContext:Landroid/content/Context;

    .line 133
    iput-object p4, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mCmiMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    .line 134
    iput-object p5, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    .line 135
    iput-object p6, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 137
    new-instance p2, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;

    invoke-direct {p2, p0, v0}, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;-><init>(Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/MakeBeforeBreakManager-IA;)V

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->registerModeChangeCallback(Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;)V

    .line 138
    new-instance p1, Lcom/android/server/wifi/MakeBeforeBreakManager$1;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/MakeBeforeBreakManager$1;-><init>(Lcom/android/server/wifi/MakeBeforeBreakManager;)V

    invoke-virtual {p4, p1}, Lcom/android/server/wifi/ClientModeImplMonitor;->registerListener(Lcom/android/server/wifi/ClientModeImplListener;)V

    return-void
.end method

.method private getInternalStateStr(I)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_23

    const/4 p0, 0x1

    if-eq p1, p0, :cond_20

    const/4 p0, 0x2

    if-eq p1, p0, :cond_1d

    const/4 p0, 0x3

    if-eq p1, p0, :cond_1a

    const/4 p0, 0x5

    if-eq p1, p0, :cond_17

    const/4 p0, 0x6

    if-eq p1, p0, :cond_14

    .line 248
    const-string p0, "UNKNOWN MBB_STATE"

    return-object p0

    .line 246
    :cond_14
    const-string p0, "MBB_STATE_ROLE_SWITCH_COMPLETE"

    return-object p0

    .line 244
    :cond_17
    const-string p0, "MBB_STATE_ROLES_BEING_SWITCHED_BOTH_SECONDARY_TRANSIENT"

    return-object p0

    .line 242
    :cond_1a
    const-string p0, "MBB_STATE_INTERNET_VALIDATED"

    return-object p0

    .line 240
    :cond_1d
    const-string p0, "MBB_STATE_CAPTIVE_PORTAL_DETECTED"

    return-object p0

    .line 238
    :cond_20
    const-string p0, "MBB_STATE_SECONDARY_TRANSIENT_CREATED"

    return-object p0

    .line 236
    :cond_23
    const-string p0, "MBB_STATE_NONE"

    return-object p0
.end method

.method private maybeContinueMakeBeforeBreak(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 8

    .line 418
    const-string v0, "Continue MBB switch primary from "

    const-string v1, "new primary is no longer secondary transient, abort MBB: "

    const-string v2, "old primary is no longer secondary transient, aborting MBB: "

    iget-object v3, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    if-nez v3, :cond_f

    const/4 p1, 0x6

    .line 420
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->transitionToState(I)V

    return-void

    .line 424
    :cond_f
    iget-object v3, v3, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->oldPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    if-eq p1, v3, :cond_14

    return-void

    :cond_14
    const/4 p1, 0x0

    .line 429
    :try_start_15
    invoke-virtual {v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v3

    sget-object v4, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_35

    const-string v5, "WifiMbbManager"

    if-eq v3, v4, :cond_37

    .line 430
    :try_start_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    iget-object v1, v1, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->oldPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catchall {:try_start_1f .. :try_end_32} :catchall_35

    .line 463
    iput-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    return-void

    :catchall_35
    move-exception v0

    goto :goto_a0

    .line 436
    :cond_37
    :try_start_37
    iget-object v2, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    iget-object v2, v2, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->newPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v2

    if-eq v2, v4, :cond_57

    .line 437
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    iget-object v1, v1, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->newPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_54
    .catchall {:try_start_37 .. :try_end_54} :catchall_35

    .line 463
    iput-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    return-void

    :cond_57
    const/4 v1, 0x5

    .line 442
    :try_start_58
    invoke-direct {p0, v1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->transitionToState(I)V

    .line 443
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    iget-object v0, v0, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->oldPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    iget-object v0, v0, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->newPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " by setting new Primary\'s role to ROLE_CLIENT_PRIMARY and reducing network score of old primary"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementMakeBeforeBreakSuccessCount()V

    .line 454
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    iget-object v0, v0, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->newPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    iget-object v2, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v3, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mContext:Landroid/content/Context;

    .line 455
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object v2

    .line 454
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->setRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;)V

    .line 460
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    iget-object v0, v0, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->oldPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->setShouldReduceNetworkScore(Z)V
    :try_end_9d
    .catchall {:try_start_58 .. :try_end_9d} :catchall_35

    .line 463
    iput-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    return-void

    :goto_a0
    iput-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    .line 464
    throw v0
.end method

.method private onCaptivePortalDetected(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 4

    .line 392
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMbb()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_11

    .line 395
    :cond_9
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-eq p1, v0, :cond_12

    :goto_11
    return-void

    .line 399
    :cond_12
    iget-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 400
    invoke-virtual {p1}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object p1

    .line 402
    const-string v0, "WifiMbbManager"

    if-nez p1, :cond_22

    .line 403
    const-string p1, "onCaptivePortalDetected: Current primary is null, nothing to stop"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2e

    .line 405
    :cond_22
    const-string v1, "onCaptivePortalDetected: stopping current primary CMM"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 406
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->setWifiStateChangeBroadcastEnabled(Z)V

    .line 407
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->stop()V

    :goto_2e
    const/4 p1, 0x2

    .line 412
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->transitionToState(I)V

    return-void
.end method

.method private onInternetValidated(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 7

    .line 305
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMbb()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_11

    .line 308
    :cond_9
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-eq v0, v1, :cond_12

    :goto_11
    return-void

    .line 312
    :cond_12
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 313
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    .line 315
    const-string v2, "WifiMbbManager"

    if-nez v0, :cond_2f

    .line 316
    const-string v0, "changePrimaryClientModeManager(): current primary CMM is null!"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    iget-object v1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mContext:Landroid/content/Context;

    .line 318
    invoke-virtual {v1, p0}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object p0

    .line 317
    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->setRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;)V

    return-void

    .line 321
    :cond_2f
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v3

    sget-object v4, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v3, v4, :cond_3d

    .line 322
    const-string p0, "Don\'t start MBB when internet is validated on the lingering secondary."

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 327
    :cond_3d
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Starting MBB switch primary from "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " by setting current primary\'s role to ROLE_CLIENT_SECONDARY_TRANSIENT"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    iget-object v2, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiMetrics;->incrementMakeBeforeBreakInternetValidatedCount()V

    .line 335
    sget-object v2, Lcom/android/server/wifi/ActiveModeWarden;->INTERNAL_REQUESTOR_WS:Landroid/os/WorkSource;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->setRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;)V

    .line 341
    iget-object v1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    invoke-virtual {v1}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->fakeDisconnectionBroadcasts()V

    .line 342
    new-instance v1, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    invoke-direct {v1, v0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    iput-object v1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    const/4 p1, 0x3

    .line 343
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->transitionToState(I)V

    return-void
.end method

.method private recoverPrimary()V
    .registers 7

    .line 273
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-eqz v0, :cond_9

    goto :goto_69

    .line 276
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    const/4 v1, 0x1

    new-array v2, v1, [Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 277
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagersInRoles([Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Ljava/util/List;

    move-result-object v0

    .line 279
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-eq v2, v1, :cond_27

    iget-object v2, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    if-nez v2, :cond_69

    .line 280
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v1, :cond_69

    .line 281
    :cond_27
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 282
    sget-object v3, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    iget-object v4, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v5, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/ConcreteClientModeManager;->setRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;)V

    .line 283
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "recoveryPrimary kicking in, making "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " primary and stopping all other SECONDARY_TRANSIENT ClientModeManagers"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WifiMbbManager"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiMetrics;->incrementMakeBeforeBreakRecoverPrimaryCount()V

    .line 287
    :goto_57
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    if-ge v1, p0, :cond_69

    .line 288
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->stop()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_57

    :cond_69
    :goto_69
    return-void
.end method

.method private transitionToState(I)V
    .registers 4

    .line 253
    iget-boolean v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_29

    .line 254
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MBB state transition: from = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mInternalState:I

    invoke-direct {p0, v1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->getInternalStateStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", to = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->getInternalStateStr(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 254
    const-string v1, "WifiMbbManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    :cond_29
    iput p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mInternalState:I

    return-void
.end method

.method private triggerOnStoppedListenersIfNoMoreSecondaryTransientCmms()V
    .registers 3

    .line 511
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-eqz v0, :cond_b

    return-void

    .line 515
    :cond_b
    iget-boolean v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_16

    .line 516
    const-string v0, "WifiMbbManager"

    const-string v1, "All secondary transient CMMs stopped, triggering queued callbacks"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mOnAllSecondaryTransientCmmsStoppedListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 520
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_1c

    .line 522
    :cond_2c
    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mOnAllSecondaryTransientCmmsStoppedListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 469
    const-string p1, "Dump of MakeBeforeBreakManager"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 470
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mMakeBeforeBreakInfo="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mMakeBeforeBreakInfo:Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 471
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mInternalState "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mInternalState:I

    invoke-direct {p0, p3}, Lcom/android/server/wifi/MakeBeforeBreakManager;->getInternalStateStr(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public setVerboseLoggingEnabled(Z)V
    .registers 2

    .line 161
    iput-boolean p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public stopAllSecondaryTransientClientModeManagers(Ljava/lang/Runnable;)V
    .registers 5

    .line 487
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    const-string v2, "WifiMbbManager"

    if-nez v0, :cond_19

    .line 488
    iget-boolean p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_15

    .line 489
    const-string p0, "No secondary transient CMM active, trigger callback immediately"

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 491
    :cond_15
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 501
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-nez v0, :cond_26

    .line 502
    const-string v0, "Called stopAllSecondaryTransientClientModeManagers with no primary CMM!"

    invoke-static {v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    :cond_26
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mOnAllSecondaryTransientCmmsStoppedListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 506
    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->stopAllClientModeManagersInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    return-void
.end method
