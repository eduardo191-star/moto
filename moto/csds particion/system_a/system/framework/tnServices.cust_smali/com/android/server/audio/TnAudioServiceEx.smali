.class public final Lcom/android/server/audio/TnAudioServiceEx;
.super Ljava/lang/Object;
.source "TnAudioServiceEx.java"

# interfaces
.implements Lcom/android/server/audio/ITnAudioServiceEx;


# static fields
.field private static final CANCEL_PSENSOR_NEAR_STATE_DELAY_MS:I = 0x1388

.field public static final DEBUG:Z = true

.field private static final MSG_CANCEL_PSENSOR_NEAR_STATE:I = 0x3e9

.field private static final SENDMSG_NOOP:I = 0x1

.field private static final SENDMSG_QUEUE:I = 0x2

.field private static final SENDMSG_REPLACE:I = 0x0

.field public static final TAG:Ljava/lang/String; = "TnAudioServiceEx"


# instance fields
.field private final IS_PSENSOR_NEAR:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mIAsInner:Lcom/android/server/audio/ITnAudioServiceInner;

.field private mIsPSensorNear:Z

.field private mProximitySensor:Landroid/hardware/Sensor;

.field private final mProximitySensorListener:Landroid/hardware/SensorEventListener;

.field private mSensorManager:Landroid/hardware/SensorManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/audio/TnAudioServiceEx;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsPSensorNear(Lcom/android/server/audio/TnAudioServiceEx;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mIsPSensorNear:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsPSensorNear(Lcom/android/server/audio/TnAudioServiceEx;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/server/audio/TnAudioServiceEx;->mIsPSensorNear:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smsendMsg(Landroid/os/Handler;IIIILjava/lang/Object;I)V
    .registers 7

    invoke-static/range {p0 .. p6}, Lcom/android/server/audio/TnAudioServiceEx;->sendMsg(Landroid/os/Handler;IIIILjava/lang/Object;I)V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/audio/ITnAudioServiceInner;Landroid/content/Context;)V
    .registers 4
    .param p1, "as"    # Lcom/android/server/audio/ITnAudioServiceInner;
    .param p2, "context"    # Landroid/content/Context;

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mIAsInner:Lcom/android/server/audio/ITnAudioServiceInner;

    .line 39
    iput-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mContext:Landroid/content/Context;

    .line 41
    const-string v0, "is_psensor_near="

    iput-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->IS_PSENSOR_NEAR:Ljava/lang/String;

    .line 46
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mIsPSensorNear:Z

    .line 47
    new-instance v0, Lcom/android/server/audio/TnAudioServiceEx$1;

    invoke-direct {v0, p0}, Lcom/android/server/audio/TnAudioServiceEx$1;-><init>(Lcom/android/server/audio/TnAudioServiceEx;)V

    iput-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mProximitySensorListener:Landroid/hardware/SensorEventListener;

    .line 72
    new-instance v0, Lcom/android/server/audio/TnAudioServiceEx$2;

    invoke-direct {v0, p0}, Lcom/android/server/audio/TnAudioServiceEx$2;-><init>(Lcom/android/server/audio/TnAudioServiceEx;)V

    iput-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mHandler:Landroid/os/Handler;

    .line 85
    iput-object p1, p0, Lcom/android/server/audio/TnAudioServiceEx;->mIAsInner:Lcom/android/server/audio/ITnAudioServiceInner;

    .line 86
    iput-object p2, p0, Lcom/android/server/audio/TnAudioServiceEx;->mContext:Landroid/content/Context;

    .line 87
    return-void
.end method

.method private static sendMsg(Landroid/os/Handler;IIIILjava/lang/Object;I)V
    .registers 11
    .param p0, "handler"    # Landroid/os/Handler;
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I
    .param p3, "arg1"    # I
    .param p4, "arg2"    # I
    .param p5, "obj"    # Ljava/lang/Object;
    .param p6, "delay"    # I

    .line 105
    if-nez p2, :cond_6

    .line 106
    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_10

    .line 107
    :cond_6
    const/4 v0, 0x1

    if-ne p2, v0, :cond_10

    invoke-virtual {p0, p1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 108
    return-void

    .line 111
    :cond_10
    :goto_10
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    int-to-long v2, p6

    add-long/2addr v0, v2

    .line 112
    .local v0, "time":J
    invoke-virtual {p0, p1, p3, p4, p5}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 113
    return-void
.end method


# virtual methods
.method public notificationRampAccordingPSensor()V
    .registers 5

    .line 90
    sget-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_NOTIFICATION_RAMP:Z

    if-eqz v0, :cond_24

    .line 91
    iget-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mContext:Landroid/content/Context;

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    .line 92
    iget-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mProximitySensor:Landroid/hardware/Sensor;

    .line 93
    iget-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/server/audio/TnAudioServiceEx;->mProximitySensorListener:Landroid/hardware/SensorEventListener;

    iget-object v2, p0, Lcom/android/server/audio/TnAudioServiceEx;->mProximitySensor:Landroid/hardware/Sensor;

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 95
    :cond_24
    return-void
.end method

.method public onAudioServerDied()V
    .registers 3

    .line 98
    sget-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_NOTIFICATION_RAMP:Z

    if-eqz v0, :cond_b

    .line 99
    iget-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/server/audio/TnAudioServiceEx;->mProximitySensorListener:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 101
    :cond_b
    return-void
.end method
