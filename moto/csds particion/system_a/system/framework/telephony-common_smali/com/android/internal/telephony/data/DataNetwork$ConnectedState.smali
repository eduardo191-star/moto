.class public Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;
.super Lcom/android/internal/telephony/State;
.source "DataNetwork.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/data/DataNetwork;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ConnectedState"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/data/DataNetwork;


# direct methods
.method public static synthetic blacklist $r8$lambda$4I70rOFKKI_dS2_2bIUvPmhkhpQ(Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->lambda$enter$1()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$MQlAIh1rTiGPRJQdhyDN1GaEem0(Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->lambda$enter$3()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Xt62q4IVY9fMrDY4Ohgu549XhLk(Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->lambda$enter$0()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$abOVdjNfjQAA7b_VLSoUSdAWFzI(Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;Ljava/lang/Integer;Landroid/telephony/PcoData;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->lambda$enter$2(Ljava/lang/Integer;Landroid/telephony/PcoData;)V

    return-void
.end method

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

    .line 1677
    iput-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-direct {p0}, Lcom/android/internal/telephony/State;-><init>()V

    return-void
.end method

.method private synthetic blacklist lambda$enter$0()V
    .registers 2

    .line 1688
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork;->mDataNetworkCallback:Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;->onConnected(Lcom/android/internal/telephony/data/DataNetwork;)V

    return-void
.end method

.method private synthetic blacklist lambda$enter$1()V
    .registers 4

    .line 1702
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    const-string v1, "VCN policy changed."

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->log(Ljava/lang/String;)V

    .line 1703
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmVcnManager(Lcom/android/internal/telephony/data/DataNetwork;)Landroid/net/vcn/VcnManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v2, v1, Lcom/android/internal/telephony/data/DataNetwork;->mNetworkCapabilities:Landroid/net/NetworkCapabilities;

    invoke-static {v1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmLinkProperties(Lcom/android/internal/telephony/data/DataNetwork;)Landroid/net/LinkProperties;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/net/vcn/VcnManager;->applyVcnNetworkPolicy(Landroid/net/NetworkCapabilities;Landroid/net/LinkProperties;)Landroid/net/vcn/VcnNetworkPolicyResult;

    move-result-object v0

    .line 1704
    invoke-virtual {v0}, Landroid/net/vcn/VcnNetworkPolicyResult;->isTeardownRequested()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 1705
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    const/16 v0, 0xf

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetwork;->tearDown(I)V

    goto :goto_2c

    .line 1707
    :cond_27
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mupdateNetworkCapabilities(Lcom/android/internal/telephony/data/DataNetwork;)V

    :goto_2c
    return-void
.end method

.method private synthetic blacklist lambda$enter$2(Ljava/lang/Integer;Landroid/telephony/PcoData;)V
    .registers 3

    .line 1717
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p0, p2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$monPcoDataChanged(Lcom/android/internal/telephony/data/DataNetwork;Landroid/telephony/PcoData;)V

    return-void
.end method

.method private synthetic blacklist lambda$enter$3()V
    .registers 3

    .line 1720
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork;->mDataNetworkCallback:Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmLinkStatus(Lcom/android/internal/telephony/data/DataNetwork;)I

    move-result v1

    invoke-virtual {v0, p0, v1}, Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;->onLinkStatusChanged(Lcom/android/internal/telephony/data/DataNetwork;I)V

    return-void
.end method


# virtual methods
.method public blacklist enter()V
    .registers 8

    .line 1682
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmEverConnected(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_a1

    .line 1684
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    const-string v2, "network connected."

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataNetwork;->log(Ljava/lang/String;)V

    .line 1685
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmEverConnected(Lcom/android/internal/telephony/data/DataNetwork;Z)V

    .line 1686
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmNetworkAgent(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/TelephonyNetworkAgent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/NetworkAgent;->markConnected()V

    .line 1687
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v0, v0, Lcom/android/internal/telephony/data/DataNetwork;->mDataNetworkCallback:Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;)V

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    .line 1690
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v2, Lcom/android/internal/telephony/data/QosCallbackTracker;

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v3}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmNetworkAgent(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/TelephonyNetworkAgent;

    move-result-object v3

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v4, v4, Lcom/android/internal/telephony/data/DataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {v2, v3, v4}, Lcom/android/internal/telephony/data/QosCallbackTracker;-><init>(Lcom/android/internal/telephony/data/TelephonyNetworkAgent;Lcom/android/internal/telephony/Phone;)V

    invoke-static {v0, v2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmQosCallbackTracker(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/QosCallbackTracker;)V

    .line 1691
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmQosCallbackTracker(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/QosCallbackTracker;

    move-result-object v0

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmQosBearerSessions(Lcom/android/internal/telephony/data/DataNetwork;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/QosCallbackTracker;->updateSessions(Ljava/util/List;)V

    .line 1692
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v2, Lcom/android/internal/telephony/data/KeepaliveTracker;

    iget-object v3, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v4, v3, Lcom/android/internal/telephony/data/DataNetwork;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1693
    invoke-virtual {v3}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    iget-object v5, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v5}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmNetworkAgent(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/TelephonyNetworkAgent;

    move-result-object v6

    invoke-direct {v2, v4, v3, v5, v6}, Lcom/android/internal/telephony/data/KeepaliveTracker;-><init>(Lcom/android/internal/telephony/Phone;Landroid/os/Looper;Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/TelephonyNetworkAgent;)V

    invoke-static {v0, v2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmKeepaliveTracker(Lcom/android/internal/telephony/data/DataNetwork;Lcom/android/internal/telephony/data/KeepaliveTracker;)V

    .line 1694
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget v2, v0, Lcom/android/internal/telephony/data/DataNetwork;->mTransport:I

    if-ne v2, v1, :cond_72

    .line 1695
    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mregisterForWwanEvents(Lcom/android/internal/telephony/data/DataNetwork;)V

    .line 1700
    :cond_72
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmVcnManager(Lcom/android/internal/telephony/data/DataNetwork;)Landroid/net/vcn/VcnManager;

    move-result-object v0

    if-eqz v0, :cond_a1

    .line 1701
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;)V

    invoke-static {v0, v2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fputmVcnPolicyChangeListener(Lcom/android/internal/telephony/data/DataNetwork;Landroid/net/vcn/VcnManager$VcnNetworkPolicyChangeListener;)V

    .line 1710
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmVcnManager(Lcom/android/internal/telephony/data/DataNetwork;)Landroid/net/vcn/VcnManager;

    move-result-object v0

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    .line 1711
    invoke-virtual {v2}, Lcom/android/internal/telephony/StateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v2}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmVcnPolicyChangeListener(Lcom/android/internal/telephony/data/DataNetwork;)Landroid/net/vcn/VcnManager$VcnNetworkPolicyChangeListener;

    move-result-object v2

    .line 1710
    invoke-virtual {v0, v3, v2}, Landroid/net/vcn/VcnManager;->addVcnNetworkPolicyChangeListener(Ljava/util/concurrent/Executor;Landroid/net/vcn/VcnManager$VcnNetworkPolicyChangeListener;)V

    .line 1716
    :cond_a1
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmPcoData(Lcom/android/internal/telephony/data/DataNetwork;)Ljava/util/Map;

    move-result-object v0

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v3, v2, Lcom/android/internal/telephony/data/DataNetwork;->mCid:Landroid/util/SparseIntArray;

    iget v2, v2, Lcom/android/internal/telephony/data/DataNetwork;->mTransport:I

    invoke-virtual {v3, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;)V

    .line 1717
    invoke-interface {v0, v2}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 1719
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v0, v0, Lcom/android/internal/telephony/data/DataNetwork;->mDataNetworkCallback:Lcom/android/internal/telephony/data/DataNetwork$DataNetworkCallback;

    new-instance v2, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;)V

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataCallback;->invokeFromExecutor(Ljava/lang/Runnable;)V

    .line 1721
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetwork;->notifyPreciseDataConnectionState()V

    .line 1722
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/DataNetwork;->updateSuspendState()V

    .line 1725
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/DataNetwork;->enableVolteIotFirewall(Z)V

    return-void
.end method

.method public blacklist exit()V
    .registers 2

    .line 1732
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetwork;->enableVolteIotFirewall(Z)V

    return-void
.end method

.method public blacklist processMessage(Landroid/os/Message;)Z
    .registers 9

    .line 1738
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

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

    .line 1739
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/4 v2, 0x7

    if-eq v0, v2, :cond_12e

    const/16 v3, 0x10

    if-eq v0, v3, :cond_128

    const/16 v3, 0x13

    if-eq v0, v3, :cond_120

    const/16 v3, 0x1c

    if-eq v0, v3, :cond_116

    packed-switch v0, :pswitch_data_154

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_15e

    .line 1810
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/DataNetwork;->handleEventsOfConnectedState(I)Z

    move-result p0

    if-eqz p0, :cond_3e

    return v1

    :cond_3e
    return v3

    .line 1771
    :pswitch_3f
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Notifying source transport "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget v4, v4, Lcom/android/internal/telephony/data/DataNetwork;->mTransport:I

    .line 1772
    invoke-static {v4}, Landroid/telephony/AccessNetworkConstants;->transportTypeToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " that handover is about to start."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1771
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/data/DataNetwork;->log(Ljava/lang/String;)V

    .line 1774
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmDataServiceManagers(Lcom/android/internal/telephony/data/DataNetwork;)Landroid/util/SparseArray;

    move-result-object v0

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget v2, v2, Lcom/android/internal/telephony/data/DataNetwork;->mTransport:I

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/data/DataServiceManager;

    iget-object v2, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object v4, v2, Lcom/android/internal/telephony/data/DataNetwork;->mCid:Landroid/util/SparseIntArray;

    iget v2, v2, Lcom/android/internal/telephony/data/DataNetwork;->mTransport:I

    invoke-virtual {v4, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    iget-object v4, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget v5, p1, Landroid/os/Message;->arg2:I

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 v6, 0x1a

    .line 1775
    invoke-virtual {v4, v6, v3, v5, p1}, Lcom/android/internal/telephony/StateMachine;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 1774
    invoke-virtual {v0, v2, p1}, Lcom/android/internal/telephony/data/DataServiceManager;->startHandover(ILandroid/os/Message;)V

    .line 1779
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmHandoverState(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataNetwork$HandoverState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    goto/16 :goto_152

    .line 1795
    :pswitch_96
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/DataNetwork;->updateSuspendState()V

    .line 1796
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mupdateNetworkCapabilities(Lcom/android/internal/telephony/data/DataNetwork;)V

    goto/16 :goto_152

    .line 1789
    :pswitch_a2
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmDisconnectingState(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataNetwork$DisconnectingState;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    .line 1790
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget v0, p1, Landroid/os/Message;->arg1:I

    iget p1, p1, Landroid/os/Message;->arg2:I

    int-to-long v3, p1

    invoke-virtual {p0, v2, v0, v3, v4}, Lcom/android/internal/telephony/StateMachine;->sendMessageDelayed(IIJ)V

    goto/16 :goto_152

    .line 1763
    :pswitch_b7
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$monDisplayInfoChanged(Lcom/android/internal/telephony/data/DataNetwork;)V

    goto/16 :goto_152

    .line 1803
    :pswitch_be
    iget-object p1, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cancel handover no response within "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    .line 1805
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataConfigManager;->getNetworkHandoverTimeoutMs()I

    move-result p0

    int-to-long v3, p0

    .line 1804
    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " seconds."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ad320988-0601-4955-836a-e6b67289c294"

    .line 1803
    invoke-static {p1, p0, v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mreportAnomaly(Lcom/android/internal/telephony/data/DataNetwork;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_152

    .line 1754
    :pswitch_eb
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 1755
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-eqz v0, :cond_10c

    .line 1756
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "EVENT_BANDWIDTH_ESTIMATE_FROM_MODEM_CHANGED: error ignoring, e="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->log(Ljava/lang/String;)V

    goto :goto_152

    .line 1760
    :cond_10c
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$monBandwidthUpdatedFromModem(Lcom/android/internal/telephony/data/DataNetwork;Ljava/util/List;)V

    goto :goto_152

    .line 1800
    :cond_116
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/function/Consumer;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mhandleDataNetworkValidationRequest(Lcom/android/internal/telephony/data/DataNetwork;Ljava/util/function/Consumer;)V

    goto :goto_152

    .line 1785
    :cond_120
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 1786
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->onDeactivateResponse(I)V

    goto :goto_152

    .line 1782
    :cond_128
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$mupdateMeteredAndCongested(Lcom/android/internal/telephony/data/DataNetwork;)V

    goto :goto_152

    .line 1741
    :cond_12e
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    iget-boolean v3, v0, Lcom/android/internal/telephony/data/DataNetwork;->mInvokedDataDeactivation:Z

    if-eqz v3, :cond_13a

    .line 1742
    const-string p0, "Ignore tear down request because network is being torn down."

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/data/DataNetwork;->log(Ljava/lang/String;)V

    goto :goto_152

    .line 1746
    :cond_13a
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 1748
    # invokes: Lcom/android/internal/telephony/StateMachine;->removeMessages(I)V
    invoke-static {v0, v2}, Lcom/android/internal/telephony/data/DataNetwork;->access$200(Lcom/android/internal/telephony/data/DataNetwork;I)V

    .line 1749
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    # invokes: Lcom/android/internal/telephony/StateMachine;->removeDeferredMessages(I)V
    invoke-static {v0, v2}, Lcom/android/internal/telephony/data/DataNetwork;->access$300(Lcom/android/internal/telephony/data/DataNetwork;I)V

    .line 1750
    iget-object v0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {v0}, Lcom/android/internal/telephony/data/DataNetwork;->-$$Nest$fgetmDisconnectingState(Lcom/android/internal/telephony/data/DataNetwork;)Lcom/android/internal/telephony/data/DataNetwork$DisconnectingState;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    .line 1751
    iget-object p0, p0, Lcom/android/internal/telephony/data/DataNetwork$ConnectedState;->this$0:Lcom/android/internal/telephony/data/DataNetwork;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/DataNetwork;->onTearDown(I)V

    :goto_152
    return v1

    nop

    :pswitch_data_154
    .packed-switch 0xb
        :pswitch_eb
        :pswitch_be
        :pswitch_b7
    .end packed-switch

    :pswitch_data_15e
    .packed-switch 0x15
        :pswitch_a2
        :pswitch_96
        :pswitch_96
        :pswitch_96
        :pswitch_3f
    .end packed-switch
.end method
