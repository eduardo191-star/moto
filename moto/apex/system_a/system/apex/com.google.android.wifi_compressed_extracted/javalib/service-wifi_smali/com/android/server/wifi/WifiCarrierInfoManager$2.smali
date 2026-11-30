.class Lcom/android/server/wifi/WifiCarrierInfoManager$2;
.super Landroid/content/BroadcastReceiver;
.source "WifiCarrierInfoManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;


# direct methods
.method public static synthetic $r8$lambda$-e5Q3gttLi-KLzTW68J0peJF-Tw(Lcom/android/server/wifi/WifiCarrierInfoManager$2;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->lambda$onReceive$1(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$fudrFgxOnTON7E28XQTu6wXyurg(Lcom/android/server/wifi/WifiCarrierInfoManager$2;Landroid/content/Context;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->lambda$onReceive$0(Landroid/content/Context;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;)V
    .registers 2

    .line 639
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/content/Context;)V
    .registers 3

    .line 645
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$monCarrierConfigChanged(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/content/Context;)V

    .line 646
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiCarrierInfoManager;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/DeviceConfigFacade;->isOobPseudonymEnabled()Z

    move-result p1

    if-eqz p1, :cond_17

    .line 647
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mtryResetAutoJoinOnOobPseudonymFlagChanged(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V

    :cond_17
    return-void
.end method

.method private synthetic lambda$onReceive$1(I)V
    .registers 6

    .line 659
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmActiveSubInfos(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmActiveSubInfos(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_56

    .line 662
    :cond_15
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmActiveSubInfos(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_56

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 663
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    if-ne v2, p1, :cond_1f

    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 664
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v2

    if-eqz v2, :cond_1f

    iget-object v2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 665
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isSimReady(I)Z

    move-result v2

    if-eqz v2, :cond_1f

    .line 666
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmWifiPseudonymManager(Lcom/android/server/wifi/WifiCarrierInfoManager;)Lcom/android/server/wifi/WifiPseudonymManager;

    move-result-object p0

    .line 667
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result p1

    .line 666
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->retrieveOobPseudonymIfNeeded(I)V

    :cond_56
    :goto_56
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 642
    const-string v0, "android.telephony.action.CARRIER_CONFIG_CHANGED"

    .line 643
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 644
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiCarrierInfoManager$2$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager$2$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager$2;Landroid/content/Context;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 650
    :cond_1b
    const-string p1, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    .line 651
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4c

    .line 652
    const-string p1, "subscription"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v0, :cond_4c

    .line 654
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmTelephonyManager(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/telephony/TelephonyManager;

    move-result-object p2

    .line 655
    invoke-virtual {p2}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result p2

    const/4 v0, 0x2

    if-ge p2, v0, :cond_3e

    goto :goto_4c

    .line 658
    :cond_3e
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$2;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiCarrierInfoManager$2$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager$2$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager$2;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4c
    :goto_4c
    return-void
.end method
