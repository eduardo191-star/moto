.class Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;
.super Ljava/lang/Object;
.source "VcnManagementService.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionTrackerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/VcnManagementService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VcnSubscriptionTrackerCallback"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;


# direct methods
.method public static synthetic $r8$lambda$I1f_9QY0_YDELMJGksjhgW5a0YU(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/Vcn;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->lambda$onNewSnapshot$0(Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/Vcn;)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;)V
    .registers 2

    .line 576
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/VcnManagementService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;)V

    return-void
.end method

.method private synthetic lambda$onNewSnapshot$0(Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/Vcn;)V
    .registers 5

    .line 638
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmLock(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 643
    :try_start_7
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmVcns(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p2, :cond_21

    .line 644
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {p2, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mstopVcnLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;)V

    .line 648
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mnotifyAllPermissionedStatusCallbacksLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;I)V

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_23

    .line 651
    :cond_21
    :goto_21
    monitor-exit v0

    return-void

    :goto_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_7 .. :try_end_24} :catchall_1f

    throw p0
.end method


# virtual methods
.method public onNewSnapshot(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V
    .registers 13

    .line 586
    const-string v0, "new snapshot: "

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmLock(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 587
    :try_start_9
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/VcnManagementService;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-result-object v2

    .line 588
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v3, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fputmLastSnapshot(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V

    .line 589
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/VcnManagementService;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/VcnManagementService;Ljava/lang/String;)V

    .line 592
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmConfigs(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_39
    :goto_39
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_92

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 593
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/ParcelUuid;

    .line 597
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/vcn/VcnConfig;

    invoke-virtual {v5}, Landroid/net/vcn/VcnConfig;->getProvisioningPackageName()Ljava/lang/String;

    move-result-object v5

    .line 596
    invoke-virtual {p1, v4, v5}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->packageHasPermissionsForSubscriptionGroup(Landroid/os/ParcelUuid;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_39

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    .line 598
    invoke-static {v5, v4, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$misActiveSubGroup(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Z

    move-result v5

    if-eqz v5, :cond_39

    .line 599
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmVcns(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7e

    .line 600
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/vcn/VcnConfig;

    invoke-static {v5, v4, v3}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mstartVcnLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/vcn/VcnConfig;)V

    goto :goto_7e

    :catchall_7b
    move-exception p0

    goto/16 :goto_151

    .line 604
    :cond_7e
    :goto_7e
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v3}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/VcnManagementService;)Landroid/os/Handler;

    move-result-object v3

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmVcns(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    goto :goto_39

    .line 611
    :cond_92
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmVcns(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    move v4, v3

    :goto_a2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_12c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 612
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/os/ParcelUuid;

    .line 613
    iget-object v8, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v8}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmConfigs(Landroid/net/connectivity/com/android/server/VcnManagementService;)Ljava/util/Map;

    move-result-object v8

    invoke-interface {v8, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/vcn/VcnConfig;

    .line 615
    iget-object v9, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v9, v7, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$misActiveSubGroup(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Z

    move-result v9

    .line 617
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getActiveDataSubscriptionId()I

    move-result v10

    invoke-static {v10}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v10

    if-eqz v10, :cond_db

    iget-object v10, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    .line 618
    invoke-static {v10, v7, p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$misActiveSubGroup(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Z

    move-result v10

    if-nez v10, :cond_db

    move v10, v6

    goto :goto_dc

    :cond_db
    move v10, v3

    :goto_dc
    if-eqz v8, :cond_10f

    .line 623
    invoke-virtual {v8}, Landroid/net/vcn/VcnConfig;->getProvisioningPackageName()Ljava/lang/String;

    move-result-object v8

    .line 622
    invoke-virtual {p1, v7, v8}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->packageHasPermissionsForSubscriptionGroup(Landroid/os/ParcelUuid;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_10f

    if-nez v9, :cond_eb

    goto :goto_10f

    .line 655
    :cond_eb
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/server/vcn/Vcn;

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v8}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/VcnManagementService;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/net/connectivity/com/android/server/vcn/Vcn;->updateSubscriptionSnapshot(Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)V

    .line 658
    invoke-virtual {v2, v7}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getCarrierConfigForSubGrp(Landroid/os/ParcelUuid;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    move-result-object v5

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v8}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/VcnManagementService;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-result-object v8

    .line 659
    invoke-virtual {v8, v7}, Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;->getCarrierConfigForSubGrp(Landroid/os/ParcelUuid;)Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;

    move-result-object v7

    .line 657
    invoke-static {v5, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    xor-int/2addr v5, v6

    or-int/2addr v4, v5

    goto :goto_a2

    .line 626
    :cond_10f
    :goto_10f
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/server/vcn/Vcn;

    if-eqz v10, :cond_11a

    const-wide/16 v8, 0x0

    goto :goto_11c

    .line 636
    :cond_11a
    sget-wide v8, Landroid/net/connectivity/com/android/server/VcnManagementService;->CARRIER_PRIVILEGES_LOST_TEARDOWN_DELAY_MS:J

    .line 637
    :goto_11c
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v6}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/VcnManagementService;)Landroid/os/Handler;

    move-result-object v6

    new-instance v10, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback$$ExternalSyntheticLambda0;

    invoke-direct {v10, p0, v7, v5}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/Vcn;)V

    invoke-virtual {v6, v10, v5, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    goto/16 :goto_a2

    .line 663
    :cond_12c
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    .line 664
    invoke-static {p1, v2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mgetSubGroupToSubIdMappings(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Ljava/util/Map;

    move-result-object p1

    .line 665
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$fgetmLastSnapshot(Landroid/net/connectivity/com/android/server/VcnManagementService;)Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;

    move-result-object v2

    .line 666
    invoke-static {v0, v2}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mgetSubGroupToSubIdMappings(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;)Ljava/util/Map;

    move-result-object v0

    .line 667
    invoke-interface {v0, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_148

    .line 668
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mgarbageCollectAndWriteVcnConfigsLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;)V

    move v4, v6

    :cond_148
    if-eqz v4, :cond_14f

    .line 673
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnSubscriptionTrackerCallback;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$mnotifyAllPolicyListenersLocked(Landroid/net/connectivity/com/android/server/VcnManagementService;)V

    .line 675
    :cond_14f
    monitor-exit v1

    return-void

    :goto_151
    monitor-exit v1
    :try_end_152
    .catchall {:try_start_9 .. :try_end_152} :catchall_7b

    throw p0
.end method
