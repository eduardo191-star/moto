.class public Lcom/android/server/notification/OntimFlipDND;
.super Ljava/lang/Object;
.source "OntimFlipDND.java"

# interfaces
.implements Lcom/android/server/notification/IOntimFlipDND;


# static fields
.field private static final DEBUG:Ljava/lang/Boolean;

.field private static final FLIP_DND_ENABLED:Ljava/lang/String; = "flip_to_dnd_enabled"

.field private static final FLIP_SENSOR_TYPE:I = 0x1004e

.field private static final TAG:Ljava/lang/String; = "OntimFlipDND"


# instance fields
.field private flipDND:I

.field private isTurnZen:Z

.field private mContext:Landroid/content/Context;

.field private mFlipListener:Landroid/hardware/SensorEventListener;

.field private mFlipSensor:Landroid/hardware/Sensor;

.field private mHandler:Landroid/os/Handler;

.field private mNotificationManager:Landroid/app/NotificationManager;

.field private mSensorManager:Landroid/hardware/SensorManager;


# direct methods
.method static bridge synthetic -$$Nest$mturnOnOffDND(Lcom/android/server/notification/OntimFlipDND;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/notification/OntimFlipDND;->turnOnOffDND(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSettings(Lcom/android/server/notification/OntimFlipDND;Landroid/content/ContentResolver;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/notification/OntimFlipDND;->updateSettings(Landroid/content/ContentResolver;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEBUG()Ljava/lang/Boolean;
    .registers 1

    sget-object v0, Lcom/android/server/notification/OntimFlipDND;->DEBUG:Ljava/lang/Boolean;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 38
    const-string v0, "debug.gesture.flipDND"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/android/server/notification/OntimFlipDND;->DEBUG:Ljava/lang/Boolean;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private initSettingsObserver()V
    .registers 6

    .line 127
    iget-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 128
    .local v0, "resolver":Landroid/content/ContentResolver;
    new-instance v1, Lcom/android/server/notification/OntimFlipDND$2;

    iget-object v2, p0, Lcom/android/server/notification/OntimFlipDND;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, v2, v0}, Lcom/android/server/notification/OntimFlipDND$2;-><init>(Lcom/android/server/notification/OntimFlipDND;Landroid/os/Handler;Landroid/content/ContentResolver;)V

    .line 135
    .local v1, "observer":Landroid/database/ContentObserver;
    invoke-direct {p0, v0}, Lcom/android/server/notification/OntimFlipDND;->updateSettings(Landroid/content/ContentResolver;)V

    .line 137
    nop

    .line 138
    const-string v2, "flip_to_dnd_enabled"

    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 137
    const/4 v3, 0x0

    const/4 v4, -0x1

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 140
    return-void
.end method

.method private turnOnOffDND(Z)V
    .registers 9
    .param p1, "isFaceDown"    # Z

    .line 98
    iget-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "zen_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 99
    .local v0, "currentZenState":I
    sget-object v1, Lcom/android/server/notification/OntimFlipDND;->DEBUG:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v3, "OntimFlipDND"

    if-eqz v1, :cond_4f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "turnOnOffDND currentZenState:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " isTurnZen:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v4, p0, Lcom/android/server/notification/OntimFlipDND;->isTurnZen:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " flipDND:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p0, Lcom/android/server/notification/OntimFlipDND;->flipDND:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " isFaceDown:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    :cond_4f
    const/4 v1, 0x1

    if-ne v0, v1, :cond_57

    iget-boolean v4, p0, Lcom/android/server/notification/OntimFlipDND;->isTurnZen:Z

    if-nez v4, :cond_57

    .line 105
    return-void

    .line 107
    :cond_57
    iget-boolean v4, p0, Lcom/android/server/notification/OntimFlipDND;->isTurnZen:Z

    xor-int/2addr v4, v1

    iput-boolean v4, p0, Lcom/android/server/notification/OntimFlipDND;->isTurnZen:Z

    .line 108
    move v4, p1

    .line 109
    .local v4, "key":I
    iget-object v5, p0, Lcom/android/server/notification/OntimFlipDND;->mNotificationManager:Landroid/app/NotificationManager;

    const/4 v6, 0x0

    invoke-virtual {v5, v4, v6, v3}, Landroid/app/NotificationManager;->setZenMode(ILandroid/net/Uri;Ljava/lang/String;)V

    .line 111
    iget-object v3, p0, Lcom/android/server/notification/OntimFlipDND;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v5, "dnd_enable_vibrator_key"

    invoke-static {v3, v5, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    if-eqz v3, :cond_72

    move v2, v1

    :cond_72
    move v1, v2

    .line 114
    .local v1, "vibratorOn":Z
    if-eqz v1, :cond_9d

    .line 115
    iget-object v2, p0, Lcom/android/server/notification/OntimFlipDND;->mContext:Landroid/content/Context;

    const-string v3, "vibrator"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Vibrator;

    .line 116
    .local v2, "vibrator":Landroid/os/Vibrator;
    const/4 v3, -0x1

    if-eqz p1, :cond_90

    .line 117
    const/4 v5, 0x4

    new-array v5, v5, [J

    fill-array-data v5, :array_9e

    .line 118
    .local v5, "VIBRATE_PATTERN":[J
    invoke-static {v5, v3}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    .line 119
    .end local v5    # "VIBRATE_PATTERN":[J
    goto :goto_9d

    .line 120
    :cond_90
    const/4 v5, 0x2

    new-array v5, v5, [J

    fill-array-data v5, :array_b2

    .line 121
    .local v5, "VIBRATE_PATTERN_OFF":[J
    invoke-static {v5, v3}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    .line 124
    .end local v2    # "vibrator":Landroid/os/Vibrator;
    .end local v5    # "VIBRATE_PATTERN_OFF":[J
    :cond_9d
    :goto_9d
    return-void

    :array_9e
    .array-data 8
        0x0
        0x96
        0x96
        0x15e
    .end array-data

    :array_b2
    .array-data 8
        0x0
        0x12c
    .end array-data
.end method

.method private updateSettings(Landroid/content/ContentResolver;)V
    .registers 6
    .param p1, "resolver"    # Landroid/content/ContentResolver;

    .line 143
    const-string v0, "flip_to_dnd_enabled"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/server/notification/OntimFlipDND;->flipDND:I

    .line 144
    sget-object v0, Lcom/android/server/notification/OntimFlipDND;->DEBUG:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const-string v1, "OntimFlipDND"

    if-eqz v0, :cond_2b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateSettings flipDND:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/server/notification/OntimFlipDND;->flipDND:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    :cond_2b
    iget v0, p0, Lcom/android/server/notification/OntimFlipDND;->flipDND:I

    if-nez v0, :cond_57

    .line 146
    sget-object v0, Lcom/android/server/notification/OntimFlipDND;->DEBUG:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateSettings cancelTriggerSensor:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/server/notification/OntimFlipDND;->flipDND:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    :cond_4f
    iget-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/server/notification/OntimFlipDND;->mFlipListener:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    goto :goto_81

    .line 149
    :cond_57
    sget-object v0, Lcom/android/server/notification/OntimFlipDND;->DEBUG:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_77

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateSettings requestTriggerSensor:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/android/server/notification/OntimFlipDND;->flipDND:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    :cond_77
    iget-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/server/notification/OntimFlipDND;->mFlipListener:Landroid/hardware/SensorEventListener;

    iget-object v2, p0, Lcom/android/server/notification/OntimFlipDND;->mFlipSensor:Landroid/hardware/Sensor;

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 153
    :goto_81
    return-void
.end method


# virtual methods
.method public init(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 53
    iput-object p1, p0, Lcom/android/server/notification/OntimFlipDND;->mContext:Landroid/content/Context;

    .line 54
    iput-object p2, p0, Lcom/android/server/notification/OntimFlipDND;->mHandler:Landroid/os/Handler;

    .line 56
    const-string v0, "ro.odm.factory_mode"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "OntimFlipDND"

    if-eqz v0, :cond_1d

    .line 57
    sget-object v0, Lcom/android/server/notification/OntimFlipDND;->DEBUG:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string v0, "Do not add FlipDND in factory sw version"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    :cond_1c
    return-void

    .line 61
    :cond_1d
    iget-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mContext:Landroid/content/Context;

    const-class v2, Landroid/hardware/SensorManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mSensorManager:Landroid/hardware/SensorManager;

    .line 62
    iget-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mSensorManager:Landroid/hardware/SensorManager;

    if-nez v0, :cond_3b

    .line 63
    sget-object v0, Lcom/android/server/notification/OntimFlipDND;->DEBUG:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3a

    const-string v0, "Failed to get SensorManager service"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    :cond_3a
    return-void

    .line 67
    :cond_3b
    const-string v0, "notification"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mNotificationManager:Landroid/app/NotificationManager;

    .line 69
    iget-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mNotificationManager:Landroid/app/NotificationManager;

    if-nez v0, :cond_57

    .line 70
    sget-object v0, Lcom/android/server/notification/OntimFlipDND;->DEBUG:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_56

    const-string v0, "Failed to get NotificationManager service"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    :cond_56
    return-void

    .line 74
    :cond_57
    iget-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mSensorManager:Landroid/hardware/SensorManager;

    const v2, 0x1004e

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(IZ)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mFlipSensor:Landroid/hardware/Sensor;

    .line 75
    iget-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mFlipSensor:Landroid/hardware/Sensor;

    if-nez v0, :cond_75

    .line 76
    sget-object v0, Lcom/android/server/notification/OntimFlipDND;->DEBUG:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_74

    const-string v0, "Failed to get flip sensor"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    :cond_74
    return-void

    .line 80
    :cond_75
    new-instance v0, Lcom/android/server/notification/OntimFlipDND$1;

    invoke-direct {v0, p0}, Lcom/android/server/notification/OntimFlipDND$1;-><init>(Lcom/android/server/notification/OntimFlipDND;)V

    iput-object v0, p0, Lcom/android/server/notification/OntimFlipDND;->mFlipListener:Landroid/hardware/SensorEventListener;

    .line 94
    invoke-direct {p0}, Lcom/android/server/notification/OntimFlipDND;->initSettingsObserver()V

    .line 95
    return-void
.end method
