.class Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$D2DAllowWhenInfraStaDisabledValueListener;
.super Ljava/lang/Object;
.source "WifiP2pServiceImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V
    .registers 2

    .line 742
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$D2DAllowWhenInfraStaDisabledValueListener;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$D2DAllowWhenInfraStaDisabledValueListener;-><init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)V

    return-void
.end method


# virtual methods
.method public onSettingsChanged(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V
    .registers 3

    .line 747
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$D2DAllowWhenInfraStaDisabledValueListener;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->isWifiP2pAvailable()Z

    move-result p1

    if-nez p1, :cond_1f

    .line 748
    const-string p1, "WifiP2pService"

    const-string p2, "D2d isn\'t allowed anymore when infra sta is disabled"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$D2DAllowWhenInfraStaDisabledValueListener;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    move-result-object p1

    const p2, 0x23011

    invoke-virtual {p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    .line 751
    :cond_1f
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$D2DAllowWhenInfraStaDisabledValueListener;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->checkAndSendP2pStateChangedBroadcast()V

    return-void
.end method

.method public bridge synthetic onSettingsChanged(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V
    .registers 3

    .line 742
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$D2DAllowWhenInfraStaDisabledValueListener;->onSettingsChanged(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V

    return-void
.end method
