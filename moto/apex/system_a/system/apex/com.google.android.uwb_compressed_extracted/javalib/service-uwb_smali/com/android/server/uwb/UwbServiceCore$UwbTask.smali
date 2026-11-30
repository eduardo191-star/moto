.class Lcom/android/server/uwb/UwbServiceCore$UwbTask;
.super Landroid/os/Handler;
.source "UwbServiceCore.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/UwbServiceCore;


# direct methods
.method static bridge synthetic -$$Nest$mcomputeAndNotifyAdapterStateChange(Lcom/android/server/uwb/UwbServiceCore$UwbTask;ILjava/lang/String;Ljava/util/Optional;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->computeAndNotifyAdapterStateChange(ILjava/lang/String;Ljava/util/Optional;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/uwb/UwbServiceCore;Landroid/os/Looper;)V
    .registers 3

    .line 1237
    iput-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    .line 1238
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method

.method private computeAndNotifyAdapterStateChange(ILjava/lang/String;Ljava/util/Optional;)V
    .registers 6

    .line 1487
    invoke-static {p2}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1488
    invoke-virtual {p3}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1489
    invoke-virtual {p3}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x53

    if-ne v0, v1, :cond_1b

    :cond_1a
    const/4 p1, 0x5

    .line 1494
    :cond_1b
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p0, p2, p3}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$mcomputeAdapterState(Lcom/android/server/uwb/UwbServiceCore;Ljava/lang/String;Ljava/util/Optional;)I

    move-result p2

    invoke-virtual {p0, p2, p1}, Lcom/android/server/uwb/UwbServiceCore;->notifyAdapterState(II)V

    return-void
.end method

