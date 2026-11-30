.class Lcom/mediatek/server/PickAlarmSilenceService$1;
.super Landroid/database/ContentObserver;
.source "PickAlarmSilenceService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/PickAlarmSilenceService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/server/PickAlarmSilenceService;


# direct methods
.method constructor <init>(Lcom/mediatek/server/PickAlarmSilenceService;Landroid/os/Handler;)V
    .registers 3
    .param p1, "this$0"    # Lcom/mediatek/server/PickAlarmSilenceService;
    .param p2, "arg0"    # Landroid/os/Handler;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/mediatek/server/PickAlarmSilenceService$1;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5
    .param p1, "selfChange"    # Z

    .line 118
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService$1;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v0}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$misAlarmSilenceEnabled(Lcom/mediatek/server/PickAlarmSilenceService;)Z

    move-result v0

    const-string v1, "PickAlarmSilenceService"

    if-eqz v0, :cond_25

    .line 119
    const-string v0, "register content observer request sensor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService$1;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v0}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmSensorManager(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/SensorManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/PickAlarmSilenceService$1;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v1}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmTriggerListener(Lcom/mediatek/server/PickAlarmSilenceService;)Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/server/PickAlarmSilenceService$1;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v2}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmSensor(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/Sensor;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/hardware/SensorManager;->requestTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    goto :goto_3f

    .line 122
    :cond_25
    const-string v0, "register content observer unregister sensor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService$1;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v0}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmSensorManager(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/SensorManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/PickAlarmSilenceService$1;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v1}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmTriggerListener(Lcom/mediatek/server/PickAlarmSilenceService;)Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/server/PickAlarmSilenceService$1;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v2}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmSensor(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/Sensor;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/hardware/SensorManager;->cancelTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    .line 125
    :goto_3f
    return-void
.end method
