.class final Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;
.super Landroid/hardware/TriggerEventListener;
.source "TnGestureLauncherServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/gesture/TnGestureLauncherServiceEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CameraTwistEventListener"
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

    .line 619
    iput-object p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-direct {p0}, Landroid/hardware/TriggerEventListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;-><init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)V

    return-void
.end method


# virtual methods
.method public onTrigger(Landroid/hardware/TriggerEvent;)V
    .registers 14
    .param p1, "event"    # Landroid/hardware/TriggerEvent;

    .line 622
    iget-wide v0, p1, Landroid/hardware/TriggerEvent;->timestamp:J

    .line 623
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p1, Landroid/hardware/TriggerEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v1}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 622
    const-string v1, "onTrigger event - time: %d, name: %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnGestureLauncherServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmTnPolicy(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    move-result-object v0

    if-eqz v0, :cond_4c

    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmTnPolicy(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/policy/ITnWindowManagerPolicyEx;->isInPocket()Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 626
    const-string v0, "Ignoring camera twist event because it\'s in pocket."

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 627
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraTwistEventListener(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraTwistEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$mrequestTriggerSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmCameraTwistRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V

    .line 629
    return-void

    .line 632
    :cond_4c
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraTwistRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z

    move-result v0

    if-nez v0, :cond_71

    .line 633
    const-string v0, "Ignoring camera twist event because it\'s unregistered."

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraTwistEventListener(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraTwistEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$mrequestTriggerSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmCameraTwistRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V

    .line 637
    return-void

    .line 639
    :cond_71
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmUserManager(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    if-nez v0, :cond_b6

    .line 641
    const-string v0, "Ignoring twist gesture because user hasn\'t unlock device"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraTwistEventListener(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v4}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraTwistEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$mrequestTriggerSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v2

    invoke-static {v0, v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmCameraTwistRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V

    .line 646
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Camera twist trigger sensor re-registered: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraTwistRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 648
    return-void

    .line 650
    :cond_b6
    iget-object v0, p1, Landroid/hardware/TriggerEvent;->sensor:Landroid/hardware/Sensor;

    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraTwistEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;

    move-result-object v2

    if-ne v0, v2, :cond_22d

    .line 651
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v0}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 653
    .local v0, "resources":Landroid/content/res/Resources;
    iget-object v2, p1, Landroid/hardware/TriggerEvent;->values:[F

    .line 654
    .local v2, "values":[F
    const/4 v3, 0x0

    aget v4, v2, v3

    .line 655
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x1

    aget v6, v2, v5

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    const/4 v7, 0x2

    aget v7, v2, v7

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    filled-new-array {v4, v6, v7}, [Ljava/lang/Object;

    move-result-object v4

    .line 654
    const-string v6, "Received a camera twist launch event: values=[%.4f, %.4f, %.4f]."

    invoke-static {v6, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 657
    .end local v2    # "values":[F
    iget-object v2, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v4, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v4}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmUserId(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I

    move-result v4

    const-string v6, "camera_double_twist_open_enabled"

    invoke-static {v2, v6, v5, v4}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v2

    .line 660
    .local v2, "targetRaw":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Double twist gesture target raw :"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    const/4 v4, 0x4

    .line 663
    .local v4, "target":I
    iget-object v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v6}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$misCameraRuningTop(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z

    move-result v6

    if-eqz v6, :cond_1b5

    .line 664
    iget-object v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v6}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/content/Context;

    move-result-object v6

    const-string v7, "camera"

    invoke-virtual {v6, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/CameraManager;

    .line 665
    .local v6, "cameraManager":Landroid/hardware/camera2/CameraManager;
    const/4 v7, 0x0

    .line 666
    .local v7, "cameraId":Ljava/lang/String;
    iget-object v8, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v8, v8, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->cameraStatusMap:Ljava/util/HashMap;

    invoke-virtual {v8}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_13e
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_17c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 667
    .local v9, "getKey":Ljava/lang/String;
    iget-object v10, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v10, v10, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->cameraStatusMap:Ljava/util/HashMap;

    invoke-virtual {v10, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_17b

    iget-object v10, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v10, v10, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->cameraStatusMap:Ljava/util/HashMap;

    invoke-virtual {v10, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-ne v10, v5, :cond_17b

    .line 668
    move-object v7, v9

    .line 669
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "isCameraRuningTop cameraId"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 671
    .end local v9    # "getKey":Ljava/lang/String;
    :cond_17b
    goto :goto_13e

    .line 673
    :cond_17c
    if-eqz v7, :cond_1b3

    .line 674
    :try_start_17e
    invoke-virtual {v6, v7}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v8

    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v8, v9}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-nez v8, :cond_191

    move v3, v5

    .line 675
    .local v3, "isFacingFront":Z
    :cond_191
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "isCameraRuningTop isFacingFront:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a7
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_17e .. :try_end_1a7} :catch_1ae

    .line 676
    if-eqz v3, :cond_1ab

    const/4 v8, 0x4

    goto :goto_1ac

    :cond_1ab
    const/4 v8, 0x5

    :goto_1ac
    move v4, v8

    goto :goto_1b3

    .line 678
    .end local v3    # "isFacingFront":Z
    :catch_1ae
    move-exception v3

    .line 679
    .local v3, "e":Landroid/hardware/camera2/CameraAccessException;
    invoke-virtual {v3}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    goto :goto_1b4

    .line 680
    .end local v3    # "e":Landroid/hardware/camera2/CameraAccessException;
    :cond_1b3
    :goto_1b3
    nop

    .line 681
    .end local v6    # "cameraManager":Landroid/hardware/camera2/CameraManager;
    .end local v7    # "cameraId":Ljava/lang/String;
    :goto_1b4
    goto :goto_1ec

    .line 682
    :cond_1b5
    const/4 v3, 0x3

    if-ne v2, v3, :cond_1e8

    .line 683
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Double twist gesture orientation :"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v6}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmOrientation(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 684
    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmOrientation(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I

    move-result v3

    if-eqz v3, :cond_1e6

    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmOrientation(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)I

    move-result v3

    const/16 v6, 0xb4

    if-ne v3, v6, :cond_1ec

    .line 685
    :cond_1e6
    const/4 v4, 0x5

    goto :goto_1ec

    .line 688
    :cond_1e8
    add-int v3, v2, v4

    add-int/lit8 v4, v3, -0x1

    .line 692
    :cond_1ec
    :goto_1ec
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Double twist gesture target :"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-virtual {v1, v5, v4}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->handleCameraGesture(ZI)Z

    move-result v1

    if-eqz v1, :cond_215

    .line 695
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmContext(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/content/Context;

    move-result-object v1

    const/16 v3, 0x6d8

    invoke-static {v1, v3}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/content/Context;I)V

    .line 698
    :cond_215
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v3, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v5, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v5}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraTwistEventListener(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$CameraTwistEventListener;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v6}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmCameraTwistEventSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Landroid/hardware/Sensor;

    move-result-object v6

    invoke-static {v3, v5, v6}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$mrequestTriggerSensor(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    move-result v3

    invoke-static {v1, v3}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmCameraTwistRegistered(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V

    .line 700
    return-void

    .line 702
    .end local v0    # "resources":Landroid/content/res/Resources;
    .end local v2    # "targetRaw":I
    .end local v4    # "target":I
    :cond_22d
    return-void
.end method
