.class Lcom/android/server/wifi/aware/WifiAwareStateManager$2;
.super Landroid/content/BroadcastReceiver;
.source "WifiAwareStateManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;


# direct methods
.method public static synthetic $r8$lambda$kALRXxfIry9ghz9vXc7r9kqwqI8(Lcom/android/server/wifi/aware/WifiAwareStateManager$2;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$2;->lambda$onReceive$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 2

    .line 763
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$2;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0()V
    .registers 2

    .line 770
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$2;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 771
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$2;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->enableUsage()V

    return-void

    .line 773
    :cond_12
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    .line 776
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$2;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-eqz v0, :cond_1e

    .line 774
    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mhandleLocationModeDisabled(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    return-void

    :cond_1e
    const/4 v0, 0x0

    .line 776
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->disableUsage(Z)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 766
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$2;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 767
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onReceive: MODE_CHANGED_ACTION: intent="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiAwareStateManager"

    invoke-static {p2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    :cond_1b
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$2;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/aware/WifiAwareStateManager$2$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$2$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager$2;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
