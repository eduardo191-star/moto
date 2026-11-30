.class Lcom/android/server/wifi/WifiServiceImpl$12;
.super Landroid/net/wifi/IActionListener$Stub;
.source "WifiServiceImpl.java"


# instance fields
.field final synthetic val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$success:Lcom/android/server/wifi/util/GeneralUtil$Mutable;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Ljava/util/concurrent/CountDownLatch;)V
    .registers 4

    .line 4746
    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$12;->val$success:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    iput-object p3, p0, Lcom/android/server/wifi/WifiServiceImpl$12;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Landroid/net/wifi/IActionListener$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .registers 3

    .line 4754
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$12;->val$success:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 4755
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$12;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onSuccess()V
    .registers 3

    .line 4749
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$12;->val$success:Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v1, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 4750
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$12;->val$countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method
