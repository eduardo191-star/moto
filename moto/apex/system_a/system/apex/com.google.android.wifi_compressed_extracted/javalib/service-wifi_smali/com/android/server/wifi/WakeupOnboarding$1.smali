.class Lcom/android/server/wifi/WakeupOnboarding$1;
.super Landroid/content/BroadcastReceiver;
.source "WakeupOnboarding.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WakeupOnboarding;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WakeupOnboarding;)V
    .registers 2

    .line 68
    iput-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding$1;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 71
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_98

    goto :goto_32

    :sswitch_12
    const-string v0, "com.android.server.wifi.wakeup.DISMISS_NOTIFICATION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b

    goto :goto_32

    :cond_1b
    const/4 v3, 0x2

    goto :goto_32

    :sswitch_1d
    const-string v0, "com.android.server.wifi.wakeup.OPEN_WIFI_PREFERENCES"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    goto :goto_32

    :cond_26
    move v3, v2

    goto :goto_32

    :sswitch_28
    const-string v0, "com.android.server.wifi.wakeup.TURN_OFF_WIFI_WAKE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_31

    goto :goto_32

    :cond_31
    move v3, v1

    :goto_32
    packed-switch v3, :pswitch_data_a6

    .line 88
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unknown action "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WakeupOnboarding"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 85
    :pswitch_4d
    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding$1;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-static {p0, v2}, Lcom/android/server/wifi/WakeupOnboarding;->-$$Nest$mdismissNotification(Lcom/android/server/wifi/WakeupOnboarding;Z)V

    return-void

    .line 79
    :pswitch_53
    iget-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding$1;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-static {p1}, Lcom/android/server/wifi/WakeupOnboarding;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WakeupOnboarding;)Landroid/net/wifi/WifiContext;

    move-result-object p1

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiContext;->sendBroadcast(Landroid/content/Intent;)V

    .line 80
    iget-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding$1;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-static {p1}, Lcom/android/server/wifi/WakeupOnboarding;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WakeupOnboarding;)Landroid/net/wifi/WifiContext;

    move-result-object p1

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.WIFI_IP_SETTINGS"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0x10000000

    .line 81
    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p2

    sget-object v0, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    .line 80
    invoke-virtual {p1, p2, v0}, Landroid/net/wifi/WifiContext;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 82
    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding$1;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-static {p0, v2}, Lcom/android/server/wifi/WakeupOnboarding;->-$$Nest$mdismissNotification(Lcom/android/server/wifi/WakeupOnboarding;Z)V

    return-void

    .line 73
    :pswitch_81
    iget-object p1, p0, Lcom/android/server/wifi/WakeupOnboarding$1;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-static {p1}, Lcom/android/server/wifi/WakeupOnboarding;->-$$Nest$fgetmFrameworkFacade(Lcom/android/server/wifi/WakeupOnboarding;)Lcom/android/server/wifi/FrameworkFacade;

    move-result-object p1

    iget-object p2, p0, Lcom/android/server/wifi/WakeupOnboarding$1;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-static {p2}, Lcom/android/server/wifi/WakeupOnboarding;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WakeupOnboarding;)Landroid/net/wifi/WifiContext;

    move-result-object p2

    const-string v0, "wifi_wakeup_enabled"

    invoke-virtual {p1, p2, v0, v1}, Lcom/android/server/wifi/FrameworkFacade;->setIntegerSetting(Landroid/content/Context;Ljava/lang/String;I)Z

    .line 75
    iget-object p0, p0, Lcom/android/server/wifi/WakeupOnboarding$1;->this$0:Lcom/android/server/wifi/WakeupOnboarding;

    invoke-static {p0, v2}, Lcom/android/server/wifi/WakeupOnboarding;->-$$Nest$mdismissNotification(Lcom/android/server/wifi/WakeupOnboarding;Z)V

    return-void

    :sswitch_data_98
    .sparse-switch
        -0x3fa2670f -> :sswitch_28
        -0x1e3259b2 -> :sswitch_1d
        0x6996def5 -> :sswitch_12
    .end sparse-switch

    :pswitch_data_a6
    .packed-switch 0x0
        :pswitch_81
        :pswitch_53
        :pswitch_4d
    .end packed-switch
.end method
