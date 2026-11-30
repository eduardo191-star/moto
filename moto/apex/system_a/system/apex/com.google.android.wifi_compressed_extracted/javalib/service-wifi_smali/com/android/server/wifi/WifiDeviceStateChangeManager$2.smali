.class Lcom/android/server/wifi/WifiDeviceStateChangeManager$2;
.super Landroid/content/BroadcastReceiver;
.source "WifiDeviceStateChangeManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiDeviceStateChangeManager;


# direct methods
.method public static synthetic $r8$lambda$vkwLyfVC9DbDo94nKgMMBGPurI0(Lcom/android/server/wifi/WifiDeviceStateChangeManager$2;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager$2;->lambda$onReceive$0(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V
    .registers 2

    .line 115
    iput-object p1, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager$2;->this$0:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Ljava/lang/String;)V
    .registers 3

    .line 122
    iget-object p0, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager$2;->this$0:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    const-string v0, "android.intent.action.SCREEN_ON"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->-$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiDeviceStateChangeManager;Z)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 118
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 119
    const-string p2, "android.intent.action.SCREEN_ON"

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_16

    const-string p2, "android.intent.action.SCREEN_OFF"

    .line 120
    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_15

    goto :goto_16

    :cond_15
    return-void

    .line 121
    :cond_16
    :goto_16
    iget-object p2, p0, Lcom/android/server/wifi/WifiDeviceStateChangeManager$2;->this$0:Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiDeviceStateChangeManager;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiDeviceStateChangeManager$2$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager$2$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiDeviceStateChangeManager$2;Ljava/lang/String;)V

    const-string p0, "WifiDeviceStateChangeManagerSCREEN_CHANGE"

    invoke-virtual {p2, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method
