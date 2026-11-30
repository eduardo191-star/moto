.class Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "UnderlyingNetworkController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "UnderlyingNetworkListener"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V
    .registers 2

    .line 567
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    const/4 p1, 0x1

    .line 568
    invoke-direct {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>(I)V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .registers 12

    .line 573
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmUnderlyingNetworkRecords(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;

    move-result-object v2

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmVcnContext(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/connectivity/com/android/server/vcn/VcnContext;

    move-result-object v3

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/vcn/VcnGatewayConnectionConfig;

    move-result-object v1

    .line 578
    invoke-virtual {v1}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getVcnUnderlyingNetworkPriorities()Ljava/util/List;

    move-result-object v5

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmSubscriptionGroup(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/os/ParcelUuid;

    move-result-object v6

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-result-object v7

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmCarrierConfig(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    move-result-object v8

    new-instance v9, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkEvaluatorCallbackImpl;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-direct {v9, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$NetworkEvaluatorCallbackImpl;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    move-object v4, p1

    .line 575
    invoke-virtual/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;->newUnderlyingNetworkEvaluator(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    move-result-object p0

    .line 573
    invoke-interface {v0, v4, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onBlockedStatusChanged(Landroid/net/Network;Z)V
    .registers 10

    .line 637
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmUnderlyingNetworkRecords(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    .line 643
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    if-nez v1, :cond_23

    .line 639
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Got blocked status change for unknown key: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;Ljava/lang/String;)V

    return-void

    .line 643
    :cond_23
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/vcn/VcnGatewayConnectionConfig;

    move-result-object p1

    .line 645
    invoke-virtual {p1}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getVcnUnderlyingNetworkPriorities()Ljava/util/List;

    move-result-object v3

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmSubscriptionGroup(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/os/ParcelUuid;

    move-result-object v4

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-result-object v5

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmCarrierConfig(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    move-result-object v6

    move v2, p2

    .line 643
    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->setIsBlocked(ZLjava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    .line 650
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->isValid()Z

    move-result p1

    if-eqz p1, :cond_4c

    .line 651
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$mreevaluateNetworks(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    :cond_4c
    return-void
.end method

.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .registers 10

    .line 596
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmUnderlyingNetworkRecords(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    .line 602
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    if-nez v1, :cond_23

    .line 598
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Got capabilities change for unknown key: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;Ljava/lang/String;)V

    return-void

    .line 602
    :cond_23
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/vcn/VcnGatewayConnectionConfig;

    move-result-object p1

    .line 604
    invoke-virtual {p1}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getVcnUnderlyingNetworkPriorities()Ljava/util/List;

    move-result-object v3

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmSubscriptionGroup(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/os/ParcelUuid;

    move-result-object v4

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-result-object v5

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmCarrierConfig(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    move-result-object v6

    move-object v2, p2

    .line 602
    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->setNetworkCapabilities(Landroid/net/NetworkCapabilities;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    .line 609
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->isValid()Z

    move-result p1

    if-eqz p1, :cond_4c

    .line 610
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$mreevaluateNetworks(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    :cond_4c
    return-void
.end method

.method public onLinkPropertiesChanged(Landroid/net/Network;Landroid/net/LinkProperties;)V
    .registers 10

    .line 617
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmUnderlyingNetworkRecords(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    .line 623
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    if-nez v1, :cond_23

    .line 619
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Got link properties change for unknown key: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;Ljava/lang/String;)V

    return-void

    .line 623
    :cond_23
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/vcn/VcnGatewayConnectionConfig;

    move-result-object p1

    .line 625
    invoke-virtual {p1}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getVcnUnderlyingNetworkPriorities()Ljava/util/List;

    move-result-object v3

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmSubscriptionGroup(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/os/ParcelUuid;

    move-result-object v4

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-result-object v5

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmCarrierConfig(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    move-result-object v6

    move-object v2, p2

    .line 623
    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->setLinkProperties(Landroid/net/LinkProperties;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;)V

    .line 630
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->isValid()Z

    move-result p1

    if-eqz p1, :cond_4c

    .line 631
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$mreevaluateNetworks(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    :cond_4c
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 3

    .line 587
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmUnderlyingNetworkRecords(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;->close()V

    .line 588
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$fgetmUnderlyingNetworkRecords(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$UnderlyingNetworkListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$mreevaluateNetworks(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    return-void
.end method
