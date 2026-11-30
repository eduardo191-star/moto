.class Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;
.super Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;
.source "WifiDialogManager.java"


# instance fields
.field private final mCallback:Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;

.field private final mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;


# direct methods
.method public static synthetic $r8$lambda$TE1N0II8Ly1Ztn67AIv3WwAcmN8(Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;->lambda$notifyOnAccepted$0(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiDialogManager;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;IILcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;Lcom/android/server/wifi/WifiThreadRunner;)V
    .registers 12

    const/4 v0, 0x0

    .line 930
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;-><init>(Lcom/android/server/wifi/WifiDialogManager;Lcom/android/server/wifi/WifiDialogManager-IA;)V

    const/4 v0, 0x3

    .line 931
    invoke-static {p1, v0}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$mgetBaseLaunchIntent(Lcom/android/server/wifi/WifiDialogManager;I)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_31

    .line 933
    const-string v0, "android.net.wifi.extra.P2P_DEVICE_NAME"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string v0, "android.net.wifi.extra.P2P_PIN_REQUESTED"

    .line 934
    invoke-virtual {p2, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p2

    const-string p3, "android.net.wifi.extra.P2P_PASSWORD_REQUESTED"

    .line 935
    invoke-virtual {p2, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p2

    const-string p3, "android.net.wifi.extra.P2P_DISPLAY_PIN"

    .line 936
    invoke-virtual {p2, p3, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string p3, "android.net.wifi.extra.P2P_DISPLAY_PASSWORD"

    .line 937
    invoke-virtual {p2, p3, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string p3, "android.net.wifi.extra.DIALOG_TIMEOUT_MS"

    .line 938
    invoke-virtual {p2, p3, p7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 939
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->setIntent(Landroid/content/Intent;)V

    .line 941
    :cond_31
    invoke-virtual {p0, p8}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->setDisplayId(I)V

    .line 942
    iput-object p9, p0, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;

    .line 943
    iput-object p10, p0, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    return-void
.end method

.method private synthetic lambda$notifyOnAccepted$0(Ljava/lang/String;)V
    .registers 2

    .line 948
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;->onAccepted(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method notifyOnAccepted(Ljava/lang/String;)V
    .registers 4

    .line 947
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    if-eqz v0, :cond_12

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;

    if-eqz v1, :cond_12

    .line 948
    new-instance v1, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;Ljava/lang/String;)V

    const-string p1, "P2pInvitationReceivedDialogHandle#notifyOnAccepted"

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 951
    :cond_12
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->unregisterDialog()V

    return-void
.end method

.method notifyOnDeclined()V
    .registers 4

    .line 955
    iget-object v0, p0, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;->mCallbackThreadRunner:Lcom/android/server/wifi/WifiThreadRunner;

    if-eqz v0, :cond_15

    iget-object v1, p0, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle;->mCallback:Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;

    if-eqz v1, :cond_15

    .line 956
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogHandle$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;)V

    const-string v1, "P2pInvitationReceivedDialogHandle#notifyOnDeclined"

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    .line 959
    :cond_15
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiDialogManager$DialogHandleInternal;->unregisterDialog()V

    return-void
.end method
