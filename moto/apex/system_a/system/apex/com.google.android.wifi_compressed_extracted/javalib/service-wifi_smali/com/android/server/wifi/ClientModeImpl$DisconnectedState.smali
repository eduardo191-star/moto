.class Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;
.super Lcom/android/server/wifi/RunnerState;
.source "ClientModeImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 3

    .line 8130
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 8131
    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 4

    .line 8136
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "disconnectedstate enter"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8139
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiP2pConnection(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiP2pConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiP2pConnection;->shouldTemporarilyDisconnectWifi()Z

    move-result v0

    .line 8147
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v0, :cond_24

    .line 8143
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiP2pConnection(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiP2pConnection;

    move-result-object p0

    const v0, 0x2300d

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiP2pConnection;->sendMessage(I)Z

    return-void

    .line 8147
    :cond_24
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 8148
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " Enter DisconnectedState screenOn="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmScreenOn(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 8152
    :cond_43
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmIsAutoRoaming(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 8153
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 8155
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiConnectivityManager;->handleConnectionStateChanged(Lcom/android/server/wifi/ConcreteClientModeManager;I)V

    .line 8159
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isOobPseudonymEnabled()Z

    move-result v0

    if-eqz v0, :cond_89

    .line 8160
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 8161
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "unregister PseudonymUpdatingListener"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 8164
    :cond_7a
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiPseudonymManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiPseudonymManager;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmPseudonymUpdatingListener(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;

    move-result-object p0

    .line 8165
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiPseudonymManager;->unregisterPseudonymUpdatingListener(Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;)V

    :cond_89
    return-void
.end method

.method public exitImpl()V
    .registers 3

    .line 8206
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object p0

    const/4 v1, 0x3

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/WifiConnectivityManager;->handleConnectionStateChanged(Lcom/android/server/wifi/ConcreteClientModeManager;I)V

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 8171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;

    .line 8172
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 5

    .line 8179
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_1e

    goto :goto_15

    .line 8182
    :pswitch_8
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiP2pConnection(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiP2pConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiP2pConnection;->shouldTemporarilyDisconnectWifi()Z

    move-result v0

    if-eqz v0, :cond_15

    move v1, v2

    :cond_15
    :goto_15
    if-ne v1, v2, :cond_1c

    .line 8199
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$DisconnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1, p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogStateAndMessage(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V

    :cond_1c
    return v1

    nop

    :pswitch_data_1e
    .packed-switch 0x2004a
        :pswitch_8
        :pswitch_8
    .end packed-switch
.end method
