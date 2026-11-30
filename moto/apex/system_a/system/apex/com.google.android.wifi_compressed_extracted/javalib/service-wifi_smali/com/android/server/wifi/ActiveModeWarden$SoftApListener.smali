.class Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;
.super Ljava/lang/Object;
.source "ActiveModeWarden.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeManager$Listener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ActiveModeWarden;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 2

    .line 1714
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeWarden-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;-><init>(Lcom/android/server/wifi/ActiveModeWarden;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic onRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 1714
    check-cast p1, Lcom/android/server/wifi/SoftApManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->onRoleChanged(Lcom/android/server/wifi/SoftApManager;)V

    return-void
.end method

.method public onRoleChanged(Lcom/android/server/wifi/SoftApManager;)V
    .registers 2

    .line 1725
    const-string p0, "WifiActiveModeWarden"

    const-string p1, "Role switched received on SoftApManager unexpectedly"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bridge synthetic onStartFailure(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 1714
    check-cast p1, Lcom/android/server/wifi/SoftApManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->onStartFailure(Lcom/android/server/wifi/SoftApManager;)V

    return-void
.end method

.method public onStartFailure(Lcom/android/server/wifi/SoftApManager;)V
    .registers 4

    .line 1739
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSoftApManagers(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1740
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmGraveyard(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ActiveModeWarden$Graveyard;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->inter(Lcom/android/server/wifi/SoftApManager;)V

    .line 1741
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mupdateBatteryStats(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 1742
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiController(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    move-result-object v0

    const v1, 0x26017

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    .line 1745
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SoftApManager start failed!"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiActiveModeWarden"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1746
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$minvokeOnRemovedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeManager;)V

    .line 1747
    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApManager;->getSoftApModeConfiguration()Lcom/android/server/wifi/SoftApModeConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result p1

    .line 1748
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mclearSoftApRestartingForCcChangeFlag(Lcom/android/server/wifi/ActiveModeWarden;I)V

    return-void
.end method

.method public bridge synthetic onStarted(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 1714
    check-cast p1, Lcom/android/server/wifi/SoftApManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->onStarted(Lcom/android/server/wifi/SoftApManager;)V

    return-void
.end method

.method public onStarted(Lcom/android/server/wifi/SoftApManager;)V
    .registers 3

    .line 1717
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mupdateBatteryStats(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 1718
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$minvokeOnAddedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeManager;)V

    .line 1719
    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApManager;->getSoftApModeConfiguration()Lcom/android/server/wifi/SoftApModeConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/SoftApModeConfiguration;->getTargetMode()I

    move-result p1

    .line 1720
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mclearSoftApRestartingForCcChangeFlag(Lcom/android/server/wifi/ActiveModeWarden;I)V

    return-void
.end method

.method public bridge synthetic onStopped(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 1714
    check-cast p1, Lcom/android/server/wifi/SoftApManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->onStopped(Lcom/android/server/wifi/SoftApManager;)V

    return-void
.end method

.method public onStopped(Lcom/android/server/wifi/SoftApManager;)V
    .registers 4

    .line 1730
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSoftApManagers(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1731
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmGraveyard(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ActiveModeWarden$Graveyard;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->inter(Lcom/android/server/wifi/SoftApManager;)V

    .line 1732
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mupdateBatteryStats(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 1733
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiController(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    move-result-object v0

    const v1, 0x2600f

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    .line 1734
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$SoftApListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$minvokeOnRemovedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeManager;)V

    return-void
.end method
