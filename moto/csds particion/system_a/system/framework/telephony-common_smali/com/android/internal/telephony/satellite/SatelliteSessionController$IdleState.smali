.class Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;
.super Lcom/android/internal/telephony/State;
.source "SatelliteSessionController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/satellite/SatelliteSessionController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IdleState"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;


# direct methods
.method private constructor blacklist <init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 587
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-direct {p0}, Lcom/android/internal/telephony/State;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)V

    return-void
.end method

.method private blacklist disableCellularModemWhileSatelliteModeIsOn()V
    .registers 4

    .line 660
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmLock(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 661
    :try_start_7
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmIsDisableCellularModemInProgress(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 662
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    const-string v1, "Cellular scanning is already being disabled"

    invoke-static {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Ljava/lang/String;)V

    .line 663
    monitor-exit v0

    return-void

    :catchall_18
    move-exception p0

    goto :goto_33

    .line 666
    :cond_1a
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fputmIsDisableCellularModemInProgress(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Z)V

    .line 667
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    const/4 v2, 0x5

    .line 668
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    .line 669
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmSatelliteModemInterface(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->enableCellularModemWhileSatelliteModeIsOn(ZLandroid/os/Message;)V

    .line 671
    monitor-exit v0

    return-void

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_7 .. :try_end_34} :catchall_18

    throw p0
.end method

.method private blacklist handleEventDatagramTransferStateChanged(Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 623
    iget v0, p1, Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;->sendState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_29

    iget p1, p1, Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;->receiveState:I

    const/4 v1, 0x4

    if-ne p1, v1, :cond_b

    goto :goto_29

    :cond_b
    const/16 v1, 0x8

    if-eq v0, v1, :cond_11

    if-ne p1, v1, :cond_46

    .line 635
    :cond_11
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmSatelliteController(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteAttachRequired()Z

    move-result p1

    if-eqz p1, :cond_21

    .line 636
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->disableCellularModemWhileSatelliteModeIsOn()V

    goto :goto_46

    .line 638
    :cond_21
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    const-string p1, "Unexpected transferring state received for non-NB-IOT NTN"

    invoke-static {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$mploge(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Ljava/lang/String;)V

    goto :goto_46

    .line 626
    :cond_29
    :goto_29
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmSatelliteController(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteAttachRequired()Z

    move-result p1

    if-eqz p1, :cond_3d

    .line 627
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    const-string p1, "Unexpected transferring state received for NB-IOT NTN"

    invoke-static {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$mploge(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Ljava/lang/String;)V

    goto :goto_46

    .line 629
    :cond_3d
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmTransferringState(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteSessionController$TransferringState;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    :cond_46
    :goto_46
    return-void
.end method

.method private blacklist handleEventDisableCellularModemWhileSatelliteModeIsOnDone(Landroid/os/AsyncResult;)V
    .registers 4
    .param p1    # Landroid/os/AsyncResult;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 645
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmLock(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 646
    :try_start_7
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmIsDisableCellularModemInProgress(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 647
    const-string v1, "DisableCellularModemWhileSatelliteModeIsOnDone"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_23

    .line 650
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmNotConnectedState(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteSessionController$NotConnectedState;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    goto :goto_23

    :catchall_21
    move-exception p0

    goto :goto_33

    .line 652
    :cond_23
    :goto_23
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fputmIsDisableCellularModemInProgress(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Z)V

    goto :goto_31

    .line 654
    :cond_2a
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    const-string p1, "DisableCellularModemWhileSatelliteModeIsOn is not in progress"

    invoke-static {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$mploge(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Ljava/lang/String;)V

    .line 656
    :goto_31
    monitor-exit v0

    return-void

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_7 .. :try_end_34} :catchall_21

    throw p0
.end method


# virtual methods
.method public blacklist enter()V
    .registers 5

    .line 590
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    const-string v1, "Entering IdleState"

    invoke-static {v0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Ljava/lang/String;)V

    .line 591
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fputmCurrentState(Lcom/android/internal/telephony/satellite/SatelliteSessionController;I)V

    .line 592
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    iget-object v0, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsSendingTriggeredDuringTransferringState:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 593
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$mstopNbIotInactivityTimer(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)V

    .line 595
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmSatelliteModemInterface(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->enableCellularModemWhileSatelliteModeIsOn(ZLandroid/os/Message;)V

    .line 596
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {p0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$mnotifyStateChangedEvent(Lcom/android/internal/telephony/satellite/SatelliteSessionController;I)V

    return-void
.end method

.method public blacklist exit()V
    .registers 3

    .line 676
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    const-string v1, "Exiting IdleState"

    invoke-static {v0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Ljava/lang/String;)V

    .line 677
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmSatelliteController(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteAttachRequired()Z

    move-result v0

    if-nez v0, :cond_1e

    .line 679
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$fgetmSatelliteModemInterface(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->enableCellularModemWhileSatelliteModeIsOn(ZLandroid/os/Message;)V

    :cond_1e
    return-void
.end method

.method public blacklist processMessage(Landroid/os/Message;)Z
    .registers 6

    .line 601
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "IdleState: processing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->getWhatToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Ljava/lang/String;)V

    .line 602
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_54

    const/4 v2, 0x3

    if-eq v0, v2, :cond_43

    const/4 v2, 0x5

    if-eq v0, v2, :cond_3b

    const/4 v2, 0x7

    if-eq v0, v2, :cond_2d

    goto :goto_5b

    .line 614
    :cond_2d
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$mhandleSatelliteEnablementStarted(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Z)V

    goto :goto_5b

    .line 610
    :cond_3b
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->handleEventDisableCellularModemWhileSatelliteModeIsOnDone(Landroid/os/AsyncResult;)V

    goto :goto_5b

    .line 607
    :cond_43
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->this$0:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    xor-int/2addr p1, v1

    const-string v0, "IdleState"

    invoke-static {p0, p1, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->-$$Nest$mhandleSatelliteEnabledStateChanged(Lcom/android/internal/telephony/satellite/SatelliteSessionController;ZLjava/lang/String;)V

    goto :goto_5b

    .line 604
    :cond_54
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;->handleEventDatagramTransferStateChanged(Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;)V

    :goto_5b
    return v1
.end method
