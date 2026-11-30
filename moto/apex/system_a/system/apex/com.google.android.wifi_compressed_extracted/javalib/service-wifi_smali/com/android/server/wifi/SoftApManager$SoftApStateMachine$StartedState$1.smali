.class Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState$1;
.super Landroid/content/BroadcastReceiver;
.source "SoftApManager.java"


# instance fields
.field final synthetic this$2:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;)V
    .registers 2

    .line 1594
    iput-object p1, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState$1;->this$2:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 1597
    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState$1;->this$2:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;

    iget-object p0, p0, Lcom/android/server/wifi/SoftApManager$SoftApStateMachine$StartedState;->this$1:Lcom/android/server/wifi/SoftApManager$SoftApStateMachine;

    const-string p1, "plugged"

    const/4 v0, 0x0

    .line 1598
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/16 p2, 0x13

    .line 1597
    invoke-virtual {p0, p2, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method
