.class final Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;
.super Landroid/hardware/TriggerEventListener;
.source "TnGestureLauncherServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/gesture/TnGestureLauncherServiceEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ChopChopEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;


# direct methods
.method private constructor <init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 546
    iput-object p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-direct {p0}, Landroid/hardware/TriggerEventListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;-><init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)V

    return-void
.end method


# virtual methods
.method public onTrigger(Landroid/hardware/TriggerEvent;)V
    .registers 10
    .param p1, "event"    # Landroid/hardware/TriggerEvent;

    .line 549
    iget-wide v0, p1, Landroid/hardware/TriggerEvent;->timestamp:J

    .line 550
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p1, Landroid/hardware/TriggerEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v1}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 549
    const-string v1, "onTrigger event - time: %d, name: %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnGestureLauncherServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 552
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmTnPolicy(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    move-result-object v0

    if-eqz v0, :cond_4c

    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmTnPolicy(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/policy/ITnWindowManagerPolicyEx;->isInPocket()Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 553
    const-string v0, "Ignoring chopchop event because it\'s in pocket."

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopEventListener(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;

    move-result-object v3

    .line 555
    invoke-static {v1, v2, v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$mrequestTriggerSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmChopChopRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V

    .line 556
    return-void

    .line 559
    :cond_4c
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z

    move-result v0

    if-nez v0, :cond_71

    .line 560
    const-string v0, "Ignoring chopchop event because it\'s unregistered."

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopEventListener(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;

    move-result-object v3

    .line 563
    invoke-static {v1, v2, v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$mrequestTriggerSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmChopChopRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V

    .line 564
    return-void

    .line 566
    :cond_71
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraOn(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z

    move-result v0

    if-eqz v0, :cond_b2

    .line 567
    const-string v0, "Camera is running, chopchop not available!"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 568
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopEventListener(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v4}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$mrequestTriggerSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v2

    invoke-static {v0, v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmChopChopRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V

    .line 571
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera twist trigger sensor re-registered: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    return-void

    .line 575
    :cond_b2
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$mgetTopTask(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    .line 576
    .local v0, "topActivity":Landroid/content/ComponentName;
    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/content/Context;

    move-result-object v2

    const-string v3, "keyguard"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/KeyguardManager;

    .line 577
    .local v2, "mKeyguardManager":Landroid/app/KeyguardManager;
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmPowerManager(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/os/PowerManager;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v3

    if-eqz v3, :cond_12b

    invoke-virtual {v2}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v3

    if-nez v3, :cond_12b

    sget-object v3, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->WECHAT_SHAKE_COMPONENT:Landroid/content/ComponentName;

    .line 578
    invoke-virtual {v3, v0}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12b

    .line 579
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Current foreground package: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", Ignoring gesture"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/content/Context;

    move-result-object v1

    const v3, 0x10403f7

    const/4 v4, 0x0

    invoke-static {v1, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 581
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v4}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopEventListener(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v5}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$mrequestTriggerSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v3

    invoke-static {v1, v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmChopChopRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V

    .line 583
    return-void

    .line 585
    :cond_12b
    iget-object v3, p1, Landroid/hardware/TriggerEvent;->sensor:Landroid/hardware/Sensor;

    iget-object v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v4}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;

    move-result-object v4

    if-ne v3, v4, :cond_188

    .line 586
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v4}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmUserId(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I

    move-result v4

    const-string v5, "flashlight_on_chop_chop_gesture_enabled"

    const/4 v6, 0x1

    invoke-static {v3, v5, v6, v4}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v3

    .line 589
    .local v3, "target":I
    iget-object v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-virtual {v4, v6}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->handleTorchGesture(Z)Z

    move-result v4

    if-eqz v4, :cond_15f

    .line 590
    iget-object v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v4}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmMetricsLogger(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/internal/logging/MetricsLogger;

    move-result-object v4

    const/16 v5, 0x6d7

    invoke-virtual {v4, v5}, Lcom/android/internal/logging/MetricsLogger;->action(I)V

    .line 592
    :cond_15f
    iget-object v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v4}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 594
    .local v4, "resources":Landroid/content/res/Resources;
    iget-object v5, p1, Landroid/hardware/TriggerEvent;->values:[F

    .line 595
    .local v5, "values":[F
    const-string v6, "Received aopchop trigger "

    invoke-static {v1, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 598
    .end local v5    # "values":[F
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v5, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v6}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopEventListener(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;

    move-result-object v6

    iget-object v7, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$ChopChopEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v7}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmChopChopEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;

    move-result-object v7

    invoke-static {v5, v6, v7}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$mrequestTriggerSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v5

    invoke-static {v1, v5}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmChopChopRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V

    .line 600
    return-void

    .line 602
    .end local v3    # "target":I
    .end local v4    # "resources":Landroid/content/res/Resources;
    :cond_188
    return-void
.end method
