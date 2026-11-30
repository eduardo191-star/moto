.class Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler$HaltingState;
.super Lcom/android/wifi/x/com/android/internal/util/State;
.source "StateMachine.java"


# instance fields
.field final synthetic this$0:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;


# direct methods
.method private constructor <init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)V
    .registers 2

    .line 779
    iput-object p1, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler$HaltingState;->this$0:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-direct {p0}, Lcom/android/wifi/x/com/android/internal/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;Lcom/android/wifi/x/com/android/internal/util/StateMachine-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler$HaltingState;-><init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)V

    return-void
.end method


# virtual methods
.method public processMessage(Landroid/os/Message;)Z
    .registers 2

    .line 782
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler$HaltingState;->this$0:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmSm(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Lcom/android/wifi/x/com/android/internal/util/StateMachine;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->haltedProcessMessage(Landroid/os/Message;)V

    const/4 p0, 0x1

    return p0
.end method
