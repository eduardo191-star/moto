.class Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;
.super Ljava/lang/Object;
.source "MainlineSupplicantAidlManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/MainlineSupplicantAidlManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)V
    .registers 2

    .line 93
    iput-object p1, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/MainlineSupplicantAidlManager;Lcom/android/server/wifi/MainlineSupplicantAidlManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;-><init>(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 1

    .line 0
    return-void
.end method

.method public binderDied(Landroid/os/IBinder;)V
    .registers 7

    .line 102
    const-string v0, "IMainlineSupplicant binder died. who="

    iget-object v1, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    invoke-static {v1}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->-$$Nest$fgetmLock(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 103
    :try_start_9
    iget-object v2, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    invoke-static {v2}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->-$$Nest$mgetCurrentServiceBinderMockable(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)Landroid/os/IBinder;

    move-result-object v2

    .line 104
    const-string v3, "MainlineSupplicantAidlManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", service="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v2, :cond_34

    .line 108
    const-string p1, "MainlineSupplicantAidlManager"

    const-string v0, "Mainline Supplicant Death EventHandler called when service is already cleared"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3f

    :catchall_32
    move-exception p0

    goto :goto_5e

    :cond_34
    if-eq v2, p1, :cond_3f

    .line 111
    const-string p0, "MainlineSupplicantAidlManager"

    const-string p1, "Ignoring stale death recipient notification"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    monitor-exit v1

    return-void

    .line 114
    :cond_3f
    :goto_3f
    iget-object p1, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    invoke-static {p1}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->-$$Nest$fgetmWaitForDeathLatch(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    if-eqz p1, :cond_50

    .line 116
    iget-object p1, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    invoke-static {p1}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->-$$Nest$fgetmWaitForDeathLatch(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 118
    :cond_50
    const-string p1, "MainlineSupplicantAidlManager"

    const-string v0, "Handle mainline supplicant death"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    iget-object p0, p0, Lcom/android/server/wifi/MainlineSupplicantAidlManager$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/MainlineSupplicantAidlManager;

    invoke-static {p0}, Lcom/android/server/wifi/MainlineSupplicantAidlManager;->-$$Nest$msupplicantServiceDiedHandler(Lcom/android/server/wifi/MainlineSupplicantAidlManager;)V

    .line 120
    monitor-exit v1

    return-void

    :goto_5e
    monitor-exit v1
    :try_end_5f
    .catchall {:try_start_9 .. :try_end_5f} :catchall_32

    throw p0
.end method
