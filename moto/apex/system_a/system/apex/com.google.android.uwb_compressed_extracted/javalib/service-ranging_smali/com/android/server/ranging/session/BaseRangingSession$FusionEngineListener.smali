.class Lcom/android/server/ranging/session/BaseRangingSession$FusionEngineListener;
.super Ljava/lang/Object;
.source "BaseRangingSession.java"

# interfaces
.implements Lcom/android/server/ranging/fusion/FusionEngine$Callback;


# instance fields
.field private final mPeer:Landroid/ranging/RangingDevice;

.field final synthetic this$0:Lcom/android/server/ranging/session/BaseRangingSession;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/session/BaseRangingSession;Landroid/ranging/RangingDevice;)V
    .registers 3

    .line 426
    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession$FusionEngineListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 427
    iput-object p2, p0, Lcom/android/server/ranging/session/BaseRangingSession$FusionEngineListener;->mPeer:Landroid/ranging/RangingDevice;

    return-void
.end method


# virtual methods
.method public onData(Landroid/ranging/RangingData;)V
    .registers 5

    .line 432
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession$FusionEngineListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    monitor-enter v0

    .line 433
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession$FusionEngineListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v1}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/session/BaseRangingSession;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPING:Lcom/android/server/ranging/session/BaseRangingSession$State;

    if-eq v1, v2, :cond_29

    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession$FusionEngineListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v1}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/session/BaseRangingSession;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v1

    .line 434
    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPED:Lcom/android/server/ranging/session/BaseRangingSession$State;

    if-eq v1, v2, :cond_29

    .line 436
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession$FusionEngineListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession$FusionEngineListener;->mPeer:Landroid/ranging/RangingDevice;

    invoke-virtual {v1, p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->onResults(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V

    goto :goto_29

    :catchall_27
    move-exception p0

    goto :goto_2b

    .line 438
    :cond_29
    :goto_29
    monitor-exit v0

    return-void

    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_27

    throw p0
.end method
