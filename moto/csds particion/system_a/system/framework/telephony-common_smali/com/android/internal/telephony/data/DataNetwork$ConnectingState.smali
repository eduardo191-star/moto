.class public Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;
.super Lcom/android/internal/telephony/State;
.source "DataNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/data/DataNetwork;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ConnectingState"
.end annotation


# instance fields
.field private blacklist mRegStateWhenSetup:I

.field final synthetic blacklist this$0:Lcom/android/internal/telephony/data/DataNetwork;


# direct methods
.method protected constructor blacklist <init>(Lcom/android/internal/telephony/data/DataNetwork;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1450
    iput-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-direct {p0}, Lcom/android/internal/telephony/State;-><init>()V

    return-void
.end method

.method private blacklist onSetupResponse(ILandroid/telephony/data/DataCallResponse;)V
    .registers 10
    .param p2    # Landroid/telephony/data/DataCallResponse;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1603
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onSetupResponse: resultCode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/telephony/data/DataServiceCallback;->resultCodeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", response="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->logl(Ljava/lang/String;)V

    .line 1605
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0, p1, p2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mgetFailCauseFromDataCallResponse(Lcom/android/internal/telephony/data/DataNetwork;ILandroid/telephony/data/DataCallResponse;)I

    move-result p1

    invoke-static {v0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmFailCause(Lcom/android/internal/telephony/data/DataNetwork;I)V

    .line 1606
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->mRegStateWhenSetup:I

    invoke-static {p1, p2, v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mvalidateDataCallResponse(Lcom/android/internal/telephony/data/DataNetwork;Landroid/telephony/data/DataCallResponse;I)V

    .line 1607
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmFailCause(Lcom/android/internal/telephony/data/DataNetwork;)I

    move-result p1

    const-wide/16 v0, -0x1

    if-nez p1, :cond_11b

    .line 1608
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object p1, p1, Lcom/android/internal/telephony/data/DataNetwork;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    .line 1609
    invoke-virtual {p2}, Landroid/telephony/data/DataCallResponse;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    .line 1608
    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataNetworkByInterface(Ljava/lang/String;)Lcom/android/internal/telephony/data/DataNetwork;

    move-result-object p1

    if-eqz p1, :cond_b9

    .line 1611
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Interface "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/telephony/data/DataCallResponse;->getInterfaceName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " has been already used by "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ". Silently tear down now."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/data/DataNetwork;->logl(Ljava/lang/String;)V

    .line 1615
    invoke-virtual {p2}, Landroid/telephony/data/DataCallResponse;->getTrafficDescriptors()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_a2

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_a2

    .line 1616
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Duplicate network interface "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/telephony/data/DataCallResponse;->getInterfaceName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " detected."

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "62f66e7e-8d71-45de-a57b-dc5c78223fd5"

    invoke-static {p1, p2, v2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mreportAnomaly(Lcom/android/internal/telephony/data/DataNetwork;Ljava/lang/String;Ljava/lang/String;)V

    .line 1622
    :cond_a2
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1, v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmRetryDelayMillis(Lcom/android/internal/telephony/data/DataNetwork;J)V

    .line 1623
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    const p2, 0x1000b

    invoke-static {p1, p2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmFailCause(Lcom/android/internal/telephony/data/DataNetwork;I)V

    .line 1624
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmDisconnectedState(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataNetwork$DisconnectedState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    return-void

    .line 1628
    :cond_b9
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1, p2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mupdateDataNetwork(Lcom/android/internal/telephony/data/DataNetwork;Landroid/telephony/data/DataCallResponse;)V

    .line 1630
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmFlags(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/flags/FeatureFlags;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->keepEmptyRequestsNetwork()Z

    move-result p1

    if-nez p1, :cond_e2

    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object p1, p1, Lcom/android/internal/telephony/data/DataNetwork;->mAttachedNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_e2

    .line 1631
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    const-string p2, "Tear down the network since there is no live network request."

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/data/DataNetwork;->log(Ljava/lang/String;)V

    .line 1635
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->onTearDown(I)V

    return-void

    .line 1639
    :cond_e2
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmVcnManager(Lcom/android/internal/telephony/data/DataNetwork;)Landroid/net/vcn/VcnManager;

    move-result-object p1

    if-eqz p1, :cond_111

    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmVcnManager(Lcom/android/internal/telephony/data/DataNetwork;)Landroid/net/vcn/VcnManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v1, v0, Lcom/android/internal/telephony/data/DataNetwork;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmLinkProperties(Lcom/android/internal/telephony/data/DataNetwork;)Landroid/net/LinkProperties;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/net/vcn/VcnManager;->applyVcnNetworkPolicy(Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;)Landroid/net/vcn/VcnNetworkPolicyResult;

    move-result-object p1

    .line 1640
    invoke-virtual {p1}, Landroid/net/vcn/VcnNetworkPolicyResult;->isTeardownRequested()Z

    move-result p1

    if-eqz p1, :cond_111

    .line 1641
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    const-string p2, "VCN service requested to tear down the network."

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/data/DataNetwork;->log(Ljava/lang/String;)V

    .line 1645
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    const/16 p1, 0xf

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->onTearDown(I)V

    return-void

    .line 1649
    :cond_111
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmConnectedState(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    goto :goto_12f

    .line 1652
    :cond_11b
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    if-eqz p2, :cond_123

    invoke-virtual {p2}, Landroid/telephony/data/DataCallResponse;->getRetryDurationMillis()J

    move-result-wide v0

    .line 1653
    :cond_123
    invoke-static {p1, v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmRetryDelayMillis(Lcom/android/internal/telephony/data/DataNetwork;J)V

    .line 1654
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmDisconnectedState(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataNetwork$DisconnectedState;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    .line 1659
    :goto_12f
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object p1, p1, Lcom/android/internal/telephony/data/DataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    if-eqz p1, :cond_154

    .line 1660
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object p1, p1, Lcom/android/internal/telephony/data/DataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/data/ApnSetting;->getApnTypeBitmask()I

    move-result p1

    .line 1661
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v0, v0, Lcom/android/internal/telephony/data/DataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v0}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting;->getProtocol()I

    move-result v0

    :goto_151
    move v4, p1

    move v5, v0

    goto :goto_157

    :cond_154
    const/4 p1, 0x0

    const/4 v0, -0x1

    goto :goto_151

    .line 1663
    :goto_157
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v1, p1, Lcom/android/internal/telephony/data/DataNetwork;->mDataCallSessionStats:Lcom/android/internal/telephony/metrics/DataCallSessionStats;

    .line 1664
    invoke-static {p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mgetDataNetworkType(Lcom/android/internal/telephony/data/DataNetwork;)I

    move-result v3

    if-eqz p2, :cond_167

    .line 1668
    invoke-virtual {p2}, Landroid/telephony/data/DataCallResponse;->getCause()I

    move-result p0

    :goto_165
    move v6, p0

    goto :goto_16e

    :cond_167
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmFailCause(Lcom/android/internal/telephony/data/DataNetwork;)I

    move-result p0

    goto :goto_165

    :goto_16e
    move-object v2, p2

    .line 1663
    invoke-virtual/range {v1 .. v6}, Lcom/android/internal/telephony/metrics/DataCallSessionStats;->onSetupDataCallResponse(Landroid/telephony/data/DataCallResponse;IIII)V

    return-void
.end method

.method private blacklist setupData()V
    .registers 20

    move-object/from16 v0, p0

    .line 1544
    iget-object v1, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mgetDataNetworkType(Lcom/android/internal/telephony/data/DataNetwork;)I

    move-result v1

    .line 1546
    iget-object v2, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataNetwork;->getNetworkRegistrationInfo()Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v2

    if-eqz v2, :cond_15

    .line 1548
    invoke-virtual {v2}, Landroid/telephony/NetworkRegistrationInfo;->getNetworkRegistrationState()I

    move-result v2

    goto :goto_16

    :cond_15
    const/4 v2, 0x4

    .line 1549
    :goto_16
    iput v2, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->mRegStateWhenSetup:I

    .line 1553
    iget-object v2, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v2, v2, Lcom/android/internal/telephony/data/DataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v2}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getDataRoamingFromRegistration()Z

    move-result v2

    .line 1558
    iget-object v3, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v3, v3, Lcom/android/internal/telephony/data/DataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-interface {v3}, Lcom/android/internal/telephony/PhoneInternalInterface;->getDataRoamingEnabled()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_42

    if-eqz v2, :cond_40

    iget-object v3, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v3, v3, Lcom/android/internal/telephony/data/DataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1559
    invoke-interface {v3}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v3

    if-nez v3, :cond_40

    goto :goto_42

    :cond_40
    const/4 v14, 0x0

    goto :goto_43

    :cond_42
    :goto_42
    move v14, v4

    .line 1562
    :goto_43
    iget-object v3, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v3, v3, Lcom/android/internal/telephony/data/DataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v3}, Landroid/telephony/data/DataProfile;->getTrafficDescriptor()Landroid/telephony/data/TrafficDescriptor;

    move-result-object v12

    if-eqz v12, :cond_6a

    .line 1564
    invoke-virtual {v12}, Landroid/telephony/data/TrafficDescriptor;->getDataNetworkName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6a

    .line 1567
    invoke-virtual {v12}, Landroid/telephony/data/TrafficDescriptor;->getDataNetworkName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_68

    .line 1568
    invoke-virtual {v12}, Landroid/telephony/data/TrafficDescriptor;->getOsAppId()[B

    move-result-object v3

    if-nez v3, :cond_68

    goto :goto_6a

    :cond_68
    const/4 v11, 0x0

    goto :goto_6b

    :cond_6a
    :goto_6a
    move v11, v4

    .line 1570
    :goto_6b
    invoke-static {v1}, Lcom/android/internal/telephony/data/DataUtils;->networkTypeToAccessNetworkType(I)I

    move-result v16

    .line 1572
    iget-object v3, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v4, v3, Lcom/android/internal/telephony/data/DataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/data/DataNetwork;->mtkReplaceDataProfileIfNeeded(Landroid/telephony/data/DataProfile;)Landroid/telephony/data/DataProfile;

    move-result-object v5

    .line 1574
    iget-object v3, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v3}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmDataServiceManagers(Lcom/android/internal/telephony/data/DataNetwork;)Landroid/util/SparseArray;

    move-result-object v3

    iget-object v4, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget v4, v4, Lcom/android/internal/telephony/data/DataNetwork;->mTransport:I

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/data/DataServiceManager;

    iget-object v4, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v4}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmPduSessionId(Lcom/android/internal/telephony/data/DataNetwork;)I

    move-result v10

    iget-object v4, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    const/4 v6, 0x6

    .line 1578
    invoke-virtual {v4, v6}, Lcom/android/internal/telephony/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v17

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v13, 0x0

    move/from16 v4, v16

    move v6, v2

    move v7, v14

    move/from16 v18, v11

    move-object v11, v13

    move/from16 v13, v18

    move v15, v14

    move-object/from16 v14, v17

    .line 1575
    invoke-virtual/range {v3 .. v14}, Lcom/android/internal/telephony/data/DataServiceManager;->setupDataCall(ILandroid/telephony/data/DataProfile;ZZILandroid/net/LinkProperties;ILandroid/telephony/data/NetworkSliceInfo;Landroid/telephony/data/TrafficDescriptor;ZLandroid/os/Message;)V

    .line 1580
    iget-object v3, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v3, v3, Lcom/android/internal/telephony/data/DataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v3}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v3

    if-eqz v3, :cond_bd

    .line 1581
    iget-object v3, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v3, v3, Lcom/android/internal/telephony/data/DataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v3}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/data/ApnSetting;->getApnTypeBitmask()I

    move-result v3

    goto :goto_be

    :cond_bd
    const/4 v3, 0x0

    .line 1582
    :goto_be
    iget-object v4, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v5, v4, Lcom/android/internal/telephony/data/DataNetwork;->mDataCallSessionStats:Lcom/android/internal/telephony/metrics/DataCallSessionStats;

    invoke-virtual {v4}, Lcom/android/internal/telephony/data/DataNetwork;->isSatellite()Z

    move-result v4

    invoke-virtual {v5, v3, v4}, Lcom/android/internal/telephony/metrics/DataCallSessionStats;->onSetupDataCall(IZ)V

    .line 1584
    iget-object v3, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setupData: accessNetwork="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1585
    invoke-static/range {v16 .. v16}, Landroid/telephony/AccessNetworkConstants$AccessNetworkType;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v5, v5, Lcom/android/internal/telephony/data/DataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", isModemRoaming="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", allowRoaming="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", PDU session id="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmPduSessionId(Lcom/android/internal/telephony/data/DataNetwork;)I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", matchAllRuleAllowed="

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v15, v18

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1584
    invoke-virtual {v3, v2}, Lcom/android/internal/telephony/data/DataNetwork;->logl(Ljava/lang/String;)V

    .line 1589
    invoke-static {}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->getInstance()Lcom/android/internal/telephony/metrics/TelephonyMetrics;

    move-result-object v4

    iget-object v2, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v2, v2, Lcom/android/internal/telephony/data/DataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v5

    .line 1590
    invoke-static {v1}, Landroid/telephony/ServiceState;->networkTypeToRilRadioTechnology(I)I

    move-result v6

    iget-object v1, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v1, v1, Lcom/android/internal/telephony/data/DataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    .line 1591
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile;->getProfileId()I

    move-result v7

    iget-object v1, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v1, v1, Lcom/android/internal/telephony/data/DataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {v1}, Landroid/telephony/data/DataProfile;->getApn()Ljava/lang/String;

    move-result-object v8

    iget-object v0, v0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v0, v0, Lcom/android/internal/telephony/data/DataNetwork;->mDataProfile:Landroid/telephony/data/DataProfile;

    .line 1592
    invoke-virtual {v0}, Landroid/telephony/data/DataProfile;->getProtocolType()I

    move-result v9

    .line 1589
    invoke-virtual/range {v4 .. v9}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->writeSetupDataCall(IIILjava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public blacklist enter()V
    .registers 5

    .line 1455
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v1, v0, Lcom/android/internal/telephony/data/DataNetwork;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 1456
    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalyNetworkConnectingTimeoutMs()I

    move-result v1

    int-to-long v1, v1

    const/16 v3, 0x14

    .line 1455
    invoke-virtual {v0, v3, v1, v2}, Lcom/android/internal/telephony/StateMachine;->sendMessageDelayed(IJ)V

    .line 1457
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mcreateNetworkAgent(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/TelephonyNetworkAgent;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmNetworkAgent(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/TelephonyNetworkAgent;)V

    .line 1458
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmNetworkAgent(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/TelephonyNetworkAgent;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/TelephonyNetworkAgent;->getId()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmInitialNetworkAgentId(Lcom/android/internal/telephony/data/DataNetwork;I)V

    .line 1459
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DN-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmInitialNetworkAgentId(Lcom/android/internal/telephony/data/DataNetwork;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1460
    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget v2, v2, Lcom/android/internal/telephony/data/DataNetwork;->mTransport:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_48

    const-string v2, "C"

    goto :goto_4a

    :cond_48
    const-string v2, "I"

    :goto_4a
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/internal/telephony/data/DataNetwork;->mLogTag:Ljava/lang/String;

    .line 1464
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v1, v0, Lcom/android/internal/telephony/data/DataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getCarrierPrivilegesTracker()Lcom/android/internal/telephony/CarrierPrivilegesTracker;

    move-result-object v1

    .line 1465
    invoke-virtual {v1}, Lcom/android/internal/telephony/CarrierPrivilegesTracker;->getCarrierServicePackageUid()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmCarrierServicePackageUid(Lcom/android/internal/telephony/data/DataNetwork;I)V

    .line 1467
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetwork;->notifyPreciseDataConnectionState()V

    .line 1468
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget v1, v0, Lcom/android/internal/telephony/data/DataNetwork;->mTransport:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_72

    .line 1470
    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mallocatePduSessionId(Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void

    .line 1474
    :cond_72
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->setupData()V

    return-void
.end method

.method public blacklist exit()V
    .registers 2

    .line 1479
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    const/16 v0, 0x14

    # invokes: Lcom/android/internal/telephony/StateMachine;->removeMessages(I)V
    invoke-static {p0, v0}, Lcom/android/internal/telephony/data/DataNetwork;->access$100(Lcom/android/internal/telephony/data/DataNetwork;I)V

    return-void
.end method

.method public blacklist processMessage(Landroid/os/Message;)Z
    .registers 9

    .line 1484
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "event="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-static {v2}, Lcom/android/internal/telephony/data/DataNetwork;->eventToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->logv(Ljava/lang/String;)V

    .line 1485
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x5

    const v2, 0x1000b

    const-wide/16 v3, -0x1

    if-eq v0, v1, :cond_b5

    const/4 v1, 0x6

    if-eq v0, v1, :cond_a2

    const/4 v1, 0x7

    if-eq v0, v1, :cond_7f

    const/16 v1, 0x19

    if-eq v0, v1, :cond_7f

    packed-switch v0, :pswitch_data_12e

    const/4 p0, 0x0

    return p0

    .line 1520
    :pswitch_35
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Data network stuck in connecting state for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object v5, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v5, v5, Lcom/android/internal/telephony/data/DataNetwork;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 1522
    invoke-virtual {v5}, Lcom/android/internal/telephony/data/DataConfigManager;->getAnomalyNetworkConnectingTimeoutMs()I

    move-result v5

    int-to-long v5, v5

    .line 1521
    invoke-virtual {v1, v5, v6}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " seconds."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "58c56403-7ea7-4e56-a0c7-e467114d09b8"

    .line 1520
    invoke-static {p1, v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mreportAnomaly(Lcom/android/internal/telephony/data/DataNetwork;Ljava/lang/String;Ljava/lang/String;)V

    .line 1526
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1, v3, v4}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmRetryDelayMillis(Lcom/android/internal/telephony/data/DataNetwork;J)V

    .line 1527
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1, v2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmFailCause(Lcom/android/internal/telephony/data/DataNetwork;I)V

    .line 1528
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmDisconnectedState(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataNetwork$DisconnectedState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    goto/16 :goto_12c

    .line 1531
    :pswitch_76
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 1532
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->onDeactivateResponse(I)V

    goto/16 :goto_12c

    .line 1516
    :cond_7f
    :pswitch_7f
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Defer message "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-static {v2}, Lcom/android/internal/telephony/data/DataNetwork;->eventToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->log(Ljava/lang/String;)V

    .line 1517
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->deferMessage(Landroid/os/Message;)V

    goto/16 :goto_12c

    .line 1507
    :cond_a2
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 1509
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "data_call_response"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/telephony/data/DataCallResponse;

    .line 1510
    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->onSetupResponse(ILandroid/telephony/data/DataCallResponse;)V

    goto/16 :goto_12c

    .line 1487
    :cond_b5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1488
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_e7

    .line 1489
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmPduSessionId(Lcom/android/internal/telephony/data/DataNetwork;I)V

    .line 1490
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Set PDU session id to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmPduSessionId(Lcom/android/internal/telephony/data/DataNetwork;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataNetwork;->log(Ljava/lang/String;)V

    goto :goto_ff

    .line 1492
    :cond_e7
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to allocate PDU session id. e="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->loge(Ljava/lang/String;)V

    .line 1495
    :goto_ff
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object p1, p1, Lcom/android/internal/telephony/data/DataNetwork;->mAttachedNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_10d

    .line 1496
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->setupData()V

    goto :goto_12c

    .line 1498
    :cond_10d
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1, v3, v4}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmRetryDelayMillis(Lcom/android/internal/telephony/data/DataNetwork;J)V

    .line 1499
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmFlags(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/flags/FeatureFlags;

    move-result-object p1

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->keepEmptyRequestsNetwork()Z

    move-result p1

    if-nez p1, :cond_123

    .line 1501
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1, v2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmFailCause(Lcom/android/internal/telephony/data/DataNetwork;I)V

    .line 1503
    :cond_123
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectingState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmDisconnectedState(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataNetwork$DisconnectedState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    :goto_12c
    const/4 p0, 0x1

    return p0

    :pswitch_data_12e
    .packed-switch 0x13
        :pswitch_76
        :pswitch_35
        :pswitch_7f
    .end packed-switch
.end method
