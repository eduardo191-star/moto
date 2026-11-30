.class Lcom/android/server/wifi/WifiCarrierInfoManager$1;
.super Landroid/content/BroadcastReceiver;
.source "WifiCarrierInfoManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;)V
    .registers 2

    .line 446
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$1;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10

    .line 449
    const-string p1, "com.android.server.wifi.extra.CarrierNetwork.CARRIER_NAME"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 450
    const-string v0, "com.android.server.wifi.extra.CarrierNetwork.CARRIER_ID"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 451
    const-string v2, "WifiCarrierInfoManager"

    if-eqz p1, :cond_bc

    if-ne v0, v1, :cond_15

    goto/16 :goto_bc

    .line 456
    :cond_15
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    sparse-switch v4, :sswitch_data_c2

    goto :goto_51

    :sswitch_26
    const-string v4, "com.android.server.wifi.action.CarrierNetwork.USER_ALLOWED_CARRIER"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2f

    goto :goto_51

    :cond_2f
    const/4 v1, 0x3

    goto :goto_51

    :sswitch_31
    const-string v4, "com.android.server.wifi.action.CarrierNetwork.USER_CLICKED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3a

    goto :goto_51

    :cond_3a
    move v1, v5

    goto :goto_51

    :sswitch_3c
    const-string v4, "com.android.server.wifi.action.CarrierNetwork.USER_DISALLOWED_CARRIER"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_45

    goto :goto_51

    :cond_45
    move v1, v6

    goto :goto_51

    :sswitch_47
    const-string v4, "com.android.server.wifi.action.CarrierNetwork.USER_DISMISSED"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_50

    goto :goto_51

    :cond_50
    const/4 v1, 0x0

    :goto_51
    packed-switch v1, :pswitch_data_d4

    .line 481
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

    .line 458
    :pswitch_6a
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$1;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p2, p1, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mhandleUserAllowCarrierExemptionAction(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/lang/String;I)V

    goto :goto_aa

    .line 464
    :pswitch_70
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$1;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p2, p1, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$msendImsiPrivacyConfirmationDialog(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/lang/String;I)V

    .line 467
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_8d

    .line 468
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object p1

    .line 469
    invoke-virtual {p1, v6}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object p1

    .line 470
    invoke-virtual {p1, v5}, Landroid/app/BroadcastOptions;->setDeferralPolicy(I)Landroid/app/BroadcastOptions;

    move-result-object p1

    .line 471
    invoke-virtual {p1}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p1

    goto :goto_8e

    :cond_8d
    move-object p1, p2

    .line 473
    :goto_8e
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 474
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 475
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$1;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/net/wifi/WifiContext;

    move-result-object v1

    invoke-virtual {v1, v0, p2, p1}, Landroid/net/wifi/WifiContext;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_aa

    .line 461
    :pswitch_a5
    iget-object p2, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$1;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p2, p1, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mhandleUserDisallowCarrierExemptionAction(Lcom/android/server/wifi/WifiCarrierInfoManager;Ljava/lang/String;I)V

    .line 485
    :goto_aa
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$1;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmNotificationManager(Lcom/android/server/wifi/WifiCarrierInfoManager;)Lcom/android/server/wifi/WifiNotificationManager;

    move-result-object p0

    const/16 p1, 0x3f

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNotificationManager;->cancel(I)V

    return-void

    .line 478
    :pswitch_b6
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$1;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mhandleUserDismissAction(Lcom/android/server/wifi/WifiCarrierInfoManager;)V

    return-void

    .line 452
    :cond_bc
    :goto_bc
    const-string p0, "No carrier name or carrier id found in intent"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :sswitch_data_c2
    .sparse-switch
        -0x6e05cc31 -> :sswitch_47
        -0x5de82b93 -> :sswitch_3c
        -0x506deb33 -> :sswitch_31
        0x584f69e7 -> :sswitch_26
    .end sparse-switch

    :pswitch_data_d4
    .packed-switch 0x0
        :pswitch_b6
        :pswitch_a5
        :pswitch_70
        :pswitch_6a
    .end packed-switch
.end method
