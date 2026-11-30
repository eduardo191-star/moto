.class public Lcom/android/server/wifi/util/WaitingState;
.super Lcom/android/wifi/x/com/android/internal/util/State;
.source "WaitingState.java"


# instance fields
.field private final mParentStateMachine:Lcom/android/wifi/x/com/android/internal/util/StateMachine;


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine;)V
    .registers 2

    .line 50
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/internal/util/State;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/server/wifi/util/WaitingState;->mParentStateMachine:Lcom/android/wifi/x/com/android/internal/util/StateMachine;

    return-void
.end method

.method public static wasMessageInWaitingState(Landroid/os/Message;)Z
    .registers 3

    .line 82
    invoke-virtual {p0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p0

    const-string v0, "__waiting_state_message_was_waiting"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public processMessage(Landroid/os/Message;)Z
    .registers 6

    .line 56
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0xffffff

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1f

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "__waiting_state_transition_state_command"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 58
    iget-object p0, p0, Lcom/android/server/wifi/util/WaitingState;->mParentStateMachine:Lcom/android/wifi/x/com/android/internal/util/StateMachine;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/wifi/x/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto :goto_2d

    .line 60
    :cond_1f
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "__waiting_state_message_was_waiting"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 61
    iget-object p0, p0, Lcom/android/server/wifi/util/WaitingState;->mParentStateMachine:Lcom/android/wifi/x/com/android/internal/util/StateMachine;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    :goto_2d
    return v2
.end method

.method public sendTransitionStateCommand(Lcom/android/wifi/x/com/android/internal/util/State;)V
    .registers 5

    .line 73
    iget-object v0, p0, Lcom/android/server/wifi/util/WaitingState;->mParentStateMachine:Lcom/android/wifi/x/com/android/internal/util/StateMachine;

    const v1, 0xffffff

    invoke-virtual {v0, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 74
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "__waiting_state_transition_state_command"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 75
    iget-object p0, p0, Lcom/android/server/wifi/util/WaitingState;->mParentStateMachine:Lcom/android/wifi/x/com/android/internal/util/StateMachine;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void
.end method
