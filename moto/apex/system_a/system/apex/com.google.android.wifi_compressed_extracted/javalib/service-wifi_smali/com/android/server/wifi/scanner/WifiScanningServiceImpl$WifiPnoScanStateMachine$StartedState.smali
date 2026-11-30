.class Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;
.super Lcom/android/wifi/x/com/android/internal/util/State;
.source "WifiScanningServiceImpl.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)V
    .registers 2

    .line 2656
    iput-object p1, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    invoke-direct {p0}, Lcom/android/wifi/x/com/android/internal/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 1

    .line 0
    return-void
.end method

.method public exit()V
    .registers 3

    .line 2664
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    const/4 v0, -0x1

    const-string v1, "Scan was interrupted"

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->-$$Nest$msendPnoScanFailedToAllAndClear(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;ILjava/lang/String;)V

    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .registers 11

    .line 2670
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    sparse-switch v0, :sswitch_data_c2

    const/4 p0, 0x0

    return p0

    :sswitch_8
    return v1

    .line 2705
    :sswitch_9
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;

    .line 2706
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmClients(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/util/ArrayMap;

    move-result-object p0

    iget-object p1, p1, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->listener:Landroid/net/wifi/IWifiScannerListener;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    if-eqz p0, :cond_b5

    .line 2708
    invoke-virtual {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->cleanup()V

    goto/16 :goto_b5

    .line 2675
    :sswitch_24
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;

    .line 2680
    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    if-nez v0, :cond_32

    .line 2677
    const-string p0, "scan params null"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V
    invoke-static {v2, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->access$900(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;Ljava/lang/String;)V

    return v1

    .line 2680
    :cond_32
    iget-object v2, v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmClients(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Landroid/util/ArrayMap;

    move-result-object v2

    iget-object v3, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->listener:Landroid/net/wifi/IWifiScannerListener;

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;

    if-nez v2, :cond_57

    .line 2682
    new-instance v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;

    iget-object v2, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    iget-object v4, v2, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    iget v5, p1, Landroid/os/Message;->sendingUid:I

    iget-object v6, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->packageName:Ljava/lang/String;

    iget-object v7, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->listener:Landroid/net/wifi/IWifiScannerListener;

    iget-object v8, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->featureId:Ljava/lang/String;

    invoke-direct/range {v3 .. v8}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ExternalClientInfo;-><init>(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;ILjava/lang/String;Landroid/net/wifi/IWifiScannerListener;Ljava/lang/String;)V

    .line 2684
    invoke-virtual {v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->register()V

    move-object v2, v3

    .line 2686
    :cond_57
    iget-object v3, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->pnoSettings:Landroid/net/wifi/WifiScanner$PnoSettings;

    const/4 v4, -0x3

    const-string v5, "WifiScanningService"

    if-eqz v3, :cond_b6

    iget-object v3, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->settings:Landroid/net/wifi/WifiScanner$ScanSettings;

    if-nez v3, :cond_63

    goto :goto_b6

    .line 2691
    :cond_63
    iget-object v3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    invoke-static {v3}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->-$$Nest$fgetmScannerImplsTracker(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;

    move-result-object v3

    iget-object v0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ScanParams;->pnoSettings:Landroid/net/wifi/WifiScanner$PnoSettings;

    iget-boolean v0, v0, Landroid/net/wifi/WifiScanner$PnoSettings;->isConnected:Z

    invoke-virtual {v3, v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$ScannerImplsTracker;->isHwPnoSupported(Z)Z

    move-result v0

    .line 2695
    iget-object v3, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    if-eqz v0, :cond_82

    .line 2693
    invoke-virtual {v3, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    .line 2694
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->-$$Nest$fgetmHwPnoScanState(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$HwPnoScanState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto :goto_b5

    .line 2695
    :cond_82
    iget-object v0, v3, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isSwPnoEnabled()Z

    move-result v0

    if-eqz v0, :cond_ab

    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->this$0:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v0

    .line 2696
    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isSoftwarePnoEnabled()Z

    move-result v0

    if-eqz v0, :cond_ab

    .line 2697
    iget-object v0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    .line 2698
    iget-object p0, p0, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$StartedState;->this$1:Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;->-$$Nest$fgetmSwPnoScanState(Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine;)Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$WifiPnoScanStateMachine$SwPnoScanState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto :goto_b5

    .line 2700
    :cond_ab
    const-string p0, "PNO is not available"

    invoke-static {v5, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2701
    const-string p0, "not supported"

    invoke-virtual {v2, v4, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->replyFailed(ILjava/lang/String;)V

    :cond_b5
    :goto_b5
    return v1

    .line 2687
    :cond_b6
    :goto_b6
    const-string p0, "Failed to get parcelable params"

    invoke-static {v5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2688
    const-string p0, "bad parcel params"

    invoke-virtual {v2, v4, p0}, Lcom/android/server/wifi/scanner/WifiScanningServiceImpl$ClientInfo;->replyFailed(ILjava/lang/String;)V

    return v1

    nop

    :sswitch_data_c2
    .sparse-switch
        0x27018 -> :sswitch_24
        0x27019 -> :sswitch_9
        0x2701e -> :sswitch_8
    .end sparse-switch
.end method
