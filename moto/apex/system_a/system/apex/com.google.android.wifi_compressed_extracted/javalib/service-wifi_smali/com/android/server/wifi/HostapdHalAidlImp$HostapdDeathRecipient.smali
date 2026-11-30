.class Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;
.super Ljava/lang/Object;
.source "HostapdHalAidlImp.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field private final mWho:Landroid/os/IBinder;

.field final synthetic this$0:Lcom/android/server/wifi/HostapdHalAidlImp;


# direct methods
.method public static synthetic $r8$lambda$WHpTTv-dhQvDnlZE0Nj0-y1wHS8(Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->lambda$binderDied$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/HostapdHalAidlImp;Landroid/os/IBinder;)V
    .registers 3

    .line 128
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    iput-object p2, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->mWho:Landroid/os/IBinder;

    return-void
.end method

.method private synthetic lambda$binderDied$0()V
    .registers 4

    .line 119
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-static {v0}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$fgetmLock(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 120
    :try_start_7
    const-string v1, "HostapdHalAidlImp"

    const-string v2, "Handle IHostapd/IHostapd died."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->mWho:Landroid/os/IBinder;

    invoke-static {v1, p0}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$mhostapdServiceDiedHandler(Lcom/android/server/wifi/HostapdHalAidlImp;Landroid/os/IBinder;)V

    .line 122
    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_17

    throw p0
.end method


# virtual methods
.method public binderDied()V
    .registers 5

    .line 111
    const-string v0, "IHostapd/IHostapd died. who "

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-static {v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$fgetmLock(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 112
    :try_start_9
    const-string v2, "HostapdHalAidlImp"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->mWho:Landroid/os/IBinder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " service "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    .line 113
    invoke-virtual {v0}, Lcom/android/server/wifi/HostapdHalAidlImp;->getServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 112
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->mWho:Landroid/os/IBinder;

    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-virtual {v2}, Lcom/android/server/wifi/HostapdHalAidlImp;->getServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v2

    if-ne v0, v2, :cond_56

    .line 115
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-static {v0}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$fgetmWaitForDeathLatch(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    if-eqz v0, :cond_48

    .line 116
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-static {v0}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$fgetmWaitForDeathLatch(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    goto :goto_48

    :catchall_46
    move-exception p0

    goto :goto_58

    .line 118
    :cond_48
    :goto_48
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;->this$0:Lcom/android/server/wifi/HostapdHalAidlImp;

    invoke-static {v0}, Lcom/android/server/wifi/HostapdHalAidlImp;->-$$Nest$fgetmEventHandler(Lcom/android/server/wifi/HostapdHalAidlImp;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 125
    :cond_56
    monitor-exit v1

    return-void

    :goto_58
    monitor-exit v1
    :try_end_59
    .catchall {:try_start_9 .. :try_end_59} :catchall_46

    throw p0
.end method
