.class Lcom/android/server/wifi/WifiShellCommand$21;
.super Ljava/lang/Object;
.source "WifiShellCommand.java"

# interfaces
.implements Landroid/net/wifi/nl80211/WifiNl80211Manager$SoftApCallback;


# instance fields
.field final synthetic val$pw:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;)V
    .registers 3

    .line 3364
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$21;->val$pw:Ljava/io/PrintWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectedClientsChanged(Landroid/net/wifi/nl80211/NativeWifiClient;Z)V
    .registers 6

    .line 3375
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$21;->val$pw:Ljava/io/PrintWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Client "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/wifi/nl80211/NativeWifiClient;->getMacAddress()Landroid/net/MacAddress;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_15

    .line 3376
    const-string p1, " connected"

    goto :goto_17

    :cond_15
    const-string p1, " disconnected"

    :goto_17
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3375
    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3377
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$21;->val$pw:Ljava/io/PrintWriter;

    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

.method public onFailure()V
    .registers 3

    .line 3367
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$21;->val$pw:Ljava/io/PrintWriter;

    const-string v1, "onFailure() called"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3368
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$21;->val$pw:Ljava/io/PrintWriter;

    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method

.method public onSoftApChannelSwitched(II)V
    .registers 6

    .line 3383
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$21;->val$pw:Ljava/io/PrintWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Channel switched to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " MHz with bandwidth "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3385
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$21;->val$pw:Ljava/io/PrintWriter;

    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    return-void
.end method
