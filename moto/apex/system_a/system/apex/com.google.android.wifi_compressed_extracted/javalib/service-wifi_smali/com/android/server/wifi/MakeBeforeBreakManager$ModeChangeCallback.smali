.class Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;
.super Ljava/lang/Object;
.source "MakeBeforeBreakManager.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/MakeBeforeBreakManager;)V
    .registers 2

    .line 164
    iput-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/MakeBeforeBreakManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;-><init>(Lcom/android/server/wifi/MakeBeforeBreakManager;)V

    return-void
.end method


# virtual methods
.method public onActiveModeManagerAdded(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 4

    .line 167
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MakeBeforeBreakManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMbb()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_11

    .line 170
    :cond_d
    instance-of v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v0, :cond_12

    :goto_11
    return-void

    .line 174
    :cond_12
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$mrecoverPrimary(Lcom/android/server/wifi/MakeBeforeBreakManager;)V

    .line 175
    invoke-interface {p1}, Lcom/android/server/wifi/ActiveModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$Role;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v0, v1, :cond_26

    .line 176
    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$mtransitionToState(Lcom/android/server/wifi/MakeBeforeBreakManager;I)V

    return-void

    .line 178
    :cond_26
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, " MBB expects ROLE_CLIENT_SECONDARY_TRANSIENT but got "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 179
    invoke-interface {p1}, Lcom/android/server/wifi/ActiveModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$Role;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 178
    const-string p1, "WifiMbbManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onActiveModeManagerRemoved(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 7

    .line 185
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MakeBeforeBreakManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMbb()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_11

    .line 188
    :cond_d
    instance-of v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v0, :cond_12

    :goto_11
    return-void

    .line 192
    :cond_12
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 194
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/MakeBeforeBreakManager;)Z

    move-result v0

    const-string v1, "WifiMbbManager"

    if-eqz v0, :cond_3d

    .line 195
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$fgetmInternalState(Lcom/android/server/wifi/MakeBeforeBreakManager;)I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_3d

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " ClientModeManager "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " removed because internet validation failed."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    :cond_3d
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$fgetmMakeBeforeBreakInfo(Lcom/android/server/wifi/MakeBeforeBreakManager;)Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_a1

    .line 201
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$fgetmMakeBeforeBreakInfo(Lcom/android/server/wifi/MakeBeforeBreakManager;)Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->oldPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v3, 0x1

    if-ne p1, v0, :cond_53

    move v0, v3

    goto :goto_54

    :cond_53
    move v0, v2

    .line 202
    :goto_54
    iget-object v4, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v4}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$fgetmMakeBeforeBreakInfo(Lcom/android/server/wifi/MakeBeforeBreakManager;)Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    move-result-object v4

    iget-object v4, v4, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->newPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    if-ne p1, v4, :cond_5f

    goto :goto_60

    :cond_5f
    move v3, v2

    :goto_60
    if-nez v0, :cond_64

    if-eqz v3, :cond_a1

    .line 204
    :cond_64
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v4, "MBB CMM stopped, aborting: oldPrimary="

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v4}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$fgetmMakeBeforeBreakInfo(Lcom/android/server/wifi/MakeBeforeBreakManager;)Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    move-result-object v4

    iget-object v4, v4, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->oldPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " stopped="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " newPrimary="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$fgetmMakeBeforeBreakInfo(Lcom/android/server/wifi/MakeBeforeBreakManager;)Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;->newPrimary:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    iget-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$fputmMakeBeforeBreakInfo(Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/MakeBeforeBreakManager$MakeBeforeBreakInfo;)V

    .line 212
    :cond_a1
    iget-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$mrecoverPrimary(Lcom/android/server/wifi/MakeBeforeBreakManager;)V

    .line 213
    iget-object p1, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$mtriggerOnStoppedListenersIfNoMoreSecondaryTransientCmms(Lcom/android/server/wifi/MakeBeforeBreakManager;)V

    .line 214
    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {p0, v2}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$mtransitionToState(Lcom/android/server/wifi/MakeBeforeBreakManager;I)V

    return-void
.end method

.method public onActiveModeManagerRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 3

    .line 219
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MakeBeforeBreakManager;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isStaStaConcurrencySupportedForMbb()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_11

    .line 222
    :cond_d
    instance-of v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    if-nez v0, :cond_12

    :goto_11
    return-void

    .line 225
    :cond_12
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 227
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$mrecoverPrimary(Lcom/android/server/wifi/MakeBeforeBreakManager;)V

    .line 228
    iget-object v0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$mmaybeContinueMakeBeforeBreak(Lcom/android/server/wifi/MakeBeforeBreakManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 229
    iget-object p0, p0, Lcom/android/server/wifi/MakeBeforeBreakManager$ModeChangeCallback;->this$0:Lcom/android/server/wifi/MakeBeforeBreakManager;

    invoke-static {p0}, Lcom/android/server/wifi/MakeBeforeBreakManager;->-$$Nest$mtriggerOnStoppedListenersIfNoMoreSecondaryTransientCmms(Lcom/android/server/wifi/MakeBeforeBreakManager;)V

    return-void
.end method
