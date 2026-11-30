.class Lcom/motorola/server/security/WiFiBlocklistController$6;
.super Landroid/content/BroadcastReceiver;
.source "WiFiBlocklistController.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/WiFiBlocklistController;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/WiFiBlocklistController;)V
    .registers 2

    .line 667
    iput-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$6;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 670
    const-string p1, "com.motorola.enhancedConnectivity.unsecure_wifi.ACTION_NOTIFICATION_IGNORE"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3e

    .line 671
    invoke-static {}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ignored unsecure wifi notification"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    iget-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$6;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$fputmIgnoreUnsecureWifiNotification(Lcom/motorola/server/security/WiFiBlocklistController;Z)V

    .line 673
    iget-object p1, p0, Lcom/motorola/server/security/WiFiBlocklistController$6;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-virtual {p1}, Lcom/motorola/server/security/WiFiBlocklistController;->writePolicy()V

    .line 674
    iget-object p0, p0, Lcom/motorola/server/security/WiFiBlocklistController$6;->this$0:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-static {p0}, Lcom/motorola/server/security/WiFiBlocklistController;->-$$Nest$fgetmUnsecureNetworks(Lcom/motorola/server/security/WiFiBlocklistController;)Ljava/util/HashMap;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;

    .line 675
    invoke-virtual {p1}, Lcom/motorola/server/security/WiFiBlocklistController$UnseureNetworkInfo;->cancelNotification()V

    goto :goto_2e

    :cond_3e
    return-void
.end method
