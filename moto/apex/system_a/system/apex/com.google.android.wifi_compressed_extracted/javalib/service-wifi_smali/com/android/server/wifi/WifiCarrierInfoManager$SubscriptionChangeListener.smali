.class Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "WifiCarrierInfoManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;)V
    .registers 2

    .line 534
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiCarrierInfoManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;)V

    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .registers 6

    .line 538
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmSubscriptionManager(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/telephony/SubscriptionManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/SubscriptionManager;->getCompleteActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fputmActiveSubInfos(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/util/List;)V

    .line 539
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmImsMmTelManagerMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 540
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmActiveSubInfos(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mupdateSubIdsInNetworkFactoryFilters(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/util/List;)V

    .line 541
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmSubIdToSimInfoSparseArray(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 542
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmSubscriptionGroupMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 543
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmVerboseLogEnabled(Lcom/android/server/wifi/WifiCarrierInfoManager;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 544
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "active subscription changes: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmActiveSubInfos(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiCarrierInfoManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    :cond_52
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_a3

    const/4 v0, 0x0

    .line 547
    :goto_59
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmTelephonyManager(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v1

    if-ge v0, v1, :cond_a3

    .line 549
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmCarrierPrivilegedPackagesBySimSlot(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->contains(I)Z

    move-result v1

    if-nez v1, :cond_a0

    .line 550
    new-instance v1, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierPrivilegeCallback;

    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-direct {v1, v2, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierPrivilegeCallback;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;I)V

    .line 552
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmTelephonyManager(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/telephony/TelephonyManager;

    move-result-object v2

    new-instance v3, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    iget-object v4, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v4}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/os/Handler;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    invoke-virtual {v2, v0, v3, v1}, Landroid/telephony/TelephonyManager;->registerCarrierPrivilegesCallback(ILjava/util/concurrent/Executor;Landroid/telephony/TelephonyManager$CarrierPrivilegesCallback;)V

    .line 554
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmCarrierPrivilegedPackagesBySimSlot(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseArray;

    move-result-object v2

    .line 555
    sget-object v3, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 554
    invoke-virtual {v2, v0, v3}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 556
    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SubscriptionChangeListener;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmCarrierPrivilegeCallbacks(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a0
    add-int/lit8 v0, v0, 0x1

    goto :goto_59

    :cond_a3
    return-void
.end method
