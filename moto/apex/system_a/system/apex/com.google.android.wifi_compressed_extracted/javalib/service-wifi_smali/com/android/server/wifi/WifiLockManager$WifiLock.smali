.class Lcom/android/server/wifi/WifiLockManager$WifiLock;
.super Ljava/lang/Object;
.source "WifiLockManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field mAcqTimestamp:J

.field mBinder:Landroid/os/IBinder;

.field mMode:I

.field mTag:Ljava/lang/String;

.field mUid:I

.field mWorkSource:Landroid/os/WorkSource;

.field final synthetic this$0:Lcom/android/server/wifi/WifiLockManager;


# direct methods
.method public static synthetic $r8$lambda$J6r0Vs2-pDPiVB4FEhgET6NoTcA(Lcom/android/server/wifi/WifiLockManager$WifiLock;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->lambda$binderDied$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiLockManager;ILjava/lang/String;Landroid/os/IBinder;Landroid/os/WorkSource;)V
    .registers 6

    .line 1240
    iput-object p1, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->this$0:Lcom/android/server/wifi/WifiLockManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1241
    iput-object p3, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mTag:Ljava/lang/String;

    .line 1242
    iput-object p4, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mBinder:Landroid/os/IBinder;

    .line 1243
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p3

    iput p3, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mUid:I

    .line 1244
    iput p2, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mMode:I

    .line 1245
    iput-object p5, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    .line 1246
    invoke-static {p1}, Lcom/android/server/wifi/WifiLockManager;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiLockManager;)Lcom/android/server/wifi/Clock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mAcqTimestamp:J

    .line 1248
    :try_start_1d
    iget-object p1, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mBinder:Landroid/os/IBinder;

    const/4 p2, 0x0

    invoke-interface {p1, p0, p2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_23} :catch_24

    return-void

    :catch_24
    move-exception p1

    .line 1250
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "mBinder.linkToDeath failed: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiLockManager"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1251
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiLockManager$WifiLock;->binderDied()V

    return-void
.end method

.method private synthetic lambda$binderDied$0()V
    .registers 2

    .line 1272
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->this$0:Lcom/android/server/wifi/WifiLockManager;

    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mBinder:Landroid/os/IBinder;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiLockManager;->-$$Nest$mreleaseLock(Lcom/android/server/wifi/WifiLockManager;Landroid/os/IBinder;)Z

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 1272
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->this$0:Lcom/android/server/wifi/WifiLockManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiLockManager;->-$$Nest$fgetmThreadRunner(Lcom/android/server/wifi/WifiLockManager;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiLockManager$WifiLock$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiLockManager$WifiLock$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiLockManager$WifiLock;)V

    const-string p0, "WifiLockManager#binderDied"

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method protected getAcqTimestamp()J
    .registers 3

    .line 1268
    iget-wide v0, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mAcqTimestamp:J

    return-wide v0
.end method

.method protected getBinder()Landroid/os/IBinder;
    .registers 1

    .line 1264
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mBinder:Landroid/os/IBinder;

    return-object p0
.end method

.method protected getUid()I
    .registers 1

    .line 1260
    iget p0, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mUid:I

    return p0
.end method

.method protected getWorkSource()Landroid/os/WorkSource;
    .registers 1

    .line 1256
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1284
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiLock{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " workSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public unlinkDeathRecipient()V
    .registers 3

    .line 1277
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/WifiLockManager$WifiLock;->mBinder:Landroid/os/IBinder;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z
    :try_end_6
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception p0

    .line 1279
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mBinder.unlinkToDeath failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/util/NoSuchElementException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiLockManager"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
