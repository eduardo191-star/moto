.class Lcom/android/server/sar/SarControl$4;
.super Ljava/lang/Object;
.source "SarControl.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sar/SarControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# static fields
.field private static final THRESHOLD:I = 0x14


# instance fields
.field private lastX:F

.field private lastY:F

.field private lastZ:F

.field final synthetic this$0:Lcom/android/server/sar/SarControl;


# direct methods
.method constructor <init>(Lcom/android/server/sar/SarControl;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/sar/SarControl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 642
    iput-object p1, p0, Lcom/android/server/sar/SarControl$4;->this$0:Lcom/android/server/sar/SarControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 643
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/sar/SarControl$4;->lastX:F

    iput v0, p0, Lcom/android/server/sar/SarControl$4;->lastY:F

    iput v0, p0, Lcom/android/server/sar/SarControl$4;->lastZ:F

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 5
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .line 699
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mSensorEventListenerAcclift onAccuracyChanged sensor.getName() "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 700
    invoke-virtual {p1}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " accuracy:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 699
    const-string v1, "LagosSarControl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 701
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 9
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .line 649
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 661
    .local v0, "x":F
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "mSensorEventListenerAcclift onSensorChanged  x:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "isAlarmFocus:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/sar/SarControl$4;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetisAlarmFocus(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "LagosSarControl"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 671
    const/4 v2, 0x4

    invoke-static {v2, v1}, Landroid/media/AudioSystem;->isStreamActive(II)Z

    move-result v2

    .line 673
    .local v2, "isc":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "mSensorEventListenerAcclift onSensorChanged device.isc"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    float-to-double v3, v0

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    cmpl-double v3, v3, v5

    if-nez v3, :cond_61

    .line 678
    iget-object v1, p0, Lcom/android/server/sar/SarControl$4;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$mshouldEnableCallSilenceGestureLpAlarm(Lcom/android/server/sar/SarControl;)Z

    move-result v1

    if-eqz v1, :cond_79

    if-eqz v2, :cond_79

    .line 681
    iget-object v1, p0, Lcom/android/server/sar/SarControl$4;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmContext(Lcom/android/server/sar/SarControl;)Landroid/content/Context;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v1, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$smsendBroadcastToStopAlarm(Landroid/content/Context;I)V

    goto :goto_79

    .line 684
    :cond_61
    float-to-double v3, v0

    const-wide/16 v5, 0x0

    cmpl-double v3, v3, v5

    if-nez v3, :cond_79

    .line 685
    iget-object v3, p0, Lcom/android/server/sar/SarControl$4;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$mshouldEnableCallSilenceGestureLpAlarm(Lcom/android/server/sar/SarControl;)Z

    move-result v3

    if-eqz v3, :cond_79

    .line 688
    iget-object v3, p0, Lcom/android/server/sar/SarControl$4;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmContext(Lcom/android/server/sar/SarControl;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/android/server/sar/SarControl;->-$$Nest$smsendBroadcastToStopAlarm(Landroid/content/Context;I)V

    .line 694
    :cond_79
    :goto_79
    return-void
.end method
