.class Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UserBroadcastBlockingReceiver.java"


# instance fields
.field private mAction:Ljava/lang/String;

.field private final mSemaphore:Ljava/util/concurrent/Semaphore;

.field private final mUserId:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 5

    .line 27
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 23
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;->mSemaphore:Ljava/util/concurrent/Semaphore;

    .line 28
    iput p2, p0, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;->mUserId:I

    .line 29
    iput-object p1, p0, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;->mAction:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 34
    iget-object p1, p0, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;->mAction:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    return-void

    .line 37
    :cond_d
    const-string p1, "android.intent.extra.user_handle"

    const/16 v0, -0x2710

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iget p2, p0, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;->mUserId:I

    if-eq p1, p2, :cond_21

    .line 38
    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->getSendingUserId()I

    move-result p1

    iget p2, p0, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;->mUserId:I

    if-ne p1, p2, :cond_26

    .line 39
    :cond_21
    iget-object p0, p0, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;->mSemaphore:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p0}, Ljava/util/concurrent/Semaphore;->release()V

    :cond_26
    return-void
.end method

.method public waitBroadcast()Z
    .registers 4

    .line 45
    :try_start_0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;->mSemaphore:Ljava/util/concurrent/Semaphore;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x78

    invoke-virtual {p0, v1, v2, v0}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    const/4 p0, 0x0

    return p0
.end method
