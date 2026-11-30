.class public Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;
.super Lcom/android/x/uwb/com/android/internal/util/State;
.source "PacsControleeSession.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/pm/PacsControleeSession;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V
    .registers 2

    .line 446
    iput-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-direct {p0}, Lcom/android/x/uwb/com/android/internal/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 2

    .line 449
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 450
    const-string v0, "Enter RangingState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, v0}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$1500(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method public exit()V
    .registers 2

    .line 456
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 457
    const-string v0, "Exit RangingState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, v0}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$1600(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .registers 5

    .line 463
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_77

    const/4 v1, 0x3

    if-eq v0, v1, :cond_66

    const/16 v1, 0x191

    if-eq v0, v1, :cond_23

    const/16 p1, 0x192

    if-eq v0, p1, :cond_77

    const/16 p1, 0x195

    if-eq v0, p1, :cond_16

    goto/16 :goto_87

    .line 500
    :cond_16
    iget-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p1}, Lcom/android/server/uwb/pm/RangingSessionController;->closeRanging()V

    .line 501
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mEndSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/x/uwb/com/android/internal/util/IState;)V

    goto :goto_87

    .line 466
    :cond_23
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    const-string v1, "PacsControleeSession"

    if-nez v0, :cond_34

    .line 467
    const-string p1, "Session data is not available."

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->stopSession()V

    goto :goto_87

    .line 471
    :cond_34
    iget-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-object v0, v0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v2}, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->setSessionId(I)V

    .line 472
    iget-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-object v0, v0, Lcom/android/server/uwb/pm/RangingSessionController;->mSessionInfo:Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/secure/csml/SessionData;

    iput-object p1, v0, Lcom/android/server/uwb/pm/RangingSessionController$SessionInfo;->mSessionData:Lcom/android/server/uwb/secure/csml/SessionData;

    .line 475
    :try_start_47
    const-string p1, "Starting ranging session"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    iget-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p1}, Lcom/android/server/uwb/pm/RangingSessionController;->openRangingSession()V
    :try_end_51
    .catch Landroid/os/RemoteException; {:try_start_47 .. :try_end_51} :catch_52

    goto :goto_60

    :catch_52
    move-exception p1

    .line 478
    const-string v0, "Ranging session start failed"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 479
    iget-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {v0}, Lcom/android/server/uwb/pm/RangingSessionController;->stopSession()V

    .line 480
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    .line 482
    :goto_60
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p0}, Lcom/android/server/uwb/pm/PacsControleeSession;->stopAdvertising()V

    goto :goto_87

    .line 493
    :cond_66
    iget-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p1}, Lcom/android/server/uwb/pm/RangingSessionController;->stopRanging()V

    .line 494
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_87

    .line 495
    const-string p1, "Stopped ranging session"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$1800(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    goto :goto_87

    .line 486
    :cond_77
    iget-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p1}, Lcom/android/server/uwb/pm/RangingSessionController;->startRanging()V

    .line 487
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$RangingState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_87

    .line 488
    const-string p1, "Started ranging"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$1700(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    :cond_87
    :goto_87
    const/4 p0, 0x1

    return p0
.end method
