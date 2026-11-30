.class public Lcom/android/server/wifi/ConcreteClientModeManager;
.super Ljava/lang/Object;
.source "ConcreteClientModeManager.java"

# interfaces
.implements Lcom/android/server/wifi/ClientModeManager;


# instance fields
.field private mActiveSubId:I

.field private final mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

.field private mClientInterfaceName:Ljava/lang/String;

.field private mClientModeImpl:Lcom/android/server/wifi/ClientModeImpl;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private final mDefaultClientModeManager:Lcom/android/server/wifi/DefaultClientModeManager;

.field private final mDeferStopHandler:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

.field private final mGraveyard:Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;

.field private final mId:J

.field private mIfaceIsUp:Z

.field private mIsDbs:Z

.field private mIsStopped:Z

.field private mLastRoleChangeSinceBootMs:J

.field private mModeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

.field private mPreviousRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

.field private mRequestorWs:Landroid/os/WorkSource;

.field private mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

.field private mScanOnlyModeImpl:Lcom/android/server/wifi/ScanOnlyModeImpl;

.field private mSecondaryInternet:Z

.field private final mSelfRecovery:Lcom/android/server/wifi/SelfRecovery;

.field private mShouldReduceNetworkScore:Z

.field private final mStateMachine:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

.field private mTargetRoleChangeInfo:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

.field private mVerboseLoggingEnabled:Z

