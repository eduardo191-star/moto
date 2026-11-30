.class public Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;
.super Lcom/android/x/uwb/com/android/internal/util/State;
.source "PacsControleeSession.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/pm/PacsControleeSession;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V
    .registers 2

    .line 376
    iput-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-direct {p0}, Lcom/android/x/uwb/com/android/internal/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 3

    .line 379
    iget-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v1, v0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_b

    .line 380
    const-string v1, "Enter TransportState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$1100(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    .line 382
    :cond_b
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p0}, Lcom/android/server/uwb/pm/PacsControleeSession;->transportServerInit()V

    return-void
.end method

.method public exit()V
    .registers 2

    .line 387
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 388
    const-string v0, "Exit TransportState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, v0}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$1200(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .registers 3

    .line 394
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_27

    const/16 v0, 0xca

    if-eq p1, v0, :cond_20

    const/16 v0, 0xcb

    if-eq p1, v0, :cond_e

    goto :goto_25

    .line 402
    :cond_e
    iget-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p1}, Lcom/android/server/uwb/pm/PacsControleeSession;->stopAdvertising()V

    .line 403
    iget-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p1}, Lcom/android/server/uwb/pm/PacsControleeSession;->transportServerStop()V

    .line 404
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mSecureSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/x/uwb/com/android/internal/util/IState;)V

    goto :goto_25

    .line 396
    :cond_20
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p0}, Lcom/android/server/uwb/pm/PacsControleeSession;->transportServerStart()V

    :goto_25
    const/4 p0, 0x1

    return p0

    .line 399
    :cond_27
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$TransportState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p0}, Lcom/android/server/uwb/pm/PacsControleeSession;->transportServerStop()V

    const/4 p0, 0x0

    return p0
.end method
