.class Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;
.super Ljava/lang/Object;
.source "HalDeviceManager.java"

# interfaces
.implements Lcom/android/server/wifi/hal/WifiHal$Callback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/HalDeviceManager;


# direct methods
.method public static synthetic $r8$lambda$JMROfCxLwiR7lHM4799xmoDSbdc(Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;->lambda$onFailure$2(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$VOxH87OL6fo9IZ-bHvBSMmcSByY(Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;->lambda$onSubsystemRestart$3(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$n1hiwHFUw8YScGljjxl91GVV4DQ()V
    .registers 0

    .line 0
    return-void
.end method

.method public static synthetic $r8$lambda$xLBVuJVqM2HhhfTMNxDPxE2N6SU()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/HalDeviceManager;)V
    .registers 2

    .line 1569
    iput-object p1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;-><init>(Lcom/android/server/wifi/HalDeviceManager;)V

    return-void
.end method

.method private synthetic lambda$onFailure$2(I)V
    .registers 5

    .line 1589
    const-string v0, "HalDevMgr"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IWifiEventCallback.onFailure. Status: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1590
    iget-object p1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-static {p1}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$fgetmLock(Lcom/android/server/wifi/HalDeviceManager;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 1591
    :try_start_1a
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-static {p0}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$mteardownInternal(Lcom/android/server/wifi/HalDeviceManager;)V

    .line 1592
    monitor-exit p1

    return-void

    :catchall_21
    move-exception p0

    monitor-exit p1
    :try_end_23
    .catchall {:try_start_1a .. :try_end_23} :catchall_21

    throw p0
.end method

.method private synthetic lambda$onSubsystemRestart$3(I)V
    .registers 5

    .line 1600
    const-string v0, "HalDevMgr"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IWifiEventCallback.onSubsystemRestart. Status: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1601
    iget-object p1, p0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-static {p1}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$fgetmLock(Lcom/android/server/wifi/HalDeviceManager;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 1602
    :try_start_1a
    const-string v0, "HalDevMgr"

    const-string v1, "Attempting to invoke mSubsystemRestartListener"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1603
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-static {p0}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$fgetmSubsystemRestartListener(Lcom/android/server/wifi/HalDeviceManager;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListenerProxy;

    .line 1604
    const-string v1, "HalDevMgr"

    const-string v2, "Invoking mSubsystemRestartListener"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1605
    invoke-virtual {v0}, Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListenerProxy;->action()V

    goto :goto_2b

    :catchall_42
    move-exception p0

    goto :goto_46

    .line 1607
    :cond_44
    monitor-exit p1

    return-void

    :goto_46
    monitor-exit p1
    :try_end_47
    .catchall {:try_start_1a .. :try_end_47} :catchall_42

    throw p0
.end method


# virtual methods
.method public onFailure(I)V
    .registers 4

    .line 1588
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-static {v0}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$fgetmEventHandler(Lcom/android/server/wifi/HalDeviceManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStart()V
    .registers 2

    .line 1572
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-static {p0}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$fgetmEventHandler(Lcom/android/server/wifi/HalDeviceManager;)Landroid/os/Handler;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStop()V
    .registers 2

    .line 1580
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-static {p0}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$fgetmEventHandler(Lcom/android/server/wifi/HalDeviceManager;)Landroid/os/Handler;

    move-result-object p0

    new-instance v0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onSubsystemRestart(I)V
    .registers 4

    .line 1598
    const-string v0, "HalDevMgr"

    const-string v1, "onSubsystemRestart"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1599
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;->this$0:Lcom/android/server/wifi/HalDeviceManager;

    invoke-static {v0}, Lcom/android/server/wifi/HalDeviceManager;->-$$Nest$fgetmEventHandler(Lcom/android/server/wifi/HalDeviceManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/HalDeviceManager$WifiEventCallback;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    return-void
.end method
