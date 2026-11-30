.class Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$ActiveState;
.super Lcom/android/wifi/x/com/android/internal/util/State;
.source "SoftApManager.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)V
    .registers 2

    .line 1147
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$ActiveState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    invoke-direct {p0}, Lcom/android/wifi/x/com/android/internal/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;Lcom/android/server/wifi/SoftApManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$ActiveState;-><init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;)V

    return-void
.end method


# virtual methods
.method public exit()V
    .registers 3

    .line 1150
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$ActiveState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmModeListener(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/ActiveModeManager$Listener;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$ActiveState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v1, v1, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-interface {v0, v1}, Lcom/android/server/wifi/ActiveModeManager$Listener;->onStopped(Lcom/android/server/wifi/ActiveModeManager;)V

    .line 1151
    iget-object v0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$ActiveState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {v0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCmiMonitor(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/ClientModeImplMonitor;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$ActiveState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;->this$0:Lcom/android/server/wifi/SoftApManager;

    invoke-static {p0}, Lcom/android/server/wifi/SoftApManager;->-$$Nest$fgetmCmiListener(Lcom/android/server/wifi/SoftApManager;)Lcom/android/server/wifi/ClientModeImplListener;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/ClientModeImplMonitor;->unregisterListener(Lcom/android/server/wifi/ClientModeImplListener;)V

    return-void
.end method
