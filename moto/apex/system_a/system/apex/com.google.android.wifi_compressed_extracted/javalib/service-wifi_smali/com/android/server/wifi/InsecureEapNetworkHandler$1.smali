.class Lcom/android/server/wifi/InsecureEapNetworkHandler$1;
.super Landroid/content/BroadcastReceiver;
.source "InsecureEapNetworkHandler.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V
    .registers 2

    .line 131
    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$1;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 134
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 135
    const-string v0, "com.android.server.wifi.ClientModeImpl.EXTRA_PENDING_CERT_SSID"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 137
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$1;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$mdismissDialogAndNotification(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Received CertNotification: ssid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", action="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InsecureEapNetworkHandler"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    const-string v0, "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_TAP"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 140
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$1;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$maskForUserApprovalForCaCertificate(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V

    return-void

    .line 141
    :cond_38
    const-string v0, "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_ACCEPT"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 142
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$1;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleAccept(Ljava/lang/String;)V

    return-void

    .line 143
    :cond_46
    const-string v0, "com.android.server.wifi.ClientModeImpl.ACTION_CERT_NOTIF_REJECT"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_53

    .line 144
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$1;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-virtual {p0, p2}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->handleReject(Ljava/lang/String;)V

    :cond_53
    return-void
.end method
