.class Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;
.super Ljava/lang/Object;
.source "ClientModeImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiCarrierInfoManager$OnCarrierOffloadDisabledListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 2

    .line 1397
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/ClientModeImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;-><init>(Lcom/android/server/wifi/ClientModeImpl;)V

    return-void
.end method


# virtual methods
.method public onCarrierOffloadDisabled(IZ)V
    .registers 6

    .line 1402
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v0

    .line 1403
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v2, -0x1

    if-ne v0, v2, :cond_10

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v0

    goto :goto_14

    :cond_10
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v0

    :goto_14
    if-ne v0, v2, :cond_17

    return-void

    .line 1407
    :cond_17
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_47

    .line 1408
    iget v1, v0, Landroid/net/wifi/WifiConfiguration;->subscriptionId:I

    if-ne v1, p1, :cond_47

    iget-boolean p1, v0, Landroid/net/wifi/WifiConfiguration;->carrierMerged:Z

    if-ne p1, p2, :cond_47

    .line 1410
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "Carrier network offload disabled, triggering disconnect"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1411
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 p2, 0x2723

    invoke-static {p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 1412
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const p2, 0x20049

    const/16 v0, 0xc

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {p1, p2, v0}, Lcom/android/server/wifi/ClientModeImpl;->access$800(Lcom/android/server/wifi/ClientModeImpl;II)V

    .line 1415
    :cond_47
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$OnCarrierOffloadDisabledListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConnectivityManager;->clearCachedCandidates()V

    return-void
.end method
