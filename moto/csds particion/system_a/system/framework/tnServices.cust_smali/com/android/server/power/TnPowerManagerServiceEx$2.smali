.class Lcom/android/server/power/TnPowerManagerServiceEx$2;
.super Ljava/lang/Object;
.source "TnPowerManagerServiceEx.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/power/TnPowerManagerServiceEx;->systemReady()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/power/TnPowerManagerServiceEx;


# direct methods
.method constructor <init>(Lcom/android/server/power/TnPowerManagerServiceEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/power/TnPowerManagerServiceEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 132
    iput-object p1, p0, Lcom/android/server/power/TnPowerManagerServiceEx$2;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .line 153
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 6
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .line 135
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 136
    .local v0, "light":F
    const/high16 v2, 0x41c80000    # 25.0f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_c

    const/4 v1, 0x1

    .line 139
    .local v1, "isLightDark":Z
    :cond_c
    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx$2;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-static {v2}, Lcom/android/server/power/TnPowerManagerServiceEx;->-$$Nest$fgetmLock(Lcom/android/server/power/TnPowerManagerServiceEx;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 140
    :try_start_13
    iget-object v3, p0, Lcom/android/server/power/TnPowerManagerServiceEx$2;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-static {v3}, Lcom/android/server/power/TnPowerManagerServiceEx;->-$$Nest$fgetmIsLightDark(Lcom/android/server/power/TnPowerManagerServiceEx;)Z

    move-result v3

    if-ne v3, v1, :cond_1d

    .line 142
    monitor-exit v2

    return-void

    .line 145
    :cond_1d
    iget-object v3, p0, Lcom/android/server/power/TnPowerManagerServiceEx$2;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-static {v3, v1}, Lcom/android/server/power/TnPowerManagerServiceEx;->-$$Nest$fputmIsLightDark(Lcom/android/server/power/TnPowerManagerServiceEx;Z)V

    .line 146
    iget-object v3, p0, Lcom/android/server/power/TnPowerManagerServiceEx$2;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-static {v3}, Lcom/android/server/power/TnPowerManagerServiceEx;->-$$Nest$mupdatePocketModeLocked(Lcom/android/server/power/TnPowerManagerServiceEx;)V

    .line 147
    monitor-exit v2

    .line 148
    return-void

    .line 147
    :catchall_29
    move-exception v3

    monitor-exit v2
    :try_end_2b
    .catchall {:try_start_13 .. :try_end_2b} :catchall_29

    throw v3
.end method
