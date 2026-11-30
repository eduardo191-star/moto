.class Lcom/android/server/wifi/p2p/WifiP2pShellCommand$8;
.super Ljava/lang/Object;
.source "WifiP2pShellCommand.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$DeviceInfoListener;


# instance fields
.field final synthetic val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$pw:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V
    .registers 4

    .line 283
    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$8;->val$pw:Ljava/io/PrintWriter;

    iput-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$8;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDeviceInfoAvailable(Landroid/net/wifi/p2p/WifiP2pDevice;)V
    .registers 3

    .line 286
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$8;->val$pw:Ljava/io/PrintWriter;

    invoke-virtual {p1}, Landroid/net/wifi/p2p/WifiP2pDevice;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 287
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$8;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
