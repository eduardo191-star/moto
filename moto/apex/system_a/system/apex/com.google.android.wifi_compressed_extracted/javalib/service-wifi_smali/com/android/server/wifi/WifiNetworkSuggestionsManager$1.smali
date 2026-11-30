.class Lcom/android/server/wifi/WifiNetworkSuggestionsManager$1;
.super Landroid/content/BroadcastReceiver;
.source "WifiNetworkSuggestionsManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V
    .registers 2

    .line 624
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$1;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 627
    const-string p1, "com.android.server.wifi.extra.NetworkSuggestion.PACKAGE_NAME"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 628
    const-string v0, "com.android.server.wifi.extra.NetworkSuggestion.UID"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 629
    const-string v2, "WifiNetworkSuggestionsManager"

    if-eqz p1, :cond_79

    if-ne v0, v1, :cond_14

    goto :goto_79

    .line 633
    :cond_14
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_80

    goto :goto_43

    :sswitch_23
    const-string v4, "com.android.server.wifi.action.NetworkSuggestion.USER_ALLOWED_APP"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c

    goto :goto_43

    :cond_2c
    const/4 v1, 0x2

    goto :goto_43

    :sswitch_2e
    const-string v4, "com.android.server.wifi.action.NetworkSuggestion.USER_DISMISSED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_37

    goto :goto_43

    :cond_37
    const/4 v1, 0x1

    goto :goto_43

    :sswitch_39
    const-string v4, "com.android.server.wifi.action.NetworkSuggestion.USER_DISALLOWED_APP"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_42

    goto :goto_43

    :cond_42
    const/4 v1, 0x0

    :goto_43
    packed-switch v1, :pswitch_data_8e

    .line 644
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unknown action "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 635
    :pswitch_5c
    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$1;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p2, v0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$mhandleUserAllowAction(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;ILjava/lang/String;)V

    goto :goto_6d

    .line 641
    :pswitch_62
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$1;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$mhandleUserDismissAction(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)V

    return-void

    .line 638
    :pswitch_68
    iget-object p2, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$1;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p2, v0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$mhandleUserDisallowAction(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;ILjava/lang/String;)V

    .line 648
    :goto_6d
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkSuggestionsManager$1;->this$0:Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->-$$Nest$fgetmNotificationManager(Lcom/android/server/wifi/WifiNetworkSuggestionsManager;)Lcom/android/server/wifi/WifiNotificationManager;

    move-result-object p0

    const/16 p1, 0x33

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    return-void

    .line 630
    :cond_79
    :goto_79
    const-string p0, "No package name or uid found in intent"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    nop

    :sswitch_data_80
    .sparse-switch
        -0x1ffb7caa -> :sswitch_39
        -0x4629d71 -> :sswitch_2e
        0x35cc5b50 -> :sswitch_23
    .end sparse-switch

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_68
        :pswitch_62
        :pswitch_5c
    .end packed-switch
.end method
