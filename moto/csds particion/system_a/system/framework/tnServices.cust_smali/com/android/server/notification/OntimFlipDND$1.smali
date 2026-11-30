.class Lcom/android/server/notification/OntimFlipDND$1;
.super Ljava/lang/Object;
.source "OntimFlipDND.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/notification/OntimFlipDND;->init(Landroid/content/Context;Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/notification/OntimFlipDND;


# direct methods
.method constructor <init>(Lcom/android/server/notification/OntimFlipDND;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/notification/OntimFlipDND;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lcom/android/server/notification/OntimFlipDND$1;->this$0:Lcom/android/server/notification/OntimFlipDND;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .line 92
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 6
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .line 83
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 84
    .local v0, "value":F
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v0, v2

    if-nez v2, :cond_c

    const/4 v1, 0x1

    .line 85
    .local v1, "isFaceDown":Z
    :cond_c
    invoke-static {}, Lcom/android/server/notification/OntimFlipDND;->-$$Nest$sfgetDEBUG()Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1d

    const-string v2, "OntimFlipDND"

    const-string v3, "flip sensor onSensorChanged"

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    :cond_1d
    iget-object v2, p0, Lcom/android/server/notification/OntimFlipDND$1;->this$0:Lcom/android/server/notification/OntimFlipDND;

    invoke-static {v2, v1}, Lcom/android/server/notification/OntimFlipDND;->-$$Nest$mturnOnOffDND(Lcom/android/server/notification/OntimFlipDND;Z)V

    .line 87
    return-void
.end method
