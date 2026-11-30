.class public Lcom/android/server/uwb/pm/PacsControleeSession$IdleState;
.super Lcom/android/x/uwb/com/android/internal/util/State;
.source "PacsControleeSession.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/pm/PacsControleeSession;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V
    .registers 2

    .line 289
    iput-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$IdleState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-direct {p0}, Lcom/android/x/uwb/com/android/internal/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 3

    .line 292
    iget-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$IdleState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v1, v0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_b

    .line 293
    const-string v1, "Enter IdleState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$000(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    .line 295
    :cond_b
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$IdleState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p0}, Lcom/android/server/uwb/pm/RangingSessionController;->getSpecificationInfo()Lcom/android/x/uwb/com/google/uwb/support/generic/GenericSpecificationParams;

    return-void
.end method

.method public exit()V
    .registers 2

    .line 300
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$IdleState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 301
    const-string v0, "Exit IdleState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, v0}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$100(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .registers 6

    .line 307
    iget-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$IdleState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v1, v0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_b

    .line 308
    const-string v1, "No message handled in IdleState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$200(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    .line 310
    :cond_b
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_43

    .line 317
    iget-object v2, p0, Lcom/android/server/uwb/pm/PacsControleeSession$IdleState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    const/4 v3, 0x2

    if-eq v0, v3, :cond_32

    .line 323
    iget-boolean p0, v2, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_4e

    .line 324
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " not handled in IdleState"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v2, p0}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$500(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    goto :goto_4e

    .line 317
    :cond_32
    iget-boolean p1, v2, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_3b

    .line 318
    const-string p1, "Starting OOB Discovery"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v2, p1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$400(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    .line 320
    :cond_3b
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$IdleState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mDiscoveryState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/x/uwb/com/android/internal/util/IState;)V

    goto :goto_4e

    .line 312
    :cond_43
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$IdleState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_4e

    .line 313
    const-string p1, "Pacs controlee session initialized"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$300(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    :cond_4e
    :goto_4e
    return v1
.end method
