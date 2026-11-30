.class public Lcom/mediatek/server/PickAlarmSilenceService;
.super Lcom/android/server/SystemService;
.source "PickAlarmSilenceService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;,
        Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;
    }
.end annotation


# static fields
.field private static final ACTION_ALARM_ALERT:Ljava/lang/String; = "com.google.android.deskclock.action.ALARM_ALERT"

.field private static final ACTION_ALARM_DONE:Ljava/lang/String; = "com.google.android.deskclock.action.ALARM_DONE"

.field static final DEBUG:Z = true

.field private static final ENABLE_SILENCE_ALARMS_PERF:Ljava/lang/String; = "enable_silence_alarms"

.field static final TAG:Ljava/lang/String; = "PickAlarmSilenceService"


# instance fields
.field private mAlarmStateObserver:Landroid/database/ContentObserver;

.field private final mAlarmStateReceiver:Landroid/content/BroadcastReceiver;

.field private mContext:Landroid/content/Context;

.field private mSensor:Landroid/hardware/Sensor;

.field private mSensorManager:Landroid/hardware/SensorManager;

.field private mSystemReady:Z

.field private mTriggerListener:Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSensor(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/Sensor;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mSensor:Landroid/hardware/Sensor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSensorManager(Lcom/mediatek/server/PickAlarmSilenceService;)Landroid/hardware/SensorManager;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mSensorManager:Landroid/hardware/SensorManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTriggerListener(Lcom/mediatek/server/PickAlarmSilenceService;)Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mTriggerListener:Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misAlarmSilenceEnabled(Lcom/mediatek/server/PickAlarmSilenceService;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/server/PickAlarmSilenceService;->isAlarmSilenceEnabled()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smsendInterruptAlarmBroadcast(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/mediatek/server/PickAlarmSilenceService;->sendInterruptAlarmBroadcast(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 50
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 44
    new-instance v0, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver;-><init>(Lcom/mediatek/server/PickAlarmSilenceService;Lcom/mediatek/server/PickAlarmSilenceService$AlarmStateReceiver-IA;)V

    iput-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mAlarmStateReceiver:Landroid/content/BroadcastReceiver;

    .line 46
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mSystemReady:Z

    .line 116
    new-instance v0, Lcom/mediatek/server/PickAlarmSilenceService$1;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/mediatek/server/PickAlarmSilenceService$1;-><init>(Lcom/mediatek/server/PickAlarmSilenceService;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mAlarmStateObserver:Landroid/database/ContentObserver;

    .line 51
    iput-object p1, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mContext:Landroid/content/Context;

    .line 52
    return-void
.end method

.method private isAlarmSilenceEnabled()Z
    .registers 4

    .line 109
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enable_silence_alarms"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_10

    const/4 v2, 0x1

    :cond_10
    move v0, v2

    .line 111
    .local v0, "enableSilenceAlarms":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableSilenceAlarms:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PickAlarmSilenceService"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    return v0
.end method

.method private registerAlarmReceiver(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 76
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 77
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.google.android.deskclock.action.ALARM_ALERT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 78
    const-string v1, "com.google.android.deskclock.action.ALARM_DONE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 79
    iget-object v1, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mAlarmStateReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {p1, v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 80
    return-void
.end method

.method private static sendInterruptAlarmBroadcast(Landroid/content/Context;)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 141
    const/4 v0, 0x1

    .line 142
    .local v0, "warkup":I
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.ontim.intent.action.ITERRUPT_ALARM"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 143
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "pick_up_state"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 144
    sget-object v2, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 145
    const-string v2, "PickAlarmSilenceService"

    const-string v3, "sendBroadcastToStopAlarm success"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 6
    .param p1, "phase"    # I

    .line 62
    const/16 v0, 0x1f4

    if-ne p1, v0, :cond_7

    .line 63
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mSystemReady:Z

    .line 66
    :cond_7
    new-instance v0, Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;

    invoke-direct {v0, p0}, Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;-><init>(Lcom/mediatek/server/PickAlarmSilenceService;)V

    iput-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mTriggerListener:Lcom/mediatek/server/PickAlarmSilenceService$TriggerSilenceListener;

    .line 67
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mContext:Landroid/content/Context;

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mSensorManager:Landroid/hardware/SensorManager;

    .line 68
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_28

    .line 69
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v1, 0x19

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mSensor:Landroid/hardware/Sensor;

    .line 71
    :cond_28
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/mediatek/server/PickAlarmSilenceService;->registerAlarmReceiver(Landroid/content/Context;)V

    .line 72
    iget-object v0, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enable_silence_alarms"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/mediatek/server/PickAlarmSilenceService;->mAlarmStateObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 73
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 56
    const-string v0, "PickAlarmSilenceService"

    const-string v1, "PickAlarmSilenceService start"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    const-class v0, Lcom/mediatek/server/PickAlarmSilenceService;

    invoke-static {v0, p0}, Lcom/android/server/LocalServices;->addService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 58
    return-void
.end method
