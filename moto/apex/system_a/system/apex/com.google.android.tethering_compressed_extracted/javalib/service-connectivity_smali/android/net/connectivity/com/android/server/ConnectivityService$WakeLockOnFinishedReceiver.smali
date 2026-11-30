.class Landroid/net/connectivity/com/android/server/ConnectivityService$WakeLockOnFinishedReceiver;
.super Ljava/lang/Object;
.source "ConnectivityService.java"

# interfaces
.implements Landroid/app/PendingIntent$OnFinished;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WakeLockOnFinishedReceiver"
.end annotation


# instance fields
.field private final mLock:Ljava/util/concurrent/atomic/AtomicReference;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/os/PowerManager$WakeLock;)V
    .registers 3

    .line 12083
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$WakeLockOnFinishedReceiver;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12084
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$WakeLockOnFinishedReceiver;->mLock:Ljava/util/concurrent/atomic/AtomicReference;

    .line 12085
    invoke-virtual {p2}, Landroid/os/PowerManager$WakeLock;->acquire()V

    return-void
.end method


# virtual methods
.method public onSendFinished(Landroid/app/PendingIntent;Landroid/content/Intent;ILjava/lang/String;Landroid/os/Bundle;)V
    .registers 6

    .line 12096
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Finished sending "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlog(Ljava/lang/String;)V

    .line 12097
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$WakeLockOnFinishedReceiver;->releaseLock()V

    .line 12098
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$WakeLockOnFinishedReceiver;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mreleasePendingNetworkRequestWithDelay(Landroid/net/connectivity/com/android/server/ConnectivityService;Landroid/app/PendingIntent;)V

    return-void
.end method

.method public releaseLock()V
    .registers 2

    .line 12089
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$WakeLockOnFinishedReceiver;->mLock:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager$WakeLock;

    if-eqz p0, :cond_e

    .line 12090
    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_e
    return-void
.end method
