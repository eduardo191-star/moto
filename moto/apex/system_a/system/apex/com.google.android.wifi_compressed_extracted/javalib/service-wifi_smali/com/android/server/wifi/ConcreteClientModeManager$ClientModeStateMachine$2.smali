.class Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;
.super Ljava/lang/Object;
.source "ConcreteClientModeManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$InterfaceCallback;


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)V
    .registers 2

    .line 792
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDestroyed(Ljava/lang/String;)V
    .registers 5

    .line 795
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_65

    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    .line 796
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "STA iface "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " was destroyed, stopping client mode"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 802
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object p1

    .line 806
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    if-nez p1, :cond_4e

    .line 803
    iget-object p1, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Received mWifiNativeInterfaceCallback.onDestroyed callback when no ClientModeImpl instance is active."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_57

    .line 806
    :cond_4e
    iget-object p1, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/ClientModeImpl;->handleIfaceDestroyed()V

    .line 810
    :goto_57
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;)V

    .line 811
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    :cond_65
    return-void
.end method

.method public onDown(Ljava/lang/String;)V
    .registers 3

    .line 824
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 825
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    const/4 p1, 0x3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    :cond_1f
    return-void
.end method

.method public onUp(Ljava/lang/String;)V
    .registers 3

    .line 817
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 818
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    const/4 p1, 0x3

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    :cond_1f
    return-void
.end method
