.class Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;
.super Landroid/os/Handler;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkStateTrackerHandler"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method public static synthetic $r8$lambda$DZmhpmN7g2ME2TrUS99yCIzHSKw(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->lambda$maybeHandleNetworkAgentMessage$0(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jhk30hCnBVJ43Jy2Ooir4PhVPbU(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 1

    .line 5378
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->disconnect()V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/os/Looper;)V
    .registers 3

    .line 5169
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    .line 5170
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method

.method private getCaptivePortalMode(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I
    .registers 4

    .line 5582
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/content/Context;

    move-result-object p1

    .line 5583
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v1, "android.hardware.type.watch"

    invoke-virtual {p1, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1d

    return v0

    .line 5588
    :cond_1d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "captive_portal_mode"

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private handleNetworkTested(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;ILjava/lang/String;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    and-int/lit8 v3, p2, 0x1

    const/4 v4, 0x0

    if-eqz v3, :cond_d

    const/4 v3, 0x1

    goto :goto_e

    :cond_d
    move v3, v4

    :goto_e
    const/4 v6, 0x2

    and-int/lit8 v7, p2, 0x2

    if-eqz v7, :cond_15

    const/4 v7, 0x1

    goto :goto_16

    :cond_15
    move v7, v4

    .line 5475
    :goto_16
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    xor-int/lit8 v9, v8, 0x1

    if-nez v3, :cond_22

    if-nez v7, :cond_22

    if-nez v8, :cond_2a

    .line 5481
    :cond_22
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setEvaluated()Z

    move-result v10

    if-eqz v10, :cond_2a

    const/4 v10, 0x1

    goto :goto_2b

    :cond_2a
    move v10, v4

    :goto_2b
    if-eqz v10, :cond_30

    .line 5487
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->updateScoreForNetworkAgentUpdate()V

    :cond_30
    if-nez v3, :cond_3c

    .line 5489
    iget-object v11, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {v11, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->shouldIgnoreValidationFailureAfterRoam(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v11

    if-eqz v11, :cond_3c

    goto/16 :goto_173

    .line 5497
    :cond_3c
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isValidated()Z

    move-result v11

    .line 5498
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->partialConnectivity()Z

    move-result v12

    .line 5499
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->captivePortalDetected()Z

    move-result v13

    .line 5500
    invoke-virtual {v1, v7}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setPartialConnectivity(Z)V

    .line 5501
    invoke-virtual {v1, v9}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setCaptivePortalDetected(Z)V

    .line 5502
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->updateScoreForNetworkAgentUpdate()V

    if-eq v12, v7, :cond_55

    const/4 v7, 0x1

    goto :goto_56

    :cond_55
    move v7, v4

    :goto_56
    if-eq v13, v9, :cond_5a

    const/4 v9, 0x1

    goto :goto_5b

    :cond_5a
    move v9, v4

    .line 5507
    :goto_5b
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_70

    .line 5508
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, " with redirect to "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_72

    .line 5509
    :cond_70
    const-string v13, ""

    :goto_72
    if-eqz v3, :cond_77

    .line 5512
    const-string v14, "passed"

    goto :goto_82

    .line 5513
    :cond_77
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_80

    .line 5514
    const-string v14, "detected a portal"

    goto :goto_82

    .line 5516
    :cond_80
    const-string v14, "failed"

    .line 5518
    :goto_82
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " validation "

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    if-eq v3, v11, :cond_100

    .line 5521
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object v5

    .line 5522
    invoke-virtual {v1, v3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setValidated(Z)V

    .line 5523
    iget-object v7, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v8, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-static {v7, v5, v1, v8}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateCapabilities(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/FullScore;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkCapabilities;)V

    if-eqz v3, :cond_13d

    .line 5525
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v5, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleFreshlyValidatedNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    .line 5528
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmNotifier(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

    move-result-object v5

    iget-object v7, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v7}, Landroid/net/Network;->getNetId()I

    move-result v7

    sget-object v8, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->NO_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    invoke-virtual {v5, v7, v8}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->clearNotification(ILandroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;)V

    .line 5530
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmNotifier(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

    move-result-object v5

    iget-object v7, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v7}, Landroid/net/Network;->getNetId()I

    move-result v7

    sget-object v8, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->LOST_INTERNET:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    invoke-virtual {v5, v7, v8}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->clearNotification(ILandroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;)V

    .line 5532
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmNotifier(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

    move-result-object v5

    iget-object v7, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v7}, Landroid/net/Network;->getNetId()I

    move-result v7

    sget-object v8, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->PARTIAL_CONNECTIVITY:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    invoke-virtual {v5, v7, v8}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->clearNotification(ILandroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;)V

    .line 5534
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmNotifier(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

    move-result-object v5

    iget-object v7, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v7}, Landroid/net/Network;->getNetId()I

    move-result v7

    sget-object v8, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->PRIVATE_DNS_BROKEN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    invoke-virtual {v5, v7, v8}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->clearNotification(ILandroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;)V

    .line 5539
    iget-object v5, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iput-boolean v4, v5, Landroid/net/NetworkAgentConfig;->hasShownBroken:Z

    goto :goto_13d

    :cond_100
    if-eqz v7, :cond_108

    .line 5542
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v4, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateCapabilitiesForNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    goto :goto_13d

    :cond_108
    if-eqz v9, :cond_136

    if-nez v8, :cond_130

    .line 5545
    invoke-direct/range {p0 .. p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->getCaptivePortalMode(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)I

    move-result v4

    if-ne v6, v4, :cond_130

    .line 5546
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Avoiding captive portal network: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 5547
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->onPreventAutomaticReconnect()V

    .line 5548
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mteardownUnneededNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void

    .line 5551
    :cond_130
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v4, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateCapabilitiesForNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    goto :goto_13d

    :cond_136
    if-eqz v10, :cond_13d

    .line 5556
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mrematchAllNetworksAndRequests(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    .line 5558
    :cond_13d
    :goto_13d
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v4, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateInetCondition(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    if-eqz v3, :cond_146

    const/4 v5, 0x1

    goto :goto_147

    :cond_146
    move v5, v6

    .line 5562
    :goto_147
    invoke-virtual {v1, v5, v2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->onValidationStatusChanged(ILjava/lang/String;)V

    if-nez v12, :cond_166

    .line 5570
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->partialConnectivity()Z

    move-result v2

    if-eqz v2, :cond_166

    .line 5572
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v2

    const/16 v3, 0x39

    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-virtual {v2, v3, v4}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 5573
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v3, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleInitialEvaluationTimeout(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/Network;)V

    :cond_166
    if-eqz v11, :cond_173

    .line 5576
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isValidated()Z

    move-result v2

    if-nez v2, :cond_173

    .line 5577
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleNetworkUnvalidated(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    :cond_173
    :goto_173
    return-void
.end method

.method private synthetic lambda$maybeHandleNetworkAgentMessage$0(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V
    .registers 2

    .line 5376
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mdisconnectAndDestroyNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void
.end method

.method private maybeHandleNetworkAgentInfoMessage(Landroid/os/Message;)Z
    .registers 4

    .line 5594
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_28

    const/4 p0, 0x0

    return p0

    .line 5609
    :pswitch_7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleNetworkAgentDisconnected(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/os/Message;)V

    goto :goto_26

    .line 5605
    :pswitch_d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleNetworkAgentRegistered(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/os/Message;)V

    goto :goto_26

    .line 5598
    :pswitch_13
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    if-eqz p1, :cond_26

    .line 5599
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v1, p1, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$misLiveNetworkAgent(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 5600
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleLingerComplete(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    :cond_26
    :goto_26
    const/4 p0, 0x1

    return p0

    :pswitch_data_28
    .packed-switch 0x3e9
        :pswitch_13
        :pswitch_d
        :pswitch_7
    .end packed-switch
.end method

.method private maybeHandleNetworkAgentMessage(Landroid/os/Message;)V
    .registers 9

    .line 5174
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/util/Pair;

    .line 5175
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 5178
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isDestroyed()Z

    move-result v2

    const-string v3, "Message "

    if-eqz v2, :cond_3a

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v2, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$misDisconnectRequest(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/os/Message;)Z

    move-result v2

    if-nez v2, :cond_3a

    .line 5180
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smeventName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " from destroyed agent with netId "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    iget p1, p1, Landroid/net/Network;->netId:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    return-void

    .line 5186
    :cond_3a
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmQueueNetworkAgentEventsInSystemServer(Landroid/net/connectivity/com/android/server/ConnectivityService;)Z

    move-result v2

    if-eqz v2, :cond_6a

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->maybeEnqueueMessage(Landroid/os/Message;)Z

    move-result v2

    if-eqz v2, :cond_6a

    .line 5192
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smeventName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " enqueued for agent with netId "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->network:Landroid/net/Network;

    iget p1, p1, Landroid/net/Network;->netId:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    return-void

    .line 5200
    :cond_6a
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmNetworkAgentInfos(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/util/ArraySet;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_90

    .line 5202
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetVDBG()Z

    move-result p0

    if-eqz p0, :cond_19b

    .line 5203
    iget p0, p1, Landroid/os/Message;->what:I

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smeventName(I)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%s from unknown NetworkAgent"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    return-void

    .line 5208
    :cond_90
    iget v2, p1, Landroid/os/Message;->what:I

    const/16 v3, 0xd0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v2, v3, :cond_334

    const/16 v3, 0xd5

    if-eq v2, v3, :cond_326

    const/16 v3, 0xe5

    const/16 v6, 0x1388

    if-eq v2, v3, :cond_21e

    const/16 v3, 0xe6

    if-eq v2, v3, :cond_212

    packed-switch v2, :pswitch_data_36a

    packed-switch v2, :pswitch_data_37a

    goto/16 :goto_19b

    .line 5317
    :pswitch_ae
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDscpPolicyTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;

    move-result-object p1

    if-eqz p1, :cond_19b

    .line 5318
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDscpPolicyTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;

    move-result-object p0

    invoke-virtual {p0, v1, v5}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->removeAllDscpPolicies(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Z)V

    return-void

    .line 5311
    :pswitch_c0
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDscpPolicyTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;

    move-result-object p1

    if-eqz p1, :cond_19b

    .line 5312
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDscpPolicyTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;

    move-result-object p0

    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->removeDscpPolicy(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V

    return-void

    .line 5304
    :pswitch_da
    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/DscpPolicy;

    .line 5305
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDscpPolicyTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;

    move-result-object v0

    if-eqz v0, :cond_19b

    .line 5306
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDscpPolicyTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;

    move-result-object p0

    invoke-virtual {p0, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/DscpPolicyTracker;->addDscpPolicy(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/DscpPolicy;)V

    return-void

    .line 5300
    :pswitch_f0
    iget-object p0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setLingerDuration(I)V

    return-void

    .line 5292
    :pswitch_fc
    iget p0, p1, Landroid/os/Message;->arg1:I

    if-ltz p0, :cond_105

    if-gt p0, v6, :cond_105

    .line 5293
    iput p0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->teardownDelayMs:I

    return-void

    .line 5295
    :cond_105
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " set invalid teardown delay "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlogwtf(Ljava/lang/String;)V

    return-void

    .line 5269
    :pswitch_123
    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    .line 5271
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$misLegacyLockdownNai(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Z

    move-result v0

    if-eqz v0, :cond_158

    if-eqz p1, :cond_137

    .line 5272
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eq v0, v5, :cond_158

    .line 5273
    :cond_137
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Legacy lockdown VPN "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " must have exactly one underlying network: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 5277
    :cond_158
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->declaredUnderlyingNetworks:[Landroid/net/Network;

    if-eqz p1, :cond_165

    .line 5279
    new-array v2, v4, [Landroid/net/Network;

    invoke-interface {p1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/net/Network;

    goto :goto_166

    :cond_165
    const/4 p1, 0x0

    :goto_166
    iput-object p1, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->declaredUnderlyingNetworks:[Landroid/net/Network;

    .line 5281
    iget-object p1, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->declaredUnderlyingNetworks:[Landroid/net/Network;

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_19b

    .line 5283
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " changed underlying networks to "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->declaredUnderlyingNetworks:[Landroid/net/Network;

    .line 5284
    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 5283
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 5286
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateCapabilitiesForNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    .line 5287
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mnotifyIfacesChangedForNetworkStats(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    :cond_19b
    :goto_19b
    return-void

    .line 5241
    :pswitch_19c
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/NetworkScore;

    invoke-static {p0, v1, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateNetworkScore(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkScore;)V

    return-void

    .line 5225
    :pswitch_1a6
    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/LinkProperties;

    .line 5226
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0, v1, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mprocessLinkPropertiesFromAgent(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/LinkProperties;)V

    .line 5227
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {p0, v1, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->handleUpdateLinkProperties(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/LinkProperties;)V

    return-void

    .line 5210
    :pswitch_1b5
    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/NetworkCapabilities;

    .line 5211
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->respectsNcStructuralConstraints(Landroid/net/NetworkCapabilities;)Z

    move-result v0

    if-nez v0, :cond_1ec

    .line 5212
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Agent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " violates nc structural constraints : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 5214
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mdisconnectAndDestroyNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void

    .line 5217
    :cond_1ec
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->setDeclaredCapabilities(Landroid/net/NetworkCapabilities;)V

    .line 5218
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmCarrierPrivilegeAuthenticator(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    move-result-object p1

    .line 5219
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getDeclaredCapabilitiesSanitized(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)Landroid/net/NetworkCapabilities;

    move-result-object p1

    .line 5220
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0, v1, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mmaybeUpdateWifiRoamTimestamp(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkCapabilities;)V

    .line 5221
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->getScore()Landroid/net/connectivity/com/android/server/connectivity/FullScore;

    move-result-object v0

    invoke-static {p0, v0, v1, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateCapabilities(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/FullScore;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkCapabilities;)V

    return-void

    .line 5231
    :pswitch_208
    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/NetworkInfo;

    .line 5232
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, v1, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateNetworkInfo(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/NetworkInfo;)V

    return-void

    .line 5236
    :cond_212
    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/android/net/LocalNetworkConfig;

    .line 5237
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->localNetworkConfig:Landroid/net/connectivity/android/net/LocalNetworkConfig;

    invoke-static {p0, v1, v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleUpdateLocalNetworkConfig(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/android/net/LocalNetworkConfig;Landroid/net/connectivity/android/net/LocalNetworkConfig;)V

    return-void

    .line 5323
    :cond_21e
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->everConnected()Z

    move-result p1

    if-nez p1, :cond_248

    .line 5324
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "unregisterAfterReplacement on never-connected "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 5325
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", tearing down instead"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5324
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5326
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mteardownUnneededNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void

    .line 5330
    :cond_248
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isDestroyed()Z

    move-result p1

    if-eqz p1, :cond_26d

    .line 5331
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "unregisterAfterReplacement on destroyed "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", ignoring"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 5336
    :cond_26d
    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ltz p1, :cond_279

    if-le p1, v6, :cond_293

    .line 5338
    :cond_279
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid network replacement timer "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", must be between 0 and 5000"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5349
    :cond_293
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->clearInactivityState()V

    .line 5350
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    sget-object v2, Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;->TEARDOWN:Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;

    invoke-static {v0, v1, v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$munneeded(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/ConnectivityService$UnneededFor;)Z

    move-result v0

    if-eqz v0, :cond_2c2

    .line 5351
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " marked awaiting replacement is unneeded, tearing down instead"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5353
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mteardownUnneededNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    return-void

    .line 5357
    :cond_2c2
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Marking "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->toShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " destroyed, awaiting replacement within "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5359
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mdestroyNativeNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    .line 5367
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmKeepaliveTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    move-result-object v0

    const/16 v2, -0x14

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handleStopAllKeepalives(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;I)V

    .line 5370
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->updateScoreForNetworkAgentUpdate()V

    .line 5374
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mrematchAllNetworksAndRequests(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    .line 5375
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmQueueNetworkAgentEventsInSystemServer(Landroid/net/connectivity/com/android/server/ConnectivityService;)Z

    move-result v0

    .line 5378
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    if-eqz v0, :cond_318

    .line 5376
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object v0

    new-instance v2, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    int-to-long p0, p1

    invoke-virtual {v0, v2, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 5378
    :cond_318
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$InternalHandler;

    move-result-object p0

    new-instance v0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler$$ExternalSyntheticLambda1;

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    int-to-long v1, p1

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 5264
    :cond_326
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmKeepaliveTracker(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    move-result-object p0

    iget v0, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, v1, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;->handleEventSocketKeepalive(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;II)V

    return-void

    .line 5245
    :cond_334
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->everConnected()Z

    move-result p0

    if-eqz p0, :cond_33f

    .line 5246
    const-string p0, "ERROR: cannot call explicitlySelected on already-connected network"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 5251
    :cond_33f
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smtoBool(I)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/NetworkAgentConfig;->explicitlySelected:Z

    .line 5252
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smtoBool(I)Z

    move-result v0

    if-eqz v0, :cond_35c

    iget v0, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smtoBool(I)Z

    move-result v0

    if-eqz v0, :cond_35c

    move v4, v5

    :cond_35c
    iput-boolean v4, p0, Landroid/net/NetworkAgentConfig;->acceptUnvalidated:Z

    .line 5260
    iget-object p0, v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iget p1, p1, Landroid/os/Message;->arg2:I

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smtoBool(I)Z

    move-result p1

    iput-boolean p1, p0, Landroid/net/NetworkAgentConfig;->acceptPartialConnectivity:Z

    return-void

    nop

    :pswitch_data_36a
    .packed-switch 0xc9
        :pswitch_208
        :pswitch_1b5
        :pswitch_1a6
        :pswitch_19c
        :pswitch_123
        :pswitch_fc
    .end packed-switch

    :pswitch_data_37a
    .packed-switch 0xe0
        :pswitch_f0
        :pswitch_da
        :pswitch_c0
        :pswitch_ae
    .end packed-switch
.end method

.method private maybeHandleNetworkMonitorMessage(Landroid/os/Message;)Z
    .registers 10

    .line 5386
    iget v1, p1, Landroid/os/Message;->arg2:I

    .line 5387
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mgetNetworkAgentInfoForNetId(Landroid/net/connectivity/com/android/server/ConnectivityService;I)Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    move-result-object v3

    const/4 v7, 0x1

    if-eqz v3, :cond_12

    .line 5389
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_12

    return v7

    .line 5390
    :cond_12
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_fe

    :pswitch_18
    return v2

    :pswitch_19
    if-nez v3, :cond_1d

    goto/16 :goto_fc

    .line 5464
    :cond_1d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/CaptivePortalData;

    invoke-static {p0, v3, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mhandleCapportApiDataUpdate(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/CaptivePortalData;)V

    goto/16 :goto_fc

    :pswitch_28
    if-nez v3, :cond_2c

    goto/16 :goto_fc

    .line 5397
    :cond_2c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 5398
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/util/Pair;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_4a

    move v0, v7

    goto :goto_4b

    :cond_4a
    move v0, v2

    :goto_4b
    and-int/lit8 p1, p1, 0x40

    if-nez p1, :cond_51

    move p1, v7

    goto :goto_52

    :cond_51
    move p1, v2

    .line 5414
    :goto_52
    iget-object v1, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    if-eqz v0, :cond_7b

    .line 5404
    invoke-virtual {v1}, Landroid/net/NetworkCapabilities;->isPrivateDnsBroken()Z

    move-result v0

    if-eq v0, p1, :cond_66

    .line 5405
    iget-object v0, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {v0, p1}, Landroid/net/NetworkCapabilities;->setPrivateDnsBroken(Z)V

    .line 5406
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {v0, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateCapabilitiesForNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    :cond_66
    if-eqz p1, :cond_75

    .line 5410
    iget-object v0, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iget-boolean v0, v0, Landroid/net/NetworkAgentConfig;->hasShownBroken:Z

    if-nez v0, :cond_75

    .line 5411
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->PRIVATE_DNS_BROKEN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    invoke-static {p0, v3, v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mshowNetworkNotification(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;)V

    .line 5413
    :cond_75
    iget-object p0, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iput-boolean p1, p0, Landroid/net/NetworkAgentConfig;->hasShownBroken:Z

    goto/16 :goto_fc

    .line 5414
    :cond_7b
    invoke-virtual {v1}, Landroid/net/NetworkCapabilities;->isPrivateDnsBroken()Z

    move-result p1

    if-eqz p1, :cond_fc

    .line 5420
    iget-object p1, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-virtual {p1, v2}, Landroid/net/NetworkCapabilities;->setPrivateDnsBroken(Z)V

    .line 5421
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, v3}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdateCapabilitiesForNetwork(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)V

    .line 5422
    iget-object p0, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iput-boolean v2, p0, Landroid/net/NetworkAgentConfig;->hasShownBroken:Z

    goto/16 :goto_fc

    .line 5436
    :pswitch_91
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smtoBool(I)Z

    move-result v0

    if-nez v0, :cond_b0

    .line 5441
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmNotifier(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

    move-result-object p1

    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->SIGN_IN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    invoke-virtual {p1, v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->clearNotification(ILandroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;)V

    .line 5442
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmNotifier(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

    move-result-object p0

    sget-object p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->NETWORK_SWITCH:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    invoke-virtual {p0, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->clearNotification(ILandroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;)V

    goto :goto_fc

    :cond_b0
    if-nez v3, :cond_b8

    .line 5445
    const-string p0, "EVENT_PROVISIONING_NOTIFICATION from unknown NetworkMonitor"

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smloge(Ljava/lang/String;)V

    goto :goto_fc

    .line 5448
    :cond_b8
    iget-object v0, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iget-boolean v0, v0, Landroid/net/NetworkAgentConfig;->provisioningNotificationDisabled:Z

    if-nez v0, :cond_fc

    .line 5449
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmNotifier(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;

    move-result-object v0

    sget-object v2, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;->SIGN_IN:Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;

    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v5, p0

    check-cast v5, Landroid/app/PendingIntent;

    iget-object p0, v3, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->networkAgentConfig:Landroid/net/NetworkAgentConfig;

    iget-boolean v6, p0, Landroid/net/NetworkAgentConfig;->explicitlySelected:Z

    const/4 v4, 0x0

    invoke-virtual/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager;->showNotification(ILandroid/net/connectivity/com/android/server/connectivity/NetworkNotificationManager$NotificationType;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/app/PendingIntent;Z)V

    goto :goto_fc

    :pswitch_d4
    if-nez v3, :cond_d7

    goto :goto_fc

    .line 5459
    :cond_d7
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;

    invoke-static {p0, v3, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mupdatePrivateDns(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/net/connectivity/android/net/shared/PrivateDnsConfig;)V

    goto :goto_fc

    .line 5427
    :pswitch_e1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;

    if-nez v3, :cond_e8

    goto :goto_fc

    .line 5431
    :cond_e8
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;->-$$Nest$fgetmTestResult(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;)I

    move-result v0

    .line 5432
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;->-$$Nest$fgetmRedirectUrl(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_f5

    const-string p1, ""

    goto :goto_f9

    :cond_f5
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;->-$$Nest$fgetmRedirectUrl(Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkTestedResults;)Ljava/lang/String;

    move-result-object p1

    .line 5431
    :goto_f9
    invoke-direct {p0, v3, v0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->handleNetworkTested(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;ILjava/lang/String;)V

    :cond_fc
    :goto_fc
    return v7

    nop

    :pswitch_data_fe
    .packed-switch 0x29
        :pswitch_e1
        :pswitch_d4
        :pswitch_91
        :pswitch_18
        :pswitch_28
        :pswitch_19
    .end packed-switch
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3

    .line 5618
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->maybeHandleNetworkMonitorMessage(Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 5619
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->maybeHandleNetworkAgentInfoMessage(Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 5620
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkStateTrackerHandler;->maybeHandleNetworkAgentMessage(Landroid/os/Message;)V

    :cond_f
    return-void
.end method
