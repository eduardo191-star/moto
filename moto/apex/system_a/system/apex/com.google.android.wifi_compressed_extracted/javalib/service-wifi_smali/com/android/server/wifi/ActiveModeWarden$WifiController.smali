.class Lcom/android/server/wifi/ActiveModeWarden$WifiController;
.super Lcom/android/wifi/x/com/android/internal/util/StateMachine;
.source "ActiveModeWarden.java"


# instance fields
.field private final mDisabledState:Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;

.field private final mEnabledState:Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

.field private mIsEmergencyScanInProgress:Z

.field private mIsInEmergencyCall:Z

.field private mIsInEmergencyCallbackMode:Z

.field final synthetic this$0:Lcom/android/server/wifi/ActiveModeWarden;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDisabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mDisabledState:Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEnabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mEnabledState:Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsEmergencyScanInProgress(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mIsEmergencyScanInProgress:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsInEmergencyCall(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mIsInEmergencyCall:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsInEmergencyCallbackMode(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mIsInEmergencyCallbackMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsEmergencyScanInProgress(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mIsEmergencyScanInProgress:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsInEmergencyCall(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mIsInEmergencyCall:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsInEmergencyCallbackMode(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mIsInEmergencyCallbackMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleStaToggleChangeInDisabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Landroid/os/WorkSource;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->handleStaToggleChangeInDisabledState(Landroid/os/WorkSource;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleStaToggleChangeInEnabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Landroid/os/WorkSource;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->handleStaToggleChangeInEnabledState(Landroid/os/WorkSource;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadWifiRecoveryDelay(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->readWifiRecoveryDelay()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshouldEnableScanOnlyMode(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->shouldEnableScanOnlyMode()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshouldEnableSta(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->shouldEnableSta()Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 6

    .line 2026
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    .line 2027
    const-string v0, "WifiController"

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLooper(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    const/4 v0, 0x0

    .line 2022
    iput-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mIsInEmergencyCall:Z

    .line 2023
    iput-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mIsInEmergencyCallbackMode:Z

    .line 2024
    iput-boolean v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mIsEmergencyScanInProgress:Z

    .line 2028
    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmResourceCache(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p1

    const v1, 0x7f050021

    invoke-virtual {p1, v1}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p1

    .line 2030
    new-instance v1, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DefaultState;-><init>(Lcom/android/server/wifi/ActiveModeWarden$WifiController;I)V

    .line 2031
    new-instance v2, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    invoke-direct {v2, p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;-><init>(Lcom/android/server/wifi/ActiveModeWarden$WifiController;I)V

    iput-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mEnabledState:Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    .line 2032
    new-instance v3, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;

    invoke-direct {v3, p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;-><init>(Lcom/android/server/wifi/ActiveModeWarden$WifiController;I)V

    iput-object v3, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mDisabledState:Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;

    .line 2033
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2034
    invoke-virtual {p0, v3, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2035
    invoke-virtual {p0, v2, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    const/16 p1, 0x64

    .line 2038
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogRecSize(I)V

    .line 2039
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setLogOnlyTransitions(Z)V

    return-void
.end method

.method static synthetic access$000(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2200(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2400(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2700(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2800(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2900(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3000(Lcom/android/server/wifi/ActiveModeWarden$WifiController;I)Z
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->hasDeferredMessages(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3100(Lcom/android/server/wifi/ActiveModeWarden$WifiController;I)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeDeferredMessages(I)V

    return-void
.end method

.method static synthetic access$3200(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3500(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V
    .registers 2

    .line 1983
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    return-void
.end method

.method private handleStaToggleChangeInDisabledState(Landroid/os/WorkSource;)V
    .registers 3

    .line 2465
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->shouldEnableSta()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 2466
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartPrimaryOrScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z

    .line 2467
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mEnabledState:Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    :cond_10
    return-void
.end method

.method private handleStaToggleChangeInEnabledState(Landroid/os/WorkSource;)V
    .registers 4

    .line 2472
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->shouldEnableSta()Z

    move-result v0

    .line 2488
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    if-eqz v0, :cond_36

    .line 2473
    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasPrimaryOrScanOnlyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result v0

    .line 2485
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    if-eqz v0, :cond_32

    .line 2474
    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiToggleEnabled()Z

    move-result p1

    if-nez p1, :cond_2c

    .line 2480
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstopSecondaryClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 2481
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiConnectivityManager()Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiConnectivityManager;->resetOnWifiDisable()V

    .line 2483
    :cond_2c
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mswitchAllPrimaryOrScanOnlyClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)Z

    return-void

    .line 2485
    :cond_32
    invoke-static {v1, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartPrimaryOrScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z

    return-void

    .line 2488
    :cond_36
    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstopAllClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 2489
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiConnectivityManager()Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->resetOnWifiDisable()V

    return-void
.end method

.method private readWifiRecoveryDelay()I
    .registers 3

    .line 2164
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmResourceCache(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p0

    const v0, 0x7f05008c

    invoke-virtual {p0, v0}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p0

    const/16 v0, 0xfa0

    if-le p0, v0, :cond_19

    .line 2168
    const-string p0, "WifiController"

    const-string v1, "Overriding timeout delay with maximum limit value"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    :cond_19
    return p0
.end method

.method private shouldEnableScanOnlyMode()Z
    .registers 2

    .line 2454
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v0

    .line 2455
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isScanAlwaysAvailable()Z

    move-result v0

    if-nez v0, :cond_1c

    :cond_18
    iget-boolean p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mIsEmergencyScanInProgress:Z

    if-eqz p0, :cond_1e

    :cond_1c
    const/4 p0, 0x1

    return p0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method private shouldEnableSta()Z
    .registers 2

    .line 2460
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiToggleEnabled()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->shouldEnableScanOnlyMode()Z

    move-result v0

    if-eqz v0, :cond_20

    :cond_12
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p0

    .line 2461
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiSettingsStore;->isSatelliteModeOn()Z

    move-result p0

    if-nez p0, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method protected getLogRecString(Landroid/os/Message;)Ljava/lang/String;
    .registers 5

    .line 2051
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2052
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2053
    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " num ClientModeManagers:"

    .line 2054
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " num SoftApManagers:"

    .line 2055
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSoftApManagers(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2056
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz p0, :cond_44

    .line 2057
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 2059
    :cond_44
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getWhatToString(I)Ljava/lang/String;
    .registers 3

    const/4 p0, -0x4

    if-eq p1, p0, :cond_69

    const/4 p0, -0x3

    if-eq p1, p0, :cond_66

    packed-switch p1, :pswitch_data_6c

    packed-switch p1, :pswitch_data_74

    packed-switch p1, :pswitch_data_80

    packed-switch p1, :pswitch_data_92

    .line 2116
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "what:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2110
    :pswitch_21
    const-string p0, "CMD_USER_UNLOCK"

    return-object p0

    .line 2108
    :pswitch_24
    const-string p0, "CMD_USER_STOP"

    return-object p0

    .line 2106
    :pswitch_27
    const-string p0, "CMD_USER_SWITCH"

    return-object p0

    .line 2104
    :pswitch_2a
    const-string p0, "CMD_SATELLITE_MODE_CHANGED"

    return-object p0

    .line 2084
    :pswitch_2d
    const-string p0, "CMD_REMOVE_ADDITIONAL_CLIENT_MODE_MANAGER"

    return-object p0

    .line 2086
    :pswitch_30
    const-string p0, "CMD_REQUEST_ADDITIONAL_CLIENT_MODE_MANAGER"

    return-object p0

    .line 2100
    :pswitch_33
    const-string p0, "CMD_UPDATE_AP_CONFIG"

    return-object p0

    .line 2098
    :pswitch_36
    const-string p0, "CMD_UPDATE_AP_CAPABILITY"

    return-object p0

    .line 2068
    :pswitch_39
    const-string p0, "CMD_AP_START_FAILURE"

    return-object p0

    .line 2072
    :pswitch_3c
    const-string p0, "CMD_DEFERRED_RECOVERY_RESTART_WIFI"

    return-object p0

    .line 2096
    :pswitch_3f
    const-string p0, "CMD_STA_STOPPED"

    return-object p0

    .line 2078
    :pswitch_42
    const-string p0, "CMD_RECOVERY_DISABLE_WIFI"

    return-object p0

    .line 2082
    :pswitch_45
    const-string p0, "CMD_RECOVERY_RESTART_WIFI_CONTINUE"

    return-object p0

    .line 2080
    :pswitch_48
    const-string p0, "CMD_RECOVERY_RESTART_WIFI"

    return-object p0

    .line 2094
    :pswitch_4b
    const-string p0, "CMD_STA_START_FAILURE"

    return-object p0

    .line 2070
    :pswitch_4e
    const-string p0, "CMD_AP_STOPPED"

    return-object p0

    .line 2074
    :pswitch_51
    const-string p0, "CMD_EMERGENCY_CALL_STATE_CHANGED"

    return-object p0

    .line 2092
    :pswitch_54
    const-string p0, "CMD_SET_AP"

    return-object p0

    .line 2066
    :pswitch_57
    const-string p0, "CMD_AIRPLANE_TOGGLED"

    return-object p0

    .line 2102
    :pswitch_5a
    const-string p0, "CMD_WIFI_TOGGLED"

    return-object p0

    .line 2090
    :pswitch_5d
    const-string p0, "CMD_SCAN_ALWAYS_MODE_CHANGED"

    return-object p0

    .line 2088
    :pswitch_60
    const-string p0, "CMD_EMERGENCY_SCAN_STATE_CHANGED"

    return-object p0

    .line 2076
    :pswitch_63
    const-string p0, "CMD_EMERGENCY_MODE_CHANGED"

    return-object p0

    .line 2112
    :cond_66
    const-string p0, "Enter"

    return-object p0

    .line 2114
    :cond_69
    const-string p0, "Exit"

    return-object p0

    :pswitch_data_6c
    .packed-switch 0x26001
        :pswitch_63
        :pswitch_60
    .end packed-switch

    :pswitch_data_74
    .packed-switch 0x26007
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
        :pswitch_54
    .end packed-switch

    :pswitch_data_80
    .packed-switch 0x2600e
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
    .end packed-switch

    :pswitch_data_92
    .packed-switch 0x26016
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
    .end packed-switch
.end method

.method public start()V
    .registers 8

    .line 2122
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isAirplaneModeOn()Z

    move-result v0

    .line 2123
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiToggleEnabled()Z

    move-result v1

    .line 2124
    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiSettingsStore;->isScanAlwaysAvailable()Z

    move-result v2

    .line 2125
    iget-object v3, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v3}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result v3

    .line 2126
    iget-object v4, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v4}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/wifi/WifiSettingsStore;->isSatelliteModeOn()Z

    move-result v4

    .line 2128
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "isAirplaneModeOn = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isWifiEnabled = "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isScanningAvailable = "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isLocationModeActive = "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isSatelliteModeOn = "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 2136
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fputmLastPrimaryClientModeManagerRequestorWs(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)V

    .line 2137
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    sget-object v1, Lcom/android/server/wifi/ActiveModeWarden;->INTERNAL_REQUESTOR_WS:Landroid/os/WorkSource;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fputmLastScanOnlyClientModeManagerRequestorWs(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)V

    .line 2138
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mgetRoleForPrimaryOrScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    .line 2139
    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_96

    .line 2140
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastPrimaryClientModeManagerRequestorWs(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/WorkSource;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z

    .line 2141
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mEnabledState:Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    goto :goto_ae

    .line 2142
    :cond_96
    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-ne v0, v1, :cond_a9

    .line 2143
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastScanOnlyClientModeManagerRequestorWs(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/WorkSource;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z

    .line 2144
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mEnabledState:Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    goto :goto_ae

    .line 2146
    :cond_a9
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->mDisabledState:Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 2148
    :goto_ae
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiToggleEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiMetrics;->noteWifiEnabledDuringBoot(Z)V

    .line 2149
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isWifiToggleEnabled()Z

    move-result v0

    if-eqz v0, :cond_103

    .line 2150
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWakeupController()Lcom/android/server/wifi/WakeupController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WakeupController;->isUsable()Z

    move-result v0

    .line 2151
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x3f2

    const/4 v4, 0x1

    invoke-virtual {v1, v4, v0, v2, v3}, Lcom/android/server/wifi/WifiMetrics;->reportWifiStateChanged(ZZZI)V

    .line 2153
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result v1

    if-eqz v1, :cond_103

    .line 2154
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "logging wifi is on after boot. wifi wake state="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiController"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2159
    :cond_103
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->initialize()Z

    .line 2160
    invoke-super {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->start()V

    return-void
.end method
