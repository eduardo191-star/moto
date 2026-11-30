.class public Lcom/android/server/uwb/pm/PacsControleeSession$EndSessionState;
.super Lcom/android/x/uwb/com/android/internal/util/State;
.source "PacsControleeSession.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/pm/PacsControleeSession;


# direct methods
.method public constructor <init>(Lcom/android/server/uwb/pm/PacsControleeSession;)V
    .registers 2

    .line 508
    iput-object p1, p0, Lcom/android/server/uwb/pm/PacsControleeSession$EndSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-direct {p0}, Lcom/android/x/uwb/com/android/internal/util/State;-><init>()V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 3

    .line 512
    iget-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$EndSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v1, v0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_b

    .line 513
    const-string v1, "Enter EndSessionState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$1900(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    .line 515
    :cond_b
    iget-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$EndSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-virtual {v0}, Lcom/android/server/uwb/pm/PacsControleeSession;->stopAdvertising()V

    .line 516
    iget-object v0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$EndSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-static {v0}, Lcom/android/server/uwb/pm/PacsControleeSession;->-$$Nest$fgetmSecureSession(Lcom/android/server/uwb/pm/PacsControleeSession;)Lcom/android/server/uwb/secure/SecureSession;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 517
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$EndSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    invoke-static {p0}, Lcom/android/server/uwb/pm/PacsControleeSession;->-$$Nest$fgetmSecureSession(Lcom/android/server/uwb/pm/PacsControleeSession;)Lcom/android/server/uwb/secure/SecureSession;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/uwb/secure/SecureSession;->terminateSession()V

    :cond_21
    return-void
.end method

.method public exit()V
    .registers 2

    .line 523
    iget-object p0, p0, Lcom/android/server/uwb/pm/PacsControleeSession$EndSessionState;->this$0:Lcom/android/server/uwb/pm/PacsControleeSession;

    iget-boolean v0, p0, Lcom/android/server/uwb/pm/RangingSessionController;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_b

    .line 524
    const-string v0, "Exit EndSessionState"

    # invokes: Lcom/android/x/uwb/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V
    invoke-static {p0, v0}, Lcom/android/server/uwb/pm/PacsControleeSession;->access$2000(Lcom/android/server/uwb/pm/PacsControleeSession;Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method public processMessage(Landroid/os/Message;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method
