.class Lcom/android/server/wifi/WifiConnectivityManager$ModeChangeCallback;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 2

    .line 1481
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Lcom/android/server/wifi/WifiConnectivityManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager$ModeChangeCallback;-><init>(Lcom/android/server/wifi/WifiConnectivityManager;)V

    return-void
.end method

.method private update()V
    .registers 2

    .line 1505
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiConnectivityManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    .line 1506
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getInternetConnectivityClientModeManagers()Ljava/util/List;

    move-result-object v0

    .line 1507
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$msetWifiEnabled(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    return-void
.end method


# virtual methods
.method public onActiveModeManagerAdded(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 1484
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager$ModeChangeCallback;->update()V

    return-void
.end method

.method public onActiveModeManagerRemoved(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 1489
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager$ModeChangeCallback;->update()V

    return-void
.end method

.method public onActiveModeManagerRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 1497
    invoke-interface {p1}, Lcom/android/server/wifi/ActiveModeManager;->getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$Role;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_11

    .line 1498
    invoke-interface {p1}, Lcom/android/server/wifi/ActiveModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$Role;

    move-result-object p1

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne p1, v0, :cond_11

    return-void

    .line 1501
    :cond_11
    invoke-direct {p0}, Lcom/android/server/wifi/WifiConnectivityManager$ModeChangeCallback;->update()V

    return-void
.end method
