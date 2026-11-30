.class public Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;
.super Ljava/lang/Object;
.source "UsdRequestManager.java"

# interfaces
.implements Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/usd/UsdRequestManager;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/usd/UsdRequestManager;)V
    .registers 2

    .line 781
    iput-object p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private createProximityRangingInfo(Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalProximityRangingProtocolInfo;)Landroid/net/wifi/usd/ProximityRangingInfo;
    .registers 2

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public onUsdMessageReceived(IILandroid/net/MacAddress;[B)V
    .registers 6

    .line 964
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_2a

    .line 968
    :cond_d
    new-instance v0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;-><init>(IILandroid/net/MacAddress;)V

    .line 969
    iget-object p2, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p2}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    .line 970
    iget-object p3, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p3}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmRequesterRole(Lcom/android/server/wifi/usd/UsdRequestManager;)Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    move-result-object p3

    invoke-static {p2, p1, p3}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$smisValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z

    move-result p1

    if-nez p1, :cond_2b

    :goto_2a
    return-void

    .line 971
    :cond_2b
    invoke-virtual {p2, v0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->addPeerOnce(Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)V

    .line 975
    :try_start_2e
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmRequesterRole(Lcom/android/server/wifi/usd/UsdRequestManager;)Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    move-result-object p0

    sget-object p1, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    if-ne p0, p1, :cond_44

    .line 976
    invoke-static {p2}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmISubscribeSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/ISubscribeSessionCallback;

    move-result-object p0

    .line 977
    invoke-virtual {p2, v0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->getPeerHash(Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)I

    move-result p1

    .line 976
    invoke-interface {p0, p1, p4}, Landroid/net/wifi/usd/ISubscribeSessionCallback;->onMessageReceived(I[B)V

    return-void

    .line 979
    :cond_44
    invoke-static {p2}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmIPublishSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/IPublishSessionCallback;

    move-result-object p0

    .line 980
    invoke-virtual {p2, v0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->getPeerHash(Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)I

    move-result p1

    .line 979
    invoke-interface {p0, p1, p4}, Landroid/net/wifi/usd/IPublishSessionCallback;->onMessageReceived(I[B)V
    :try_end_4f
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_4f} :catch_50

    return-void

    :catch_50
    move-exception p0

    .line 983
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onUsdMessageReceived "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UsdRequestManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onUsdPublishConfigFailed(II)V
    .registers 5

    const/16 v0, 0x64

    .line 823
    const-string v1, "UsdRequestManager"

    if-eq p1, v0, :cond_18

    .line 824
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onUsdPublishConfigFailed: Invalid command id = "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 827
    :cond_18
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object p0

    const/16 p1, 0xff

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    .line 828
    sget-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$smisValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z

    move-result p1

    if-nez p1, :cond_2f

    return-void

    .line 829
    :cond_2f
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->sessionCleanup()V

    .line 831
    :try_start_32
    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmIPublishSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/IPublishSessionCallback;

    move-result-object p0

    invoke-interface {p0, p2}, Landroid/net/wifi/usd/IPublishSessionCallback;->onPublishFailed(I)V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_39} :catch_3a

    return-void

    :catch_3a
    move-exception p0

    .line 833
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onUsdPublishConfigFailed "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onUsdPublishReplied(Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;)V
    .registers 14

    .line 914
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->ownId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_32

    .line 918
    :cond_f
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->ownId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    .line 919
    iget v1, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->ownId:I

    sget-object v2, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$smisValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z

    move-result v1

    if-nez v1, :cond_28

    goto :goto_32

    .line 920
    :cond_28
    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmPublishConfig(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/PublishConfig;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/usd/PublishConfig;->isEventsEnabled()Z

    move-result v1

    if-nez v1, :cond_33

    :goto_32
    return-void

    .line 922
    :cond_33
    new-instance v1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;

    iget v2, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->ownId:I

    iget v3, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->peerId:I

    iget-object v4, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->peerMacAddress:Landroid/net/MacAddress;

    invoke-direct {v1, v2, v3, v4}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;-><init>(IILandroid/net/MacAddress;)V

    .line 923
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->addPeerOnce(Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)V

    .line 927
    :try_start_41
    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmIPublishSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/IPublishSessionCallback;

    move-result-object v5

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->getPeerHash(Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)I

    move-result v6

    iget-object v7, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->serviceSpecificInfo:[B

    iget v8, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->serviceProtoType:I

    iget-boolean v9, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->isFsdEnabled:Z

    const/4 p1, 0x0

    .line 929
    invoke-direct {p0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->createProximityRangingInfo(Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalProximityRangingProtocolInfo;)Landroid/net/wifi/usd/ProximityRangingInfo;

    move-result-object v10

    const/4 v11, 0x0

    .line 927
    invoke-interface/range {v5 .. v11}, Landroid/net/wifi/usd/IPublishSessionCallback;->onPublishReplied(I[BIZLandroid/net/wifi/usd/ProximityRangingInfo;[B)V
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_58} :catch_59

    return-void

    :catch_59
    move-exception v0

    move-object p0, v0

    .line 932
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onUsdPublishReplied "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UsdRequestManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onUsdPublishStarted(II)V
    .registers 6

    const/16 v0, 0x64

    .line 784
    const-string v1, "UsdRequestManager"

    if-eq p1, v0, :cond_18

    .line 785
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onUsdPublishStarted: Invalid command id = "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 788
    :cond_18
    iget-object p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object p1

    const/16 v0, 0xff

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    .line 789
    sget-object v2, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    invoke-static {p1, v0, v2}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$smisValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z

    move-result v2

    if-nez v2, :cond_2f

    return-void

    .line 790
    :cond_2f
    iget-object v2, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v2}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 791
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->setSessionId(I)V

    .line 792
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 794
    :try_start_44
    invoke-static {p1}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmIPublishSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/IPublishSessionCallback;

    move-result-object p0

    invoke-interface {p0, p2}, Landroid/net/wifi/usd/IPublishSessionCallback;->onPublishStarted(I)V
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_44 .. :try_end_4b} :catch_4c

    return-void

    :catch_4c
    move-exception p0

    .line 796
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onUsdPublishStarted "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onUsdPublishTerminated(II)V
    .registers 4

    .line 856
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_21

    .line 859
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    .line 860
    sget-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->PUBLISHER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$smisValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z

    move-result p1

    if-nez p1, :cond_22

    :goto_21
    return-void

    .line 862
    :cond_22
    :try_start_22
    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmIPublishSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/IPublishSessionCallback;

    move-result-object p1

    invoke-interface {p1, p2}, Landroid/net/wifi/usd/IPublishSessionCallback;->onPublishSessionTerminated(I)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_29} :catch_2a

    goto :goto_3e

    :catch_2a
    move-exception p1

    .line 864
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onUsdPublishTerminated "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UsdRequestManager"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    :goto_3e
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->sessionCleanup()V

    return-void
.end method

.method public onUsdServiceDiscovered(Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;)V
    .registers 12

    .line 939
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->ownId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_32

    .line 943
    :cond_f
    new-instance v0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;

    iget v1, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->ownId:I

    iget v2, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->peerId:I

    iget-object v3, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->peerMacAddress:Landroid/net/MacAddress;

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;-><init>(IILandroid/net/MacAddress;)V

    .line 944
    iget-object v1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v1}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object v1

    iget v2, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->ownId:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    .line 945
    iget v2, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->ownId:I

    sget-object v3, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    invoke-static {v1, v2, v3}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$smisValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z

    move-result v2

    if-nez v2, :cond_33

    :goto_32
    return-void

    .line 946
    :cond_33
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->addPeerOnce(Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)V

    .line 950
    :try_start_36
    invoke-static {v1}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmISubscribeSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/ISubscribeSessionCallback;

    move-result-object v3

    .line 951
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->getPeerHash(Lcom/android/server/wifi/usd/UsdRequestManager$UsdPeer;)I

    move-result v4

    iget-object v5, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->serviceSpecificInfo:[B

    iget v6, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->serviceProtoType:I

    iget-boolean v7, p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;->isFsdEnabled:Z

    const/4 p1, 0x0

    .line 953
    invoke-direct {p0, p1}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->createProximityRangingInfo(Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalProximityRangingProtocolInfo;)Landroid/net/wifi/usd/ProximityRangingInfo;

    move-result-object v8

    const/4 v9, 0x0

    .line 950
    invoke-interface/range {v3 .. v9}, Landroid/net/wifi/usd/ISubscribeSessionCallback;->onSubscribeDiscovered(I[BIZLandroid/net/wifi/usd/ProximityRangingInfo;[B)V
    :try_end_4d
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_4d} :catch_4e

    return-void

    :catch_4e
    move-exception v0

    move-object p0, v0

    .line 956
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onUsdServiceDiscovered "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UsdRequestManager"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onUsdSubscribeConfigFailed(II)V
    .registers 5

    const/16 v0, 0x64

    .line 840
    const-string v1, "UsdRequestManager"

    if-eq p1, v0, :cond_18

    .line 841
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onUsdSubscribeConfigFailed: Invalid command id = "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 844
    :cond_18
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object p0

    const/16 p1, 0xff

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    .line 845
    sget-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$smisValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z

    move-result p1

    if-nez p1, :cond_2f

    return-void

    .line 846
    :cond_2f
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->sessionCleanup()V

    .line 848
    :try_start_32
    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmISubscribeSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/ISubscribeSessionCallback;

    move-result-object p0

    invoke-interface {p0, p2}, Landroid/net/wifi/usd/ISubscribeSessionCallback;->onSubscribeFailed(I)V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_39} :catch_3a

    return-void

    :catch_3a
    move-exception p0

    .line 850
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onUsdSubscribeConfigFailed "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onUsdSubscribeStarted(II)V
    .registers 6

    const/16 v0, 0x64

    .line 803
    const-string v1, "UsdRequestManager"

    if-eq p1, v0, :cond_18

    .line 804
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onUsdSubscribeStarted: Invalid command id = "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 807
    :cond_18
    iget-object p1, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p1}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object p1

    const/16 v0, 0xff

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    .line 808
    sget-object v2, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    invoke-static {p1, v0, v2}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$smisValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z

    move-result v2

    if-nez v2, :cond_2f

    return-void

    .line 809
    :cond_2f
    iget-object v2, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v2}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 810
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->setSessionId(I)V

    .line 811
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->remove(I)V

    .line 813
    :try_start_44
    invoke-static {p1}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmISubscribeSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/ISubscribeSessionCallback;

    move-result-object p0

    invoke-interface {p0, p2}, Landroid/net/wifi/usd/ISubscribeSessionCallback;->onSubscribeStarted(I)V
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_44 .. :try_end_4b} :catch_4c

    return-void

    :catch_4c
    move-exception p0

    .line 815
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onUsdSubscribeStarted "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onUsdSubscribeTerminated(II)V
    .registers 4

    .line 871
    iget-object v0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_21

    .line 874
    :cond_d
    iget-object p0, p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdNativeEventsCallback;->this$0:Lcom/android/server/wifi/usd/UsdRequestManager;

    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$fgetmUsdSessions(Lcom/android/server/wifi/usd/UsdRequestManager;)Landroid/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;

    .line 875
    sget-object v0, Lcom/android/server/wifi/usd/UsdRequestManager$Role;->SUBSCRIBER:Lcom/android/server/wifi/usd/UsdRequestManager$Role;

    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/usd/UsdRequestManager;->-$$Nest$smisValidSession(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;ILcom/android/server/wifi/usd/UsdRequestManager$Role;)Z

    move-result p1

    if-nez p1, :cond_22

    :goto_21
    return-void

    .line 877
    :cond_22
    :try_start_22
    invoke-static {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->-$$Nest$fgetmISubscribeSessionCallback(Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;)Landroid/net/wifi/usd/ISubscribeSessionCallback;

    move-result-object p1

    invoke-interface {p1, p2}, Landroid/net/wifi/usd/ISubscribeSessionCallback;->onSubscribeSessionTerminated(I)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_29} :catch_2a

    goto :goto_3e

    :catch_2a
    move-exception p1

    .line 879
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "onUsdSubscribeTerminated "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UsdRequestManager"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 881
    :goto_3e
    invoke-virtual {p0}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdSession;->sessionCleanup()V

    return-void
.end method
