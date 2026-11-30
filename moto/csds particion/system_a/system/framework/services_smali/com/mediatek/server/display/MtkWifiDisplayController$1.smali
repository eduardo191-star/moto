.class Lcom/mediatek/server/display/MtkWifiDisplayController$1;
.super Ljava/lang/Object;
.source "MtkWifiDisplayController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/display/MtkWifiDisplayController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;


# direct methods
.method constructor <init>(Lcom/mediatek/server/display/MtkWifiDisplayController;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/server/display/MtkWifiDisplayController;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 123
    iput-object p1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 127
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v0}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmController(Lcom/mediatek/server/display/MtkWifiDisplayController;)Lcom/android/server/display/WifiDisplayController;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/display/WifiDisplayController;->mAvailableWifiDisplayPeers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "MtkWifiDisplayController"

    if-eqz v1, :cond_61

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 128
    .local v1, "device":Landroid/net/wifi/p2p/WifiP2pDevice;
    invoke-static {}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$sfgetDEBUG()Z

    move-result v4

    if-eqz v4, :cond_39

    .line 129
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\t"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$smdescribeWifiP2pDevice(Landroid/net/wifi/p2p/WifiP2pDevice;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :cond_39
    iget-object v4, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    iget-object v5, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v5}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmReConnectDevice(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object v5

    iget-object v5, v5, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5f

    .line 133
    const-string v0, "connect() in mReConnect. Set mReConnecting as true"

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v0, v2}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fputmReConnectDevice(Lcom/mediatek/server/display/MtkWifiDisplayController;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 136
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v0}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmController(Lcom/mediatek/server/display/MtkWifiDisplayController;)Lcom/android/server/display/WifiDisplayController;

    move-result-object v0

    iget-object v2, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/android/server/display/WifiDisplayController;->requestConnect(Ljava/lang/String;)V

    .line 137
    return-void

    .line 132
    :cond_5f
    nop

    .line 139
    .end local v1    # "device":Landroid/net/wifi/p2p/WifiP2pDevice;
    goto :goto_c

    .line 141
    :cond_61
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    iget-object v1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmReConnection_Timeout_Remain_Seconds(Lcom/mediatek/server/display/MtkWifiDisplayController;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fputmReConnection_Timeout_Remain_Seconds(Lcom/mediatek/server/display/MtkWifiDisplayController;I)V

    .line 143
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v0}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmReConnection_Timeout_Remain_Seconds(Lcom/mediatek/server/display/MtkWifiDisplayController;)I

    move-result v0

    if-lez v0, :cond_a2

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "post mReconnect, s:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmReConnection_Timeout_Remain_Seconds(Lcom/mediatek/server/display/MtkWifiDisplayController;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v0}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmHandler(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmReConnect(Lcom/mediatek/server/display/MtkWifiDisplayController;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 156
    return-void

    .line 148
    :cond_a2
    const-string v0, "reconnect timeout!"

    invoke-static {v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v0}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmContext(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    const-string v3, "wifi_display_disconnected"

    invoke-static {v1, v3}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$mgetMtkStringResourceId(Lcom/mediatek/server/display/MtkWifiDisplayController;Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 150
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 151
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v0, v2}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fputmReConnectDevice(Lcom/mediatek/server/display/MtkWifiDisplayController;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 152
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v0, v3}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fputmReConnection_Timeout_Remain_Seconds(Lcom/mediatek/server/display/MtkWifiDisplayController;I)V

    .line 153
    iget-object v0, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v0}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmHandler(Lcom/mediatek/server/display/MtkWifiDisplayController;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/display/MtkWifiDisplayController$1;->this$0:Lcom/mediatek/server/display/MtkWifiDisplayController;

    invoke-static {v1}, Lcom/mediatek/server/display/MtkWifiDisplayController;->-$$Nest$fgetmReConnect(Lcom/mediatek/server/display/MtkWifiDisplayController;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 154
    return-void
.end method
