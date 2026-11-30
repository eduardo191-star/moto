.class public Lcom/android/server/uwb/pm/PacsControleeSession$SecureSessionState;
.super Lcom/android/x/uwb/com/android/internal/util/State;
.source "PacsControleeSession.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/pm/PacsControleeSession;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V
    .registers 2

    .line 411
    iput-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$SecureSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-direct {p0}, Lcom/android/x/uwb/com/android/internal/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 3

    .line 415
    iget-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$SecureSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v1, v0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_b

    .line 416
    const-string v1, "Enter SecureSessionState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$1300(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    .line 418
    :cond_b
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$SecureSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    const/16 v0, 0x12d

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public exit()V
    .registers 2

    .line 423
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$SecureSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 424
    const-string v0, "Exit SecureSessionState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, v0}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$1400(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .registers 3

    .line 430
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1d

    const/16 v0, 0x12d

    if-eq p1, v0, :cond_16

    const/16 v0, 0x12e

    if-eq p1, v0, :cond_e

    goto :goto_1b

    .line 435
    :cond_e
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$SecureSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mRangingState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/x/uwb/com/android/internal/util/IState;)V

    goto :goto_1b

    .line 432
    :cond_16
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$SecureSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-static {p0}, Lcom/android/server/uwb/pm/PacsControleeSession;->-$$Nest$msecureSessionInit(Lcom/android/server/uwb/pm/PacsControleeSession;)V

    :goto_1b
    const/4 p0, 0x1

    return p0

    .line 438
    :cond_1d
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$SecureSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-static {p0}, Lcom/android/server/uwb/pm/PacsControleeSession;->-$$Nest$fgetmSecureSession(Lcom/android/server/uwb/pm/PacsControleeSession;)Lcom/android/server/uwb/secure/SecureSession;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/secure/SecureSession;->terminateSession()V

    const/4 p0, 0x0

    return p0
.end method
