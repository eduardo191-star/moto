.class Lcom/android/server/wifi/WifiP2pConnection$P2pHandler;
.super Landroid/os/Handler;
.source "WifiP2pConnection.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiP2pConnection;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiP2pConnection;Landroid/os/Looper;)V
    .registers 3

    .line 66
    iput-object p1, p0, Lcom/android/server/wifi/WifiP2pConnection$P2pHandler;->this$0:Lcom/android/server/wifi/WifiP2pConnection;

    .line 67
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 72
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x11000

    const-string v2, "WifiP2pConnection"

    if-eq v0, v1, :cond_60

    const v1, 0x11004

    if-eq v0, v1, :cond_40

    .line 100
    iget-object v1, p0, Lcom/android/server/wifi/WifiP2pConnection$P2pHandler;->this$0:Lcom/android/server/wifi/WifiP2pConnection;

    const v2, 0x2300c

    if-eq v0, v2, :cond_19

    .line 111
    invoke-static {v1, p1}, Lcom/android/server/wifi/WifiP2pConnection;->-$$Nest$msendMessageToAllClientModeImpls(Lcom/android/server/wifi/WifiP2pConnection;Landroid/os/Message;)V

    return-void

    .line 100
    :cond_19
    iget v0, p1, Landroid/os/Message;->arg1:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1f

    goto :goto_20

    :cond_1f
    const/4 v2, 0x0

    :goto_20
    invoke-static {v1, v2}, Lcom/android/server/wifi/WifiP2pConnection;->-$$Nest$fputmTemporarilyDisconnectWifi(Lcom/android/server/wifi/WifiP2pConnection;Z)V

    .line 101
    iget-object v0, p0, Lcom/android/server/wifi/WifiP2pConnection$P2pHandler;->this$0:Lcom/android/server/wifi/WifiP2pConnection;

    invoke-static {v0}, Lcom/android/server/wifi/WifiP2pConnection;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiP2pConnection;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 106
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection$P2pHandler;->this$0:Lcom/android/server/wifi/WifiP2pConnection;

    if-eqz v0, :cond_3c

    const v0, 0x2300d

    .line 103
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/WifiP2pConnection;->replyToMessage(Landroid/os/Message;I)V

    return-void

    .line 106
    :cond_3c
    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiP2pConnection;->-$$Nest$msendMessageToAllClientModeImpls(Lcom/android/server/wifi/WifiP2pConnection;Landroid/os/Message;)V

    return-void

    .line 91
    :cond_40
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    .line 92
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection$P2pHandler;->this$0:Lcom/android/server/wifi/WifiP2pConnection;

    invoke-static {p0}, Lcom/android/server/wifi/WifiP2pConnection;->-$$Nest$fgetmWifiP2pChannel(Lcom/android/server/wifi/WifiP2pConnection;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object p0

    if-ne v0, p0, :cond_5f

    .line 93
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "WifiP2pService channel lost, message.arg1 ="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5f
    return-void

    .line 74
    :cond_60
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    .line 75
    iget-object v1, p0, Lcom/android/server/wifi/WifiP2pConnection$P2pHandler;->this$0:Lcom/android/server/wifi/WifiP2pConnection;

    invoke-static {v1}, Lcom/android/server/wifi/WifiP2pConnection;->-$$Nest$fgetmWifiP2pChannel(Lcom/android/server/wifi/WifiP2pConnection;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    move-result-object v1

    if-ne v0, v1, :cond_8d

    .line 76
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-nez v0, :cond_79

    .line 79
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection$P2pHandler;->this$0:Lcom/android/server/wifi/WifiP2pConnection;

    const p1, 0x11001

    .line 80
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiP2pConnection;->sendMessage(I)Z

    return-void

    .line 84
    :cond_79
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "WifiP2pService connection failure, error="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 87
    :cond_8d
    const-string p0, "got HALF_CONNECTED for unknown channel"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
