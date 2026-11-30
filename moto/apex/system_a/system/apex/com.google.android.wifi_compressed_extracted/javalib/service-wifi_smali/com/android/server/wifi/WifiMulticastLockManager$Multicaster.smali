.class Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;
.super Ljava/lang/Object;
.source "WifiMulticastLockManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field mAcquireTime:J

.field mAttributionTag:Ljava/lang/String;

.field mBinder:Landroid/os/IBinder;

.field mPackageName:Ljava/lang/String;

.field mTag:Ljava/lang/String;

.field mUid:I

.field final synthetic this$0:Lcom/android/server/wifi/WifiMulticastLockManager;


# direct methods
.method public static synthetic $r8$lambda$noD2zASuk63GkX97UNthNvq73go(Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->lambda$binderDied$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiMulticastLockManager;ILandroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 111
    iput-object p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->this$0:Lcom/android/server/wifi/WifiMulticastLockManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p4, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mTag:Ljava/lang/String;

    .line 113
    iput p2, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mUid:I

    .line 114
    iput-object p3, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mBinder:Landroid/os/IBinder;

    .line 115
    iput-object p5, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mAttributionTag:Ljava/lang/String;

    .line 116
    iput-object p6, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mPackageName:Ljava/lang/String;

    .line 117
    invoke-static {p1}, Lcom/android/server/wifi/WifiMulticastLockManager;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiMulticastLockManager;)Lcom/android/server/wifi/Clock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mAcquireTime:J

    .line 119
    iget-object p1, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mBinder:Landroid/os/IBinder;

    const/4 p2, 0x0

    invoke-interface {p1, p0, p2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    return-void
.end method

.method private synthetic lambda$binderDied$0()V
    .registers 5

    .line 125
    const-string v0, "WifiMulticastLockManager"

    const-string v1, "Multicaster binderDied"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->this$0:Lcom/android/server/wifi/WifiMulticastLockManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiMulticastLockManager;->-$$Nest$fgetmLock(Lcom/android/server/wifi/WifiMulticastLockManager;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 127
    :try_start_e
    iget-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->this$0:Lcom/android/server/wifi/WifiMulticastLockManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiMulticastLockManager;->-$$Nest$fgetmMulticasters(Lcom/android/server/wifi/WifiMulticastLockManager;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_27

    .line 129
    iget-object v2, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->this$0:Lcom/android/server/wifi/WifiMulticastLockManager;

    iget v3, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mUid:I

    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mTag:Ljava/lang/String;

    invoke-static {v2, v1, v3, p0}, Lcom/android/server/wifi/WifiMulticastLockManager;->-$$Nest$mremoveMulticasterLocked(Lcom/android/server/wifi/WifiMulticastLockManager;IILjava/lang/String;)V

    goto :goto_27

    :catchall_25
    move-exception p0

    goto :goto_29

    .line 131
    :cond_27
    :goto_27
    monitor-exit v0

    return-void

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_e .. :try_end_2a} :catchall_25

    throw p0
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 124
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->this$0:Lcom/android/server/wifi/WifiMulticastLockManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiMulticastLockManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiMulticastLockManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getAcquireTime()J
    .registers 3

    .line 164
    iget-wide v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mAcquireTime:J

    return-wide v0
.end method

.method public getAttributionTag()Ljava/lang/String;
    .registers 1

    .line 156
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mAttributionTag:Ljava/lang/String;

    return-object p0
.end method

.method public getBinder()Landroid/os/IBinder;
    .registers 1

    .line 152
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 160
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .registers 1

    .line 148
    iget-object p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method public getUid()I
    .registers 1

    .line 144
    iget p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mUid:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Multicaster{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mUid:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method unlinkDeathRecipient()V
    .registers 3

    .line 137
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/WifiMulticastLockManager$Multicaster;->mBinder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_6
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception p0

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unable to unlink death recipient "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiMulticastLockManager"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
