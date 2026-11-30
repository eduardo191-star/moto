.class Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;
.super Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;
.source "ActiveModeWarden.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;


# direct methods
.method public static synthetic $r8$lambda$7pDeyEJYLE3tg9FTqFOhKwJ3mfM(Lcom/android/server/wifi/SoftApManager;)Z
    .registers 2

    .line 2926
    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_SOFTAP_TETHERED:Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    invoke-virtual {p0}, Lcom/android/server/wifi/SoftApManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$SoftApRole;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$REEK-fLYGd2dhfbskV5ftD6sM0I(Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->lambda$processMessageFiltered$0(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cS4zvqLAghfa-_j_eZWEr8zpeYA(Lcom/android/server/wifi/ConcreteClientModeManager;)Z
    .registers 3

    .line 2923
    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    .line 2924
    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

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

.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden$WifiController;I)V
    .registers 4

    .line 2591
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    .line 2592
    iget-object v0, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;-><init>(Lcom/android/server/wifi/ActiveModeWarden$WifiController;ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method

.method private findAnyClientModeManagerConnectingOrConnectedToBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/ConcreteClientModeManager;
    .registers 6

    const/4 v0, 0x0

    if-nez p2, :cond_4

    return-object v0

    .line 2619
    :cond_4
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 2620
    invoke-static {v1, p1, p2}, Lcom/android/server/wifi/ActiveModeWarden;->isClientModeManagerConnectedOrConnectingToBssid(Lcom/android/server/wifi/ClientModeManager;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    return-object v1

    :cond_23
    return-object v0
.end method

.method private handleAdditionalClientModeManagerRequest(Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;)V
    .registers 9

    .line 2651
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiState(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1ad

    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiState(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    .line 2652
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_20

    goto/16 :goto_1ad

    .line 2658
    :cond_20
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    .line 2663
    iget-boolean v2, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->preferSecondarySta:Z

    const-string v3, "WifiController"

    if-nez v2, :cond_53

    iget-object v2, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->clientRole:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    sget-object v4, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v2, v4, :cond_53

    iget-object v2, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->requestorWs:Landroid/os/WorkSource;

    if-eqz v2, :cond_53

    .line 2666
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->isCallerCarApp(Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;)Z

    move-result v2

    if-eqz v2, :cond_53

    .line 2667
    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    invoke-interface {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    .line 2668
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result p0

    if-eqz p0, :cond_52

    .line 2669
    const-string p0, "Use primary STA for app with car mode permission"

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_52
    return-void

    .line 2674
    :cond_53
    iget-object v2, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->clientRole:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    sget-object v4, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v2, v4, :cond_7e

    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v2, v2, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmDppManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/DppManager;

    move-result-object v2

    .line 2675
    invoke-virtual {v2}, Lcom/android/server/wifi/DppManager;->isSessionInProgress()Z

    move-result v2

    if-eqz v2, :cond_7e

    .line 2679
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "DPP session in progress, fallback to single STA behavior using primary ClientModeManager="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2681
    iget-object p0, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    invoke-interface {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    return-void

    .line 2684
    :cond_7e
    iget-object v2, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->ssid:Ljava/lang/String;

    iget-object v4, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->bssid:Ljava/lang/String;

    .line 2685
    invoke-direct {p0, v2, v4}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->findAnyClientModeManagerConnectingOrConnectedToBssid(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v2

    if-eqz v2, :cond_f2

    .line 2689
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Already connected to bssid="

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->bssid:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " on ClientModeManager="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2691
    invoke-virtual {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v4, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v4, :cond_b1

    .line 2693
    iget-object p0, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    invoke-interface {p0, v2}, Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    return-void

    .line 2699
    :cond_b1
    invoke-virtual {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    iget-object v4, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->clientRole:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v0, v4, :cond_bf

    .line 2700
    iget-object p0, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    invoke-interface {p0, v2}, Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    return-void

    .line 2704
    :cond_bf
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v5, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->requestorWs:Landroid/os/WorkSource;

    iget-boolean v6, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->didUserApprove:Z

    invoke-virtual {v0, v5, v4, v6}, Lcom/android/server/wifi/ActiveModeWarden;->canRequestMoreClientModeManagersInRole(Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Z)Z

    move-result v0

    if-nez v0, :cond_e4

    .line 2706
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "New request cannot override existing request on ClientModeManager="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2710
    iget-object p0, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    invoke-interface {p0, v1}, Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    return-void

    .line 2717
    :cond_e4
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v0, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->clientRole:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    iget-object v1, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->requestorWs:Landroid/os/WorkSource;

    invoke-static {p0, v2, v0, v1, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mswitchRoleForAdditionalClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;)Z

    return-void

    .line 2723
    :cond_f2
    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v2, v2, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v4, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->clientRole:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    .line 2724
    invoke-virtual {v2, v4}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagerInRole(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v2

    if-eqz v2, :cond_115

    .line 2732
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Already exists ClientModeManager for role: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2733
    iget-object p0, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    invoke-interface {p0, v2}, Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    return-void

    .line 2736
    :cond_115
    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v2, v2, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v4, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->requestorWs:Landroid/os/WorkSource;

    iget-object v5, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->clientRole:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    iget-boolean v6, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->didUserApprove:Z

    invoke-virtual {v2, v4, v5, v6}, Lcom/android/server/wifi/ActiveModeWarden;->canRequestMoreClientModeManagersInRole(Landroid/os/WorkSource;Lcom/android/server/wifi/ActiveModeManager$ClientRole;Z)Z

    move-result v2

    if-eqz v2, :cond_158

    .line 2739
    const-string v0, "Starting a new ClientModeManager"

    invoke-static {v3, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2740
    new-instance v0, Landroid/os/WorkSource;

    iget-object v1, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->requestorWs:Landroid/os/WorkSource;

    invoke-direct {v0, v1}, Landroid/os/WorkSource;-><init>(Landroid/os/WorkSource;)V

    .line 2741
    iget-boolean v1, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->didUserApprove:Z

    if-eqz v1, :cond_14c

    .line 2743
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v1, v1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v2, v2, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/WorkSource;->add(Landroid/os/WorkSource;)Z

    .line 2745
    :cond_14c
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v1, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->clientRole:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    invoke-static {p0, v1, p1, v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartAdditionalClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;Landroid/os/WorkSource;)Z

    return-void

    .line 2751
    :cond_158
    iget-object v2, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->clientRole:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    sget-object v4, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v2, v4, :cond_196

    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v2, v2, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    .line 2752
    invoke-virtual {v2}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForLocalOnlyConnections()Z

    move-result v2

    if-eqz v2, :cond_196

    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v2, v2, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v2

    iget-object v4, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->requestorWs:Landroid/os/WorkSource;

    const/4 v5, 0x0

    .line 2754
    invoke-virtual {v4, v5}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object v4

    iget-object v6, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->requestorWs:Landroid/os/WorkSource;

    .line 2755
    invoke-virtual {v6, v5}, Landroid/os/WorkSource;->getUid(I)I

    move-result v5

    const/16 v6, 0x1f

    .line 2753
    invoke-virtual {v2, v4, v6, v5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isTargetSdkLessThan(Ljava/lang/String;II)Z

    move-result v2

    if-nez v2, :cond_196

    .line 2756
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->isCallerCarApp(Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;)Z

    move-result p0

    if-nez p0, :cond_196

    .line 2757
    const-string p0, "Will not fall back to single STA for a local-only connection when STA+STA is supported (unless for a pre-S legacy app).  Priority inversion."

    invoke-static {v3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2760
    iget-object p0, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    invoke-interface {p0, v1}, Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    return-void

    .line 2765
    :cond_196
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Falling back to single STA behavior using primary ClientModeManager="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2767
    iget-object p0, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    invoke-interface {p0, v0}, Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    return-void

    .line 2654
    :cond_1ad
    :goto_1ad
    iget-object p0, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->listener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    invoke-interface {p0, v1}, Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method

.method private isCallerCarApp(Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;)Z
    .registers 6

    .line 2629
    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;->requestorWs:Landroid/os/WorkSource;

    const/4 v0, 0x0

    if-nez p1, :cond_6

    return v0

    :cond_6
    move v1, v0

    .line 2633
    :goto_7
    invoke-virtual {p1}, Landroid/os/WorkSource;->size()I

    move-result v2

    if-ge v1, v2, :cond_57

    .line 2634
    invoke-virtual {p1, v1}, Landroid/os/WorkSource;->getUid(I)I

    move-result v2

    .line 2635
    iget-object v3, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v3, v3, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v3}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmAllowRootToGetLocalOnlyCmm(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result v3

    if-eqz v3, :cond_1e

    if-nez v2, :cond_1e

    goto :goto_54

    :cond_1e
    const/16 v3, 0x3e8

    if-eq v2, v3, :cond_54

    .line 2638
    iget-object v3, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v3, v3, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v3}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v3

    .line 2639
    invoke-virtual {v3, v2}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkEnterCarModePrioritized(I)Z

    move-result v3

    if-eqz v3, :cond_54

    .line 2640
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result p0

    if-eqz p0, :cond_52

    .line 2641
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Uid "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " has car mode permission"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiController"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_52
    const/4 p0, 0x1

    return p0

    :cond_54
    :goto_54
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_57
    return v0
.end method

.method private synthetic lambda$processMessageFiltered$0(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 2918
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiDiagnostics(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiDiagnostics;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiDiagnostics;->takeBugReport(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 3

    .line 2597
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v1, "EnabledState.enter()"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$1800(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2598
    invoke-super {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->enterImpl()V

    .line 2599
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasAnyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result p0

    if-nez p0, :cond_1b

    .line 2600
    const-string p0, "WifiController"

    const-string v0, "Entered EnabledState, but no active mode managers"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    return-void
.end method

.method public exitImpl()V
    .registers 3

    .line 2606
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v1, "EnabledState.exit()"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$1900(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2607
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasAnyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 2608
    const-string v0, "WifiController"

    const-string v1, "Exiting EnabledState, but has active mode managers"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2610
    :cond_18
    invoke-super {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$BaseState;->exitImpl()V

    return-void
.end method

.method public processMessageFiltered(Landroid/os/Message;)Z
    .registers 12

    .line 2772
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "WifiController"

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_35c

    :pswitch_9
    return v3

    .line 2971
    :pswitch_a
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmIsHandlingUserSwitchOrStop(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result v0

    if-eqz v0, :cond_35a

    .line 2972
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v1, "defer User unlock since wifi shutdown in processing"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$3500(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2973
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    goto/16 :goto_35a

    .line 2967
    :pswitch_22
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1, v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fputmIsHandlingUserSwitchOrStop(Lcom/android/server/wifi/ActiveModeWarden;Z)V

    .line 2968
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mshutdownWifi(Lcom/android/server/wifi/ActiveModeWarden;)V

    goto/16 :goto_35a

    .line 2826
    :pswitch_32
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsStore;->isSatelliteModeOn()Z

    move-result p1

    .line 2833
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-eqz p1, :cond_66

    .line 2827
    const-string p1, "Satellite mode is on, disable wifi"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$2200(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2828
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mshutdownWifi(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 2829
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastCallerInfoManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/util/LastCallerInfoManager;

    move-result-object v3

    .line 2830
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v5

    const-string v8, "satellite_mode"

    const/4 v9, 0x0

    const/4 v4, 0x2

    const/16 v6, 0x3f2

    const/4 v7, -0x1

    .line 2829
    invoke-virtual/range {v3 .. v9}, Lcom/android/server/wifi/util/LastCallerInfoManager;->put(IIIILjava/lang/String;Z)V

    goto/16 :goto_35a

    .line 2833
    :cond_66
    iget-object p1, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasPrimaryOrScanOnlyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result p1

    .line 2842
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-nez p1, :cond_76

    .line 2838
    const-string p1, "Satellite mode is off in enabled state - and no primary manager"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$2300(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    return v3

    .line 2842
    :cond_76
    const-string p1, "Satellite mode is off in enabled state. Return handled"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$2400(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    goto/16 :goto_35a

    .line 2782
    :pswitch_7d
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/ClientModeManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstopAdditionalClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ClientModeManager;)V

    goto/16 :goto_35a

    .line 2778
    :pswitch_8a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->handleAdditionalClientModeManagerRequest(Lcom/android/server/wifi/ActiveModeWarden$AdditionalClientModeManagerRequestInfo;)V

    goto/16 :goto_35a

    .line 2904
    :pswitch_93
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    goto/16 :goto_35a

    .line 2944
    :pswitch_9a
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v0, "received CMD_RECOVERY_RESTART_WIFI_CONTINUE when already in mEnabledState"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$3400(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2948
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mshouldEnableSta(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z

    move-result p1

    if-eqz p1, :cond_ca

    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasPrimaryOrScanOnlyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result p1

    if-nez p1, :cond_ca

    .line 2949
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    iget-object v4, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v4, v4, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v4}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;

    move-result-object v4

    .line 2951
    invoke-virtual {v0, v4}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object v0

    .line 2949
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartPrimaryOrScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z

    .line 2953
    :cond_ca
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmRestartCallbacks(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/RemoteCallbackList;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result p1

    .line 2961
    :goto_d6
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-ge v3, p1, :cond_ff

    .line 2956
    :try_start_da
    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmRestartCallbacks(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ISubsystemRestartCallback;

    invoke-interface {v0}, Landroid/net/wifi/ISubsystemRestartCallback;->onSubsystemRestarted()V
    :try_end_e9
    .catch Landroid/os/RemoteException; {:try_start_da .. :try_end_e9} :catch_ea

    goto :goto_fc

    :catch_ea
    move-exception v0

    .line 2958
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failure calling onSubsystemRestarted"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_fc
    add-int/lit8 v3, v3, 0x1

    goto :goto_d6

    .line 2961
    :cond_ff
    iget-object p1, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmRestartCallbacks(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/RemoteCallbackList;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 2962
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/SelfRecovery;->onRecoveryCompleted()V

    goto/16 :goto_35a

    .line 2908
    :pswitch_119
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 2909
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_126

    .line 2910
    const-string v4, "Wi-Fi BugReport"

    goto :goto_134

    .line 2912
    :cond_126
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Wi-Fi BugReport: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2914
    :goto_134
    iget-object v5, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v6, "Recovery triggered, disable wifi"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v5, v6}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$3300(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2915
    iget p1, p1, Landroid/os/Message;->arg2:I

    if-eqz p1, :cond_14f

    .line 2917
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/Handler;

    move-result-object p1

    new-instance v5, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, v4, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2921
    :cond_14f
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/Set;

    move-result-object p1

    .line 2922
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState$$ExternalSyntheticLambda1;-><init>()V

    .line 2923
    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSoftApManagers(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/Set;

    move-result-object v0

    .line 2925
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v4, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState$$ExternalSyntheticLambda2;

    invoke-direct {v4}, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState$$ExternalSyntheticLambda2;-><init>()V

    .line 2926
    invoke-interface {v0, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 2921
    invoke-static {p1, v0}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 2927
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 2928
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v4, 0x26016

    invoke-virtual {v0, v4, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    .line 2930
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmRestartCallbacks(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/RemoteCallbackList;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result p1

    .line 2938
    :goto_19f
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-ge v3, p1, :cond_1c8

    .line 2933
    :try_start_1a3
    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmRestartCallbacks(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/RemoteCallbackList;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ISubsystemRestartCallback;

    invoke-interface {v0}, Landroid/net/wifi/ISubsystemRestartCallback;->onSubsystemRestarting()V
    :try_end_1b2
    .catch Landroid/os/RemoteException; {:try_start_1a3 .. :try_end_1b2} :catch_1b3

    goto :goto_1c5

    :catch_1b3
    move-exception v0

    .line 2935
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Failure calling onSubsystemRestarting"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1c5
    add-int/lit8 v3, v3, 0x1

    goto :goto_19f

    .line 2938
    :cond_1c8
    iget-object p1, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmRestartCallbacks(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/RemoteCallbackList;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 2939
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mshutdownWifi(Lcom/android/server/wifi/ActiveModeWarden;)V

    goto/16 :goto_35a

    .line 2873
    :pswitch_1da
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasAnyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result p1

    .line 2878
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-nez p1, :cond_205

    .line 2874
    iget-object p1, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/SelfRecovery;->onWifiStopped()V

    .line 2875
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v0, "STA disabled, return to DisabledState."

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$2800(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2876
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmDisabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_35a

    .line 2878
    :cond_205
    const-string p1, "STA disabled, remain in EnabledState."

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$2900(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2881
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const v0, 0x26009

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->hasDeferredMessages(I)Z
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$3000(Lcom/android/server/wifi/ActiveModeWarden$WifiController;I)Z

    move-result p1

    if-eqz p1, :cond_35a

    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    .line 2882
    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasPrimaryOrScanOnlyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result p1

    if-nez p1, :cond_35a

    .line 2883
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeDeferredMessages(I)V
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$3100(Lcom/android/server/wifi/ActiveModeWarden$WifiController;I)V

    .line 2884
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsStore;->isAirplaneModeOn()Z

    move-result p1

    if-eqz p1, :cond_234

    goto/16 :goto_35a

    .line 2889
    :cond_234
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string v0, "Airplane mode disabled, determine next state"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$3200(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2890
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mshouldEnableSta(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z

    move-result p1

    if-eqz p1, :cond_35a

    .line 2891
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v1, v1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    .line 2893
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object v0

    .line 2891
    invoke-static {p1, v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartPrimaryOrScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z

    .line 2894
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastCallerInfoManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/util/LastCallerInfoManager;

    move-result-object v3

    .line 2895
    invoke-static {}, Landroid/os/Process;->myTid()I

    move-result v5

    const-string v8, "android_apm"

    const/4 v9, 0x1

    const/4 v4, 0x2

    const/16 v6, 0x3f2

    const/4 v7, -0x1

    .line 2894
    invoke-virtual/range {v3 .. v9}, Lcom/android/server/wifi/util/LastCallerInfoManager;->put(IIIILjava/lang/String;Z)V

    goto/16 :goto_35a

    .line 2847
    :pswitch_272
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasAnyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result v0

    if-eqz v0, :cond_285

    .line 2848
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    const-string p1, "AP disabled, remain in EnabledState."

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$2500(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    goto/16 :goto_35a

    .line 2851
    :cond_285
    iget p1, p1, Landroid/os/Message;->what:I

    const v0, 0x2600f

    if-ne p1, v0, :cond_2b8

    .line 2852
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/SelfRecovery;->onWifiStopped()V

    .line 2853
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getSelfRecovery()Lcom/android/server/wifi/SelfRecovery;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/SelfRecovery;->isRecoveryInProgress()Z

    move-result p1

    if-eqz p1, :cond_2b8

    .line 2855
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmDisabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_35a

    .line 2859
    :cond_2b8
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mshouldEnableSta(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Z

    move-result p1

    .line 2865
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-eqz p1, :cond_2e0

    .line 2860
    const-string p1, "SoftAp disabled, start client mode"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$2600(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2861
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmFacade(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/net/wifi/WifiContext;

    move-result-object p0

    .line 2863
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/FrameworkFacade;->getSettingsWorkSource(Landroid/content/Context;)Landroid/os/WorkSource;

    move-result-object p0

    .line 2861
    invoke-static {p1, p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartPrimaryOrScanOnlyClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Landroid/os/WorkSource;)Z

    goto/16 :goto_35a

    .line 2865
    :cond_2e0
    const-string p1, "SoftAp mode disabled, return to DisabledState"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$2700(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    .line 2866
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$fgetmDisabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;)Lcom/android/server/wifi/ActiveModeWarden$WifiController$DisabledState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto :goto_35a

    .line 2786
    :pswitch_2ef
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v2, :cond_307

    .line 2787
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 2789
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/SoftApModeConfiguration;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/os/WorkSource;

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstartSoftApModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/SoftApModeConfiguration;Landroid/os/WorkSource;)V

    goto :goto_35a

    .line 2792
    :cond_307
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mstopSoftApModeManagers(Lcom/android/server/wifi/ActiveModeWarden;I)V

    goto :goto_35a

    .line 2797
    :pswitch_311
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiSettingsStore;->isAirplaneModeOn()Z

    move-result v0

    if-eqz v0, :cond_320

    return v3

    .line 2800
    :cond_320
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object v0, v0, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiState(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-nez v0, :cond_339

    .line 2806
    const-string v0, "Deferring CMD_AIRPLANE_TOGGLED."

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2807
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    goto :goto_350

    .line 2809
    :cond_339
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasPrimaryOrScanOnlyModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result p1

    .line 2820
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    if-nez p1, :cond_34b

    .line 2815
    const-string p1, "airplane mode toggled - and no primary manager"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$2000(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    return v3

    .line 2820
    :cond_34b
    const-string p1, "airplane mode toggled - and airplane mode is off. return handled"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->access$2100(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Ljava/lang/String;)V

    :goto_350
    return v2

    .line 2775
    :pswitch_351
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$WifiController$EnabledState;->this$1:Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/WorkSource;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$WifiController;->-$$Nest$mhandleStaToggleChangeInEnabledState(Lcom/android/server/wifi/ActiveModeWarden$WifiController;Landroid/os/WorkSource;)V

    :cond_35a
    :goto_35a
    return v2

    nop

    :pswitch_data_35c
    .packed-switch 0x26007
        :pswitch_351
        :pswitch_351
        :pswitch_311
        :pswitch_2ef
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_272
        :pswitch_1da
        :pswitch_119
        :pswitch_9a
        :pswitch_9
        :pswitch_1da
        :pswitch_9
        :pswitch_93
        :pswitch_272
        :pswitch_9
        :pswitch_9
        :pswitch_8a
        :pswitch_7d
        :pswitch_32
        :pswitch_22
        :pswitch_22
        :pswitch_a
    .end packed-switch
.end method