.method private deInitializeHw()V
    .registers 6

    .line 1383
    new-instance v0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;

    const-string v1, "handleDisable"

    const/16 v2, 0x2710

    invoke-direct {v0, p0, v1, v2}, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;-><init>(Lcom/android/server/uwb/UwbServiceCore$UwbTask;Ljava/lang/String;I)V

    .line 1384
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1387
    :try_start_c
    const-string v1, "UwbServiceCore"

    const-string v2, "Deinitialization start ..."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1388
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    monitor-enter v1
    :try_end_1a
    .catchall {:try_start_c .. :try_end_1a} :catchall_4b

    .line 1389
    :try_start_1a
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v2}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 1390
    monitor-exit v1
    :try_end_24
    .catchall {:try_start_1a .. :try_end_24} :catchall_c8

    .line 1391
    :try_start_24
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmSessionManager(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbSessionManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager;->deInitAllSession()V

    .line 1392
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/jni/NativeUwbManager;->doDeinitialize()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_4e

    .line 1393
    const-string v1, "UwbServiceCore"

    const-string v3, "Error disabling UWB"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1394
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbMetrics;

    move-result-object v1

    invoke-virtual {v1, v2, v2, v2}, Lcom/android/server/uwb/UwbMetrics;->logUwbStateChangeEvent(ZZZ)V

    goto :goto_5f

    :catchall_4b
    move-exception v1

    goto/16 :goto_cb

    .line 1396
    :cond_4e
    const-string v1, "UwbServiceCore"

    const-string v3, "Deinitialization success"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1397
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbMetrics;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3, v2}, Lcom/android/server/uwb/UwbMetrics;->logUwbStateChangeEvent(ZZZ)V

    .line 1400
    :goto_5f
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipIds()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_71
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_83

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1401
    iget-object v4, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v4, v2, v3}, Lcom/android/server/uwb/UwbServiceCore;->updateDeviceState(ILjava/lang/String;)V

    goto :goto_71

    .line 1403
    :cond_83
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v1, v2}, Lcom/android/server/uwb/UwbServiceCore;->getAdapterStateFromDeviceState(I)I

    move-result v1

    .line 1404
    iget-object v3, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v3, v2}, Lcom/android/server/uwb/UwbServiceCore;->getReasonFromDeviceState(I)I

    move-result v2

    .line 1405
    iget-object v3, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v3}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbClientHwState(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->shouldHwBeEnabled()Z

    move-result v3

    if-nez v3, :cond_9d

    const/4 v1, 0x3

    move v2, v1

    .line 1411
    :cond_9d
    iget-object v3, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v3, v1, v2}, Lcom/android/server/uwb/UwbServiceCore;->notifyAdapterState(II)V
    :try_end_a2
    .catchall {:try_start_24 .. :try_end_a2} :catchall_4b

    .line 1413
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    monitor-enter v1

    .line 1414
    :try_start_a9
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v2}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v2

    if-eqz v2, :cond_c1

    .line 1415
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    goto :goto_c1

    :catchall_bf
    move-exception p0

    goto :goto_c6

    .line 1417
    :cond_c1
    :goto_c1
    monitor-exit v1
    :try_end_c2
    .catchall {:try_start_a9 .. :try_end_c2} :catchall_bf

    .line 1418
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->cancel()V

    return-void

    .line 1417
    :goto_c6
    :try_start_c6
    monitor-exit v1
    :try_end_c7
    .catchall {:try_start_c6 .. :try_end_c7} :catchall_bf

    throw p0

    :catchall_c8
    move-exception v2

    .line 1390
    :try_start_c9
    monitor-exit v1
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_c8

    :try_start_ca
    throw v2
    :try_end_cb
    .catchall {:try_start_ca .. :try_end_cb} :catchall_4b

    .line 1413
    :goto_cb
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v2}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    monitor-enter v2

    .line 1414
    :try_start_d2
    iget-object v3, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v3}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v3

    if-eqz v3, :cond_ea

    .line 1415
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    goto :goto_ea

    :catchall_e8
    move-exception p0

    goto :goto_ef

    .line 1417
    :cond_ea
    :goto_ea
    monitor-exit v2
    :try_end_eb
    .catchall {:try_start_d2 .. :try_end_eb} :catchall_e8

    .line 1418
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->cancel()V

    .line 1419
    throw v1

    .line 1417
    :goto_ef
    :try_start_ef
    monitor-exit v2
    :try_end_f0
    .catchall {:try_start_ef .. :try_end_f0} :catchall_e8

    throw p0
.end method

.method private handleDisable(Z)V
    .registers 4

    .line 1443
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fputmSetEnabled(Lcom/android/server/uwb/UwbServiceCore;Z)V

    if-nez p1, :cond_42

    .line 1444
    iget-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$misUwbEnabledInternal(Lcom/android/server/uwb/UwbServiceCore;)Z

    move-result p1

    if-nez p1, :cond_42

    .line 1445
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "UWB chip is already disabled, adapter state = "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    .line 1446
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore;->getAdapterState()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1445
    const-string v0, "UwbServiceCore"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1447
    iget-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmLastAdapterStateNotification(Lcom/android/server/uwb/UwbServiceCore;)I

    move-result p1

    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore;->getAdapterState()I

    move-result v0

    if-eq p1, v0, :cond_41

    .line 1448
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    .line 1449
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbServiceCore;->getAdapterState()I

    move-result p1

    const/4 v0, 0x3

    .line 1448
    invoke-virtual {p0, p1, v0}, Lcom/android/server/uwb/UwbServiceCore;->notifyAdapterState(II)V

    :cond_41
    return-void

    .line 1454
    :cond_42
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->deInitializeHw()V

    return-void
.end method

