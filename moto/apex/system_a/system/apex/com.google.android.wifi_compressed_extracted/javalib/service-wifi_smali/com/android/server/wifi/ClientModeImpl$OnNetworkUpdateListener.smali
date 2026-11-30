.class Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;
.super Ljava/lang/Object;
.source "ClientModeImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 2

    .line 1289
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/ClientModeImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/ClientModeImpl;)V

    return-void
.end method


# virtual methods
.method public onNetworkPermanentlyDisabled(Landroid/net/wifi/WifiConfiguration;I)V
    .registers 4

    const/4 v0, 0x7

    if-eq p2, v0, :cond_8

    const/16 v0, 0xd

    if-eq p2, v0, :cond_8

    goto :goto_1d

    .line 1388
    :cond_8
    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v0

    if-eq p2, v0, :cond_1e

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result p2

    if-ne p1, p2, :cond_1d

    goto :goto_1e

    :cond_1d
    :goto_1d
    return-void

    .line 1390
    :cond_1e
    :goto_1e
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 p2, 0x2722

    invoke-static {p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 1391
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const p1, 0x20049

    const/16 p2, 0xb

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->access$700(Lcom/android/server/wifi/ClientModeImpl;II)V

    return-void
.end method

.method public onNetworkRemoved(Landroid/net/wifi/WifiConfiguration;)V
    .registers 6

    .line 1294
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v1

    if-eq v0, v1, :cond_30

    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v1

    if-ne v0, v1, :cond_15

    goto :goto_30

    .line 1306
    :cond_15
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->getConnectedWifiConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_57

    .line 1307
    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiConfiguration;->isLinked(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1

    if-eqz v1, :cond_57

    .line 1308
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v2, "current network linked config removed, update allowlist networks"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V
    invoke-static {v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->access$200(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 1309
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateLinkedNetworks(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_57

    .line 1296
    :cond_30
    :goto_30
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x271e

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 1297
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v1, 0x20049

    const/16 v2, 0x8

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->access$100(Lcom/android/server/wifi/ClientModeImpl;II)V

    .line 1300
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedBssidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    .line 1301
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v0, :cond_50

    .line 1303
    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0

    goto :goto_51

    :cond_50
    const/4 v0, 0x0

    :goto_51
    const-string v2, "Network was removed"

    const/4 v3, 0x1

    .line 1301
    invoke-static {v1, p1, v3, v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogEventIfManagedNetwork(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;ILandroid/net/MacAddress;Ljava/lang/String;)V

    .line 1312
    :cond_57
    :goto_57
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object p0

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->removeNetworkCachedData(I)V

    return-void
.end method

.method public onNetworkUpdated(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;Z)V
    .registers 7

    if-eqz p3, :cond_18

    .line 1320
    iget-object p3, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object p3

    iget v0, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p3, v0}, Lcom/android/server/wifi/WifiNative;->removeNetworkCachedData(I)V

    .line 1321
    iget-object p3, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object p3

    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p3, v0}, Lcom/android/server/wifi/WifiBlocklistMonitor;->handleNetworkRemoved(Ljava/lang/String;)V

    .line 1324
    :cond_18
    iget p3, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v0

    if-eq p3, v0, :cond_24

    goto/16 :goto_d4

    :cond_24
    const p3, 0x20049

    if-eqz p2, :cond_74

    .line 1330
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v1, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_74

    .line 1331
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SSID changed for active/target network (id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "). Old: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", New: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". Triggering disconnect."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1334
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 p2, 0x271e

    invoke-static {p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 1336
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 p1, 0x8

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {p0, p3, p1}, Lcom/android/server/wifi/ClientModeImpl;->access$300(Lcom/android/server/wifi/ClientModeImpl;II)V

    return-void

    .line 1340
    :cond_74
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isWifi7Enabled()Z

    move-result v0

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->isWifi7Enabled()Z

    move-result v1

    .line 1350
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eq v0, v1, :cond_b4

    .line 1341
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wi-Fi "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isWifi7Enabled()Z

    move-result p1

    if-eqz p1, :cond_94

    const-string p1, "enabled"

    goto :goto_96

    :cond_94
    const-string p1, "disabled"

    :goto_96
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " triggering disconnect"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1343
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 p2, 0x2729

    invoke-static {p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 1345
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 p1, 0x11

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {p0, p3, p1}, Lcom/android/server/wifi/ClientModeImpl;->access$400(Lcom/android/server/wifi/ClientModeImpl;II)V

    return-void

    .line 1350
    :cond_b4
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result v0

    .line 1351
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    invoke-static {p2, v1}, Landroid/net/wifi/WifiConfiguration;->isMetered(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiInfo;)Z

    move-result v1

    if-ne v0, v1, :cond_d5

    .line 1354
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v1

    if-eqz v1, :cond_d4

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    iget-boolean p2, p2, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    if-ne v1, p2, :cond_d5

    :cond_d4
    :goto_d4
    return-void

    .line 1358
    :cond_d5
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p2

    if-eqz p2, :cond_104

    .line 1359
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object p2

    iget-boolean v1, p1, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    invoke-virtual {p2, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setTrusted(Z)V

    .line 1360
    iget-boolean p2, p1, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    if-nez p2, :cond_104

    .line 1361
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "Network marked untrusted, triggering disconnect"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1362
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 p2, 0x271f

    invoke-static {p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 1363
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 p1, 0x10

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {p0, p3, p1}, Lcom/android/server/wifi/ClientModeImpl;->access$500(Lcom/android/server/wifi/ClientModeImpl;II)V

    return-void

    .line 1376
    :cond_104
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v0, :cond_120

    .line 1370
    invoke-static {p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "Network marked metered, triggering disconnect"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1371
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 p2, 0x2720

    invoke-static {p1, p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 1372
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 p1, 0x9

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {p0, p3, p1}, Lcom/android/server/wifi/ClientModeImpl;->access$600(Lcom/android/server/wifi/ClientModeImpl;II)V

    return-void

    .line 1376
    :cond_120
    invoke-static {p2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "Network marked metered="

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " trusted="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->trusted:Z

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", triggering capabilities update"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1378
    iget-object p2, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p2, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCapabilities(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V

    .line 1379
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    return-void
.end method