.field private final mWakeupController:Lcom/android/server/wifi/WakeupController;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private mWifiStateChangeBroadcastEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$8k-N-XZCmRhKIdTTBTvKek-ArUk(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ConcreteClientModeManager;->lambda$updateConnectModeState$0(Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActiveSubId(Lcom/android/server/wifi/ConcreteClientModeManager;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mActiveSubId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClientInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClientModeImpl:Lcom/android/server/wifi/ClientModeImpl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/ConcreteClientModeManager;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeferStopHandler(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mDeferStopHandler:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmGraveyard(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mGraveyard:Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIfaceIsUp(Lcom/android/server/wifi/ConcreteClientModeManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIfaceIsUp:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmModeListener(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$Listener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mModeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSelfRecovery(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/SelfRecovery;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mSelfRecovery:Lcom/android/server/wifi/SelfRecovery;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmShouldReduceNetworkScore(Lcom/android/server/wifi/ConcreteClientModeManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mShouldReduceNetworkScore:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateMachine(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mStateMachine:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTargetRoleChangeInfo(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mTargetRoleChangeInfo:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ConcreteClientModeManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWakeupController(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WakeupController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWakeupController:Lcom/android/server/wifi/WakeupController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiGlobals;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiNative;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClientInterfaceName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClientModeImpl:Lcom/android/server/wifi/ClientModeImpl;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIfaceIsUp(Lcom/android/server/wifi/ConcreteClientModeManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIfaceIsUp:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsStopped(Lcom/android/server/wifi/ConcreteClientModeManager;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIsStopped:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastRoleChangeSinceBootMs(Lcom/android/server/wifi/ConcreteClientModeManager;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mLastRoleChangeSinceBootMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmModeListener(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$Listener;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mModeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPreviousRole(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mPreviousRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRequestorWs(Lcom/android/server/wifi/ConcreteClientModeManager;Landroid/os/WorkSource;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRequestorWs:Landroid/os/WorkSource;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRole(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmScanOnlyModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ScanOnlyModeImpl;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mScanOnlyModeImpl:Lcom/android/server/wifi/ScanOnlyModeImpl;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcleanupOnQuitIfApplicable(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->cleanupOnQuitIfApplicable()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetCurrentStateName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getCurrentStateName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTag()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetWifiOffDeferringTimeMs(Lcom/android/server/wifi/ConcreteClientModeManager;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getWifiOffDeferringTimeMs()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mtakeBugReportInterfaceFailureIfNeeded(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ConcreteClientModeManager;->takeBugReportInterfaceFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/ConcreteClientModeManager;->updateConnectModeState(Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/ActiveModeManager$Listener;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WakeupController;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/SelfRecovery;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/DefaultClientModeManager;JLandroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Z)V
    .registers 22

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    new-instance v0, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mGraveyard:Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;

    const/4 v0, 0x0

    .line 129
    iput-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIfaceIsUp:Z

    .line 130
    iput-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mShouldReduceNetworkScore:Z

    .line 132
    iput-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    .line 134
    iput-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mPreviousRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    const-wide/16 v2, 0x0

    .line 136
    iput-wide v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mLastRoleChangeSinceBootMs:J

    .line 137
    iput-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRequestorWs:Landroid/os/WorkSource;

    .line 144
    iput-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mVerboseLoggingEnabled:Z

    const/4 v2, -0x1

    .line 145
    iput v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mActiveSubId:I

    const/4 v2, 0x1

    .line 146
    iput-boolean v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiStateChangeBroadcastEnabled:Z

    .line 147
    iput-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mSecondaryInternet:Z

    .line 148
    iput-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIsDbs:Z

    .line 153
    iput-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClientModeImpl:Lcom/android/server/wifi/ClientModeImpl;

    .line 156
    iput-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mScanOnlyModeImpl:Lcom/android/server/wifi/ScanOnlyModeImpl;

    .line 159
    iput-boolean v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIsStopped:Z

    .line 171
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mContext:Landroid/content/Context;

    .line 172
    iput-object p3, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 173
    iput-object p4, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 174
    iput-object p5, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mModeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

    .line 175
    iput-object p6, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 176
    iput-object p7, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWakeupController:Lcom/android/server/wifi/WakeupController;

    .line 177
    iput-object p8, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 178
    new-instance p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mStateMachine:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    .line 179
    new-instance p3, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    invoke-direct {p3, p0, p2}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager;Landroid/os/Looper;)V

    iput-object p3, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mDeferStopHandler:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    .line 180
    iput-object p9, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mSelfRecovery:Lcom/android/server/wifi/SelfRecovery;

    .line 181
    iput-object p10, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 182
    iput-object p11, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mDefaultClientModeManager:Lcom/android/server/wifi/DefaultClientModeManager;

    move-wide/from16 p2, p12

    .line 183
    iput-wide p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mId:J

    .line 184
    new-instance p2, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-object/from16 p3, p14

    move-object/from16 p4, p15

    invoke-direct {p2, p4, p3, p5}, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;-><init>(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$Listener;)V

    iput-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mTargetRoleChangeInfo:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-object/from16 p2, p16

    .line 185
    iput-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    move/from16 p2, p17

    .line 186
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/ConcreteClientModeManager;->enableVerboseLogging(Z)V

    .line 187
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mTargetRoleChangeInfo:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    invoke-virtual {p1, v0, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method private cleanupOnQuitIfApplicable()V
    .registers 3

    .line 1361
    iget-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIsStopped:Z

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mGraveyard:Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;

    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;->hasAllClientModeImplsQuit()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 1362
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    iput-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mPreviousRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    .line 1363
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mLastRoleChangeSinceBootMs:J

    const/4 v0, 0x0

    .line 1364
    iput-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    .line 1367
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mModeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

    invoke-interface {v0, p0}, Lcom/android/server/wifi/ActiveModeManager$Listener;->onStopped(Lcom/android/server/wifi/ActiveModeManager;)V

    const/4 v0, 0x0

    .line 1370
    iput-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIsStopped:Z

    :cond_23
    return-void
.end method

.method private getClientMode()Lcom/android/server/wifi/ClientMode;
    .registers 2

    .line 1382
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClientModeImpl:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v0, :cond_5

    return-object v0

    .line 1385
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mScanOnlyModeImpl:Lcom/android/server/wifi/ScanOnlyModeImpl;

    if-eqz v0, :cond_a

    return-object v0

    .line 1388
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mDefaultClientModeManager:Lcom/android/server/wifi/DefaultClientModeManager;

    return-object p0
.end method

.method private getCurrentStateName()Ljava/lang/String;
    .registers 1

    .line 685
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mStateMachine:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p0

    if-eqz p0, :cond_d

    .line 688
    invoke-interface {p0}, Lcom/android/wifi/x/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 691
    :cond_d
    const-string p0, "StateMachine not active"

    return-object p0
.end method

.method private getTag()Ljava/lang/String;
    .registers 4

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiClientModeManager["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClientInterfaceName:Ljava/lang/String;

    if-nez p0, :cond_17

    const-string p0, "unknown"

    .line 192
    :cond_17
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getWifiOffDeferringTimeMs()I
    .registers 5

    .line 489
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_17

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result v0

    if-nez v0, :cond_17

    .line 490
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Do not defer stop for non-internet providing CMMs"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 493
    :cond_17
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/SubscriptionManager;

    .line 494
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    if-nez v0, :cond_2d

    .line 496
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SubscriptionManager not found"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 501
    :cond_2d
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getCompleteActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_3d

    .line 503
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTag()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Active SubscriptionInfo list not found"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 509
    :cond_3d
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_41
    :goto_41
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 510
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->getWifiOffDeferringTimeMs(I)I

    move-result v3

    if-le v3, v2, :cond_41

    .line 513
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mActiveSubId:I

    move v2, v3

    goto :goto_41

    :cond_5f
    return v2
.end method

.method private getWifiOffDeferringTimeMs(I)I
    .registers 5

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1a

    .line 521
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTag()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Invalid Subscription ID: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 526
    :cond_1a
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->isAnyImsServiceOverWlanAvailable(I)Z

    move-result v0

    if-nez v0, :cond_36

    .line 527
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTag()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "IMS not registered over IWLAN for subId: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 531
    :cond_36
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mContext:Landroid/content/Context;

    const-class v0, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/CarrierConfigManager;

    .line 532
    invoke-virtual {p0, p1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object p0

    if-eqz p0, :cond_4d

    .line 534
    const-string p1, "ims.wifi_off_deferring_time_millis_int"

    invoke-virtual {p0, p1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_4d
    return v1
.end method

.method private isAnyImsServiceOverWlanAvailable(I)Z
    .registers 8

    .line 462
    const-string p0, "WifiClientModeManager"

    invoke-static {p1}, Landroid/telephony/ims/ImsMmTelManager;->createForSubscriptionId(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object p1

    const/16 v0, 0x10

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/16 v5, 0x8

    .line 464
    :try_start_e
    filled-new-array {v2, v3, v4, v5, v0}, [I

    move-result-object v0

    move v3, v1

    :goto_13
    const/4 v4, 0x5

    if-ge v3, v4, :cond_2e

    .line 471
    aget v4, v0, v3

    .line 472
    invoke-virtual {p1, v4, v2}, Landroid/telephony/ims/ImsMmTelManager;->isAvailable(II)Z

    move-result v4
    :try_end_1c
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_e .. :try_end_1c} :catch_29
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_1c} :catch_22

    if-eqz v4, :cond_1f

    return v2

    :cond_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :catch_22
    move-exception p1

    .line 480
    const-string v0, "IMS Manager is not available."

    invoke-static {p0, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_2e

    .line 478
    :catch_29
    const-string p1, "IMS Manager is not supported."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2e
    :goto_2e
    return v1
.end method

.method private synthetic lambda$updateConnectModeState$0(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 6

    .line 725
    iget-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_19

    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Sending "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 726
    :cond_19
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mContext:Landroid/content/Context;

    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private takeBugReportInterfaceFailureIfNeeded(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1375
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getDeviceConfigFacade()Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isInterfaceFailureBugreportEnabled()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1376
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiDiagnostics()Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    return-void
.end method

.method private updateConnectModeState(Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V
    .registers 8

    .line 702
    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne p1, v0, :cond_67

    iget-boolean v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiStateChangeBroadcastEnabled:Z

    if-nez v1, :cond_9

    goto :goto_67

    .line 707
    :cond_9
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->setWifiStateForApiCalls(I)V

    const/4 v1, 0x4

    if-ne p2, v1, :cond_16

    goto :goto_67

    .line 715
    :cond_16
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x4000000

    .line 716
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 717
    const-string v2, "wifi_state"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 718
    const-string v2, "previous_wifi_state"

    invoke-virtual {v1, v2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 719
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "broadcast=WIFI_STATE_CHANGED_ACTION EXTRA_WIFI_STATE="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " EXTRA_PREVIOUS_WIFI_STATE="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 722
    iget-boolean p3, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mVerboseLoggingEnabled:Z

    if-eqz p3, :cond_53

    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTag()Ljava/lang/String;

    move-result-object p3

    const-string v2, "Queuing "

    invoke-virtual {v2, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    :cond_53
    new-instance p3, Lcom/android/server/wifi/ConcreteClientModeManager$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2, v1}, Lcom/android/server/wifi/ConcreteClientModeManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;Landroid/content/Intent;)V

    .line 728
    iget-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-nez p2, :cond_62

    if-ne p1, v0, :cond_62

    .line 731
    invoke-interface {p3}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;->send()V

    return-void

    .line 733
    :cond_62
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    invoke-virtual {p1, p0, p3}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->queueOrSendBroadcast(Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;)V

    :cond_67
    :goto_67
    return-void
.end method


# virtual methods
.method public blockNetwork(Landroid/net/wifi/BlockingOption;)V
    .registers 2

    .line 1758
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->blockNetwork(Landroid/net/wifi/BlockingOption;)V

    return-void
.end method

.method public clearWifiConnectedNetworkScorer()V
    .registers 1

    .line 1455
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->clearWifiConnectedNetworkScorer()V

    return-void
.end method

.method public configureRoaming(Lcom/android/server/wifi/WifiNative$RoamingConfig;)Z
    .registers 2

    .line 1674
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->configureRoaming(Lcom/android/server/wifi/WifiNative$RoamingConfig;)Z

    move-result p0

    return p0
.end method

.method public connectNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1398
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface/range {p0 .. p5}, Lcom/android/server/wifi/ClientMode;->connectNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public disconnect()V
    .registers 1

    .line 1409
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->disconnect()V

    return-void
.end method

.method public disconnect(I)V
    .registers 2

    .line 1414
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->disconnect(I)V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 664
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Dump of ClientModeManager id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 665
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "current StateMachine mode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getCurrentStateName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 666
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mRole: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 667
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mPreviousRole: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mPreviousRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 668
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mTargetRoleChangeInfo: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mTargetRoleChangeInfo:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 669
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mClientInterfaceName: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClientInterfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 670
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIfaceIsUp: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIfaceIsUp:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 671
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mSecondaryInternet: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mSecondaryInternet:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 672
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIsDbs: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIsDbs:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 673
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mStateMachine:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 674
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 675
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClientModeImpl:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v0, :cond_bf

    .line 676
    const-string v0, "No active ClientModeImpl instance"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_c2

    .line 678
    :cond_bf
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/ClientModeImpl;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 680
    :goto_c2
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mGraveyard:Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 681
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public dumpIpClient(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 1548
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientMode;->dumpIpClient(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public dumpWifiScoreReport(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 1553
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientMode;->dumpWifiScoreReport(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public enableTdls(Ljava/lang/String;Z)Z
    .registers 3

    .line 1523
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/ClientMode;->enableTdls(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public enableTdlsWithRemoteIpAddress(Ljava/lang/String;Z)Z
    .registers 3

    .line 1528
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/ClientMode;->enableTdlsWithRemoteIpAddress(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 1558
    iput-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mVerboseLoggingEnabled:Z

    .line 1559
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->enableVerboseLogging(Z)V

    return-void
.end method

.method public getConnectedBssid()Ljava/lang/String;
    .registers 1

    .line 1579
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getConnectedBssid()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;
    .registers 1

    .line 1569
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public getConnectingBssid()Ljava/lang/String;
    .registers 1

    .line 1584
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getConnectingBssid()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getConnectingWifiConfiguration()Landroid/net/wifi/WifiConfiguration;
    .registers 1

    .line 1574
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getConnectingWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public getConnectionInfo()Landroid/net/wifi/WifiInfo;
    .registers 1

    .line 1480
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentNetwork()Landroid/net/Network;
    .registers 1

    .line 1490
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getCurrentNetwork()Landroid/net/Network;

    move-result-object p0

    return-object p0
.end method

.method public getDeviceWiphyCapabilities()Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;
    .registers 1

    .line 1699
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getDeviceWiphyCapabilities()Lcom/android/server/wifi/nl80211/DeviceWiphyCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getFactoryMacAddress()Ljava/lang/String;
    .registers 1

    .line 1564
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getFactoryMacAddress()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getId()J
    .registers 3

    .line 1659
    iget-wide v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mId:J

    return-wide v0
.end method

.method public getInterfaceName()Ljava/lang/String;
    .registers 1

    .line 612
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mClientInterfaceName:Ljava/lang/String;

    return-object p0
.end method

.method public getLastRoleChangeSinceBootMs()J
    .registers 3

    .line 557
    iget-wide v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mLastRoleChangeSinceBootMs:J

    return-wide v0
.end method

.method public getMaxSupportedConcurrentTdlsSessions()I
    .registers 1

    .line 1538
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getMaxSupportedConcurrentTdlsSessions()I

    move-result p0

    return p0
.end method

.method public getMcastLockManagerFilterController()Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;
    .registers 1

    .line 1609
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getMcastLockManagerFilterController()Lcom/android/server/wifi/WifiMulticastLockManager$FilterController;

    move-result-object p0

    return-object p0
.end method

.method public getNumberOfEnabledTdlsSessions()I
    .registers 1

    .line 1543
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getNumberOfEnabledTdlsSessions()I

    move-result p0

    return p0
.end method

.method public getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;
    .registers 1

    .line 552
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mPreviousRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    return-object p0
.end method

.method public bridge synthetic getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$Role;
    .registers 1

    .line 110
    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    return-object p0
.end method

.method public getRequestorWs()Landroid/os/WorkSource;
    .registers 1

    .line 617
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRequestorWs:Landroid/os/WorkSource;

    return-object p0
.end method

.method public getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 1

    .line 1669
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;
    .registers 1

    .line 540
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    return-object p0
.end method

.method public bridge synthetic getRole()Lcom/android/server/wifi/ActiveModeManager$Role;
    .registers 1

    .line 110
    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    return-object p0
.end method

.method public getRxPktFates()Ljava/util/List;
    .registers 1

    .line 1694
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getRxPktFates()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedFeatures()J
    .registers 3

    .line 1506
    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/util/GeneralUtil;->bitsetToLong(Ljava/util/BitSet;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getSupportedFeaturesBitSet()Ljava/util/BitSet;
    .registers 1

    .line 1500
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getSupportedFeaturesBitSet()Ljava/util/BitSet;

    move-result-object p0

    return-object p0
.end method

.method public getTargetRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;
    .registers 1

    .line 547
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mTargetRoleChangeInfo:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    :cond_6
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    return-object p0
.end method

.method public getTxPktFates()Ljava/util/List;
    .registers 1

    .line 1689
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getTxPktFates()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 1

    .line 1589
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->getWifiLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0
.end method

.method public isAffiliatedLinkBssid(Landroid/net/MacAddress;)Z
    .registers 2

    .line 1743
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->isAffiliatedLinkBssid(Landroid/net/MacAddress;)Z

    move-result p0

    return p0
.end method

.method public isConnected()Z
    .registers 1

    .line 1614
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->isConnected()Z

    move-result p0

    return p0
.end method

.method public isDisconnected()Z
    .registers 1

    .line 1629
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->isDisconnected()Z

    move-result p0

    return p0
.end method

.method public isIpProvisioningTimedOut()Z
    .registers 1

    .line 1634
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->isIpProvisioningTimedOut()Z

    move-result p0

    return p0
.end method

.method public isMlo()Z
    .registers 1

    .line 1748
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->isMlo()Z

    move-result p0

    return p0
.end method

.method public isSecondaryInternet()Z
    .registers 1

    .line 232
    iget-boolean p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mSecondaryInternet:Z

    return p0
.end method

.method public isSecondaryInternetDbsAp()Z
    .registers 3

    .line 240
    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result v0

    if-nez v0, :cond_15

    .line 241
    const-string v0, "WifiClientModeManager"

    const-string v1, "isSecondaryInternetDbsAp called while not secondary internet!?"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 244
    :cond_15
    iget-boolean p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIsDbs:Z

    return p0
.end method

.method public isTdlsOperationCurrentlyAvailable()Z
    .registers 1

    .line 1533
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->isTdlsOperationCurrentlyAvailable()Z

    move-result p0

    return p0
.end method

.method public isWifiStandardSupported(I)Z
    .registers 2

    .line 1518
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->isWifiStandardSupported(I)Z

    move-result p0

    return p0
.end method

.method public onBluetoothConnectionStateChanged()V
    .registers 1

    .line 1475
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->onBluetoothConnectionStateChanged()V

    return-void
.end method

.method public onCellularConnectivityChanged(I)V
    .registers 2

    .line 1644
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->onCellularConnectivityChanged(I)V

    return-void
.end method

.method public onClientModeImplQuit()V
    .registers 1

    .line 1352
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->cleanupOnQuitIfApplicable()V

    return-void
.end method

.method public onDeviceMobilityStateUpdated(I)V
    .registers 2

    .line 1439
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->onDeviceMobilityStateUpdated(I)V

    return-void
.end method

.method public onIdleModeChanged(Z)V
    .registers 2

    .line 1753
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->onIdleModeChanged(Z)V

    return-void
.end method

.method public onNetworkSwitchAccepted(ILjava/lang/String;)V
    .registers 3

    .line 1460
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/ClientMode;->onNetworkSwitchAccepted(ILjava/lang/String;)V

    return-void
.end method

.method public onNetworkSwitchRejected(ILjava/lang/String;)V
    .registers 3

    .line 1465
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/ClientMode;->onNetworkSwitchRejected(ILjava/lang/String;)V

    return-void
.end method

.method public probeLink(Lcom/android/server/wifi/ClientMode$LinkProbeCallback;I)V
    .registers 3

    .line 1649
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/ClientMode;->probeLink(Lcom/android/server/wifi/ClientMode$LinkProbeCallback;I)V

    return-void
.end method

.method public reassociate()V
    .registers 1

    .line 1424
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->reassociate()V

    return-void
.end method

.method public reconnect(Landroid/os/WorkSource;)V
    .registers 2

    .line 1419
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->reconnect(Landroid/os/WorkSource;)V

    return-void
.end method

.method public requestAnqp(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)Z
    .registers 4

    .line 1704
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientMode;->requestAnqp(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)Z

    move-result p0

    return p0
.end method

.method public requestIcon(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 1714
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/ClientMode;->requestIcon(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public requestVenueUrlAnqp(Ljava/lang/String;)Z
    .registers 2

    .line 1709
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->requestVenueUrlAnqp(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public resetSimAuthNetworks(I)V
    .registers 2

    .line 1470
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->resetSimAuthNetworks(I)V

    return-void
.end method

.method public saveNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;)V
    .registers 5

    .line 1404
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/ClientMode;->saveNetwork(Lcom/android/server/wifi/NetworkUpdateResult;Lcom/android/server/wifi/util/ActionListenerWrapper;ILjava/lang/String;)V

    return-void
.end method

.method public sendMessageToClientModeImpl(Landroid/os/Message;)V
    .registers 2

    .line 1654
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->sendMessageToClientModeImpl(Landroid/os/Message;)V

    return-void
.end method

.method public setCountryCode(Ljava/lang/String;)Z
    .registers 2

    .line 1684
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->setCountryCode(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setLinkLayerStatsPollingInterval(I)V
    .registers 2

    .line 1444
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->setLinkLayerStatsPollingInterval(I)V

    return-void
.end method

.method public setLowLatencyMode(Z)Z
    .registers 2

    .line 1604
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->setLowLatencyMode(Z)Z

    move-result p0

    return p0
.end method

.method public setMboCellularDataStatus(Z)V
    .registers 2

    .line 1664
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->setMboCellularDataStatus(Z)V

    return-void
.end method

.method public setPowerSave(IZ)Z
    .registers 3

    .line 1594
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/ClientMode;->setPowerSave(IZ)Z

    move-result p0

    return p0
.end method

.method public setRestrictedNetworkDebug(Z)V
    .registers 2

    .line 1725
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->setRestrictedNetworkDebug(Z)V

    return-void
.end method

.method public setRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;)V
    .registers 4

    const/4 v0, 0x0

    .line 588
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->setRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$Listener;)V

    return-void
.end method

.method public setRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$Listener;)V
    .registers 5

    .line 594
    new-instance v0, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;-><init>(Lcom/android/server/wifi/ActiveModeManager$ClientRole;Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$Listener;)V

    iput-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mTargetRoleChangeInfo:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    .line 595
    sget-object p2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-ne p1, p2, :cond_22

    .line 597
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object p2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne p1, p2, :cond_1b

    .line 598
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->setWifiStateForApiCalls(I)V

    .line 600
    :cond_1b
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mStateMachine:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void

    .line 604
    :cond_22
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mStateMachine:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    const/4 p1, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public setSecondaryInternet(Z)V
    .registers 4

    .line 210
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_8

    .line 211
    iput-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mSecondaryInternet:Z

    :cond_8
    return-void
.end method

.method public setSecondaryInternetDbsAp(Z)V
    .registers 4

    .line 222
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_8

    .line 223
    iput-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIsDbs:Z

    :cond_8
    return-void
.end method

.method public setShouldReduceNetworkScore(Z)V
    .registers 2

    .line 1719
    iput-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mShouldReduceNetworkScore:Z

    .line 1720
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/ClientMode;->setShouldReduceNetworkScore(Z)V

    return-void
.end method

.method public setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)Z
    .registers 4

    .line 1450
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientMode;->setWifiConnectedNetworkScorer(Landroid/os/IBinder;Landroid/net/wifi/IWifiConnectedNetworkScorer;I)Z

    move-result p0

    return p0
.end method

.method public setWifiStateChangeBroadcastEnabled(Z)V
    .registers 2

    .line 200
    iput-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mWifiStateChangeBroadcastEnabled:Z

    return-void
.end method

.method public startConnectToNetwork(IILjava/lang/String;)V
    .registers 4

    .line 1429
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientMode;->startConnectToNetwork(IILjava/lang/String;)V

    return-void
.end method

.method public startRoamToNetwork(ILjava/lang/String;)V
    .registers 3

    .line 1434
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/ClientMode;->startRoamToNetwork(ILjava/lang/String;)V

    return-void
.end method

.method public stop()V
    .registers 4

    .line 252
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " currentstate: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getCurrentStateName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 253
    iput-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mTargetRoleChangeInfo:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    .line 254
    iget-boolean v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mIfaceIsUp:Z

    .line 258
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mRole:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    const/4 v2, 0x0

    if-eqz v0, :cond_28

    const/4 v0, 0x3

    .line 255
    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->updateConnectModeState(Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    goto :goto_2c

    :cond_28
    const/4 v0, 0x2

    .line 258
    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->updateConnectModeState(Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    .line 261
    :goto_2c
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager;->mDeferStopHandler:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getWifiOffDeferringTimeMs()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->start(I)V

    return-void
.end method

.method public syncGetDhcpResultsParcelable()Lcom/android/wifi/x/android/net/DhcpResultsParcelable;
    .registers 1

    .line 1495
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->syncGetDhcpResultsParcelable()Lcom/android/wifi/x/android/net/DhcpResultsParcelable;

    move-result-object p0

    return-object p0
.end method

.method public syncQueryPasspointIcon(JLjava/lang/String;)Z
    .registers 4

    .line 1485
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientMode;->syncQueryPasspointIcon(JLjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public syncStartSubscriptionProvisioning(ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Z
    .registers 4

    .line 1512
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/ClientMode;->syncStartSubscriptionProvisioning(ILandroid/net/wifi/hotspot2/OsuProvider;Landroid/net/wifi/hotspot2/IProvisioningCallback;)Z

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 1730
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ConcreteClientModeManager{id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " iface="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1731
    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " role="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1732
    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public updateCapabilities()V
    .registers 1

    .line 1738
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getClientMode()Lcom/android/server/wifi/ClientMode;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/wifi/ClientMode;->updateCapabilities()V

    return-void
.end method
