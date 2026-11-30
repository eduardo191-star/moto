.class Lcom/android/server/wifi/WifiShellCommand$9;
.super Landroid/net/wifi/IActionListener$Stub;
.source "WifiShellCommand.java"


# instance fields
.field final synthetic val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$pw:Ljava/io/PrintWriter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/io/PrintWriter;Ljava/util/concurrent/CountDownLatch;)V
    .registers 4

    .line 1264
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$9;->val$pw:Ljava/io/PrintWriter;

    iput-object p3, p0, Lcom/android/server/wifi/WifiShellCommand$9;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Landroid/net/wifi/IActionListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .registers 3

    .line 1273
    iget-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$9;->val$pw:Ljava/io/PrintWriter;

    const-string v0, "Forget failed"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1274
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$9;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onSuccess()V
    .registers 3

    .line 1267
    iget-object v0, p0, Lcom/android/server/wifi/WifiShellCommand$9;->val$pw:Ljava/io/PrintWriter;

    const-string v1, "Forget successful"

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1268
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$9;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
