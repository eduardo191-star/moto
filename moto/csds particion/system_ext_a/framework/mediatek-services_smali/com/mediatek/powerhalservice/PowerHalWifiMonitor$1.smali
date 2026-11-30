.class Lcom/mediatek/powerhalservice/PowerHalWifiMonitor$1;
.super Landroid/content/BroadcastReceiver;
.source "PowerHalWifiMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;


# direct methods
.method constructor <init>(Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 396
    iput-object p1, p0, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor$1;->this$0:Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 400
    iget-object v0, p0, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor$1;->this$0:Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceive action:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;->-$$Nest$mlogd(Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;Ljava/lang/String;)V

    .line 402
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 403
    const-string v0, "wifi_state"

    const/4 v1, 0x4

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 406
    .local v0, "wifiState":I
    iget-object v1, p0, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor$1;->this$0:Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;

    invoke-static {v1, v0}, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;->-$$Nest$monWifiStateChange(Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;I)V

    .line 407
    .end local v0    # "wifiState":I
    goto :goto_74

    :cond_35
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 408
    const-string v0, "networkInfo"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkInfo;

    .line 411
    .local v0, "info":Landroid/net/NetworkInfo;
    iget-object v1, p0, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor$1;->this$0:Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;

    invoke-static {v1, v0}, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;->-$$Nest$monWifiConnectionStateChange(Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;Landroid/net/NetworkInfo;)V

    .line 412
    .end local v0    # "info":Landroid/net/NetworkInfo;
    goto :goto_74

    :cond_4f
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.mediatek.npp.ev.a"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_62

    .line 413
    iget-object v0, p0, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor$1;->this$0:Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;->-$$Nest$mpostStateChange(Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;I)V

    goto :goto_74

    .line 414
    :cond_62
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.mediatek.npp.ev.b"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 415
    iget-object v0, p0, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor$1;->this$0:Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;->-$$Nest$mpostStateChange(Lcom/mediatek/powerhalservice/PowerHalWifiMonitor;I)V

    .line 418
    :cond_74
    :goto_74
    return-void
.end method
