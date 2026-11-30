.class Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "PickAlarmSilenceService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/server/PickAlarmSilenceService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlarmStateReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/server/PickAlarmSilenceService;


# direct methods
.method private constructor <init>(Lcom/mediatek/server/PickAlarmSilenceService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/server/PickAlarmSilenceService;Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;-><init>(Lcom/mediatek/server/PickAlarmSilenceService;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 85
    const-string v0, "PickAlarmSilenceService"

    if-nez p2, :cond_a

    .line 86
    const-string v1, "Received null intent"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    return-void

    .line 89
    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AlarmStateReceiver Received an Intent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    .line 91
    .local v1, "action":Ljava/lang/String;
    const-string v2, "com.google.android.deskclock.action.ALARM_ALERT"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5b

    .line 92
    iget-object v2, p0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v2}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$misAlarmSilenceEnabled(Lcom/mediatek/server/PickAlarmSilenceService;)Z

    move-result v2

    if-eqz v2, :cond_8d

    iget-object v2, p0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v2}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmSensor(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/Sensor;

    move-result-object v2

    if-eqz v2, :cond_8d

    .line 93
    const-string v2, "requestTriggerSensor."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v0}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmSensorManager(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/SensorManager;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v2}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmTriggerListener(Lcom/mediatek/server/PickAlarmSilenceService;)Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v3}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmSensor(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/Sensor;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/hardware/SensorManager;->requestTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    goto :goto_8d

    .line 98
    :cond_5b
    const-string v2, "com.google.android.deskclock.action.ALARM_DONE"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8d

    .line 99
    iget-object v2, p0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v2}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$misAlarmSilenceEnabled(Lcom/mediatek/server/PickAlarmSilenceService;)Z

    move-result v2

    if-eqz v2, :cond_8d

    iget-object v2, p0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v2}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmSensor(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/Sensor;

    move-result-object v2

    if-eqz v2, :cond_8d

    .line 100
    const-string v2, "cancelTriggerSensor."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v0}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmSensorManager(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/SensorManager;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v2}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmTriggerListener(Lcom/mediatek/server/PickAlarmSilenceService;)Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;->this$0:Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v3}, Lcom/mediatek/server/PickAlarmSilenceService;->-$$Nest$fgetmSensor(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/Sensor;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/hardware/SensorManager;->cancelTriggerSensor(Landroid/hardware/TriggerEventListener;Landroid/hardware/Sensor;)Z

    .line 105
    :cond_8d
    :goto_8d
    return-void
.end method
