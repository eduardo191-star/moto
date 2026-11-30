.class Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;
.super Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback$Stub;
.source "HostapdHalAidlImp.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/HostapdHalAidlImp;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/HostapdHalAidlImp;)V
    .registers 2

    .line 384
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/HostapdHalAidlImp;Lcom/android/server/wifi/HostapdHalAidlImp-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;-><init>(Lcom/android/server/wifi/HostapdHalAidlImp;)V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 449
    const-string p0, "fb2f4630a3d927bb12642fc2fc2b85307963dbc5"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x3

    return p0
.end method

.method public onApInstanceInfoChanged(Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;)V
    .registers 12

    .line 405
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onApInstanceInfoChanged on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;->ifaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;->apIfaceInstance:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HostapdHalAidlImp"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    :try_start_1f
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-static {v0}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$fgetmSoftApHalCallbacks(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;->ifaceName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    if-eqz v2, :cond_70

    .line 410
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    const/4 v3, 0x2

    invoke-static {v0, v3}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$misServiceVersionAtLeast(Lcom/android/server/wifi/HostapdHalAidlImp;I)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 411
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    invoke-static {v0}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object v0

    :goto_3f
    move-object v9, v0

    goto :goto_47

    :catch_41
    move-exception v0

    move-object p0, v0

    goto :goto_71

    .line 412
    :cond_44
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_3f

    .line 413
    :goto_47
    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;->apIfaceInstance:Ljava/lang/String;

    iget v4, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;->freqMhz:I

    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    iget v5, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;->channelBandwidth:I

    .line 414
    invoke-virtual {v0, v5}, Lcom/android/server/wifi/HostapdHalAidlImp;->mapHalChannelBandwidthToSoftApInfo(I)I

    move-result v5

    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;->generation:I

    .line 415
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/HostapdHalAidlImp;->mapHalGenerationToWifiStandard(I)I

    move-result v6

    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;->apIfaceInstanceMacAddress:[B

    .line 416
    invoke-static {p0}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v7

    .line 417
    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;->mldMacAddress:[B

    if-eqz p0, :cond_6b

    .line 418
    invoke-static {p0}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p0

    :goto_69
    move-object v8, p0

    goto :goto_6d

    :cond_6b
    const/4 p0, 0x0

    goto :goto_69

    .line 413
    :goto_6d
    invoke-interface/range {v2 .. v9}, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;->onInfoChanged(Ljava/lang/String;IIILandroid/net/MacAddress;Landroid/net/MacAddress;Ljava/util/List;)V
    :try_end_70
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1f .. :try_end_70} :catch_41

    :cond_70
    return-void

    .line 422
    :goto_71
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, " Invalid apIfaceInstanceMacAddress, "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onConnectedClientsChanged(Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;)V
    .registers 6

    .line 429
    const-string v0, "HostapdHalAidlImp"

    const-string v1, "onConnectedClientsChanged on "

    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;->ifaceName:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;->apIfaceInstance:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " and Mac is "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;->clientAddress:[B

    .line 431
    invoke-static {v1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " isConnected: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;->isConnected:Z

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 429
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-static {v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$fgetmSoftApHalCallbacks(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;->ifaceName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    if-eqz v1, :cond_71

    .line 435
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    const/4 v3, 0x3

    invoke-static {v2, v3}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$misServiceVersionAtLeast(Lcom/android/server/wifi/HostapdHalAidlImp;I)Z

    move-result v2

    if-eqz v2, :cond_63

    iget-boolean v2, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;->isConnected:Z

    if-nez v2, :cond_63

    .line 436
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;->disconnectReasonCode:I

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/HostapdHalAidlImp;->mapHalToFrameworkDeauthenticationReasonCode(I)I

    move-result p0

    goto :goto_64

    :catch_61
    move-exception p0

    goto :goto_72

    :cond_63
    const/4 p0, 0x0

    .line 438
    :goto_64
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;->apIfaceInstance:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;->clientAddress:[B

    .line 439
    invoke-static {v3}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v3

    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;->isConnected:Z

    .line 438
    invoke-interface {v1, v2, v3, p1, p0}, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;->onConnectedClientsChanged(Ljava/lang/String;Landroid/net/MacAddress;ZI)V
    :try_end_71
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_71} :catch_61

    :cond_71
    return-void

    .line 443
    :goto_72
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, " Invalid clientAddress, "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onFailure(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 387
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failure on iface "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", instance: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HostapdHalAidlImp"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-static {v0}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$fgetmSoftApFailureListeners(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-eqz v0, :cond_46

    if-eqz p1, :cond_46

    .line 390
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 392
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 395
    :cond_35
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-static {p0}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$fgetmSoftApHalCallbacks(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/util/HashMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;

    if-eqz p0, :cond_46

    .line 397
    invoke-interface {p0, p2}, Lcom/android/server/wifi/WifiNative$SoftApHalCallback;->onInstanceFailure(Ljava/lang/String;)V

    :cond_46
    return-void
.end method
