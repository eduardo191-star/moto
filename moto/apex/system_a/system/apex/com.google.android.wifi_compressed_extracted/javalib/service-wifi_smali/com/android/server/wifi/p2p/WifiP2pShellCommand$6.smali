.class Lcom/android/server/wifi/p2p/WifiP2pShellCommand$6;
.super Ljava/lang/Object;
.source "WifiP2pShellCommand.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$DiscoveryStateListener;


# instance fields
.field final synthetic val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$pw:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V
    .registers 4

    .line 232
    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$6;->val$pw:Ljava/io/PrintWriter;

    iput-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$6;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDiscoveryStateAvailable(I)V
    .registers 4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_14

    .line 237
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$6;->val$pw:Ljava/io/PrintWriter;

    const/4 v1, 0x2

    if-eq p1, v1, :cond_e

    .line 243
    const-string p1, "UNKNOWN"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1b

    .line 237
    :cond_e
    const-string p1, "STARTED"

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1b

    .line 240
    :cond_14
    iget-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$6;->val$pw:Ljava/io/PrintWriter;

    const-string v0, "STOPPED"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 246
    :goto_1b
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$6;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
