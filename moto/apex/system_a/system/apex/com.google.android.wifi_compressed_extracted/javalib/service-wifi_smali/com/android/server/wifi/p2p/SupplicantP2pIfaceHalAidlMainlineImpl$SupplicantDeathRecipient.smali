.class Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;
.super Ljava/lang/Object;
.source "SupplicantP2pIfaceHalAidlMainlineImpl.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;)V
    .registers 2

    .line 70
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;-><init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;)V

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

    .line 78
    const-string v0, "IMainlineSupplicant binder died. who="

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;

    iget-object v1, v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 79
    :try_start_7
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;

    invoke-virtual {v2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->getCurrentServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v2

    .line 80
    const-string v3, "SupplicantP2pIfaceHalAidlMainlineImpl"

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

    .line 84
    const-string p1, "SupplicantP2pIfaceHalAidlMainlineImpl"

    const-string v0, "Mainline Supplicant Death EventHandler called when service is already cleared"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3d

    :catchall_30
    move-exception p0

    goto :goto_54

    :cond_32
    if-eq v2, p1, :cond_3d

    .line 87
    const-string p0, "SupplicantP2pIfaceHalAidlMainlineImpl"

    const-string p1, "Ignoring stale death recipient notification"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    monitor-exit v1

    return-void

    .line 90
    :cond_3d
    :goto_3d
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;

    iget-object p1, p1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz p1, :cond_46

    .line 92
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 94
    :cond_46
    const-string p1, "SupplicantP2pIfaceHalAidlMainlineImpl"

    const-string v0, "Handle mainline supplicant death"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;->this$0:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;->supplicantServiceDiedHandler()V

    .line 96
    monitor-exit v1

    return-void

    :goto_54
    monitor-exit v1
    :try_end_55
    .catchall {:try_start_7 .. :try_end_55} :catchall_30

    throw p0
.end method