.method private handleEnable()V
    .registers 4

    .line 1424
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fputmSetEnabled(Lcom/android/server/uwb/UwbServiceCore;Z)V

    .line 1425
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$misUwbEnabledInternal(Lcom/android/server/uwb/UwbServiceCore;)Z

    move-result v0

    .line 1430
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    .line 1425
    const-string v2, "UwbServiceCore"

    if-eqz v0, :cond_28

    .line 1426
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "UWB chip is already enabled, notify adapter state = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1427
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbServiceCore;->getAdapterState()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1426
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1430
    :cond_28
    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbClientHwState(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->shouldHwBeEnabled()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 1431
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->initializeHw()V

    return-void

    .line 1433
    :cond_36
    const-string v0, "UWB Hw not requested, not enabling"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1436
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    const/4 v0, 0x3

    invoke-virtual {p0, v0, v0}, Lcom/android/server/uwb/UwbServiceCore;->notifyAdapterState(II)V

    return-void
.end method

.method private handleHwDisable(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;)V
    .registers 6

    .line 1471
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbClientHwState(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->isEnabled(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;)Z

    move-result v0

    const-string v1, "UwbServiceCore"

    if-nez v0, :cond_20

    .line 1472
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "UWB hardware is already disabled by "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1475
    :cond_20
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbClientHwState(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->shouldHwBeEnabled()Z

    move-result v0

    .line 1476
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    const/4 v3, 0x0

    invoke-static {v2, p1, v3}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$mupdateHwState(Lcom/android/server/uwb/UwbServiceCore;Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;Z)V

    if-eqz v0, :cond_46

    .line 1477
    iget-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbClientHwState(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->shouldHwBeEnabled()Z

    move-result p1

    if-nez p1, :cond_46

    .line 1478
    const-string p1, "UWB Hw not requested, disabling"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1479
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->deInitializeHw()V

    :cond_46
    return-void
.end method

.method private handleHwEnable(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;)V
    .registers 6

    .line 1458
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbClientHwState(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->isEnabled(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;)Z

    move-result v0

    const-string v1, "UwbServiceCore"

    if-eqz v0, :cond_20

    .line 1459
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "UWB hardware is already enabled by "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1462
    :cond_20
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbClientHwState(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->shouldHwBeEnabled()Z

    move-result v0

    .line 1463
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    const/4 v3, 0x1

    invoke-static {v2, p1, v3}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$mupdateHwState(Lcom/android/server/uwb/UwbServiceCore;Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;Z)V

    .line 1464
    iget-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmSetEnabled(Lcom/android/server/uwb/UwbServiceCore;)Z

    move-result p1

    if-eqz p1, :cond_4e

    if-nez v0, :cond_4e

    iget-object p1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbClientHwState(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbServiceCore$UwbClientHwState;->shouldHwBeEnabled()Z

    move-result p1

    if-eqz p1, :cond_4e

    .line 1465
    const-string p1, "UWB Hw requested, enabling"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1466
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->initializeHw()V

    :cond_4e
    return-void
.end method

.method private initializeHw()V
    .registers 8

    .line 1315
    :try_start_0
    new-instance v0, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;

    const-string v1, "handleEnable"

    const/16 v2, 0x2710

    invoke-direct {v0, p0, v1, v2}, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;-><init>(Lcom/android/server/uwb/UwbServiceCore$UwbTask;Ljava/lang/String;I)V

    .line 1316
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1318
    const-string v1, "UwbServiceCore"

    const-string v2, "Initialization start ..."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1319
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    monitor-enter v1
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_175

    .line 1320
    :try_start_1a
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v2}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 1321
    monitor-exit v1
    :try_end_24
    .catchall {:try_start_1a .. :try_end_24} :catchall_172

    .line 1323
    :try_start_24
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/jni/NativeUwbManager;->doInitialize()Ljava/util/Map;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_a2

    .line 1325
    const-string v1, "UwbServiceCore"

    const-string v4, "Error enabling UWB"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1331
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbMetrics;

    move-result-object v1

    iget-object v4, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v4}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmListeners(Lcom/android/server/uwb/UwbServiceCore;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    invoke-virtual {v1, v3, v2, v4}, Lcom/android/server/uwb/UwbMetrics;->logUwbStateChangeEvent(ZZZ)V

    .line 1332
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmListeners(Lcom/android/server/uwb/UwbServiceCore;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_63

    .line 1333
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    const-string v2, "UWB Bugreport: error enabling UWB"

    invoke-static {v1, v2}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$mtakeBugReportAfterDeviceError(Lcom/android/server/uwb/UwbServiceCore;Ljava/lang/String;)V

    goto :goto_63

    :catchall_60
    move-exception v1

    goto/16 :goto_14c

    .line 1335
    :cond_63
    :goto_63
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipIds()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_75
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_88

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1336
    iget-object v3, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    const/4 v4, -0x2

    invoke-virtual {v3, v4, v2}, Lcom/android/server/uwb/UwbServiceCore;->updateDeviceState(ILjava/lang/String;)V

    goto :goto_75

    .line 1338
    :cond_88
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmListeners(Lcom/android/server/uwb/UwbServiceCore;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_92
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_126

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/UwbServiceCore$InitializationFailureListener;

    .line 1339
    invoke-interface {v2}, Lcom/android/server/uwb/UwbServiceCore$InitializationFailureListener;->onFailure()V

    goto :goto_92

    .line 1342
    :cond_a2
    iget-object v4, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v4, v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fputmChipIdToDeviceInfoResponseMap(Lcom/android/server/uwb/UwbServiceCore;Ljava/util/Map;)V

    .line 1344
    const-string v1, "UwbServiceCore"

    const-string v4, "Initialization success"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1346
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbMetrics;

    move-result-object v1

    invoke-virtual {v1, v3, v3, v2}, Lcom/android/server/uwb/UwbMetrics;->logUwbStateChangeEvent(ZZZ)V

    .line 1348
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getMultichipData()Lcom/android/server/uwb/multchip/UwbMultichipData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipIds()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1349
    const-string v4, "UwbServiceCore"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "enabling chip "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1350
    iget-object v4, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-virtual {v4, v3, v2}, Lcom/android/server/uwb/UwbServiceCore;->updateDeviceState(ILjava/lang/String;)V

    goto :goto_c9

    .line 1358
    :cond_f1
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbCountryCode(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbCountryCode;

    move-result-object v1

    .line 1359
    invoke-virtual {v1, v3}, Lcom/android/server/uwb/UwbCountryCode;->setCountryCode(Z)Landroid/util/Pair;

    move-result-object v1

    .line 1360
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    .line 1361
    invoke-static {v2}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    .line 1362
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 1363
    const-string v4, "UwbServiceCore"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Current country code = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1364
    iget-object v4, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    .line 1365
    invoke-virtual {v4, v3}, Lcom/android/server/uwb/UwbServiceCore;->getReasonFromDeviceState(I)I

    move-result v3

    .line 1364
    invoke-direct {p0, v3, v1, v2}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->computeAndNotifyAdapterStateChange(ILjava/lang/String;Ljava/util/Optional;)V
    :try_end_126
    .catchall {:try_start_24 .. :try_end_126} :catchall_60

    .line 1370
    :cond_126
    :try_start_126
    iget-object v1, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    monitor-enter v1
    :try_end_12d
    .catch Ljava/lang/Exception; {:try_start_126 .. :try_end_12d} :catch_175

    .line 1371
    :try_start_12d
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v2}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v2

    if-eqz v2, :cond_145

    .line 1372
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    goto :goto_145

    :catchall_143
    move-exception p0

    goto :goto_14a

    .line 1374
    :cond_145
    :goto_145
    monitor-exit v1
    :try_end_146
    .catchall {:try_start_12d .. :try_end_146} :catchall_143

    .line 1375
    :try_start_146
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->cancel()V
    :try_end_149
    .catch Ljava/lang/Exception; {:try_start_146 .. :try_end_149} :catch_175

    return-void

    .line 1374
    :goto_14a
    :try_start_14a
    monitor-exit v1
    :try_end_14b
    .catchall {:try_start_14a .. :try_end_14b} :catchall_143

    :try_start_14b
    throw p0

    .line 1370
    :goto_14c
    iget-object v2, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v2}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    monitor-enter v2
    :try_end_153
    .catch Ljava/lang/Exception; {:try_start_14b .. :try_end_153} :catch_175

    .line 1371
    :try_start_153
    iget-object v3, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v3}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v3

    if-eqz v3, :cond_16b

    .line 1372
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbWakeLock(Lcom/android/server/uwb/UwbServiceCore;)Landroid/os/PowerManager$WakeLock;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    goto :goto_16b

    :catchall_169
    move-exception p0

    goto :goto_170

    .line 1374
    :cond_16b
    :goto_16b
    monitor-exit v2
    :try_end_16c
    .catchall {:try_start_153 .. :try_end_16c} :catchall_169

    .line 1375
    :try_start_16c
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbServiceCore$UwbTask$WatchDogThread;->cancel()V

    .line 1376
    throw v1
    :try_end_170
    .catch Ljava/lang/Exception; {:try_start_16c .. :try_end_170} :catch_175

    .line 1374
    :goto_170
    :try_start_170
    monitor-exit v2
    :try_end_171
    .catchall {:try_start_170 .. :try_end_171} :catchall_169

    :try_start_171
    throw p0
    :try_end_172
    .catch Ljava/lang/Exception; {:try_start_171 .. :try_end_172} :catch_175

    :catchall_172
    move-exception p0

    .line 1321
    :try_start_173
    monitor-exit v1
    :try_end_174
    .catchall {:try_start_173 .. :try_end_174} :catchall_172

    :try_start_174
    throw p0
    :try_end_175
    .catch Ljava/lang/Exception; {:try_start_174 .. :try_end_175} :catch_175

    :catch_175
    move-exception p0

    .line 1378
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public execute(I)V
    .registers 3

    .line 1277
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbTask(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 1278
    iput p1, v0, Landroid/os/Message;->what:I

    .line 1279
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public execute(ILjava/lang/Object;)V
    .registers 4

    .line 1290
    iget-object v0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    invoke-static {v0}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$fgetmUwbTask(Lcom/android/server/uwb/UwbServiceCore;)Lcom/android/server/uwb/UwbServiceCore$UwbTask;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 1291
    iput p1, v0, Landroid/os/Message;->what:I

    .line 1292
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1293
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 3

    .line 1243
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_38

    .line 1271
    const-string p0, "UwbServiceCore"

    const-string p1, "UwbTask : Undefined Task"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1258
    :pswitch_d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->handleHwDisable(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;)V

    return-void

    .line 1254
    :pswitch_15
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;

    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->handleHwEnable(Lcom/android/server/uwb/UwbServiceCore$AttributionSourceHolder;)V

    return-void

    .line 1267
    :pswitch_1d
    iget-object p0, p0, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->this$0:Lcom/android/server/uwb/UwbServiceCore;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/uwb/IOnUwbActivityEnergyInfoListener;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbServiceCore;->-$$Nest$minvokeUwbActivityEnergyInfoListener(Lcom/android/server/uwb/UwbServiceCore;Landroid/uwb/IOnUwbActivityEnergyInfoListener;)V

    return-void

    :pswitch_27
    const/4 p1, 0x1

    .line 1262
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->handleDisable(Z)V

    .line 1263
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->handleEnable()V

    return-void

    :pswitch_2f
    const/4 p1, 0x0

    .line 1250
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->handleDisable(Z)V

    return-void

    .line 1246
    :pswitch_34
    invoke-direct {p0}, Lcom/android/server/uwb/UwbServiceCore$UwbTask;->handleEnable()V

    return-void

    :pswitch_data_38
    .packed-switch 0x1
        :pswitch_34
        :pswitch_2f
        :pswitch_27
        :pswitch_1d
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method
