.class Lcom/android/server/wifi/AvailableNetworkNotifier$1;
.super Landroid/content/BroadcastReceiver;
.source "AvailableNetworkNotifier.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/AvailableNetworkNotifier;)V
    .registers 2

    .line 251
    iput-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$1;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 254
    iget-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$1;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p1}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmTag(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.android.server.wifi.ConnectToNetworkNotification.AVAILABLE_NETWORK_NOTIFIER_TAG"

    .line 255
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 254
    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_13

    return-void

    .line 258
    :cond_13
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_86

    goto :goto_4e

    :sswitch_23
    const-string v0, "com.android.server.wifi.ConnectToNetworkNotification.USER_DISMISSED_NOTIFICATION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2c

    goto :goto_4e

    :cond_2c
    const/4 v1, 0x3

    goto :goto_4e

    :sswitch_2e
    const-string v0, "com.android.server.wifi.ConnectToNetworkNotification.PICK_NETWORK_AFTER_FAILURE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_37

    goto :goto_4e

    :cond_37
    const/4 v1, 0x2

    goto :goto_4e

    :sswitch_39
    const-string v0, "com.android.server.wifi.ConnectToNetworkNotification.PICK_WIFI_NETWORK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_42

    goto :goto_4e

    :cond_42
    const/4 v1, 0x1

    goto :goto_4e

    :sswitch_44
    const-string v0, "com.android.server.wifi.ConnectToNetworkNotification.CONNECT_TO_NETWORK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4d

    goto :goto_4e

    :cond_4d
    const/4 v1, 0x0

    :goto_4e
    packed-switch v1, :pswitch_data_98

    .line 272
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$1;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$fgetmTag(Lcom/android/server/wifi/AvailableNetworkNotifier;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unknown action "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 260
    :pswitch_6d
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$1;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$mhandleUserDismissedAction(Lcom/android/server/wifi/AvailableNetworkNotifier;)V

    return-void

    .line 269
    :pswitch_73
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$1;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$mhandlePickWifiNetworkAfterConnectFailure(Lcom/android/server/wifi/AvailableNetworkNotifier;)V

    return-void

    .line 266
    :pswitch_79
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$1;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$mhandleSeeAllNetworksAction(Lcom/android/server/wifi/AvailableNetworkNotifier;)V

    return-void

    .line 263
    :pswitch_7f
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$1;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$mhandleConnectToNetworkAction(Lcom/android/server/wifi/AvailableNetworkNotifier;)V

    return-void

    nop

    :sswitch_data_86
    .sparse-switch
        -0x64dace01 -> :sswitch_44
        -0x43fd1cde -> :sswitch_39
        0x12194ef8 -> :sswitch_2e
        0x4b28e0b5 -> :sswitch_23
    .end sparse-switch

    :pswitch_data_98
    .packed-switch 0x0
        :pswitch_7f
        :pswitch_79
        :pswitch_73
        :pswitch_6d
    .end packed-switch
.end method
