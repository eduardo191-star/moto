.class Lcom/android/server/wifi/p2p/WifiP2pShellCommand$2;
.super Ljava/lang/Object;
.source "WifiP2pShellCommand.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$PeerListListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/p2p/WifiP2pShellCommand;

.field final synthetic val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$pw:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V
    .registers 4

    .line 137
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$2;->this$0:Lcom/android/server/wifi/p2p/WifiP2pShellCommand;

    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$2;->val$pw:Ljava/io/PrintWriter;

    iput-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$2;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPeersAvailable(Landroid/net/wifi/p2p/WifiP2pDeviceList;)V
    .registers 9

    .line 140
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$2;->val$pw:Ljava/io/PrintWriter;

    const-string v1, "GroupCaps"

    const-string v2, "Status"

    const-string v3, "Name"

    const-string v4, "Address"

    const-string v5, "DevCaps"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%-32s %-24s %-10s %-10s %-10s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 142
    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDeviceList;->getDeviceList()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 143
    iget-object v1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$2;->val$pw:Ljava/io/PrintWriter;

    iget-object v2, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    iget-object v3, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    iget v4, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceCapability:I

    .line 145
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->groupCapability:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$2;->this$0:Lcom/android/server/wifi/p2p/WifiP2pShellCommand;

    iget v0, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    .line 146
    invoke-static {v6, v0}, Lcom/android/server/wifi/p2p/WifiP2pShellCommand;->-$$Nest$mwifiP2pDeviceStatusToStr(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, v3, v4, v5, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 143
    const-string v2, "%-32s %-24s 0x%010x 0x%010x %-10s"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_21

    .line 148
    :cond_55
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$2;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
