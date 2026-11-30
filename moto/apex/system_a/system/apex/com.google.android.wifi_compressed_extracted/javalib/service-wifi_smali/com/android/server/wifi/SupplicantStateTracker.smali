.class public Lcom/android/server/wifi/SupplicantStateTracker;
.super Lcom/android/wifi/x/com/android/internal/util/StateMachine;
.source "SupplicantStateTracker.java"


# static fields
.field private static final WIFI_MONITOR_EVENTS:[I


# instance fields
.field private mAuthFailureInSupplicantBroadcast:Z

.field private mAuthFailureReason:I

.field private final mBatteryStatsManager:Landroid/os/BatteryStatsManager;

.field private final mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

.field private final mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

.field private final mCompletedState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mContext:Landroid/content/Context;

.field private final mDefaultState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mDisconnectState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mDormantState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mHandshakeState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mInactiveState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mInterfaceName:Ljava/lang/String;

.field private final mScanState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mUninitializedState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method public static synthetic $r8$lambda$rZJJo2bG87_tuqtHXnBeWNnuN6U(Lcom/android/server/wifi/SupplicantStateTracker;Ljava/lang/String;Landroid/net/wifi/SupplicantState;ZI)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStateTracker;->lambda$sendSupplicantStateChangedBroadcast$0(Ljava/lang/String;Landroid/net/wifi/SupplicantState;ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmAuthFailureInSupplicantBroadcast(Lcom/android/server/wifi/SupplicantStateTracker;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mAuthFailureInSupplicantBroadcast:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmAuthFailureReason(Lcom/android/server/wifi/SupplicantStateTracker;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mAuthFailureReason:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/SupplicantStateTracker;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmAuthFailureInSupplicantBroadcast(Lcom/android/server/wifi/SupplicantStateTracker;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mAuthFailureInSupplicantBroadcast:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmAuthFailureReason(Lcom/android/server/wifi/SupplicantStateTracker;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mAuthFailureReason:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetTag(Lcom/android/server/wifi/SupplicantStateTracker;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStateTracker;->getTag()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleNetworkConnectionFailure(Lcom/android/server/wifi/SupplicantStateTracker;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStateTracker;->handleNetworkConnectionFailure(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendSupplicantStateChangedBroadcast(Lcom/android/server/wifi/SupplicantStateTracker;Landroid/net/wifi/SupplicantState;ZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStateTracker;->sendSupplicantStateChangedBroadcast(Landroid/net/wifi/SupplicantState;ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtransitionOnSupplicantStateChange(Lcom/android/server/wifi/SupplicantStateTracker;Lcom/android/server/wifi/StateChangeResult;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStateTracker;->transitionOnSupplicantStateChange(Lcom/android/server/wifi/StateChangeResult;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    const v0, 0x24007

    const v1, 0x24006

    const v2, 0x2402b

    .line 131
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStateTracker;->WIFI_MONITOR_EVENTS:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiConfigManager;Landroid/os/BatteryStatsManager;Landroid/os/Looper;Lcom/android/server/wifi/WifiMonitor;Ljava/lang/String;Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;)V
    .registers 16

    .line 101
    const-string v0, "SupplicantStateTracker"

    invoke-direct {p0, v0, p4}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    const/4 p4, 0x0

    .line 60
    iput-boolean p4, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mVerboseLoggingEnabled:Z

    .line 64
    iput-boolean p4, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mAuthFailureInSupplicantBroadcast:Z

    .line 74
    new-instance p4, Lcom/android/server/wifi/SupplicantStateTracker$UninitializedState;

    invoke-direct {p4, p0}, Lcom/android/server/wifi/SupplicantStateTracker$UninitializedState;-><init>(Lcom/android/server/wifi/SupplicantStateTracker;)V

    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mUninitializedState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 75
    new-instance v0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;-><init>(Lcom/android/server/wifi/SupplicantStateTracker;)V

    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mDefaultState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 76
    new-instance v1, Lcom/android/server/wifi/SupplicantStateTracker$InactiveState;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/SupplicantStateTracker$InactiveState;-><init>(Lcom/android/server/wifi/SupplicantStateTracker;)V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mInactiveState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 77
    new-instance v2, Lcom/android/server/wifi/SupplicantStateTracker$DisconnectedState;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/SupplicantStateTracker$DisconnectedState;-><init>(Lcom/android/server/wifi/SupplicantStateTracker;)V

    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mDisconnectState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 78
    new-instance v3, Lcom/android/server/wifi/SupplicantStateTracker$ScanState;

    invoke-direct {v3, p0}, Lcom/android/server/wifi/SupplicantStateTracker$ScanState;-><init>(Lcom/android/server/wifi/SupplicantStateTracker;)V

    iput-object v3, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mScanState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 79
    new-instance v4, Lcom/android/server/wifi/SupplicantStateTracker$HandshakeState;

    invoke-direct {v4, p0}, Lcom/android/server/wifi/SupplicantStateTracker$HandshakeState;-><init>(Lcom/android/server/wifi/SupplicantStateTracker;)V

    iput-object v4, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mHandshakeState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 80
    new-instance v5, Lcom/android/server/wifi/SupplicantStateTracker$CompletedState;

    invoke-direct {v5, p0}, Lcom/android/server/wifi/SupplicantStateTracker$CompletedState;-><init>(Lcom/android/server/wifi/SupplicantStateTracker;)V

    iput-object v5, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mCompletedState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 81
    new-instance v6, Lcom/android/server/wifi/SupplicantStateTracker$DormantState;

    invoke-direct {v6, p0}, Lcom/android/server/wifi/SupplicantStateTracker$DormantState;-><init>(Lcom/android/server/wifi/SupplicantStateTracker;)V

    iput-object v6, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mDormantState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 102
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mContext:Landroid/content/Context;

    .line 103
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 104
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mBatteryStatsManager:Landroid/os/BatteryStatsManager;

    .line 105
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 106
    iput-object p6, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mInterfaceName:Ljava/lang/String;

    .line 107
    iput-object p7, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    .line 108
    iput-object p8, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    .line 110
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStateTracker;->registerForWifiMonitorEvents()V

    .line 112
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 114
    invoke-virtual {p0, p4, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 115
    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 116
    invoke-virtual {p0, v2, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 118
    invoke-virtual {p0, v3, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 119
    invoke-virtual {p0, v4, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 120
    invoke-virtual {p0, v5, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 121
    invoke-virtual {p0, v6, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 124
    invoke-virtual {p0, p4}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    const/16 p1, 0x32

    .line 125
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogRecSize(I)V

    const/4 p1, 0x1

    .line 126
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogOnlyTransitions(Z)V

    .line 128
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->start()V

    return-void
.end method

.method private deregisterForWifiMonitorEvents()V
    .registers 8

    .line 144
    sget-object v0, Lcom/android/server/wifi/SupplicantStateTracker;->WIFI_MONITOR_EVENTS:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_16

    aget v3, v0, v2

    .line 145
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v6

    invoke-virtual {v4, v5, v3, v6}, Lcom/android/server/wifi/WifiMonitor;->deregisterHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_16
    return-void
.end method

.method private getTag()Ljava/lang/String;
    .registers 3

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SupplicantStateTracker["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mInterfaceName:Ljava/lang/String;

    if-nez p0, :cond_d

    const-string p0, "unknown"

    :cond_d
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private handleNetworkConnectionFailure(II)V
    .registers 6

    .line 160
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_21

    .line 161
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStateTracker;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "handleNetworkConnectionFailure netId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " reason "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    :cond_21
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkSelectionStatus(II)Z

    return-void
.end method

.method private synthetic lambda$sendSupplicantStateChangedBroadcast$0(Ljava/lang/String;Landroid/net/wifi/SupplicantState;ZI)V
    .registers 7

    .line 260
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Sending "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SupplicantStateTracker"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    :cond_17
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mContext:Landroid/content/Context;

    invoke-static {p0, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStateTracker;->sendSupplicantStateChangedBroadcast(Landroid/content/Context;Landroid/net/wifi/SupplicantState;ZI)V

    return-void
.end method

.method private registerForWifiMonitorEvents()V
    .registers 8

    .line 138
    sget-object v0, Lcom/android/server/wifi/SupplicantStateTracker;->WIFI_MONITOR_EVENTS:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_16

    aget v3, v0, v2

    .line 139
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mInterfaceName:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v6

    invoke-virtual {v4, v5, v3, v6}, Lcom/android/server/wifi/WifiMonitor;->registerHandler(Ljava/lang/String;ILandroid/os/Handler;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_16
    return-void
.end method

.method private static sendSupplicantStateChangedBroadcast(Landroid/content/Context;Landroid/net/wifi/SupplicantState;ZI)V
    .registers 6

    .line 267
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.net.wifi.supplicant.STATE_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x24000000

    .line 268
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 270
    const-string v1, "newState"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    if-eqz p2, :cond_1e

    .line 272
    const-string p1, "supplicantError"

    const/4 p2, 0x1

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 275
    const-string p1, "supplicantErrorReason"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 279
    :cond_1e
    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private sendSupplicantStateChangedBroadcast(Landroid/net/wifi/SupplicantState;ZI)V
    .registers 12

    .line 248
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStateTracker;->supplicantStateToBatteryStatsSupplicantState(Landroid/net/wifi/SupplicantState;)I

    move-result v0

    .line 249
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    invoke-interface {v1}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v1, v2, :cond_13

    .line 250
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mBatteryStatsManager:Landroid/os/BatteryStatsManager;

    invoke-virtual {v1, v0, p2}, Landroid/os/BatteryStatsManager;->reportWifiSupplicantStateChanged(IZ)V

    .line 252
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "broadcast=SUPPLICANT_STATE_CHANGED_ACTION state="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " failedAuth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " reasonCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 256
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_40

    const-string v0, "Queuing "

    invoke-virtual {v0, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SupplicantStateTracker"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    :cond_40
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mBroadcastQueue:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mClientModeManager:Lcom/android/server/wifi/ClientModeManager;

    new-instance v2, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;

    move-object v3, p0

    move-object v5, p1

    move v6, p2

    move v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/android/server/wifi/SupplicantStateTracker$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/SupplicantStateTracker;Ljava/lang/String;Landroid/net/wifi/SupplicantState;ZI)V

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->queueOrSendBroadcast(Lcom/android/server/wifi/ClientModeManager;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$QueuedBroadcast;)V

    return-void
.end method

.method private static supplicantStateToBatteryStatsSupplicantState(Landroid/net/wifi/SupplicantState;)I
    .registers 4

    .line 213
    sget-object v0, Lcom/android/server/wifi/SupplicantStateTracker$1;->$SwitchMap$android$net$wifi$SupplicantState:[I

    invoke-virtual {p0}, Landroid/net/wifi/SupplicantState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_3e

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unknown supplicant state "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStateTracker"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :pswitch_1f
    return v1

    :pswitch_20
    const/16 p0, 0xc

    return p0

    :pswitch_23
    const/4 p0, 0x3

    return p0

    :pswitch_25
    const/16 p0, 0xb

    return p0

    :pswitch_28
    const/16 p0, 0xa

    return p0

    :pswitch_2b
    const/16 p0, 0x9

    return p0

    :pswitch_2e
    const/16 p0, 0x8

    return p0

    :pswitch_31
    const/4 p0, 0x7

    return p0

    :pswitch_33
    const/4 p0, 0x6

    return p0

    :pswitch_35
    const/4 p0, 0x5

    return p0

    :pswitch_37
    const/4 p0, 0x4

    return p0

    :pswitch_39
    const/4 p0, 0x2

    return p0

    :pswitch_3b
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_3e
    .packed-switch 0x1
        :pswitch_3b
        :pswitch_39
        :pswitch_37
        :pswitch_35
        :pswitch_33
        :pswitch_31
        :pswitch_2e
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_23
        :pswitch_20
        :pswitch_1f
    .end packed-switch
.end method

.method private transitionOnSupplicantStateChange(Lcom/android/server/wifi/StateChangeResult;)V
    .registers 5

    .line 170
    iget-object p1, p1, Lcom/android/server/wifi/StateChangeResult;->state:Landroid/net/wifi/SupplicantState;

    .line 172
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_24

    .line 173
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStateTracker;->getTag()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Supplicant state: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    :cond_24
    sget-object v0, Lcom/android/server/wifi/SupplicantStateTracker$1;->$SwitchMap$android$net$wifi$SupplicantState:[I

    invoke-virtual {p1}, Landroid/net/wifi/SupplicantState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_70

    .line 207
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStateTracker;->getTag()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown supplicant state "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 204
    :pswitch_45
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mUninitializedState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return-void

    .line 200
    :pswitch_4b
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mInactiveState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return-void

    .line 197
    :pswitch_51
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mDormantState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return-void

    .line 194
    :pswitch_57
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mCompletedState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return-void

    .line 191
    :pswitch_5d
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mHandshakeState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return-void

    .line 184
    :pswitch_63
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mScanState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    :pswitch_68
    return-void

    .line 178
    :pswitch_69
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mDisconnectState:Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return-void

    nop

    :pswitch_data_70
    .packed-switch 0x1
        :pswitch_69
        :pswitch_68
        :pswitch_63
        :pswitch_5d
        :pswitch_5d
        :pswitch_5d
        :pswitch_5d
        :pswitch_5d
        :pswitch_57
        :pswitch_51
        :pswitch_4b
        :pswitch_45
        :pswitch_45
    .end packed-switch
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 445
    invoke-super {p0, p1, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 446
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mAuthFailureInSupplicantBroadcast "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mAuthFailureInSupplicantBroadcast:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 447
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mAuthFailureReason "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mAuthFailureReason:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 448
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 85
    iput-boolean p1, p0, Lcom/android/server/wifi/SupplicantStateTracker;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public stop()V
    .registers 1

    .line 154
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStateTracker;->deregisterForWifiMonitorEvents()V

    .line 156
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->quitNow()V

    return-void
.end method
