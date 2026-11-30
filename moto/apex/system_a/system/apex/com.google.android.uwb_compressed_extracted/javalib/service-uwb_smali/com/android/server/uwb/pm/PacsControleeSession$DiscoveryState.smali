.class public Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;
.super Lcom/android/x/uwb/com/android/internal/util/State;
.source "PacsControleeSession.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/pm/PacsControleeSession;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V
    .registers 2

    .line 331
    iput-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-direct {p0}, Lcom/android/x/uwb/com/android/internal/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 3

    .line 335
    iget-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v1, v0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_b

    .line 336
    const-string v1, "Enter DiscoveryState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$600(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    .line 338
    :cond_b
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    const/16 v0, 0x66

    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public exit()V
    .registers 2

    .line 343
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 344
    const-string v0, "Exit DiscoveryState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, v0}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$700(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .registers 3

    .line 350
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3d

    const/4 v0, 0x3

    if-eq p1, v0, :cond_25

    const/16 v0, 0x66

    if-eq p1, v0, :cond_3d

    const/16 v0, 0x69

    if-eq p1, v0, :cond_1d

    const/16 v0, 0xc9

    if-eq p1, v0, :cond_15

    goto :goto_4d

    .line 369
    :cond_15
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mTransportState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/x/uwb/com/android/internal/util/IState;)V

    goto :goto_4d

    .line 352
    :cond_1d
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    const-string p1, "Failed to advertise"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$800(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    goto :goto_4d

    .line 362
    :cond_25
    iget-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p1}, Lcom/android/server/uwb/pm/PacsControleeSession;->stopAdvertising()V

    .line 363
    iget-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v0, p1, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_35

    .line 364
    const-string v0, "Stopped advertising"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$1000(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    .line 366
    :cond_35
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-object p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mEndSessionState:Lcom/android/x/uwb/com/android/internal/util/State;

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/x/uwb/com/android/internal/util/IState;)V

    goto :goto_4d

    .line 356
    :cond_3d
    iget-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {p1}, Lcom/android/server/uwb/pm/PacsControleeSession;->startAdvertising()V

    .line 357
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$DiscoveryState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean p1, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_4d

    .line 358
    const-string p1, "Started advertising"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, p1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$900(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    :cond_4d
    :goto_4d
    const/4 p0, 0x1

    return p0
.end method
