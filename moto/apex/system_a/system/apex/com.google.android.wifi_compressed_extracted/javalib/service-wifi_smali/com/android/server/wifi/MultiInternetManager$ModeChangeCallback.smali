.class Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;
.super Ljava/lang/Object;
.source "MultiInternetManager.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/MultiInternetManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/MultiInternetManager;)V
    .registers 2

    .line 149
    iput-object p1, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/MultiInternetManager;Lcom/android/server/wifi/MultiInternetManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;-><init>(Lcom/android/server/wifi/MultiInternetManager;)V

    return-void
.end method


# virtual methods
.method public onActiveModeManagerAdded(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 152
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MultiInternetManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMultiInternet()Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    .line 153
    invoke-virtual {v0}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_3f

    .line 156
    :cond_15
    instance-of v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v0, :cond_1a

    goto :goto_3f

    .line 159
    :cond_1a
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 161
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_3f

    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result p1

    if-nez p1, :cond_2b

    goto :goto_3f

    .line 164
    :cond_2b
    iget-object p1, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p1}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/MultiInternetManager;)Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 165
    const-string p1, "WifiMultiInternet"

    const-string v0, "Secondary ClientModeManager created for internet, connecting!"

    invoke-static {p1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    :cond_3a
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$mupdateNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method public onActiveModeManagerRemoved(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 172
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MultiInternetManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMultiInternet()Z

    move-result v0

    if-eqz v0, :cond_4c

    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    .line 173
    invoke-virtual {v0}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_4c

    .line 176
    :cond_15
    instance-of v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v0, :cond_1a

    goto :goto_4c

    .line 179
    :cond_1a
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 182
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_4c

    .line 183
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result p1

    if-nez p1, :cond_2b

    goto :goto_4c

    .line 186
    :cond_2b
    iget-object p1, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p1}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/MultiInternetManager;)Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 187
    const-string p1, "WifiMultiInternet"

    const-string v0, "ClientModeManager for internet removed"

    invoke-static {p1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    :cond_3a
    iget-object p1, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p1}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$mupdateNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)V

    .line 192
    iget-object p1, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/MultiInternetManager;->hasPendingConnectionRequests()Z

    move-result p1

    if-eqz p1, :cond_4c

    .line 193
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$mstartConnectivityScan(Lcom/android/server/wifi/MultiInternetManager;)V

    :cond_4c
    :goto_4c
    return-void
.end method

.method public onActiveModeManagerRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 199
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MultiInternetManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMultiInternet()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    .line 200
    invoke-virtual {v0}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_46

    .line 203
    :cond_15
    instance-of v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v0, :cond_1a

    goto :goto_46

    .line 206
    :cond_1a
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 207
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_41

    .line 208
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 209
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Secondary client mode manager changed role to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 210
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 209
    const-string v0, "WifiMultiInternet"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    :cond_41
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$mupdateNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)V

    :cond_46
    :goto_46
    return-void
.end method
