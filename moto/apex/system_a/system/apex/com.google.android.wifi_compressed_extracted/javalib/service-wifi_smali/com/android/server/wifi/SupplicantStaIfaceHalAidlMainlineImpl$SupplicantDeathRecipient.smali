.class Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHalAidlMainlineImpl.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;)V
    .registers 2

    .line 75
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;)V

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

    .line 83
    const-string v0, "IMainlineSupplicant binder died. who="

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;

    iget-object v1, v1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 84
    :try_start_7
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;

    invoke-virtual {v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->getCurrentServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v2

    .line 85
    const-string v3, "SupplicantStaIfaceHalAidlMainlineImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", service="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v2, :cond_32

    .line 89
    const-string p1, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string v0, "Mainline Supplicant Death EventHandler called when service is already cleared"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3d

    :catchall_30
    move-exception p0

    goto :goto_54

    :cond_32
    if-eq v2, p1, :cond_3d

    .line 92
    const-string p0, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string p1, "Ignoring stale death recipient notification"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    monitor-exit v1

    return-void

    .line 95
    :cond_3d
    :goto_3d
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;

    iget-object p1, p1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz p1, :cond_46

    .line 97
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 99
    :cond_46
    const-string p1, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string v0, "Handle mainline supplicant death"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->-$$Nest$msupplicantServiceDiedHandler(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;)V

    .line 101
    monitor-exit v1

    return-void

    :goto_54
    monitor-exit v1
    :try_end_55
    .catchall {:try_start_7 .. :try_end_55} :catchall_30

    throw p0
.end method
