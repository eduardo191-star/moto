.class Lcom/android/server/wifi/WifiShellCommand$22;
.super Ljava/lang/Object;
.source "WifiShellCommand.java"

# interfaces
.implements Lcom/android/server/wifi/ClientMode$LinkProbeCallback;


# instance fields
.field final synthetic val$queue:Ljava/util/concurrent/ArrayBlockingQueue;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/util/concurrent/ArrayBlockingQueue;)V
    .registers 3

    .line 3932
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$22;->val$queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAck(I)V
    .registers 4

    .line 3935
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$22;->val$queue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Link probe succeeded after "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ms"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method public onFailure(I)V
    .registers 4

    .line 3940
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$22;->val$queue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Link probe failed with reason "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3941
    invoke-static {p1}, Lcom/android/server/wifi/ClientMode$LinkProbeCallback;->failureReasonToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3940
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method
