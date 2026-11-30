.class Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;
.super Lcom/android/wifi/x/com/android/internal/util/State;
.source "SupplicantStateTracker.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SupplicantStateTracker;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SupplicantStateTracker;)V
    .registers 2

    .line 286
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-direct {p0}, Lcom/android/wifi/x/com/android/internal/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 3

    .line 289
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/SupplicantStateTracker;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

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
    .registers 7

    .line 293
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/SupplicantStateTracker;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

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

    .line 294
    :cond_2d
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_84

    .line 314
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$mgetTag(Lcom/android/server/wifi/SupplicantStateTracker;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Ignoring "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_83

    .line 296
    :pswitch_4b
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v0, v1}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fputmAuthFailureInSupplicantBroadcast(Lcom/android/server/wifi/SupplicantStateTracker;Z)V

    .line 297
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/AuthenticationFailureEventInfo;

    if-eqz p1, :cond_83

    .line 300
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    iget p1, p1, Lcom/android/server/wifi/AuthenticationFailureEventInfo;->reasonCode:I

    invoke-static {p0, p1}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fputmAuthFailureReason(Lcom/android/server/wifi/SupplicantStateTracker;I)V

    goto :goto_83

    .line 304
    :pswitch_5e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/StateChangeResult;

    .line 305
    iget-object v0, p1, Lcom/android/server/wifi/StateChangeResult;->state:Landroid/net/wifi/SupplicantState;

    .line 306
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fgetmAuthFailureInSupplicantBroadcast(Lcom/android/server/wifi/SupplicantStateTracker;)Z

    move-result v3

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v4}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fgetmAuthFailureReason(Lcom/android/server/wifi/SupplicantStateTracker;)I

    move-result v4

    invoke-static {v2, v0, v3, v4}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$msendSupplicantStateChangedBroadcast(Lcom/android/server/wifi/SupplicantStateTracker;Landroid/net/wifi/SupplicantState;ZI)V

    .line 308
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fputmAuthFailureInSupplicantBroadcast(Lcom/android/server/wifi/SupplicantStateTracker;Z)V

    .line 309
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {v0, v2}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$fputmAuthFailureReason(Lcom/android/server/wifi/SupplicantStateTracker;I)V

    .line 310
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStateTracker$DefaultState;->this$0:Lcom/android/server/wifi/SupplicantStateTracker;

    invoke-static {p0, p1}, Lcom/android/server/wifi/SupplicantStateTracker;->-$$Nest$mtransitionOnSupplicantStateChange(Lcom/android/server/wifi/SupplicantStateTracker;Lcom/android/server/wifi/StateChangeResult;)V

    :cond_83
    :goto_83
    return v1

    :pswitch_data_84
    .packed-switch 0x24006
        :pswitch_5e
        :pswitch_4b
    .end packed-switch
.end method
