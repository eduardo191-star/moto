.class Lcom/android/server/policy/WakeGestureListener$3;
.super Ljava/lang/Object;
.source "WakeGestureListener.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/policy/WakeGestureListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/policy/WakeGestureListener;


# direct methods
.method constructor <init>(Lcom/android/server/policy/WakeGestureListener;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/policy/WakeGestureListener;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 115
    iput-object p1, p0, Lcom/android/server/policy/WakeGestureListener$3;->this$0:Lcom/android/server/policy/WakeGestureListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .line 134
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 6
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .line 118
    iget-object v0, p0, Lcom/android/server/policy/WakeGestureListener$3;->this$0:Lcom/android/server/policy/WakeGestureListener;

    invoke-static {v0}, Lcom/android/server/policy/WakeGestureListener;->-$$Nest$fgetmLock(Lcom/android/server/policy/WakeGestureListener;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 120
    :try_start_7
    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    .line 121
    .local v1, "value":F
    const/4 v3, 0x0

    cmpl-float v3, v1, v3

    if-nez v3, :cond_1d

    .line 122
    const-string v2, "WakeGestureListener"

    const-string/jumbo v3, "mWakeUpListener - onSensorChanged , skip put down event"

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    monitor-exit v0

    return-void

    .line 128
    .end local v1    # "value":F
    :catchall_1b
    move-exception v1

    goto :goto_34

    .line 126
    .restart local v1    # "value":F
    :cond_1d
    iget-object v3, p0, Lcom/android/server/policy/WakeGestureListener$3;->this$0:Lcom/android/server/policy/WakeGestureListener;

    invoke-static {v3, v2}, Lcom/android/server/policy/WakeGestureListener;->-$$Nest$fputmTriggerRequested(Lcom/android/server/policy/WakeGestureListener;Z)V

    .line 127
    iget-object v2, p0, Lcom/android/server/policy/WakeGestureListener$3;->this$0:Lcom/android/server/policy/WakeGestureListener;

    invoke-static {v2}, Lcom/android/server/policy/WakeGestureListener;->-$$Nest$fgetmHandler(Lcom/android/server/policy/WakeGestureListener;)Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/policy/WakeGestureListener$3;->this$0:Lcom/android/server/policy/WakeGestureListener;

    invoke-static {v3}, Lcom/android/server/policy/WakeGestureListener;->-$$Nest$fgetmWakeUpRunnable(Lcom/android/server/policy/WakeGestureListener;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 128
    nop

    .end local v1    # "value":F
    monitor-exit v0

    .line 129
    return-void

    .line 128
    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_7 .. :try_end_35} :catchall_1b

    throw v1
.end method
