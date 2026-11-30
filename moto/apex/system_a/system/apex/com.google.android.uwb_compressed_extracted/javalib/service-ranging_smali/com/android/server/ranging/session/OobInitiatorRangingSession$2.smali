.class Lcom/android/server/ranging/session/OobInitiatorRangingSession$2;
.super Ljava/lang/Object;
.source "OobInitiatorRangingSession.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;


# instance fields
.field final synthetic val$peer:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V
    .registers 3

    .line 387
    iput-object p2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$2;->val$peer:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .registers 5

    .line 395
    invoke-static {}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to send stop request to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$2;->val$peer:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    .line 387
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$2;->onSuccess(Ljava/lang/Void;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Void;)V
    .registers 4

    .line 390
    invoke-static {}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Sent stop request to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$2;->val$peer:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
