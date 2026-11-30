.class Lcom/android/server/wifi/coex/CoexManager$1;
.super Landroid/content/BroadcastReceiver;
.source "CoexManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/coex/CoexManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/coex/CoexManager;)V
    .registers 2

    .line 260
    iput-object p1, p0, Lcom/android/server/wifi/coex/CoexManager$1;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 263
    const-string p1, "android.telephony.action.CARRIER_CONFIG_CHANGED"

    .line 264
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    .line 265
    iget-object p1, p0, Lcom/android/server/wifi/coex/CoexManager$1;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {p1}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$fgetmSubscriptionManager(Lcom/android/server/wifi/coex/CoexManager;)Landroid/telephony/SubscriptionManager;

    move-result-object p2

    invoke-virtual {p2}, Landroid/telephony/SubscriptionManager;->getAvailableSubscriptionInfoList()Ljava/util/List;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$mupdateCarrierConfigs(Lcom/android/server/wifi/coex/CoexManager;Ljava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_25

    .line 266
    iget-object p0, p0, Lcom/android/server/wifi/coex/CoexManager$1;->this$0:Lcom/android/server/wifi/coex/CoexManager;

    invoke-static {p0}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$mgetCellChannelsForAllSubIds(Lcom/android/server/wifi/coex/CoexManager;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/coex/CoexManager;->-$$Nest$mupdateCoexUnsafeChannels(Lcom/android/server/wifi/coex/CoexManager;Ljava/util/List;)V

    :cond_25
    return-void
.end method
