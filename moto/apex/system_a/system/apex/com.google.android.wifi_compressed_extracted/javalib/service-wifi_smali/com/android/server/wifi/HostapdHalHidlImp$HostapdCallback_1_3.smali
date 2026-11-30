.class Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback_1_3;
.super Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;
.source "HostapdHalHidlImp.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/HostapdHalHidlImp;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/HostapdHalHidlImp;)V
    .registers 2

    .line 1266
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback_1_3;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_3/IHostapdCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/HostapdHalHidlImp;Lcom/android/server/wifi/HostapdHalHidlImp-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback_1_3;-><init>(Lcom/android/server/wifi/HostapdHalHidlImp;)V

    return-void
.end method


# virtual methods
.method public onApInstanceInfoChanged(Ljava/lang/String;Ljava/lang/String;III[B)V
    .registers 17

    .line 1280
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onApInstanceInfoChanged on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HostapdHalHidlImp"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1282
    :try_start_1b
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback_1_3;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-static {v0}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$fgetmSoftApHalCallbacks(Lcom/android/server/wifi/HostapdHalHidlImp;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    if-eqz v2, :cond_46

    .line 1284
    iget-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback_1_3;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    .line 1285
    invoke-virtual {p1, p4}, Lcom/android/server/wifi/HostapdHalHidlImp;->mapHalBandwidthToSoftApInfo(I)I

    move-result v5

    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback_1_3;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    .line 1286
    invoke-virtual {p0, p5}, Lcom/android/server/wifi/HostapdHalHidlImp;->mapHalGenerationToWifiStandard(I)I

    move-result v6

    .line 1287
    invoke-static/range {p6 .. p6}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v7

    .line 1289
    sget-object v9, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v8, 0x0

    move-object v3, p2

    move v4, p3

    .line 1284
    invoke-interface/range {v2 .. v9}, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;->onInfoChanged(Ljava/lang/String;IIILandroid/net/MacAddress;Landroid/net/MacAddress;Ljava/util/List;)V
    :try_end_42
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1b .. :try_end_42} :catch_43

    return-void

    :catch_43
    move-exception v0

    move-object p0, v0

    goto :goto_47

    :cond_46
    return-void

    .line 1292
    :goto_47
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, " Invalid apIfaceInstanceMacAddress, "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onConnectedClientsChanged(Ljava/lang/String;Ljava/lang/String;[BZ)V
    .registers 8

    .line 1300
    const-string v0, "HostapdHalHidlImp"

    const-string v1, "onConnectedClientsChanged on "

    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " and Mac is "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1301
    invoke-static {p3}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " isConnected: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1300
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1303
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback_1_3;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-static {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$fgetmSoftApHalCallbacks(Lcom/android/server/wifi/HostapdHalHidlImp;)Ljava/util/HashMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    if-eqz p0, :cond_4c

    .line 1306
    invoke-static {p3}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p1

    const/4 p3, 0x0

    .line 1305
    invoke-interface {p0, p2, p1, p4, p3}, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;->onConnectedClientsChanged(Ljava/lang/String;Landroid/net/MacAddress;ZI)V
    :try_end_49
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_49} :catch_4a

    return-void

    :catch_4a
    move-exception p0

    goto :goto_4d

    :cond_4c
    return-void

    .line 1310
    :goto_4d
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, " Invalid clientAddress, "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onFailure(Ljava/lang/String;)V
    .registers 4

    .line 1270
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failure on iface "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HostapdHalHidlImp"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1271
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback_1_3;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-static {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$fgetmSoftApFailureListeners(Lcom/android/server/wifi/HostapdHalHidlImp;)Ljava/util/HashMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    if-eqz p0, :cond_24

    .line 1273
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_24
    return-void
.end method
