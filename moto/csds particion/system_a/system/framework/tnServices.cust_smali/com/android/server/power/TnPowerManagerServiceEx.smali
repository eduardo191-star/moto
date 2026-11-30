.class public final Lcom/android/server/power/TnPowerManagerServiceEx;
.super Ljava/lang/Object;
.source "TnPowerManagerServiceEx.java"

# interfaces
.implements Lcom/android/server/power/ITnPowerManagerServiceEx;


# static fields
.field private static final LIGHT_THRESHOLD:F = 25.0f

.field private static final PROXIMITY_THRESHOLD:F = 3.0f

.field private static final TAG:Ljava/lang/String; = "TnPowerManagerServiceEx"

.field private static final VALID_WAKE_REASON_APPLICATION:[[Ljava/lang/String;

.field private static final VALID_WAKE_REASON_BIOMETRIC:[[Ljava/lang/String;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mITnWindowManagerPolicyEx:Lcom/android/server/policy/ITnWindowManagerPolicyEx;

.field private final mInner:Lcom/android/server/power/ITnPowerManagerInner;

.field private volatile mIsInPocket:Z

.field private volatile mIsLightDark:Z

.field private volatile mIsPocketModeEnabled:Z

.field private volatile mIsProximityPositive:Z

.field private mLightSensor:Landroid/hardware/Sensor;

.field private mLightSensorEventListener:Landroid/hardware/SensorEventListener;

.field private final mLock:Ljava/lang/Object;

.field private mProximitySensor:Landroid/hardware/Sensor;

.field private mProximitySensorEventListener:Landroid/hardware/SensorEventListener;

.field private mSensorManager:Landroid/hardware/SensorManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsLightDark(Lcom/android/server/power/TnPowerManagerServiceEx;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsLightDark:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsProximityPositive(Lcom/android/server/power/TnPowerManagerServiceEx;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsProximityPositive:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/power/TnPowerManagerServiceEx;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsLightDark(Lcom/android/server/power/TnPowerManagerServiceEx;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsLightDark:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsProximityPositive(Lcom/android/server/power/TnPowerManagerServiceEx;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsProximityPositive:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdatePocketModeLocked(Lcom/android/server/power/TnPowerManagerServiceEx;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/server/power/TnPowerManagerServiceEx;->updatePocketModeLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSettingsLocked(Lcom/android/server/power/TnPowerManagerServiceEx;Landroid/content/ContentResolver;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/power/TnPowerManagerServiceEx;->updateSettingsLocked(Landroid/content/ContentResolver;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 159
    const-string v0, "com.android.systemui:full_screen_intent"

    const-string v1, "com.android.systemui"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.server.am:TURN_ON:handleTurnScreenOn"

    const-string v3, "android"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v2}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/power/TnPowerManagerServiceEx;->VALID_WAKE_REASON_APPLICATION:[[Ljava/lang/String;

    .line 164
    const-string v0, "android.policy:BIOMETRIC"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/power/TnPowerManagerServiceEx;->VALID_WAKE_REASON_BIOMETRIC:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/power/ITnPowerManagerInner;)V
    .registers 3
    .param p1, "inner"    # Lcom/android/server/power/ITnPowerManagerInner;

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mLock:Ljava/lang/Object;

    .line 57
    iput-object p1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mInner:Lcom/android/server/power/ITnPowerManagerInner;

    .line 58
    return-void
.end method

.method private initSettingsObserver()V
    .registers 6

    .line 236
    iget-object v0, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 237
    .local v0, "resolver":Landroid/content/ContentResolver;
    new-instance v1, Lcom/android/server/power/TnPowerManagerServiceEx$3;

    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, v2, v0}, Lcom/android/server/power/TnPowerManagerServiceEx$3;-><init>(Lcom/android/server/power/TnPowerManagerServiceEx;Landroid/os/Handler;Landroid/content/ContentResolver;)V

    .line 246
    .local v1, "observer":Landroid/database/ContentObserver;
    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 247
    const/4 v3, 0x1

    :try_start_11
    invoke-direct {p0, v0, v3}, Lcom/android/server/power/TnPowerManagerServiceEx;->updateSettingsLocked(Landroid/content/ContentResolver;Z)V

    .line 248
    monitor-exit v2
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_21

    .line 250
    const-string v2, "pocket_mode"

    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, -0x1

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 252
    return-void

    .line 248
    :catchall_21
    move-exception v3

    :try_start_22
    monitor-exit v2
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    throw v3
.end method

.method private static isValidWakeUpReason(ILjava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p0, "reason"    # I
    .param p1, "details"    # Ljava/lang/String;
    .param p2, "opPackageName"    # Ljava/lang/String;

    .line 180
    sparse-switch p0, :sswitch_data_16

    .line 188
    const/4 v0, 0x0

    return v0

    .line 186
    :sswitch_5
    sget-object v0, Lcom/android/server/power/TnPowerManagerServiceEx;->VALID_WAKE_REASON_BIOMETRIC:[[Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/android/server/power/TnPowerManagerServiceEx;->isWakeUpReasonMatched(Ljava/lang/String;Ljava/lang/String;[[Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 184
    :sswitch_c
    sget-object v0, Lcom/android/server/power/TnPowerManagerServiceEx;->VALID_WAKE_REASON_APPLICATION:[[Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lcom/android/server/power/TnPowerManagerServiceEx;->isWakeUpReasonMatched(Ljava/lang/String;Ljava/lang/String;[[Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 182
    :sswitch_13
    const/4 v0, 0x1

    return v0

    nop

    :sswitch_data_16
    .sparse-switch
        0x1 -> :sswitch_13
        0x2 -> :sswitch_c
        0x11 -> :sswitch_5
    .end sparse-switch
.end method

.method private static isWakeUpReasonMatched(Ljava/lang/String;Ljava/lang/String;[[Ljava/lang/String;)Z
    .registers 9
    .param p0, "details"    # Ljava/lang/String;
    .param p1, "opPackageName"    # Ljava/lang/String;
    .param p2, "infoMap"    # [[Ljava/lang/String;

    .line 170
    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_1c

    aget-object v3, p2, v2

    .line 171
    .local v3, "info":[Ljava/lang/String;
    aget-object v4, v3, v1

    invoke-virtual {v4, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    const/4 v4, 0x1

    aget-object v5, v3, v4

    invoke-virtual {v5, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_19

    .line 172
    return v4

    .line 170
    .end local v3    # "info":[Ljava/lang/String;
    :cond_19
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 175
    :cond_1c
    return v1
.end method

.method private updatePocketModeLocked()V
    .registers 4

    .line 256
    iget-boolean v0, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsProximityPositive:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsLightDark:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    .line 257
    .local v0, "shouldInPocket":Z
    :goto_b
    iget-boolean v1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsInPocket:Z

    if-ne v1, v0, :cond_10

    .line 259
    return-void

    .line 262
    :cond_10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updatePocketModeLocked, shouldInPocket: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnPowerManagerServiceEx"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    iput-boolean v0, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsInPocket:Z

    .line 264
    iget-object v1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mITnWindowManagerPolicyEx:Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    invoke-interface {v1, v0}, Lcom/android/server/policy/ITnWindowManagerPolicyEx;->setInPocket(Z)V

    .line 265
    return-void
.end method

.method private updateSettingsLocked(Landroid/content/ContentResolver;Z)V
    .registers 9
    .param p1, "resolver"    # Landroid/content/ContentResolver;
    .param p2, "isFirstTime"    # Z

    .line 202
    const-string v0, "pocket_mode"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_b

    goto :goto_c

    :cond_b
    move v1, v2

    :goto_c
    move v0, v1

    .line 205
    .local v0, "isPocketModeEnabled":Z
    if-nez p2, :cond_14

    iget-boolean v1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsPocketModeEnabled:Z

    if-ne v1, v0, :cond_14

    .line 206
    return-void

    .line 209
    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateSettingsLocked, isPocketModeEnabled: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "TnPowerManagerServiceEx"

    invoke-static {v3, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    iput-boolean v0, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsPocketModeEnabled:Z

    .line 212
    if-eqz v0, :cond_54

    .line 213
    iget-object v1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mProximitySensorEventListener:Landroid/hardware/SensorEventListener;

    iget-object v4, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mProximitySensor:Landroid/hardware/Sensor;

    const/4 v5, 0x3

    invoke-virtual {v1, v2, v4, v5}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    move-result v1

    if-eqz v1, :cond_42

    .line 215
    const-string v1, "registerListener mProximitySensorEventListener success"

    invoke-static {v3, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    :cond_42
    iget-object v1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mLightSensorEventListener:Landroid/hardware/SensorEventListener;

    iget-object v4, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mLightSensor:Landroid/hardware/Sensor;

    invoke-virtual {v1, v2, v4, v5}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    move-result v1

    if-eqz v1, :cond_71

    .line 220
    const-string v1, "registerListener mLightSensorEventListener success"

    invoke-static {v3, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_71

    .line 223
    :cond_54
    iget-object v1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v4, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mProximitySensorEventListener:Landroid/hardware/SensorEventListener;

    invoke-virtual {v1, v4}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 224
    const-string v1, "unregisterListener mProximitySensorEventListener"

    invoke-static {v3, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    iget-object v4, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v5, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mLightSensorEventListener:Landroid/hardware/SensorEventListener;

    invoke-virtual {v4, v5}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 226
    invoke-static {v3, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    iput-boolean v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsProximityPositive:Z

    .line 230
    iput-boolean v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsLightDark:Z

    .line 231
    invoke-direct {p0}, Lcom/android/server/power/TnPowerManagerServiceEx;->updatePocketModeLocked()V

    .line 233
    :cond_71
    :goto_71
    return-void
.end method


# virtual methods
.method public init(Landroid/content/Context;Landroid/os/Handler;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 62
    iput-object p1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mContext:Landroid/content/Context;

    .line 63
    iput-object p2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mHandler:Landroid/os/Handler;

    .line 64
    return-void
.end method

.method public shouldBlockWakeUpScreen(ILjava/lang/String;Ljava/lang/String;)Z
    .registers 6
    .param p1, "reason"    # I
    .param p2, "details"    # Ljava/lang/String;
    .param p3, "opPackageName"    # Ljava/lang/String;

    .line 195
    iget-object v0, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 196
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mIsInPocket:Z

    if-eqz v1, :cond_f

    invoke-static {p1, p2, p3}, Lcom/android/server/power/TnPowerManagerServiceEx;->isValidWakeUpReason(ILjava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    monitor-exit v0

    return v1

    .line 197
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public systemReady()V
    .registers 6

    .line 69
    sget-boolean v0, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_FEATURE_POCKET_MODE:Z

    const-string v1, "TnPowerManagerServiceEx"

    if-nez v0, :cond_c

    .line 70
    const-string v0, "PocketMode is disabled"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    return-void

    .line 74
    :cond_c
    iget-object v0, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mInner:Lcom/android/server/power/ITnPowerManagerInner;

    invoke-interface {v0}, Lcom/android/server/power/ITnPowerManagerInner;->getPolicy()Lcom/android/server/policy/WindowManagerPolicy;

    move-result-object v0

    .line 75
    .local v0, "policy":Lcom/android/server/policy/WindowManagerPolicy;
    if-nez v0, :cond_1a

    .line 76
    const-string v2, "mPolicy is null"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    return-void

    .line 80
    :cond_1a
    invoke-interface {v0}, Lcom/android/server/policy/WindowManagerPolicy;->getTnServiceEx()Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mITnWindowManagerPolicyEx:Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    .line 81
    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mITnWindowManagerPolicyEx:Lcom/android/server/policy/ITnWindowManagerPolicyEx;

    if-nez v2, :cond_2a

    .line 82
    const-string v2, "mITnWindowManagerPolicyEx is null"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    return-void

    .line 86
    :cond_2a
    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mContext:Landroid/content/Context;

    const-class v3, Landroid/hardware/SensorManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/SensorManager;

    iput-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    .line 87
    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    if-nez v2, :cond_40

    .line 88
    const-string v2, "mSensorManager is null"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    return-void

    .line 92
    :cond_40
    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mProximitySensor:Landroid/hardware/Sensor;

    .line 93
    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mProximitySensor:Landroid/hardware/Sensor;

    const/4 v3, 0x0

    if-nez v2, :cond_57

    .line 94
    const-string v2, "mProximitySensor is null"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    iput-object v3, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    .line 96
    return-void

    .line 99
    :cond_57
    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    const/4 v4, 0x5

    invoke-virtual {v2, v4}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mLightSensor:Landroid/hardware/Sensor;

    .line 100
    iget-object v2, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mLightSensor:Landroid/hardware/Sensor;

    if-nez v2, :cond_6c

    .line 101
    const-string v2, "mLightSensor is null"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    iput-object v3, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mSensorManager:Landroid/hardware/SensorManager;

    .line 103
    return-void

    .line 106
    :cond_6c
    new-instance v1, Lcom/android/server/power/TnPowerManagerServiceEx$1;

    invoke-direct {v1, p0}, Lcom/android/server/power/TnPowerManagerServiceEx$1;-><init>(Lcom/android/server/power/TnPowerManagerServiceEx;)V

    iput-object v1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mProximitySensorEventListener:Landroid/hardware/SensorEventListener;

    .line 132
    new-instance v1, Lcom/android/server/power/TnPowerManagerServiceEx$2;

    invoke-direct {v1, p0}, Lcom/android/server/power/TnPowerManagerServiceEx$2;-><init>(Lcom/android/server/power/TnPowerManagerServiceEx;)V

    iput-object v1, p0, Lcom/android/server/power/TnPowerManagerServiceEx;->mLightSensorEventListener:Landroid/hardware/SensorEventListener;

    .line 156
    invoke-direct {p0}, Lcom/android/server/power/TnPowerManagerServiceEx;->initSettingsObserver()V

    .line 157
    return-void
.end method
