.class Lcom/android/server/uwb/UwbSessionManager$EventTask;
.super Landroid/os/Handler;
.source "UwbSessionManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/uwb/UwbSessionManager;


# direct methods
.method public static synthetic $r8$lambda$-7JmSXLBoLIVyIYaWNnkUvKw0FI(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->lambda$handleDeInitWithReason$4(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$09WPcITc0DZHz4xB6ISQYm3luJI(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->lambda$handleStartRanging$1(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$8IRBYQzy6Zz3iD_lZY6jEkNJnKg(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;Ljava/util/List;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Ljava/lang/Integer;
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->lambda$handleReconfigure$3(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;Ljava/util/List;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Z4eYcvykjIknZDYLFdSEu7kv7i8(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->lambda$handleOpenRanging$0(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$eeAfatymXC5dBFdxjV-qHdf_4EY(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/server/uwb/UwbSessionManager$SendDataInfo;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->lambda$handleSendData$5(Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/server/uwb/UwbSessionManager$SendDataInfo;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$w1qco6fPckA_VG6BsjgJ1ZOjgrQ(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Z)Ljava/lang/Integer;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->lambda$handleStopRanging$2(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Z)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/uwb/UwbSessionManager;Landroid/os/Looper;)V
    .registers 3

    .line 2313
    iput-object p1, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    .line 2314
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method

.method private handleDeInitWithReason(Landroid/uwb/SessionHandle;I)V
    .registers 7

    .line 3016
    const-string v0, "UWB#handleDeInitWithReason"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 3017
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0, p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mgetUwbSession(Lcom/android/server/uwb/UwbSessionManager;Landroid/uwb/SessionHandle;)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v0

    .line 3018
    const-string v1, "UwbSessionManager"

    if-nez v0, :cond_21

    .line 3019
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "handleDeInitWithReason(): UWB session not found for sessionHandle: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 3025
    :cond_21
    new-instance p1, Ljava/util/concurrent/FutureTask;

    new-instance v2, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    invoke-direct {p1, v2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 3041
    :try_start_2b
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v2

    const/16 v3, 0xbb8

    invoke-virtual {v2, p1, v3}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result p1
    :try_end_37
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2b .. :try_end_37} :catch_3d
    .catch Ljava/lang/InterruptedException; {:try_start_2b .. :try_end_37} :catch_38
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2b .. :try_end_37} :catch_38

    goto :goto_43

    :catch_38
    move-exception p1

    .line 3046
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_42

    .line 3044
    :catch_3d
    const-string p1, "Failed to Stop Ranging - status : TIMEOUT"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_42
    const/4 p1, 0x2

    .line 3048
    :goto_43
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbMetrics;

    move-result-object v2

    invoke-virtual {v2, v0, p1}, Lcom/android/server/uwb/UwbMetrics;->logRangingCloseEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 3051
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopTimers()V

    .line 3052
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {v2, v0}, Lcom/android/server/uwb/UwbSessionManager;->removeSession(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    .line 3055
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onRangingClosed - status : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3056
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    if-nez p1, :cond_6e

    goto :goto_6f

    :cond_6e
    move p2, p1

    :goto_6f
    invoke-virtual {p0, v0, p2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingClosed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 3059
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "deinit finish : status :"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3060
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void
.end method

.method private handleOpenRanging(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 6

    .line 2447
    const-string v0, "UwbSessionManager"

    const-string v1, "UWB#handleOpenRanging"

    invoke-static {v1}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 2449
    new-instance v1, Ljava/util/concurrent/FutureTask;

    new-instance v2, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    invoke-direct {v1, v2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 2494
    :try_start_11
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v2

    const/16 v3, 0xbb8

    invoke-virtual {v2, v1, v3}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result v1
    :try_end_1d
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_11 .. :try_end_1d} :catch_2a
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_1d} :catch_20
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_11 .. :try_end_1d} :catch_1e

    goto :goto_30

    :catch_1e
    move-exception v1

    goto :goto_22

    :catch_20
    move-exception v1

    goto :goto_26

    .line 2501
    :goto_22
    invoke-virtual {v1}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_2f

    .line 2499
    :goto_26
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_2f

    .line 2497
    :catch_2a
    const-string v1, "Failed to initialize session - status : TIMEOUT"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2f
    const/4 v1, 0x2

    .line 2504
    :goto_30
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbMetrics;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Lcom/android/server/uwb/UwbMetrics;->logRangingInitEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    if-eqz v1, :cond_6f

    .line 2506
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to initialize session - status : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2507
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v2

    invoke-virtual {v2, p1, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingOpenFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    const/4 v1, 0x6

    .line 2508
    invoke-virtual {p1, v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setOperationType(I)V

    .line 2509
    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v2

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/android/server/uwb/jni/NativeUwbManager;->deInitSession(ILjava/lang/String;)B

    .line 2510
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->removeSession(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    .line 2512
    :cond_6f
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "sessionInit() : finish - sessionId : "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2513
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void
.end method

.method private handleReconfigure(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/util/List;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)V
    .registers 14

    .line 2802
    instance-of v0, p2, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    const-string v1, "UwbSessionManager"

    if-nez v0, :cond_26

    instance-of v2, p2, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingReconfiguredParams;

    if-nez v2, :cond_26

    .line 2804
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Invalid reconfigure params: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2805
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    const/4 p2, 0x4

    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingReconfigureFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    return-void

    .line 2809
    :cond_26
    const-string v2, "UWB#handleReconfigure"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    if-eqz v0, :cond_32

    .line 2813
    move-object v0, p2

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;

    :goto_30
    move-object v5, v0

    goto :goto_34

    :cond_32
    const/4 v0, 0x0

    goto :goto_30

    .line 2815
    :goto_34
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v2, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;

    move-object v3, p0

    move-object v4, p1

    move-object v8, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v8}, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;Ljava/util/List;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V

    invoke-direct {v0, v2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 2991
    :try_start_43
    iget-object p0, v3, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p0

    const/16 p1, 0xbb8

    invoke-virtual {p0, v0, p1}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result p0
    :try_end_4f
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_43 .. :try_end_4f} :catch_5e
    .catch Ljava/lang/InterruptedException; {:try_start_43 .. :try_end_4f} :catch_53
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_43 .. :try_end_4f} :catch_50

    goto :goto_64

    :catch_50
    move-exception v0

    move-object p0, v0

    goto :goto_56

    :catch_53
    move-exception v0

    move-object p0, v0

    goto :goto_5a

    .line 2998
    :goto_56
    invoke-virtual {p0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_63

    .line 2996
    :goto_5a
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_63

    .line 2994
    :catch_5e
    const-string p0, "Failed to Reconfigure - status : TIMEOUT"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_63
    const/4 p0, 0x2

    :goto_64
    if-eqz p0, :cond_84

    .line 3001
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Failed to Reconfigure : "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3002
    sget-object p1, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->FG_STATE_CHANGE:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    if-eq v7, p1, :cond_84

    .line 3003
    iget-object p1, v3, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p1

    invoke-virtual {p1, v4, p0}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingReconfigureFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 3006
    :cond_84
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void
.end method

.method private handleSendData(Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;)V
    .registers 13

    .line 3065
    iget-object v0, p1, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->sessionHandle:Landroid/uwb/SessionHandle;

    const/4 v1, 0x0

    .line 3067
    const-string v2, "UwbSessionManager"

    const/16 v3, 0x11

    if-nez v0, :cond_1c

    .line 3068
    const-string v0, "Not present sessionHandle"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3069
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    iget-object v0, p1, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->remoteDeviceAddress:Landroid/uwb/UwbAddress;

    iget-object p1, p1, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->params:Landroid/os/PersistableBundle;

    invoke-virtual {p0, v1, v0, v3, p1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataSendFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    return-void

    .line 3074
    :cond_1c
    iget-object v4, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {v4, v0}, Lcom/android/server/uwb/UwbSessionManager;->getSessionId(Landroid/uwb/SessionHandle;)Ljava/lang/Integer;

    move-result-object v10

    if-nez v10, :cond_37

    .line 3076
    const-string v0, "UwbSessionId not found"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3077
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    iget-object v0, p1, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->remoteDeviceAddress:Landroid/uwb/UwbAddress;

    iget-object p1, p1, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->params:Landroid/os/PersistableBundle;

    invoke-virtual {p0, v1, v0, v3, p1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataSendFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    return-void

    .line 3085
    :cond_37
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/android/server/uwb/UwbSessionManager;->getUwbSession(I)Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    move-result-object v7

    if-nez v7, :cond_56

    .line 3087
    const-string v0, "UwbSession not found"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3088
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    iget-object v0, p1, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->remoteDeviceAddress:Landroid/uwb/UwbAddress;

    iget-object p1, p1, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->params:Landroid/os/PersistableBundle;

    invoke-virtual {p0, v1, v0, v3, p1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataSendFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    return-void

    .line 3093
    :cond_56
    invoke-virtual {v7}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getLinkLayerMode()I

    move-result v8

    .line 3096
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v5, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;

    move-object v6, p0

    move-object v9, p1

    invoke-direct/range {v5 .. v10}, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/server/uwb/UwbSessionManager$SendDataInfo;Ljava/lang/Integer;)V

    invoke-direct {v0, v5}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    const/4 p0, 0x2

    .line 3157
    :try_start_67
    iget-object p1, v6, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object p1

    const/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result p0

    if-eqz p0, :cond_9b

    .line 3161
    iget-object p1, v6, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p1

    iget-object v0, v9, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->remoteDeviceAddress:Landroid/uwb/UwbAddress;

    iget-object v1, v9, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->params:Landroid/os/PersistableBundle;

    invoke-virtual {p1, v7, v0, p0, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataSendFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V
    :try_end_82
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_67 .. :try_end_82} :catch_89
    .catch Ljava/lang/InterruptedException; {:try_start_67 .. :try_end_82} :catch_83
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_67 .. :try_end_82} :catch_83

    return-void

    :catch_83
    move-exception v0

    move-object p0, v0

    .line 3169
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_9b

    .line 3165
    :catch_89
    const-string p1, "Failed to Send data - status : TIMEOUT"

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3166
    iget-object p1, v6, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p1

    iget-object v0, v9, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->remoteDeviceAddress:Landroid/uwb/UwbAddress;

    iget-object v1, v9, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->params:Landroid/os/PersistableBundle;

    invoke-virtual {p1, v7, v0, p0, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onDataSendFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;ILandroid/os/PersistableBundle;)V

    :cond_9b
    :goto_9b
    return-void
.end method

.method private handleStartRanging(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 6

    .line 2517
    const-string v0, "UWB#handleStartRanging"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 2518
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceCore()Lcom/android/server/uwb/UwbServiceCore;

    move-result-object v0

    iget v1, p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->mChannel:I

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/UwbServiceCore;->updateChannelUsageOnRangingStartCalled(I)V

    .line 2521
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    const/4 v1, 0x2

    .line 2626
    :try_start_1f
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v2

    const/16 v3, 0xbb8

    invoke-virtual {v2, v0, v3}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result v1
    :try_end_2b
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_1f .. :try_end_2b} :catch_38
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_2b} :catch_2e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1f .. :try_end_2b} :catch_2c

    goto :goto_48

    :catch_2c
    move-exception v0

    goto :goto_30

    :catch_2e
    move-exception v0

    goto :goto_34

    .line 2635
    :goto_30
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_48

    .line 2633
    :goto_34
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_48

    .line 2629
    :catch_38
    const-string v0, "UwbSessionManager"

    const-string v2, "Failed to Start Ranging - status : TIMEOUT"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2630
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v0

    invoke-virtual {v0, p1, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStartFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 2637
    :goto_48
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbMetrics;

    move-result-object p0

    invoke-virtual {p0, p1, v1}, Lcom/android/server/uwb/UwbMetrics;->longRangingStartEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 2638
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void
.end method

.method private handleStopRanging(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Z)V
    .registers 7

    .line 2642
    const-string v0, "UWB#handleStopRanging"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 2644
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v1, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager$EventTask$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/uwb/UwbSessionManager$EventTask;Lcom/android/server/uwb/UwbSessionManager$UwbSession;Z)V

    invoke-direct {v0, v1}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 2679
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object p2

    const-string v1, "fira"

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/16 v1, 0xbb8

    if-eqz p2, :cond_27

    .line 2680
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getCurrentFiraRangingIntervalMs()I

    move-result p2

    mul-int/lit8 p2, p2, 0x4

    if-le v1, p2, :cond_26

    goto :goto_27

    :cond_26
    move v1, p2

    .line 2683
    :cond_27
    :goto_27
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "Stop timeout: "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v2, "UwbSessionManager"

    invoke-static {v2, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, 0x2

    .line 2685
    :try_start_3b
    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Lcom/android/server/uwb/UwbInjector;->runTaskOnSingleThreadExecutor(Ljava/util/concurrent/FutureTask;I)I

    move-result v0
    :try_end_45
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_3b .. :try_end_45} :catch_52
    .catch Ljava/lang/InterruptedException; {:try_start_3b .. :try_end_45} :catch_48
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3b .. :try_end_45} :catch_46

    goto :goto_6a

    :catch_46
    move-exception v0

    goto :goto_4a

    :catch_48
    move-exception v0

    goto :goto_4e

    .line 2694
    :goto_4a
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_69

    .line 2692
    :goto_4e
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_69

    .line 2687
    :catch_52
    const-string v0, "Failed to Stop Ranging - status : TIMEOUT"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2688
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStopFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 2690
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getApiState()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v0

    sget-object v1, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->ACTIVE:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    :goto_69
    move v0, p2

    :goto_6a
    if-eq v0, p2, :cond_75

    .line 2697
    iget-object p2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbMetrics;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/server/uwb/UwbMetrics;->longRangingStopEvent(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    .line 2700
    :cond_75
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->stopTimers()V

    .line 2701
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mremoveAdvertiserData(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    .line 2702
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void
.end method

.method private handleStopRangingParams(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Z)V
    .registers 14

    .line 2707
    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    .line 2710
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "aliro"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "UwbSessionManager"

    const/4 v3, 0x0

    if-eqz v1, :cond_55

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v1

    .line 2711
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v1

    .line 2712
    invoke-virtual {v1}, Lcom/android/server/uwb/DeviceConfigFacade;->isCccRangingStoppedParamsSendEnabled()Z

    move-result v1

    if-eqz v1, :cond_55

    .line 2713
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmConfigurationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbConfigurationManager;

    move-result-object v4

    .line 2715
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v5

    new-array v7, v3, [B

    .line 2719
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->PROTOCOL_VERSION_1_0:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    .line 2714
    const-string v6, "aliro"

    const-class v8, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;

    invoke-virtual/range {v4 .. v10}, Lcom/android/server/uwb/UwbConfigurationManager;->getAppConfigurations(ILjava/lang/String;[BLjava/lang/Class;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Landroid/util/Pair;

    move-result-object v0

    .line 2721
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_4d

    .line 2722
    const-string v1, "Failed to get ALIRO ranging stopped params"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2724
    :cond_4d
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 2728
    :cond_55
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v1

    const-string v4, "ccc"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a2

    iget-object v1, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbInjector(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbInjector;

    move-result-object v1

    .line 2729
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v1

    .line 2730
    invoke-virtual {v1}, Lcom/android/server/uwb/DeviceConfigFacade;->isCccRangingStoppedParamsSendEnabled()Z

    move-result v1

    if-eqz v1, :cond_a2

    .line 2731
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmConfigurationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbConfigurationManager;

    move-result-object v4

    .line 2733
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v5

    new-array v7, v3, [B

    .line 2737
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;->PROTOCOL_VERSION_1_0:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    .line 2732
    const-string v6, "ccc"

    const-class v8, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;

    invoke-virtual/range {v4 .. v10}, Lcom/android/server/uwb/UwbConfigurationManager;->getAppConfigurations(ILjava/lang/String;[BLjava/lang/Class;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Landroid/util/Pair;

    move-result-object v0

    .line 2739
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eqz v1, :cond_9a

    .line 2740
    const-string v1, "Failed to get CCC ranging stopped params"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2742
    :cond_9a
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    :cond_a2
    if-eqz p2, :cond_a6

    const/4 p2, 0x3

    goto :goto_a7

    :cond_a6
    const/4 p2, 0x1

    .line 2748
    :goto_a7
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStoppedWithApiReasonCode(Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILandroid/os/PersistableBundle;)V

    return-void
.end method

.method private isMulticastActionAdd(Ljava/lang/Integer;)Z
    .registers 3

    .line 3010
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_17

    .line 3011
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_17

    .line 3012
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 p1, 0x3

    if-ne p0, p1, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    return p0

    :cond_17
    :goto_17
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$handleDeInitWithReason$4(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 5

    .line 3028
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v0

    monitor-enter v0

    .line 3029
    :try_start_5
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v1

    .line 3030
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v2

    .line 3029
    invoke-virtual {p0, v1, v2}, Lcom/android/server/uwb/jni/NativeUwbManager;->deInitSession(ILjava/lang/String;)B

    move-result p0

    if-eqz p0, :cond_21

    .line 3032
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_1f
    move-exception p0

    goto :goto_2e

    .line 3034
    :cond_21
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;->blockingWait()V

    .line 3035
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_1f

    .line 3036
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 3035
    :goto_2e
    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_1f

    throw p0
.end method

.method private synthetic lambda$handleOpenRanging$0(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 9

    .line 2452
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v0

    monitor-enter v0

    const/4 v1, 0x0

    .line 2453
    :try_start_6
    invoke-virtual {p1, v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setOperationType(I)V

    .line 2454
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object v2

    .line 2455
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v3

    .line 2456
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionType()B

    move-result v4

    .line 2457
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v5

    .line 2454
    invoke-virtual {v2, v3, v4, v5}, Lcom/android/server/uwb/jni/NativeUwbManager;->initSession(IBLjava/lang/String;)B

    move-result v2

    if-eqz v2, :cond_29

    .line 2459
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_27
    move-exception p0

    goto :goto_99

    .line 2461
    :cond_29
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    iget-object v2, v2, Lcom/android/server/uwb/UwbSessionManager;->mSessionTokenMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v4}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object v4

    .line 2462
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v5

    .line 2463
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v6

    .line 2462
    invoke-virtual {v4, v5, v6}, Lcom/android/server/uwb/jni/NativeUwbManager;->getSessionToken(ILjava/lang/String;)I

    move-result v4

    .line 2461
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2464
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;->blockingWait()V

    .line 2466
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v2

    const/4 v3, 0x2

    if-nez v2, :cond_93

    const/4 v2, 0x0

    .line 2468
    invoke-virtual {p1, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setNeedsQueryUwbsTimestamp(Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V

    .line 2470
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setAbsoluteInitiationTimeIfNeeded()V

    .line 2471
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2, p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$msetAppConfigurations(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)I

    move-result v2

    .line 2472
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->resetAbsoluteInitiationTime()V

    if-eqz v2, :cond_74

    .line 2474
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2477
    :cond_74
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;->blockingWait()V

    .line 2479
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v2

    const/4 v4, 0x3

    if-ne v2, v4, :cond_8c

    .line 2481
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingOpened(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    goto :goto_8d

    :cond_8c
    move v1, v3

    .line 2486
    :goto_8d
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2488
    :cond_93
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2489
    :goto_99
    monitor-exit v0
    :try_end_9a
    .catchall {:try_start_6 .. :try_end_9a} :catchall_27

    throw p0
.end method

.method private synthetic lambda$handleReconfigure$3(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;Ljava/util/List;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)Ljava/lang/Integer;
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    const/4 v3, 0x2

    .line 2823
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 2819
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v5

    monitor-enter v5

    if-nez p2, :cond_1e

    .line 2822
    :try_start_12
    const-string v0, "UwbSessionManager"

    const-string v1, "Reconfigure with null params"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2823
    monitor-exit v5

    return-object v4

    :catchall_1b
    move-exception v0

    goto/16 :goto_295

    .line 2825
    :cond_1e
    invoke-virtual/range {p2 .. p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getAction()Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x4

    .line 2826
    invoke-virtual {v1, v7}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setOperationType(I)V

    if-eqz v6, :cond_23c

    .line 2830
    invoke-virtual/range {p2 .. p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getAddressList()[Landroid/uwb/UwbAddress;

    move-result-object v8

    if-nez v8, :cond_37

    .line 2831
    const-string v0, "UwbSessionManager"

    const-string v1, "Multicast update missing the address list."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2832
    monitor-exit v5

    return-object v4

    .line 2834
    :cond_37
    invoke-static/range {p3 .. p3}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v4

    .line 2836
    invoke-virtual/range {p2 .. p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getAddressList()[Landroid/uwb/UwbAddress;

    move-result-object v8

    .line 2835
    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    .line 2837
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v8

    .line 2838
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 2839
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_56
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/uwb/UwbAddress;

    .line 2840
    invoke-static {v11}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$smgetComputedMacAddress(Landroid/uwb/UwbAddress;)[B

    move-result-object v11

    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_56

    .line 2844
    :cond_6a
    invoke-virtual/range {p2 .. p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getSubSessionIdList()[I

    move-result-object v10

    .line 2843
    invoke-static {v10}, Lcom/android/server/uwb/util/ArrayUtils;->isEmpty([I)Z

    move-result v10

    if-nez v10, :cond_7a

    .line 2846
    invoke-virtual/range {p2 .. p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getSubSessionIdList()[I

    move-result-object v8

    :goto_78
    move-object v15, v8

    goto :goto_7d

    .line 2849
    :cond_7a
    new-array v8, v8, [I

    goto :goto_78

    .line 2851
    :goto_7d
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v10, 0x3

    const/4 v11, 0x1

    if-eq v8, v3, :cond_8e

    .line 2853
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v10, :cond_8c

    goto :goto_8e

    :cond_8c
    const/4 v8, 0x0

    goto :goto_8f

    :cond_8e
    :goto_8e
    move v8, v11

    .line 2855
    :goto_8f
    iget-object v12, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v12}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object v12

    move v13, v11

    .line 2857
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v11

    move v14, v10

    move-object v10, v12

    .line 2858
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v12

    move/from16 v16, v13

    array-length v13, v15

    .line 2860
    invoke-static {v9}, Lcom/android/server/uwb/util/ArrayUtils;->toPrimitive(Ljava/util/List;)[B

    move-result-object v9

    if-eqz v8, :cond_ae

    .line 2863
    invoke-virtual/range {p2 .. p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getSubSessionKeyList()[B

    move-result-object v8

    goto :goto_af

    :cond_ae
    const/4 v8, 0x0

    .line 2864
    :goto_af
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v17

    move/from16 v18, v16

    move-object/from16 v16, v8

    move v8, v14

    move-object v14, v9

    move/from16 v9, v18

    .line 2856
    invoke-virtual/range {v10 .. v17}, Lcom/android/server/uwb/jni/NativeUwbManager;->controllerMulticastListUpdate(III[B[I[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;

    move-result-object v10

    .line 2865
    invoke-virtual {v10}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getNumOfControlee()I

    move-result v11

    if-nez v11, :cond_c7

    const/4 v11, 0x0

    goto :goto_c8

    :cond_c7
    move v11, v3

    :goto_c8
    if-eqz v11, :cond_16b

    .line 2870
    const-string v12, "UwbSessionManager"

    const-string v13, "Unable to update controller multicast list."

    invoke-static {v12, v13}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2873
    invoke-virtual {v10}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getControleeUwbAddresses()[Landroid/uwb/UwbAddress;

    move-result-object v12

    .line 2874
    invoke-virtual {v10}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getStatus()[I

    move-result-object v13

    array-length v14, v13

    const/4 v7, 0x0

    const/16 v17, 0x0

    :goto_dd
    if-ge v7, v14, :cond_146

    aget v8, v13, v7

    if-nez v8, :cond_115

    .line 2876
    invoke-direct {v0, v6}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->isMulticastActionAdd(Ljava/lang/Integer;)Z

    move-result v8

    if-eqz v8, :cond_fa

    .line 2877
    aget-object v8, v12, v17

    invoke-virtual {v1, v8}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->addControlee(Landroid/uwb/UwbAddress;)V

    .line 2878
    iget-object v8, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v8}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v8

    aget-object v3, v12, v17

    invoke-virtual {v8, v1, v3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeAdded(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;)V

    goto :goto_13e

    .line 2880
    :cond_fa
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v9, :cond_13e

    .line 2882
    aget-object v3, v12, v17

    invoke-virtual {v1, v3}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->removeControlee(Landroid/uwb/UwbAddress;)V

    .line 2883
    iget-object v3, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v3

    aget-object v8, v12, v17

    .line 2885
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->asControleeRemovedReason()I

    move-result v9

    .line 2883
    invoke-virtual {v3, v1, v8, v9}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeRemoved(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;I)V

    goto :goto_13e

    .line 2888
    :cond_115
    invoke-direct {v0, v6}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->isMulticastActionAdd(Ljava/lang/Integer;)Z

    move-result v3

    if-eqz v3, :cond_127

    .line 2889
    iget-object v3, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v3

    aget-object v9, v12, v17

    invoke-virtual {v3, v1, v9, v8}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeAddFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;I)V

    goto :goto_13d

    .line 2891
    :cond_127
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v9, 0x1

    if-ne v3, v9, :cond_13d

    .line 2893
    iget-object v3, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v3

    aget-object v11, v12, v17

    .line 2895
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->asControleeRemovedReason()I

    move-result v9

    .line 2893
    invoke-virtual {v3, v1, v11, v8, v9}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeRemoveFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;II)V

    :cond_13d
    :goto_13d
    move v11, v8

    :cond_13e
    :goto_13e
    add-int/lit8 v17, v17, 0x1

    add-int/lit8 v7, v7, 0x1

    const/4 v3, 0x2

    const/4 v8, 0x3

    const/4 v9, 0x1

    goto :goto_dd

    .line 2901
    :cond_146
    iget-object v3, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Lcom/android/server/uwb/UwbSessionManager;->getUwbsFiraProtocolVersion(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v3

    .line 2902
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v3

    const/4 v7, 0x2

    if-lt v3, v7, :cond_165

    .line 2903
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v3

    const/4 v14, 0x3

    if-eq v3, v14, :cond_165

    .line 2905
    invoke-virtual {v10}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getNumOfControlee()I

    move-result v3

    array-length v7, v15

    if-ne v3, v7, :cond_16b

    .line 2907
    :cond_165
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    monitor-exit v5

    return-object v0

    .line 2911
    :cond_16b
    iget-object v3, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    .line 2912
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v7

    .line 2911
    invoke-virtual {v3, v7}, Lcom/android/server/uwb/UwbSessionManager;->getUwbsFiraProtocolVersion(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v3

    .line 2912
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;->getMajor()I

    move-result v3

    const/4 v7, 0x2

    if-lt v3, v7, :cond_21d

    .line 2915
    invoke-direct {v0, v6}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->isMulticastActionAdd(Ljava/lang/Integer;)Z

    move-result v3

    if-eqz v3, :cond_1ba

    .line 2916
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_186
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_267

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/uwb/UwbAddress;

    .line 2917
    const-string v6, "UwbSessionManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "address: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " added"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2918
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->addControlee(Landroid/uwb/UwbAddress;)V

    .line 2919
    iget-object v6, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v6}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v6

    invoke-virtual {v6, v1, v4}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeAdded(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;)V

    goto :goto_186

    .line 2923
    :cond_1ba
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v3

    const/4 v7, 0x2

    if-ne v3, v7, :cond_1e1

    .line 2926
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;->blockingWait()V

    .line 2928
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getMulticastListUpdateStatus()Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;

    move-result-object v3

    if-nez v3, :cond_1db

    .line 2931
    const-string v0, "UwbSessionManager"

    const-string v1, "controller multicast list is empty!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2932
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    monitor-exit v5

    return-object v0

    .line 2934
    :cond_1db
    invoke-direct {v0, v1, v3, v6, v2}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->updateAddRemoveCallbacks(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;Ljava/lang/Integer;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)I

    move-result v7

    goto/16 :goto_268

    .line 2938
    :cond_1e1
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1e5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_267

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/uwb/UwbAddress;

    .line 2939
    const-string v6, "UwbSessionManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "address: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " removed"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2940
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->removeControlee(Landroid/uwb/UwbAddress;)V

    .line 2941
    iget-object v6, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v6}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v6

    .line 2943
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->asControleeRemovedReason()I

    move-result v7

    .line 2941
    invoke-virtual {v6, v1, v4, v7}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeRemoved(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;I)V

    goto :goto_1e5

    .line 2949
    :cond_21d
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;->blockingWait()V

    .line 2952
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getMulticastListUpdateStatus()Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;

    move-result-object v3

    if-nez v3, :cond_237

    .line 2955
    const-string v0, "UwbSessionManager"

    const-string v1, "Confirmed controller multicast list is empty!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2957
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    monitor-exit v5

    return-object v0

    .line 2959
    :cond_237
    invoke-direct {v0, v1, v3, v6, v2}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->updateAddRemoveCallbacks(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;Ljava/lang/Integer;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)I

    move-result v11

    goto :goto_267

    .line 2965
    :cond_23c
    iget-object v3, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmConfigurationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbConfigurationManager;

    move-result-object v3

    .line 2966
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v4

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    .line 2967
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/android/server/uwb/UwbSessionManager;->getUwbsFiraProtocolVersion(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v7

    move-object/from16 v8, p5

    .line 2965
    invoke-virtual {v3, v4, v8, v6, v7}, Lcom/android/server/uwb/UwbConfigurationManager;->setAppConfigurations(ILcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)I

    move-result v11

    .line 2971
    invoke-virtual/range {p2 .. p2}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraRangingReconfigureParams;->getSuspendRangingRounds()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_267

    .line 2973
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v0, v3, v11, v1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->suspendRangingCallbacks(IILcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    :cond_267
    :goto_267
    const/4 v7, 0x0

    :goto_268
    if-nez v11, :cond_279

    if-nez v7, :cond_279

    .line 2981
    sget-object v3, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->FG_STATE_CHANGE:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    if-eq v2, v3, :cond_279

    .line 2982
    iget-object v0, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingReconfigured(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    .line 2985
    :cond_279
    const-string v0, "UwbSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Multicast update status: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2986
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    monitor-exit v5

    return-object v0

    .line 2987
    :goto_295
    monitor-exit v5
    :try_end_296
    .catchall {:try_start_12 .. :try_end_296} :catchall_1b

    throw v0
.end method

.method private synthetic lambda$handleSendData$5(Lcom/android/server/uwb/UwbSessionManager$UwbSession;ILcom/android/server/uwb/UwbSessionManager$SendDataInfo;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    .line 3097
    const-string v4, "Unknown link layer mode: "

    const-string v5, "MSG_SESSION_SEND_DATA error status: "

    const-string v6, "No logical link found for connectId = "

    const/4 v7, 0x2

    .line 3104
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 3100
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v8

    monitor-enter v8

    .line 3101
    :try_start_18
    iget-object v9, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v9, v1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$misValidUwbSessionForApplicationDataTransfer(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Z

    move-result v9

    if-nez v9, :cond_2c

    .line 3103
    const-string v0, "UwbSessionManager"

    const-string v1, "UwbSession not in active state"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3104
    monitor-exit v8

    return-object v7

    :catchall_29
    move-exception v0

    goto/16 :goto_eb

    .line 3106
    :cond_2c
    iget-object v9, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v2, v3, v10}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$misValidSendDataInfo(Lcom/android/server/uwb/UwbSessionManager;ILcom/android/server/uwb/UwbSessionManager$SendDataInfo;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_3f

    const/4 v0, 0x4

    .line 3108
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    monitor-exit v8

    return-object v0

    :cond_3f
    if-nez v2, :cond_4c

    .line 3113
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v4

    .line 3114
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getAndIncrementDataSndSequenceNumber()S

    move-result v6
    :try_end_49
    .catchall {:try_start_18 .. :try_end_49} :catchall_29

    :goto_49
    move v11, v4

    move v14, v6

    goto :goto_7a

    :cond_4c
    const/4 v9, 0x1

    if-ne v9, v2, :cond_d8

    .line 3117
    :try_start_4f
    iget-object v4, v3, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->params:Landroid/os/PersistableBundle;

    invoke-static {v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;->fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;

    move-result-object v4

    .line 3119
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraLogicalLinkInfo;->getLogicalLinkConnectId()I

    move-result v4
    :try_end_59
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4f .. :try_end_59} :catch_ce
    .catchall {:try_start_4f .. :try_end_59} :catchall_29

    .line 3125
    :try_start_59
    invoke-virtual {v1, v4}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getLogicalLinkInfo(I)Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;

    move-result-object v9

    if-nez v9, :cond_72

    .line 3127
    const-string v0, "UwbSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3128
    monitor-exit v8

    return-object v7

    .line 3131
    :cond_72
    iget-short v6, v9, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;->sequenceNumber:S

    add-int/lit8 v7, v6, 0x1

    int-to-short v7, v7

    iput-short v7, v9, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;->sequenceNumber:S

    goto :goto_49

    .line 3137
    :goto_7a
    iget-object v4, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v4}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object v10

    int-to-byte v12, v2

    iget-object v2, v3, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->remoteDeviceAddress:Landroid/uwb/UwbAddress;

    .line 3139
    invoke-virtual {v2}, Landroid/uwb/UwbAddress;->toBytes()[B

    move-result-object v2

    .line 3138
    invoke-static {v2}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->convertShortMacAddressBytesToExtended([B)[B

    move-result-object v13

    iget-object v15, v3, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;->data:[B

    .line 3140
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v16

    .line 3137
    invoke-virtual/range {v10 .. v16}, Lcom/android/server/uwb/jni/NativeUwbManager;->sendData(IB[BS[BLjava/lang/String;)B

    move-result v2

    if-nez v2, :cond_9c

    int-to-long v4, v14

    .line 3143
    invoke-virtual {v1, v4, v5, v3}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->addSendDataInfo(JLcom/android/server/uwb/UwbSessionManager$SendDataInfo;)V

    goto :goto_bf

    .line 3145
    :cond_9c
    const-string v3, "UwbSessionManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " for data packet sessionId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, p4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", sequence number: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3149
    :goto_bf
    iget-object v0, v0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmUwbMetrics(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbMetrics;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/uwb/UwbMetrics;->logDataTx(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 3151
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    monitor-exit v8

    return-object v0

    :catch_ce
    move-exception v0

    .line 3121
    const-string v1, "UwbSessionManager"

    const-string v2, "Invalid FiraLogicalLinkInfo bundle received"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3122
    monitor-exit v8

    return-object v7

    .line 3133
    :cond_d8
    const-string v0, "UwbSessionManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3134
    monitor-exit v8

    return-object v7

    .line 3152
    :goto_eb
    monitor-exit v8
    :try_end_ec
    .catchall {:try_start_59 .. :try_end_ec} :catchall_29

    throw v0
.end method

.method private synthetic lambda$handleStartRanging$1(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)Ljava/lang/Integer;
    .registers 15

    .line 2523
    const-string v0, "Session "

    .line 2524
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v1

    monitor-enter v1

    .line 2525
    :try_start_7
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setAbsoluteInitiationTimeIfNeeded()V

    .line 2526
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getNeedsAppConfigUpdate()Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 2527
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->resetNeedsAppConfigUpdate()V

    .line 2528
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmConfigurationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbConfigurationManager;

    move-result-object v2

    .line 2529
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v3

    .line 2530
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v4

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    .line 2531
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/server/uwb/UwbSessionManager;->getUwbsFiraProtocolVersion(Ljava/lang/String;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraProtocolVersion;

    move-result-object v6

    .line 2528
    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/android/server/uwb/UwbConfigurationManager;->setAppConfigurations(ILcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)I

    move-result v2

    .line 2532
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->resetAbsoluteInitiationTime()V

    if-eqz v2, :cond_4b

    .line 2534
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    invoke-virtual {p0, p1, v2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStartFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 2536
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :catchall_47
    move-exception v0

    move-object p0, v0

    goto/16 :goto_183

    :cond_4b
    const/4 v2, 0x2

    .line 2540
    invoke-virtual {p1, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setOperationType(I)V

    .line 2541
    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object v3

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v4

    .line 2542
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v5

    .line 2541
    invoke-virtual {v3, v4, v5}, Lcom/android/server/uwb/jni/NativeUwbManager;->startRanging(ILjava/lang/String;)B

    move-result v3

    if-eqz v3, :cond_72

    .line 2544
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    invoke-virtual {p0, p1, v3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStartFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 2546
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    monitor-exit v1

    return-object p0

    .line 2548
    :cond_72
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;->blockingWait()V

    .line 2549
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v4

    if-ne v4, v2, :cond_16c

    .line 2553
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getParams()Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    move-result-object v2

    .line 2556
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "aliro"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_bf

    .line 2558
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmConfigurationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbConfigurationManager;

    move-result-object v6

    .line 2560
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v7

    const-string v8, "aliro"

    new-array v9, v5, [B

    const-class v10, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStartedParams;

    .line 2564
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;->PROTOCOL_VERSION_1_0:Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroProtocolVersion;

    .line 2559
    invoke-virtual/range {v6 .. v12}, Lcom/android/server/uwb/UwbConfigurationManager;->getAppConfigurations(ILjava/lang/String;[BLjava/lang/Class;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Landroid/util/Pair;

    move-result-object v2

    .line 2566
    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eqz v4, :cond_bb

    .line 2567
    const-string v4, "UwbSessionManager"

    const-string v6, "Failed to get ALIRO ranging started params"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2569
    :cond_bb
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    .line 2573
    :cond_bf
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v4

    const-string v6, "ccc"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_fa

    .line 2574
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmConfigurationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbConfigurationManager;

    move-result-object v6

    .line 2576
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v7

    const-string v8, "ccc"

    new-array v9, v5, [B

    const-class v10, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStartedParams;

    .line 2580
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;->PROTOCOL_VERSION_1_0:Lcom/android/x/uwb/com/google/uwb/support/ccc/CccProtocolVersion;

    .line 2575
    invoke-virtual/range {v6 .. v12}, Lcom/android/server/uwb/UwbConfigurationManager;->getAppConfigurations(ILjava/lang/String;[BLjava/lang/Class;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Landroid/util/Pair;

    move-result-object v2

    .line 2582
    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eqz v4, :cond_f6

    .line 2583
    const-string v4, "UwbSessionManager"

    const-string v6, "Failed to get CCC ranging started params"

    invoke-static {v4, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2585
    :cond_f6
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    .line 2589
    :cond_fa
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getProtocolName()Ljava/lang/String;

    move-result-object v4

    const-string v6, "radar"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_139

    .line 2591
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmConfigurationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbConfigurationManager;

    move-result-object v6

    .line 2593
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v7

    const-string v8, "radar"

    new-array v9, v5, [B

    const-class v10, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarRangingStartedParams;

    .line 2597
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;

    const/4 v2, 0x1

    invoke-direct {v12, v2, v5}, Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;-><init>(II)V

    .line 2592
    invoke-virtual/range {v6 .. v12}, Lcom/android/server/uwb/UwbConfigurationManager;->getAppConfigurations(ILjava/lang/String;[BLjava/lang/Class;Ljava/lang/String;Lcom/android/x/uwb/com/google/uwb/support/base/ProtocolVersion;)Landroid/util/Pair;

    move-result-object v2

    .line 2599
    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eqz v4, :cond_135

    .line 2600
    const-string v4, "UwbSessionManager"

    const-string v5, "Failed to get Radar ranging started params"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2602
    :cond_135
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    .line 2605
    :cond_139
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    invoke-virtual {p0, p1, v2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStarted(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/base/Params;)V

    .line 2607
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->hasNonPrivilegedApp()Z

    move-result p0

    if-eqz p0, :cond_17d

    .line 2608
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->hasNonPrivilegedFgAppOrService()Z

    move-result p0

    if-nez p0, :cond_17d

    .line 2609
    const-string p0, "UwbSessionManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " reconfiguring ntf control due to app state change"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2611
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->reconfigureFiraSessionOnFgStateChange()V

    goto :goto_17d

    .line 2614
    :cond_16c
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getLastSessionStatusNtfReasonCode()I

    move-result v0

    .line 2616
    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionNotificationHelper;->convertUciReasonCodeToUciStatusCode(I)I

    move-result v3

    .line 2618
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStartFailedWithUciReasonCode(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 2621
    :cond_17d
    :goto_17d
    monitor-exit v1
    :try_end_17e
    .catchall {:try_start_7 .. :try_end_17e} :catchall_47

    .line 2622
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 2621
    :goto_183
    :try_start_183
    monitor-exit v1
    :try_end_184
    .catchall {:try_start_183 .. :try_end_184} :catchall_47

    throw p0
.end method

.method private synthetic lambda$handleStopRanging$2(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Z)Ljava/lang/Integer;
    .registers 8

    .line 2647
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v0

    monitor-enter v0

    const/4 v1, 0x3

    .line 2648
    :try_start_6
    invoke-virtual {p1, v1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->setOperationType(I)V

    .line 2649
    iget-object v2, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v2}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmNativeUwbManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/jni/NativeUwbManager;

    move-result-object v2

    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionId()I

    move-result v3

    .line 2650
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getChipId()Ljava/lang/String;

    move-result-object v4

    .line 2649
    invoke-virtual {v2, v3, v4}, Lcom/android/server/uwb/jni/NativeUwbManager;->stopRanging(ILjava/lang/String;)B

    move-result v2

    if-eqz v2, :cond_51

    .line 2652
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result p2

    if-ne p2, v1, :cond_39

    const/4 p2, 0x1

    .line 2654
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->handleStopRangingParams(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Z)V

    .line 2655
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getApiState()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object p0

    sget-object p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->STOPPED:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 2656
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_37
    move-exception p0

    goto :goto_7b

    .line 2658
    :cond_39
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    invoke-virtual {p0, p1, v2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStopFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 2659
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getApiState()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object p0

    sget-object p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->ACTIVE:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 2660
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 2662
    :cond_51
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getWaitObj()Lcom/android/server/uwb/UwbSessionManager$WaitObj;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/uwb/UwbSessionManager$WaitObj;->blockingWait()V

    .line 2663
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getSessionState()I

    move-result v3

    if-ne v3, v1, :cond_62

    .line 2665
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->handleStopRangingParams(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Z)V

    goto :goto_75

    .line 2668
    :cond_62
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    const/4 v2, 0x2

    invoke-virtual {p0, p1, v2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingStopFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    .line 2670
    invoke-virtual {p1}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->getApiState()Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object p0

    sget-object p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;->ACTIVE:Lcom/android/server/uwb/UwbSessionManager$UwbSession$State;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 2672
    :goto_75
    monitor-exit v0
    :try_end_76
    .catchall {:try_start_6 .. :try_end_76} :catchall_37

    .line 2673
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 2672
    :goto_7b
    :try_start_7b
    monitor-exit v0
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_37

    throw p0
.end method

.method private suspendRangingCallbacks(IILcom/android/server/uwb/UwbSessionManager$UwbSession;)V
    .registers 5

    const/4 v0, 0x1

    if-ne p1, v0, :cond_17

    .line 2758
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    if-nez p2, :cond_f

    .line 2756
    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingPaused(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    return-void

    .line 2758
    :cond_f
    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    invoke-virtual {p0, p3, p2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingPauseFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    return-void

    :cond_17
    if-nez p1, :cond_2c

    .line 2764
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    if-nez p2, :cond_25

    .line 2762
    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingResumed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    return-void

    .line 2764
    :cond_25
    invoke-static {p0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object p0

    invoke-virtual {p0, p3, p2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onRangingResumeFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;I)V

    :cond_2c
    return-void
.end method

.method private updateAddRemoveCallbacks(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;Ljava/lang/Integer;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)I
    .registers 10

    const/4 v0, 0x0

    move v1, v0

    .line 2773
    :goto_2
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getNumOfControlee()I

    move-result v2

    if-ge v0, v2, :cond_67

    .line 2774
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getStatus()[I

    move-result-object v1

    aget v1, v1, v0

    .line 2775
    invoke-virtual {p2}, Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;->getControleeUwbAddresses()[Landroid/uwb/UwbAddress;

    move-result-object v2

    aget-object v2, v2, v0

    const/4 v3, 0x1

    if-nez v1, :cond_41

    .line 2777
    invoke-direct {p0, p3}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->isMulticastActionAdd(Ljava/lang/Integer;)Z

    move-result v4

    if-eqz v4, :cond_2a

    .line 2778
    invoke-virtual {p1, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->addControlee(Landroid/uwb/UwbAddress;)V

    .line 2779
    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v3

    invoke-virtual {v3, p1, v2}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeAdded(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;)V

    goto :goto_64

    .line 2781
    :cond_2a
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v3, :cond_64

    .line 2782
    invoke-virtual {p1, v2}, Lcom/android/server/uwb/UwbSessionManager$UwbSession;->removeControlee(Landroid/uwb/UwbAddress;)V

    .line 2783
    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v3

    .line 2784
    invoke-virtual {p4}, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->asControleeRemovedReason()I

    move-result v4

    .line 2783
    invoke-virtual {v3, p1, v2, v4}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeRemoved(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;I)V

    goto :goto_64

    .line 2787
    :cond_41
    invoke-direct {p0, p3}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->isMulticastActionAdd(Ljava/lang/Integer;)Z

    move-result v4

    if-eqz v4, :cond_51

    .line 2788
    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v3

    invoke-virtual {v3, p1, v2, v1}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeAddFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;I)V

    goto :goto_64

    .line 2790
    :cond_51
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v3, :cond_64

    .line 2791
    iget-object v3, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v3}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmSessionNotificationManager(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionNotificationManager;

    move-result-object v3

    .line 2793
    invoke-virtual {p4}, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;->asControleeRemovedReason()I

    move-result v4

    .line 2791
    invoke-virtual {v3, p1, v2, v1, v4}, Lcom/android/server/uwb/UwbSessionNotificationManager;->onControleeRemoveFailed(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Landroid/uwb/UwbAddress;II)V

    :cond_64
    :goto_64
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_67
    return v1
.end method


# virtual methods
.method public execute(ILjava/lang/Object;)V
    .registers 4

    .line 2432
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmEventTask(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionManager$EventTask;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 2433
    iput p1, v0, Landroid/os/Message;->what:I

    .line 2434
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2435
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public execute(ILjava/lang/Object;I)V
    .registers 5

    .line 2439
    iget-object v0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {v0}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$fgetmEventTask(Lcom/android/server/uwb/UwbSessionManager;)Lcom/android/server/uwb/UwbSessionManager$EventTask;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 2440
    iput p1, v0, Landroid/os/Message;->what:I

    .line 2441
    iput-object p2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2442
    iput p3, v0, Landroid/os/Message;->arg1:I

    .line 2443
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 5

    .line 2319
    iget v0, p1, Landroid/os/Message;->what:I

    .line 2320
    const-string v1, "UwbSessionManager"

    packed-switch v0, :pswitch_data_da

    .line 2425
    const-string p0, "EventTask : Undefined Task"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2418
    :pswitch_d
    const-string v0, "SESSION_CLOSE_LOGICAL_LINK"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2419
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;

    .line 2420
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mhandleCloseLogicalLink(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$CloseLogicalLink;)V

    return-void

    .line 2411
    :pswitch_1c
    const-string v0, "SESSION_CREATE_LOGICAL_LINK"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2412
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;

    .line 2413
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mhandleCreateLogicalLink(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$LogicalLinkInfo;)V

    return-void

    .line 2404
    :pswitch_2b
    const-string v0, "SESSION_STOP_RF_TEST_SESSION"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2405
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 2406
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mhandleStopRfTest(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    return-void

    .line 2397
    :pswitch_3a
    const-string v0, "SESSION_RF_TEST_CMD"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2398
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 2399
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mhandleRfTestCommand(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    return-void

    .line 2390
    :pswitch_49
    const-string v0, "SESSION_DATA_TRANSFER_PHASE_CONFIG"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2391
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$UpdateSessionInfo;

    .line 2392
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mhandleSetDataTransferPhaseConfig(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$UpdateSessionInfo;)V

    return-void

    .line 2383
    :pswitch_58
    const-string v0, "SESSION_SET_HUS_CONTROLEE_CONFIG"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2384
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;

    .line 2385
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mhandleSetHybridSessionControleeConfiguration(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;)V

    return-void

    .line 2376
    :pswitch_67
    const-string v0, "SESSION_SET_HUS_CONTROLLER_CONFIG"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2377
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;

    .line 2378
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mhandleSetHybridSessionControllerConfiguration(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$HybridSessionConfig;)V

    return-void

    .line 2369
    :pswitch_76
    const-string v0, "SESSION_UPDATE_DT_TAG_RANGING_ROUNDS"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2370
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$RangingRoundsUpdateDtTagInfo;

    .line 2371
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-static {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->-$$Nest$mhandleRangingRoundsUpdateDtTag(Lcom/android/server/uwb/UwbSessionManager;Lcom/android/server/uwb/UwbSessionManager$RangingRoundsUpdateDtTagInfo;)V

    return-void

    .line 2362
    :pswitch_85
    const-string v0, "SESSION_SEND_DATA"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2363
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;

    .line 2364
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->handleSendData(Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;)V

    return-void

    .line 2356
    :pswitch_92
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 2357
    iget-object p0, p0, Lcom/android/server/uwb/UwbSessionManager$EventTask;->this$0:Lcom/android/server/uwb/UwbSessionManager;

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbSessionManager;->handleOnDeInit(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    return-void

    .line 2349
    :pswitch_9c
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/uwb/SessionHandle;

    .line 2350
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 2351
    invoke-direct {p0, v0, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->handleDeInitWithReason(Landroid/uwb/SessionHandle;I)V

    return-void

    .line 2341
    :pswitch_a6
    const-string v0, "SESSION_RECONFIG_RANGING"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2342
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;

    .line 2343
    iget-object v0, p1, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;->mUwbSession:Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    iget-object v1, p1, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;->mParams:Lcom/android/x/uwb/com/google/uwb/support/base/Params;

    iget-object v2, p1, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;->mAddressListOverride:Ljava/util/List;

    iget-object p1, p1, Lcom/android/server/uwb/UwbSessionManager$Reconfiguration;->mReason:Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->handleReconfigure(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Lcom/android/x/uwb/com/google/uwb/support/base/Params;Ljava/util/List;Lcom/android/server/uwb/UwbSessionManager$Reconfiguration$Reason;)V

    return-void

    .line 2334
    :pswitch_bb
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 2335
    iget p1, p1, Landroid/os/Message;->arg1:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_c5

    goto :goto_c6

    :cond_c5
    const/4 v1, 0x0

    .line 2336
    :goto_c6
    invoke-direct {p0, v0, v1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->handleStopRanging(Lcom/android/server/uwb/UwbSessionManager$UwbSession;Z)V

    return-void

    .line 2328
    :pswitch_ca
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 2329
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->handleStartRanging(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    return-void

    .line 2322
    :pswitch_d2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/uwb/UwbSessionManager$UwbSession;

    .line 2323
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbSessionManager$EventTask;->handleOpenRanging(Lcom/android/server/uwb/UwbSessionManager$UwbSession;)V

    return-void

    :pswitch_data_da
    .packed-switch 0x1
        :pswitch_d2
        :pswitch_ca
        :pswitch_bb
        :pswitch_a6
        :pswitch_9c
        :pswitch_92
        :pswitch_85
        :pswitch_76
        :pswitch_67
        :pswitch_58
        :pswitch_49
        :pswitch_3a
        :pswitch_2b
        :pswitch_1c
        :pswitch_d
    .end packed-switch
.end method
