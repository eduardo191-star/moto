.class Lcom/android/server/wifi/WifiDialogManager$P2pInvitationSentDialogHandle;
.super Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;
.source "WifiDialogManager.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiDialogManager;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    const/4 v0, 0x0

    .line 1070
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;-><init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager-IA;)V

    const/4 v0, 0x2

    .line 1071
    invoke-static {p1, v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$mgetBaseLaunchIntent(Lcom/android/server/wifi/WifiDialogManager;I)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_1f

    .line 1073
    const-string v0, "android.net.wifi.extra.P2P_DEVICE_NAME"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string v0, "android.net.wifi.extra.P2P_DISPLAY_PIN"

    .line 1074
    invoke-virtual {p2, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string p3, "android.net.wifi.extra.P2P_DISPLAY_PASSWORD"

    .line 1075
    invoke-virtual {p2, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1076
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->setIntent(Landroid/content/Intent;)V

    .line 1078
    :cond_1f
    invoke-virtual {p0, p5}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->setDisplayId(I)V

    return-void
.end method
