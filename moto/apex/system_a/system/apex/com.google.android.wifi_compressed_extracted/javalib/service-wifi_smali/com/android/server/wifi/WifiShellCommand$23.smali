.class Lcom/android/server/wifi/WifiShellCommand$23;
.super Landroid/content/BroadcastReceiver;
.source "WifiShellCommand.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiShellCommand;

.field final synthetic val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$enabled:Z


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;ZLjava/util/concurrent/CountDownLatch;)V
    .registers 4

    .line 4007
    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$23;->this$0:Lcom/android/server/wifi/WifiShellCommand;

    iput-boolean p2, p0, Lcom/android/server/wifi/WifiShellCommand$23;->val$enabled:Z

    iput-object p3, p0, Lcom/android/server/wifi/WifiShellCommand$23;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 4010
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 4011
    const-string p2, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    .line 4012
    iget-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$23;->this$0:Lcom/android/server/wifi/WifiShellCommand;

    invoke-static {p1}, Lcom/android/server/wifi/WifiShellCommand;->-$$Nest$fgetmWifiService(Lcom/android/server/wifi/WifiShellCommand;)Lcom/android/server/wifi/WifiServiceImpl;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiServiceImpl;->getWifiEnabledState()I

    move-result p1

    .line 4013
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiShellCommand$23;->val$enabled:Z

    if-eqz p2, :cond_1d

    const/4 v0, 0x3

    if-eq p1, v0, :cond_22

    :cond_1d
    if-nez p2, :cond_27

    const/4 p2, 0x1

    if-ne p1, p2, :cond_27

    .line 4015
    :cond_22
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$23;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_27
    return-void
.end method
