.class Lcom/android/server/power/TnPowerManagerServiceEx$1;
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

    .line 106
    iput-object p1, p0, Lcom/android/server/power/TnPowerManagerServiceEx$1;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .line 129
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 7
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .line 109
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 110
    .local v0, "distance":F
    const-string v2, "TnPowerManagerServiceEx"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "distance: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_29

    const/high16 v2, 0x40400000    # 3.0f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_29

    const/4 v1, 0x1

    .line 115
    .local v1, "isProximityPositive":Z
    :cond_29
    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx$1;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-static {v2}, Lcom/android/server/power/TnPowerManagerServiceEx;->-$$Nest$fgetmLock(Lcom/android/server/power/TnPowerManagerServiceEx;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 116
    :try_start_30
    iget-object v3, p0, Lcom/android/server/power/TnPowerManagerServiceEx$1;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-static {v3}, Lcom/android/server/power/TnPowerManagerServiceEx;->-$$Nest$fgetmIsProximityPositive(Lcom/android/server/power/TnPowerManagerServiceEx;)Z

    move-result v3

    if-ne v3, v1, :cond_3a

    .line 118
    monitor-exit v2

    return-void

    .line 121
    :cond_3a
    iget-object v3, p0, Lcom/android/server/power/TnPowerManagerServiceEx$1;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-static {v3, v1}, Lcom/android/server/power/TnPowerManagerServiceEx;->-$$Nest$fputmIsProximityPositive(Lcom/android/server/power/TnPowerManagerServiceEx;Z)V

    .line 122
    iget-object v3, p0, Lcom/android/server/power/TnPowerManagerServiceEx$1;->this$0:Lcom/android/server/power/TnPowerManagerServiceEx;

    invoke-static {v3}, Lcom/android/server/power/TnPowerManagerServiceEx;->-$$Nest$mupdatePocketModeLocked(Lcom/android/server/power/TnPowerManagerServiceEx;)V

    .line 123
    monitor-exit v2

    .line 124
    return-void

    .line 123
    :catchall_46
    move-exception v3

    monitor-exit v2
    :try_end_48
    .catchall {:try_start_30 .. :try_end_48} :catchall_46

    throw v3
.end method
