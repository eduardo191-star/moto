.class Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$HaltingState;
.super Landroid/net/connectivity/com/android/internal/util/State;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HaltingState"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;)V
    .registers 2

    .line 779
    iput-object p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$HaltingState;->this$0:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/internal/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;Landroid/net/connectivity/com/android/internal/util/StateMachine-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$HaltingState;-><init>(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;)V

    return-void
.end method


# virtual methods
.method public processMessage(Landroid/os/Message;)Z
    .registers 2

    .line 782
    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$HaltingState;->this$0:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmSm(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;)Landroid/net/connectivity/com/android/internal/util/StateMachine;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->haltedProcessMessage(Landroid/os/Message;)V

    const/4 p0, 0x1

    return p0
.end method
