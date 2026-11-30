.class Lcom/android/server/wifi/WifiShellCommand$5;
.super Landroid/net/wifi/ILocalOnlyHotspotCallback$Stub;
.source "WifiShellCommand.java"


# instance fields
.field final synthetic val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$pw:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V
    .registers 4

    .line 985
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$5;->val$pw:Ljava/io/PrintWriter;

    iput-object p3, p0, Lcom/android/server/wifi/WifiShellCommand$5;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Landroid/net/wifi/ILocalOnlyHotspotCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onHotspotFailed(I)V
    .registers 5

    .line 1000
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$5;->val$pw:Ljava/io/PrintWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Lohs onFailed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1001
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$5;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onHotspotStarted(Landroid/net/wifi/SoftApConfiguration;)V
    .registers 5

    .line 988
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$5;->val$pw:Ljava/io/PrintWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Lohs onStarted, config = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 989
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$5;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onHotspotStopped()V
    .registers 3

    .line 994
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$5;->val$pw:Ljava/io/PrintWriter;

    const-string v1, "Lohs onStopped"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 995
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$5;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
