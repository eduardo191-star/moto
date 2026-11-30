.class Lcom/android/server/wifi/WifiShellCommand$12;
.super Ljava/lang/Object;
.source "WifiShellCommand.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDialogManager$P2pInvitationReceivedDialogCallback;


# instance fields
.field final synthetic val$p2pInvRecQueue:Ljava/util/concurrent/ArrayBlockingQueue;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiShellCommand;Ljava/util/concurrent/ArrayBlockingQueue;)V
    .registers 3

    .line 1982
    iput-object p2, p0, Lcom/android/server/wifi/WifiShellCommand$12;->val$p2pInvRecQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccepted(Ljava/lang/String;)V
    .registers 4

    .line 1985
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$12;->val$p2pInvRecQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invitation accepted with optionalPin="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method public onDeclined()V
    .registers 2

    .line 1991
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$12;->val$p2pInvRecQueue:Ljava/util/concurrent/ArrayBlockingQueue;

    const-string v0, "Invitation declined"

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    return-void
.end method
