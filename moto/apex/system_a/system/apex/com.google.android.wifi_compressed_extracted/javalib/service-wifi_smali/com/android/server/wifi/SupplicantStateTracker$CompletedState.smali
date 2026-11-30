.class Lcom/android/server/wifi/SupplicantStateTracker$CompletedState;
.super Lcom/android/wifi/x/com/android/internal/util/State;
.source "SupplicantStateTracker.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SupplicantStateTracker;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SupplicantStateTracker;)V
    .registers 2

    .line 405
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker$CompletedState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-direct {p0}, Lcom/android/wifi/x/com/android/internal/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 3

    .line 408
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$CompletedState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/SupplicantStateTracker;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$CompletedState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$mgetTag(Lcom/android/server/wifi/SupplicantStateTracker;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_26
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .registers 6

    .line 412
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$CompletedState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/SupplicantStateTracker;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$CompletedState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$mgetTag(Lcom/android/server/wifi/SupplicantStateTracker;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    :cond_2d
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x24006

    if-eq v0, v1, :cond_36

    const/4 p0, 0x0

    return p0

    .line 415
    :cond_36
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/StateChangeResult;

    .line 416
    iget-object v0, p1, Lcom/android/server/wifi/StateChangeResult;->state:Landroid/net/wifi/SupplicantState;

    .line 417
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStateTracker$CompletedState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fgetmAuthFailureInSupplicantBroadcast(Lcom/android/server/wifi/SupplicantStateTracker;)Z

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStateTracker$CompletedState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v3}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fgetmAuthFailureReason(Lcom/android/server/wifi/SupplicantStateTracker;)I

    move-result v3

    invoke-static {v1, v0, v2, v3}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$msendSupplicantStateChangedBroadcast(Lcom/android/server/wifi/SupplicantStateTracker;Landroid/net/wifi/SupplicantState;ZI)V

    .line 423
    invoke-static {v0}, Landroid/net/wifi/SupplicantState;->isConnecting(Landroid/net/wifi/SupplicantState;)Z

    move-result v0

    if-eqz v0, :cond_52

    goto :goto_57

    .line 426
    :cond_52
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStateTracker$CompletedState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {p0, p1}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$mtransitionOnSupplicantStateChange(Lcom/android/server/wifi/SupplicantStateTracker;Lcom/android/server/wifi/StateChangeResult;)V

    :goto_57
    const/4 p0, 0x1

    return p0
.end method
