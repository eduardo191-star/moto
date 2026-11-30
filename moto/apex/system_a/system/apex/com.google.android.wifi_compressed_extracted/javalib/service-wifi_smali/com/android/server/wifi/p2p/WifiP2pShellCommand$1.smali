.class Lcom/android/server/wifi/p2p/WifiP2pShellCommand$1;
.super Ljava/lang/Object;
.source "WifiP2pShellCommand.java"

# interfaces
.implements Landroid/net/wifi/p2p/WifiP2pManager$ActionListener;


# instance fields
.field final synthetic val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$pw:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pShellCommand;Ljava/util/concurrent/CountDownLatch;Ljava/io/PrintWriter;)V
    .registers 4

    .line 62
    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$1;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    iput-object p3, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$1;->val$pw:Ljava/io/PrintWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .registers 5

    .line 69
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$1;->val$pw:Ljava/io/PrintWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FAILED with reason "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 70
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$1;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onSuccess()V
    .registers 1

    .line 65
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pShellCommand$1;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
