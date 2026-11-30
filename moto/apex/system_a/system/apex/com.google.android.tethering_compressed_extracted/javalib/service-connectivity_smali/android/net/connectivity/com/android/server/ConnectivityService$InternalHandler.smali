.class Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;
.super Landroid/os/Handler;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InternalHandler"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method public static synthetic $r8$lambda$vZrheFHA2LwFAnkADHlVwz2uoEk(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z
    .registers 3

    .line 7551
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->everConnected()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {p1, p0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$yuPGO7VMY28E_asB1RDb7WlsoB0(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z
    .registers 2

    .line 7544
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {p1, p0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/os/Looper;)V
    .registers 3

    .line 7436
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    .line 7437
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6

    .line 7442
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_275

    const/16 v1, 0x9

    if-eq v0, v1, :cond_26b

    const/16 v1, 0x1e

    if-eq v0, v1, :cond_265

    const/16 v1, 0x1f

    if-eq v0, v1, :cond_25f

    const/16 v1, 0x2c

    if-eq v0, v1, :cond_249

    const/16 v1, 0xd4

    if-eq v0, v1, :cond_223

    const/16 v1, 0x7d1

    if-eq v0, v1, :cond_1db

    const/16 v1, 0x7d2

    if-eq v0, v1, :cond_1d1

    packed-switch v0, :pswitch_data_27c

    packed-switch v0, :pswitch_data_292

    packed-switch v0, :pswitch_data_29c

    packed-switch v0, :pswitch_data_2a8

    goto/16 :goto_201

    .line 7649
    :pswitch_30
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleNetworkL4sChanged(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    return-void

    .line 7646
    :pswitch_36
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleNetwokSuspendedTimeout(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void

    .line 7643
    :pswitch_40
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleClearFirewallDestroySocketReasons(Landroid/net/connectivity/com/android/server/ConnectivityService;I)V

    return-void

    .line 7640
    :pswitch_48
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleUpdateFirewallDestroySocketReasons(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/List;)V

    return-void

    .line 7636
    :pswitch_52
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$UidFrozenStateChangedArgs;

    .line 7637
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$UidFrozenStateChangedArgs;->mUids:[I

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/ConnectivityService$UidFrozenStateChangedArgs;->mFrozenStates:[I

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleFrozenUids(Landroid/net/connectivity/com/android/server/ConnectivityService;[I[I)V

    return-void

    .line 7631
    :pswitch_60
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 7632
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmKeepaliveTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handleSetTestLowTcpPollingTimer(J)V

    return-void

    .line 7628
    :pswitch_72
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/VpnNetworkPreferenceInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleSetVpnNetworkPreference(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/VpnNetworkPreferenceInfo;)V

    return-void

    .line 7618
    :pswitch_7c
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/Network;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->getNetworkAgentInfoForNetwork(Landroid/net/Network;)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object p1

    if-nez p1, :cond_8a

    goto/16 :goto_201

    .line 7620
    :cond_8a
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->onPreventAutomaticReconnect()V

    .line 7621
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmQueueNetworkAgentEventsInSystemServer(Landroid/net/connectivity/com/android/server/ConnectivityService;)Z

    move-result v0

    if-eqz v0, :cond_9b

    .line 7622
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mdisconnectAndDestroyNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void

    .line 7624
    :cond_9b
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->disconnect()V

    return-void

    .line 7523
    :pswitch_9f
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/Network;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleInitialEvaluationTimeout(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/Network;)V

    return-void

    .line 7615
    :pswitch_a9
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleIngressRateLimitChanged(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    return-void

    .line 7611
    :pswitch_af
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 7612
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService;->mMultinetworkPolicyTracker:Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;->setTestAllowBadWifiUntil(J)V

    return-void

    .line 7608
    :pswitch_bf
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleMobileDataPreferredUidsChanged(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    return-void

    .line 7470
    :pswitch_c5
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/android/net/INetworkOfferCallback;

    .line 7471
    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mfindNetworkOfferInfoByCallback(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/android/net/INetworkOfferCallback;)Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo;

    move-result-object p1

    if-eqz p1, :cond_201

    .line 7473
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleUnregisterNetworkOffer(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkOfferInfo;Z)V

    return-void

    .line 7466
    :pswitch_d8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleRegisterNetworkOffer(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkOffer;)V

    return-void

    .line 7586
    :pswitch_e2
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->handleBlockedReasonsChanged(Ljava/util/List;)V

    return-void

    .line 7598
    :pswitch_ec
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 7600
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/android/net/IOnCompleteListener;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleSetProfileNetworkPreference(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/List;Landroid/net/connectivity/android/net/IOnCompleteListener;)V

    return-void

    .line 7604
    :pswitch_fe
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;

    .line 7605
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleReportNetworkActivity(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;)V

    return-void

    .line 7592
    :pswitch_108
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 7594
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/net/OemNetworkPreferences;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/android/net/IOnCompleteListener;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleSetOemNetworkPreference(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/OemNetworkPreferences;Landroid/net/connectivity/android/net/IOnCompleteListener;)V

    return-void

    .line 7589
    :pswitch_11a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smtoBool(I)Z

    move-result v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Landroid/net/UidRange;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleSetRequireVpnForUids(Landroid/net/connectivity/com/android/server/ConnectivityService;Z[Landroid/net/UidRange;)V

    return-void

    .line 7582
    :pswitch_12a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandlePrivateDnsValidationUpdate(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;)V

    return-void

    .line 7579
    :pswitch_134
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandlePrivateDnsSettingsChanged(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    return-void

    .line 7574
    :pswitch_13a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    .line 7575
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smtoBool(I)Z

    move-result p1

    .line 7574
    invoke-static {p0, v0, v1, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleReportNetworkConnectivity(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;IZ)V

    return-void

    .line 7519
    :pswitch_14c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/Network;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleSetAvoidUnvalidated(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/Network;)V

    return-void

    .line 7508
    :pswitch_156
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/net/Network;

    .line 7509
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smtoBool(I)Z

    move-result v1

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smtoBool(I)Z

    move-result p1

    invoke-static {p0, v0, v1, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleSetAcceptUnvalidated(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/Network;ZZ)V

    return-void

    .line 7499
    :pswitch_16c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/app/PendingIntent;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleReleaseNetworkRequestWithIntent(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/app/PendingIntent;I)V

    return-void

    .line 7462
    :pswitch_178
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/Messenger;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleUnregisterNetworkProvider(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/os/Messenger;)V

    return-void

    .line 7503
    :pswitch_182
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/net/NetworkRequest;

    iget p1, p1, Landroid/os/Message;->arg1:I

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleReleaseNetworkRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/NetworkRequest;IZ)V

    return-void

    .line 7494
    :pswitch_18f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    .line 7495
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleTimedOutNetworkRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)V

    return-void

    .line 7485
    :pswitch_199
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleRegisterNetworkRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkRequestInfo;)V

    return-void

    .line 7478
    :pswitch_1a3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 7480
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/android/net/INetworkMonitor;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleRegisterNetworkAgent(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/android/net/INetworkMonitor;)V

    return-void

    .line 7458
    :pswitch_1b5
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkProviderInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleRegisterNetworkProvider(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkProviderInfo;)V

    return-void

    .line 7453
    :pswitch_1bf
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    .line 7454
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Landroid/net/Network;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/ProxyInfo;

    invoke-static {p0, v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandlePacProxyServiceStarted(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/Network;Landroid/net/ProxyInfo;)V

    return-void

    .line 7533
    :cond_1d1
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmKeepaliveTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handleStartKeepalive(Landroid/os/Message;)V

    return-void

    .line 7537
    :cond_1db
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmKeepaliveTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/IBinder;

    .line 7538
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->getKeepaliveForBinder(Landroid/os/IBinder;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    move-result-object p1

    if-nez p1, :cond_1ec

    goto :goto_201

    .line 7541
    :cond_1ec
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->getUnderpinnedNetwork()Landroid/net/Network;

    move-result-object v0

    .line 7542
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;->getNetwork()Landroid/net/Network;

    move-result-object v1

    .line 7543
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    new-instance v3, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler$$ExternalSyntheticLambda0;-><init>(Landroid/net/Network;)V

    .line 7544
    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$manyNetworkAgentInfo(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/function/Predicate;)Z

    move-result v1

    if-nez v1, :cond_202

    :cond_201
    :goto_201
    return-void

    .line 7550
    :cond_202
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    new-instance v2, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler$$ExternalSyntheticLambda1;-><init>(Landroid/net/Network;)V

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$manyNetworkAgentInfo(Landroid/net/connectivity/com/android/server/ConnectivityService;Ljava/util/function/Predicate;)Z

    move-result v1

    .line 7557
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    if-eqz v1, :cond_21b

    .line 7553
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmKeepaliveTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    move-result-object p0

    iget v0, v0, Landroid/net/Network;->netId:I

    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handleMonitorAutomaticKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;I)V

    return-void

    .line 7557
    :cond_21b
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmKeepaliveTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handleMaybeResumeKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;)V

    return-void

    .line 7563
    :cond_223
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmKeepaliveTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    move-result-object v0

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->getKeepaliveForBinder(Landroid/os/IBinder;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;

    move-result-object v0

    if-nez v0, :cond_23d

    .line 7566
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Attempt to stop an already stopped keepalive"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 7569
    :cond_23d
    iget p1, p1, Landroid/os/Message;->arg2:I

    .line 7570
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmKeepaliveTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    move-result-object p0

    invoke-virtual {p0, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handleStopKeepalive(Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker$AutomaticOnOffKeepalive;I)V

    return-void

    .line 7513
    :cond_249
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/net/Network;

    .line 7514
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smtoBool(I)Z

    move-result v1

    iget p1, p1, Landroid/os/Message;->arg2:I

    .line 7515
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smtoBool(I)Z

    move-result p1

    .line 7514
    invoke-static {p0, v0, v1, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleSetAcceptPartialConnectivity(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/Network;ZZ)V

    return-void

    .line 7490
    :cond_25f
    :pswitch_25f
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleRegisterNetworkRequestWithIntent(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/os/Message;)V

    return-void

    .line 7527
    :cond_265
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleConfigureAlwaysOnNetworks(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    return-void

    .line 7449
    :cond_26b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmProxyTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;->loadDeprecatedGlobalHttpProxy()Z

    return-void

    .line 7445
    :cond_275
    :pswitch_275
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleReleaseNetworkTransitionWakelock(Landroid/net/connectivity/com/android/server/ConnectivityService;I)V

    return-void

    nop

    :pswitch_data_27c
    .packed-switch 0x10
        :pswitch_1bf
        :pswitch_1b5
        :pswitch_1a3
        :pswitch_199
        :pswitch_18f
        :pswitch_199
        :pswitch_182
        :pswitch_178
        :pswitch_275
    .end packed-switch

    :pswitch_data_292
    .packed-switch 0x1a
        :pswitch_25f
        :pswitch_16c
        :pswitch_156
    .end packed-switch

    :pswitch_data_29c
    .packed-switch 0x23
        :pswitch_14c
        :pswitch_13a
        :pswitch_134
        :pswitch_12a
    .end packed-switch

    :pswitch_data_2a8
    .packed-switch 0x2f
        :pswitch_11a
        :pswitch_108
        :pswitch_fe
        :pswitch_ec
        :pswitch_e2
        :pswitch_d8
        :pswitch_c5
        :pswitch_bf
        :pswitch_af
        :pswitch_a9
        :pswitch_9f
        :pswitch_7c
        :pswitch_72
        :pswitch_60
        :pswitch_52
        :pswitch_48
        :pswitch_40
        :pswitch_36
        :pswitch_30
    .end packed-switch
.end method
