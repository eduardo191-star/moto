.class Lcom/android/server/wifi/HalDeviceManager$3;
.super Landroid/content/BroadcastReceiver;
.source "HalDeviceManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/HalDeviceManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/HalDeviceManager;)V
    .registers 2

    .line 167
    iput-object p1, p0, Lcom/android/server/wifi/HalDeviceManager$3;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 170
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.net.wifi.p2p.CONNECTION_STATE_CHANGE"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    return-void

    .line 174
    :cond_d
    const-string p1, "networkInfo"

    .line 175
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkInfo;

    .line 176
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$3;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    if-eqz p1, :cond_23

    .line 177
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object p1

    sget-object p2, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    if-ne p1, p2, :cond_23

    const/4 p1, 0x1

    goto :goto_24

    :cond_23
    const/4 p1, 0x0

    :goto_24
    invoke-static {p0, p1}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$fputmIsP2pConnected(Lcom/android/server/wifi/HalDeviceManager;Z)V

    return-void
.end method
