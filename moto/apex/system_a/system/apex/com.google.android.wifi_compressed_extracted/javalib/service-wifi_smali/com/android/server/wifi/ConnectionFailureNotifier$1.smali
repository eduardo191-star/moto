.class Lcom/android/server/wifi/ConnectionFailureNotifier$1;
.super Landroid/content/BroadcastReceiver;
.source "ConnectionFailureNotifier.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ConnectionFailureNotifier;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$1;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 75
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 76
    const-string v0, "com.android.server.wifi.ACTION_SHOW_SET_RANDOMIZATION_DETAILS"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 78
    const-string p1, "com.android.server.wifi.RANDOMIZATION_SETTINGS_NETWORK_ID"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 82
    const-string v0, "com.android.server.wifi.RANDOMIZATION_SETTINGS_NETWORK_SSID"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 85
    iget-object p0, p0, Lcom/android/server/wifi/ConnectionFailureNotifier$1;->this$0:Lcom/android/server/wifi/ConnectionFailureNotifier;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/ConnectionFailureNotifier;->-$$Nest$mshowRandomizationSettingsDialog(Lcom/android/server/wifi/ConnectionFailureNotifier;ILjava/lang/String;)V

    :cond_1e
    return-void
.end method
