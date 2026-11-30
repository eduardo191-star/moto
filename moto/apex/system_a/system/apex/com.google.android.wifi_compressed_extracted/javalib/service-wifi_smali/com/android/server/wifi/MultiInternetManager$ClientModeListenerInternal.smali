.class Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;
.super Ljava/lang/Object;
.source "MultiInternetManager.java"

# interfaces
.implements Lcom/android/server/wifi/ClientModeImplListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/MultiInternetManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/MultiInternetManager;)V
    .registers 2

    .line 216
    iput-object p1, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/MultiInternetManager;Lcom/android/server/wifi/MultiInternetManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;-><init>(Lcom/android/server/wifi/MultiInternetManager;)V

    return-void
.end method


# virtual methods
.method public onConnectionEnd(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 6

    .line 282
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MultiInternetManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMultiInternet()Z

    move-result v0

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    .line 283
    invoke-virtual {v0}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v0

    if-nez v0, :cond_16

    goto/16 :goto_8a

    .line 286
    :cond_16
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne p1, v0, :cond_85

    .line 287
    iget-object p1, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p1}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/MultiInternetManager;)Z

    move-result p1

    const-string v0, "WifiMultiInternet"

    if-eqz p1, :cond_2d

    .line 288
    const-string p1, "Connection end on primary client mode manager"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    :cond_2d
    iget-object p1, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p1}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MultiInternetManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagersInRoles([Lcom/android/server/wifi/ActiveModeManager$ClientRole;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_43
    :goto_43
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_66

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 295
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 296
    iget-object v2, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v2}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/MultiInternetManager;)Z

    move-result v2

    if-eqz v2, :cond_62

    .line 297
    const-string v2, "Disconnect secondary client mode manager"

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    :cond_62
    invoke-virtual {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->disconnect()V

    goto :goto_43

    :cond_66
    move p1, v3

    .line 303
    :goto_67
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge p1, v0, :cond_85

    .line 304
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->setConnected(Z)Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    add-int/lit8 p1, p1, 0x1

    goto :goto_67

    .line 307
    :cond_85
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$mupdateNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)V

    :cond_8a
    :goto_8a
    return-void
.end method

.method public onInternetValidated(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 4

    .line 219
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MultiInternetManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMultiInternet()Z

    move-result v0

    if-eqz v0, :cond_9d

    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    .line 220
    invoke-virtual {v0}, Lcom/android/server/wifi/MultiInternetManager;->isStaConcurrencyForMultiInternetEnabled()Z

    move-result v0

    if-nez v0, :cond_16

    goto/16 :goto_9d

    .line 223
    :cond_16
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    if-eqz v0, :cond_40

    .line 225
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v0

    invoke-static {v0}, Landroid/net/wifi/ScanResult;->toBand(I)I

    move-result v0

    .line 226
    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v1}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v1

    if-eqz v1, :cond_40

    .line 227
    iget-object v1, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v1}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;->setValidated(Z)Lcom/android/server/wifi/MultiInternetManager$NetworkConnectionState;

    .line 230
    :cond_40
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/MultiInternetManager;)Z

    move-result v0

    if-eqz v0, :cond_64

    .line 231
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ClientModeManager role "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " internet validated for connection"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiMultiInternet"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    :cond_64
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_8a

    .line 240
    iget-object p1, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p1}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$mupdateNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)V

    .line 241
    iget-object p1, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/MultiInternetManager;->findUnconnectedRequestBand()I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_9d

    .line 244
    iget-object v0, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {v0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$fgetmConnectionStatusListener(Lcom/android/server/wifi/MultiInternetManager;)Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$mgetRequestorWorkSource(Lcom/android/server/wifi/MultiInternetManager;I)Landroid/os/WorkSource;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/server/wifi/MultiInternetManager$ConnectionStatusListener;->onStartScan(Landroid/os/WorkSource;)V

    return-void

    .line 246
    :cond_8a
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v1, :cond_9d

    .line 247
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->isSecondaryInternet()Z

    move-result p1

    if-eqz p1, :cond_9d

    .line 248
    iget-object p0, p0, Lcom/android/server/wifi/MultiInternetManager$ClientModeListenerInternal;->this$0:Lcom/android/server/wifi/MultiInternetManager;

    invoke-static {p0}, Lcom/android/server/wifi/MultiInternetManager;->-$$Nest$mupdateNetworkConnectionStates(Lcom/android/server/wifi/MultiInternetManager;)V

    :cond_9d
    :goto_9d
    return-void
.end method
