.class Lcom/android/server/wifi/WifiDataStall$1;
.super Landroid/telephony/PhoneStateListener;
.source "WifiDataStall.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiDataStall;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiDataStall;Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 168
    iput-object p1, p0, Lcom/android/server/wifi/WifiDataStall$1;->this$0:Lcom/android/server/wifi/WifiDataStall;

    invoke-direct {p0, p2}, Landroid/telephony/PhoneStateListener;-><init>(Ljava/util/concurrent/Executor;)V

    return-void
.end method


# virtual methods
.method public onDataConnectionStateChanged(II)V
    .registers 5

    const/4 p2, 0x2

    if-eq p1, p2, :cond_19

    if-eqz p1, :cond_19

    .line 173
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onDataConnectionStateChanged unexpected State: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiDataStall"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 176
    :cond_19
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall$1;->this$0:Lcom/android/server/wifi/WifiDataStall;

    const/4 v1, 0x1

    if-ne p1, p2, :cond_20

    move p1, v1

    goto :goto_21

    :cond_20
    const/4 p1, 0x0

    :goto_21
    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiDataStall;->-$$Nest$fputmIsCellularDataAvailable(Lcom/android/server/wifi/WifiDataStall;Z)V

    .line 177
    iget-object p1, p0, Lcom/android/server/wifi/WifiDataStall$1;->this$0:Lcom/android/server/wifi/WifiDataStall;

    invoke-static {p1}, Lcom/android/server/wifi/WifiDataStall;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiDataStall;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object p1

    .line 178
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall$1;->this$0:Lcom/android/server/wifi/WifiDataStall;

    invoke-static {v0}, Lcom/android/server/wifi/WifiDataStall;->-$$Nest$fgetmIsCellularDataAvailable(Lcom/android/server/wifi/WifiDataStall;)Z

    move-result v0

    if-eqz v0, :cond_37

    move p2, v1

    :cond_37
    invoke-interface {p1, p2}, Lcom/android/server/wifi/ClientMode;->onCellularConnectivityChanged(I)V

    .line 180
    iget-object p1, p0, Lcom/android/server/wifi/WifiDataStall$1;->this$0:Lcom/android/server/wifi/WifiDataStall;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Cellular Data: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall$1;->this$0:Lcom/android/server/wifi/WifiDataStall;

    invoke-static {p0}, Lcom/android/server/wifi/WifiDataStall;->-$$Nest$fgetmIsCellularDataAvailable(Lcom/android/server/wifi/WifiDataStall;)Z

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/android/server/wifi/WifiDataStall;->-$$Nest$mlogd(Lcom/android/server/wifi/WifiDataStall;Ljava/lang/String;)V

    return-void
.end method
