.class Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;
.super Lcom/android/wifi/x/com/android/internal/util/StateMachine;
.source "SoftApManager.java"


# instance fields
.field private final mActiveState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mIdleState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mStartedState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mWaitingForDriverCountryCodeChangedState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mWaitingForIcmDialogState:Lcom/android/server/wifi/util/WaitingState;

.field private final mWifiNativeInterfaceCallback:Lcom/android/server/wifi/WifiNative$InterfaceCallback;

.field final synthetic this$0:Lcom/android/server/wifi/SoftApManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIdleState(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->mIdleState:Lcom/android/wifi/x/com/android/internal/util/State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartedState(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->mStartedState:Lcom/android/wifi/x/com/android/internal/util/State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWaitingForDriverCountryCodeChangedState(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->mWaitingForDriverCountryCodeChangedState:Lcom/android/wifi/x/com/android/internal/util/State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWaitingForIcmDialogState(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Lcom/android/server/wifi/util/WaitingState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->mWaitingForIcmDialogState:Lcom/android/server/wifi/util/WaitingState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNativeInterfaceCallback(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Lcom/android/server/wifi/WifiNative$InterfaceCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->mWifiNativeInterfaceCallback:Lcom/android/server/wifi/WifiNative$InterfaceCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misBridgedApAvailable(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->isBridgedApAvailable()Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/android/server/wifi/SoftApManager;Landroid/os/Looper;)V
    .registers 7

    .line 1125
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    .line 1126
    const-string v0, "SoftApManager"

    invoke-direct {p0, v0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    .line 1098
    new-instance p2, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$ActiveState;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$ActiveState;-><init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;Lcom/android/server/wifi/SoftApManager-IA;)V

    iput-object p2, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->mActiveState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 1101
    new-instance v0, Lcom/android/server/wifi/util/WaitingState;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/util/WaitingState;-><init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine;)V

    iput-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->mWaitingForIcmDialogState:Lcom/android/server/wifi/util/WaitingState;

    .line 1104
    new-instance v1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$1;-><init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)V

    iput-object v1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->mWifiNativeInterfaceCallback:Lcom/android/server/wifi/WifiNative$InterfaceCallback;

    .line 1128
    invoke-static {p1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmResourceCache(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p1

    const v1, 0x7f050021

    invoke-virtual {p1, v1}, Landroid/net/wifi/util/WifiResourceCache;->getInteger(I)I

    move-result p1

    .line 1130
    new-instance v1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$IdleState;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$IdleState;-><init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;I)V

    iput-object v1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->mIdleState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 1131
    new-instance v2, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;

    invoke-direct {v2, p0, p1}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$WaitingForDriverCountryCodeChangedState;-><init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;I)V

    iput-object v2, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->mWaitingForDriverCountryCodeChangedState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 1133
    new-instance v3, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;

    invoke-direct {v3, p0, p1}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;-><init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;I)V

    iput-object v3, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->mStartedState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 1135
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1136
    invoke-virtual {p0, v1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1137
    invoke-virtual {p0, v2, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1138
    invoke-virtual {p0, v0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1139
    invoke-virtual {p0, v3, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1142
    invoke-virtual {p0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 1143
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->start()V

    return-void
.end method

.method static synthetic access$000(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;I)V
    .registers 2

    .line 1076
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V

    return-void
.end method

.method private isBridgedApAvailable()Z
    .registers 6

    .line 1431
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v1}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/util/ApConfigUtil;->isBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_14

    return v1

    .line 1437
    :cond_14
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    .line 1438
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object v0

    .line 1439
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_98

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->isStaApConcurrencySupported()Z

    move-result v0

    if-eqz v0, :cond_98

    .line 1440
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v2}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/wifi/util/ApConfigUtil;->isStaWithBridgedModeSupported(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiNative;)Z

    move-result v0

    .line 1457
    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    if-eqz v0, :cond_8e

    .line 1443
    invoke-static {v2}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_50
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_98

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/ClientModeManager;

    .line 1444
    invoke-interface {v2}, Lcom/android/server/wifi/ClientMode;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v2

    .line 1445
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v2

    if-lez v2, :cond_50

    .line 1446
    iget-object v3, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v3}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmSafeChannelFrequencyList(Lcom/android/server/wifi/SoftApManager;)Ljava/util/Set;

    move-result-object v3

    .line 1448
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1447
    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_50

    .line 1449
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Wifi connected to unavailable freq: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1457
    :cond_8e
    invoke-static {v2}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p0

    const-string v0, " STA iface exist but device doesn\'t support STA + Bridged AP"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1463
    :cond_98
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCountryCode(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c5

    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCountryCode(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v2}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmResourceCache(Lcom/android/server/wifi/SoftApManager;)Landroid/net/wifi/util/WifiResourceCache;

    move-result-object v2

    const v3, 0x7f080007

    .line 1464
    invoke-virtual {v2, v3}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1463
    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c5

    .line 1466
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Country code changed to world mode - fallback to single AP"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1471
    :cond_c5
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v2}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmRequestorWs(Lcom/android/server/wifi/SoftApManager;)Landroid/os/WorkSource;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiNative;->isItPossibleToCreateBridgedApIface(Landroid/os/WorkSource;)Z

    move-result v0

    .line 1478
    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    if-nez v0, :cond_e3

    .line 1472
    invoke-static {v2}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Not possible to create bridged AP iface - fallback to single AP"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1478
    :cond_e3
    invoke-static {v2}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v2}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmRequestorWs(Lcom/android/server/wifi/SoftApManager;)Landroid/os/WorkSource;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiNative;->shouldDowngradeToSingleApForConcurrency(Landroid/os/WorkSource;)Z

    move-result v0

    if-eqz v0, :cond_ff

    .line 1479
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/SoftApManager;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Creating bridged AP will destroy an existing iface, but single AP will not."

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    :cond_ff
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method protected getWhatToString(I)Ljava/lang/String;
    .registers 3

    packed-switch p1, :pswitch_data_52

    .line 1201
    :pswitch_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "what:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1195
    :pswitch_12
    const-string p0, "CMD_PLUGGED_STATE_CHANGED"

    return-object p0

    .line 1193
    :pswitch_15
    const-string p0, "CMD_DRIVER_COUNTRY_CODE_CHANGE_TIMED_OUT"

    return-object p0

    .line 1191
    :pswitch_18
    const-string p0, "CMD_DRIVER_COUNTRY_CODE_CHANGED"

    return-object p0

    .line 1189
    :pswitch_1b
    const-string p0, "CMD_UPDATE_COUNTRY_CODE"

    return-object p0

    .line 1187
    :pswitch_1e
    const-string p0, "CMD_HANDLE_WIFI_CONNECTED"

    return-object p0

    .line 1185
    :pswitch_21
    const-string p0, "CMD_SAFE_CHANNEL_FREQUENCY_CHANGED"

    return-object p0

    .line 1183
    :pswitch_24
    const-string p0, "CMD_NO_ASSOCIATED_STATIONS_TIMEOUT_ON_ONE_INSTANCE"

    return-object p0

    .line 1181
    :pswitch_27
    const-string p0, "CMD_FORCE_DISCONNECT_PENDING_CLIENTS"

    return-object p0

    .line 1179
    :pswitch_2a
    const-string p0, "CMD_UPDATE_CONFIG"

    return-object p0

    .line 1177
    :pswitch_2d
    const-string p0, "CMD_UPDATE_CAPABILITY"

    return-object p0

    .line 1175
    :pswitch_30
    const-string p0, "CMD_AP_INFO_CHANGED"

    return-object p0

    .line 1173
    :pswitch_33
    const-string p0, "CMD_INTERFACE_DOWN"

    return-object p0

    .line 1171
    :pswitch_36
    const-string p0, "CMD_INTERFACE_DESTROYED"

    return-object p0

    .line 1169
    :pswitch_39
    const-string p0, "CMD_NO_ASSOCIATED_STATIONS_TIMEOUT"

    return-object p0

    .line 1167
    :pswitch_3c
    const-string p0, "CMD_ASSOCIATED_STATIONS_CHANGED"

    return-object p0

    .line 1165
    :pswitch_3f
    const-string p0, "CMD_INTERFACE_STATUS_CHANGED"

    return-object p0

    .line 1163
    :pswitch_42
    const-string p0, "CMD_FAILURE"

    return-object p0

    .line 1161
    :pswitch_45
    const-string p0, "CMD_STOP"

    return-object p0

    .line 1159
    :pswitch_48
    const-string p0, "CMD_START"

    return-object p0

    .line 1197
    :pswitch_4b
    const-string p0, "Enter"

    return-object p0

    .line 1199
    :pswitch_4e
    const-string p0, "Exit"

    return-object p0

    nop

    :pswitch_data_52
    .packed-switch -0x4
        :pswitch_4e
        :pswitch_4b
        :pswitch_3
        :pswitch_3
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_3
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
    .end packed-switch
.end method
