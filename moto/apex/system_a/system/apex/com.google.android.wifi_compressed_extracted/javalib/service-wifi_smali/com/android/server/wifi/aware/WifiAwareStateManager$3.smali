.class Lcom/android/server/wifi/aware/WifiAwareStateManager$3;
.super Landroid/content/BroadcastReceiver;
.source "WifiAwareStateManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;


# direct methods
.method public static synthetic $r8$lambda$5y4mqYJdeVeUM3XTQTEiEtaqtkk(Lcom/android/server/wifi/aware/WifiAwareStateManager$3;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$3;->lambda$onReceive$0(Z)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 2

    .line 787
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$3;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Z)V
    .registers 3

    .line 802
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$3;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    if-eqz p1, :cond_8

    .line 800
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->enableUsage()V

    return-void

    .line 802
    :cond_8
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->isD2dAllowedWhenStaDisabled()Z

    move-result p1

    if-nez p1, :cond_14

    .line 803
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$3;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->disableUsage(Z)V

    :cond_14
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 790
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$3;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result p1

    if-eqz p1, :cond_1b

    .line 791
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onReceive: WIFI_STATE_CHANGED_ACTION: intent="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiAwareStateManager"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 793
    :cond_1b
    const-string p1, "wifi_state"

    const/4 v0, 0x4

    .line 794
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_27

    const/4 p1, 0x1

    goto :goto_28

    :cond_27
    const/4 p1, 0x0

    .line 798
    :goto_28
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$3;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$3$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$3$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager$3;Z)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
