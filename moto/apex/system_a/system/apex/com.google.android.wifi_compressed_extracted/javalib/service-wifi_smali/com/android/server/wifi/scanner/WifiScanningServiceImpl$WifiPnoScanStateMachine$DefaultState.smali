.class Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;
.super Lcom/android/wifi/x/com/android/internal/util/State;
.source "WifiScanningServiceImpl.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)V
    .registers 2

    .line 2603
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    invoke-direct {p0}, Lcom/android/wifi/x/com/android/internal/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 1

    .line 0
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .registers 6

    .line 2611
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "not available"

    const/4 v2, -0x1

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_78

    const/4 p0, 0x0

    return p0

    .line 2621
    :sswitch_b
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->-$$Nest$fgetmDefaultState(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto :goto_76

    .line 2613
    :sswitch_15
    iget-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmScannerImpls(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    .line 2618
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    if-eqz p1, :cond_2b

    .line 2614
    const-string p1, "Failed to start pno scan state machine because scanner impl is null"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->access$700(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Ljava/lang/String;)V

    return v3

    .line 2618
    :cond_2b
    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->-$$Nest$fgetmStartedState(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto :goto_76

    .line 2634
    :sswitch_33
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;

    .line 2635
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmClients(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/util/ArrayMap;

    move-result-object v0

    iget-object p1, p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->listener:Landroid/net/wifi/IWifiScannerListener;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    if-nez p1, :cond_53

    .line 2637
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    const-string p1, "Pno ClientInfo is null in DefaultState"

    invoke-static {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$mlocalLog(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;Ljava/lang/String;)V

    goto :goto_76

    .line 2640
    :cond_53
    invoke-virtual {p1, v2, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->replyFailed(ILjava/lang/String;)V

    goto :goto_76

    .line 2624
    :sswitch_57
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;

    .line 2626
    :try_start_5b
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->listener:Landroid/net/wifi/IWifiScannerListener;

    invoke-interface {p0, v2, v1}, Landroid/net/wifi/IWifiScannerListener;->onFailure(ILjava/lang/String;)V
    :try_end_60
    .catch Landroid/os/RemoteException; {:try_start_5b .. :try_end_60} :catch_76

    goto :goto_76

    .line 2647
    :sswitch_61
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected message "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->access$800(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Ljava/lang/String;)V

    :catch_76
    :goto_76
    return v3

    nop

    :sswitch_data_78
    .sparse-switch
        0x27005 -> :sswitch_61
        0x27012 -> :sswitch_61
        0x27018 -> :sswitch_57
        0x27019 -> :sswitch_33
        0x2701e -> :sswitch_15
        0x2701f -> :sswitch_b
        0x2710b -> :sswitch_61
        0x2710c -> :sswitch_61
    .end sparse-switch
.end method
