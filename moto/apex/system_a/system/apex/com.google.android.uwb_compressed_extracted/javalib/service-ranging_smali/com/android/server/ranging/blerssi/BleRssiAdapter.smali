.class public Lcom/android/server/ranging/blerssi/BleRssiAdapter;
.super Ljava/lang/Object;
.source "BleRssiAdapter.java"

# interfaces
.implements Lcom/android/server/ranging/RangingAdapter;


# static fields
.field private static final TAG:Ljava/lang/String; = "BleRssiAdapter"


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

.field private mConfig:Lcom/android/server/ranging/blerssi/BleRssiConfig;

.field private final mContext:Landroid/content/Context;

.field private mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

.field public final mDistanceMeasurementCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

.field private final mLock:Ljava/lang/Object;

.field private final mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

.field private mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

.field private mRangingDevice:Landroid/ranging/RangingDevice;

.field private final mRangingInjector:Lcom/android/server/ranging/RangingInjector;

.field private mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

.field private final mStateMachine:Lcom/android/server/ranging/common/StateMachine;


# direct methods
.method public static synthetic $r8$lambda$Bx3TIo8qcxS1TB-EaYaHQj5vYo8(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmCallbacks(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDataNotificationManager(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)Lcom/android/server/ranging/common/DataNotificationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingDevice(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)Landroid/ranging/RangingDevice;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mRangingDevice:Landroid/ranging/RangingDevice;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateMachine(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)Lcom/android/server/ranging/common/StateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmSession(Lcom/android/server/ranging/blerssi/BleRssiAdapter;Landroid/bluetooth/le/DistanceMeasurementSession;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseForReason(Lcom/android/server/ranging/blerssi/BleRssiAdapter;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->closeForReason(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Ljava/lang/Object;)V
    .registers 5

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    new-instance v0, Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;-><init>(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)V

    iput-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mDistanceMeasurementCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

    .line 86
    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->RSSI:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/RangingTechnology;->isSupported(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_61

    .line 89
    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mContext:Landroid/content/Context;

    .line 90
    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 91
    const-class p2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p2}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 92
    new-instance p2, Lcom/android/server/ranging/common/StateMachine;

    sget-object v0, Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;->STOPPED:Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;

    invoke-direct {p2, v0, p3}, Lcom/android/server/ranging/common/StateMachine;-><init>(Ljava/lang/Enum;Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 93
    iput-object p3, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mLock:Ljava/lang/Object;

    const/4 p2, 0x0

    .line 94
    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 95
    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

    .line 96
    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mConfig:Lcom/android/server/ranging/blerssi/BleRssiConfig;

    .line 97
    new-instance p2, Lcom/android/server/ranging/common/DataNotificationManager;

    new-instance p3, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {p3}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    .line 98
    invoke-virtual {p3}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object p3

    new-instance v0, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {v0}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    .line 99
    invoke-virtual {v0}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object v0

    invoke-direct {p2, p3, v0}, Lcom/android/server/ranging/common/DataNotificationManager;-><init>(Landroid/ranging/DataNotificationConfig;Landroid/ranging/DataNotificationConfig;)V

    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 101
    const-class p2, Landroid/app/AlarmManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mAlarmManager:Landroid/app/AlarmManager;

    .line 102
    new-instance p1, Lcom/android/server/ranging/blerssi/BleRssiAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/blerssi/BleRssiAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)V

    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

    return-void

    .line 87
    :cond_61
    const-string p0, "BT_RSSI system feature not found."

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private clear()V
    .registers 3

    .line 260
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mConfig:Lcom/android/server/ranging/blerssi/BleRssiConfig;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/SessionConfig;->getRangingMeasurementsLimit()I

    move-result v0

    if-lez v0, :cond_15

    .line 261
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    :cond_15
    const/4 v0, 0x0

    .line 263
    iput-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

    .line 264
    iput-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 265
    iput-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mConfig:Lcom/android/server/ranging/blerssi/BleRssiConfig;

    return-void
.end method

.method private closeForReason(I)V
    .registers 4

    .line 269
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mRangingDevice:Landroid/ranging/RangingDevice;

    if-eqz v0, :cond_d

    .line 270
    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v0

    invoke-interface {v1, v0, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStopped(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;I)V

    .line 272
    :cond_d
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-interface {v0, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onClosed(I)V

    .line 273
    invoke-direct {p0}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->clear()V

    return-void
.end method

.method public static getBleRssiFrequency(I)I
    .registers 3

    .line 0
    const/4 v0, 0x2

    if-eq p0, v0, :cond_9

    const/4 v1, 0x3

    if-eq p0, v1, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    return v0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$new$0()V
    .registers 3

    .line 103
    sget-object v0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Measurements limit exceeded. Stopping the session"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/blerssi/BleRssiAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/blerssi/BleRssiAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public appInBackgroundTimeout()V
    .registers 3

    .line 239
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;->STOPPED:Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;

    if-eq v0, v1, :cond_11

    .line 240
    invoke-virtual {p0}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->stop()V

    :cond_11
    return-void
.end method

.method public appMovedToBackground()V
    .registers 3

    .line 225
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;->STOPPED:Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;

    if-eq v0, v1, :cond_13

    .line 226
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    invoke-virtual {p0}, Lcom/android/server/ranging/common/DataNotificationManager;->updateConfigAppMovedToBackground()V

    :cond_13
    return-void
.end method

.method public appMovedToForeground()V
    .registers 3

    .line 232
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;->STOPPED:Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;

    if-eq v0, v1, :cond_13

    .line 233
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    invoke-virtual {p0}, Lcom/android/server/ranging/common/DataNotificationManager;->updateConfigAppMovedToForeground()V

    :cond_13
    return-void
.end method

.method public setSession(Landroid/bluetooth/le/DistanceMeasurementSession;)V
    .registers 2

    .line 114
    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

    return-void
.end method

.method public start(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Landroid/content/AttributionSource;Lcom/android/server/ranging/RangingAdapter$Callback;)V
    .registers 8

    .line 128
    sget-object v0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Start called."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    iput-object p3, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 130
    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz p2, :cond_29

    .line 131
    iget-object p3, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 132
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getUid()I

    move-result p2

    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    .line 133
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 131
    invoke-virtual {p3, p2, v1}, Lcom/android/server/ranging/RangingInjector;->isForegroundAppOrService(ILjava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_29

    .line 134
    const-string p1, "Background ranging is not supported"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x7

    .line 135
    invoke-direct {p0, p1}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->closeForReason(I)V

    return-void

    .line 138
    :cond_29
    instance-of p2, p1, Lcom/android/server/ranging/blerssi/BleRssiConfig;

    const/4 p3, 0x6

    if-eqz p2, :cond_132

    check-cast p1, Lcom/android/server/ranging/blerssi/BleRssiConfig;

    .line 143
    invoke-virtual {p1}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getRangingParams()Landroid/ranging/ble/rssi/BleRssiRangingParams;

    move-result-object p2

    .line 144
    invoke-virtual {p1}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getPeerDevice()Landroid/ranging/RangingDevice;

    move-result-object v1

    if-eqz v1, :cond_129

    .line 145
    invoke-virtual {p2}, Landroid/ranging/ble/rssi/BleRssiRangingParams;->getPeerBluetoothAddress()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_42

    goto/16 :goto_129

    .line 150
    :cond_42
    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_56

    .line 151
    const-string p1, "Failed to start ranging, Bluetooth is turned off!"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x3

    .line 152
    invoke-direct {p0, p1}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->closeForReason(I)V

    return-void

    .line 155
    :cond_56
    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;->STOPPED:Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;

    sget-object v3, Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;->STARTED:Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result v1

    if-nez v1, :cond_6b

    .line 156
    const-string p1, "Attempted to start adapter when it was already started"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    invoke-direct {p0, p3}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->closeForReason(I)V

    return-void

    .line 161
    :cond_6b
    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mConfig:Lcom/android/server/ranging/blerssi/BleRssiConfig;

    .line 162
    invoke-virtual {p1}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getPeerDevice()Landroid/ranging/RangingDevice;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mRangingDevice:Landroid/ranging/RangingDevice;

    .line 163
    invoke-virtual {p1}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getPeerBluetoothDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    if-eqz v1, :cond_85

    .line 164
    invoke-virtual {p1}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getPeerBluetoothDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    .line 165
    const-string p2, "BluetoothDevice is provided. Using it instead of the address."

    invoke-static {v0, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_96

    .line 168
    :cond_85
    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 170
    invoke-virtual {p2}, Landroid/ranging/ble/rssi/BleRssiRangingParams;->getPeerBluetoothAddress()Ljava/lang/String;

    move-result-object p2

    .line 169
    invoke-virtual {v1, p2}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    .line 171
    const-string p2, "BluetoothDevice not provided, using provided BLE address"

    invoke-static {v0, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    :goto_96
    iget-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 174
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothAdapter;->getDistanceMeasurementManager()Landroid/bluetooth/le/DistanceMeasurementManager;

    move-result-object p2

    .line 176
    new-instance v0, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;

    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-direct {v0, v1}, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;-><init>(Landroid/bluetooth/BluetoothDevice;)V

    .line 178
    invoke-static {}, Landroid/bluetooth/le/DistanceMeasurementParams;->getDefaultDurationSeconds()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;->setDurationSeconds(I)Landroid/bluetooth/le/DistanceMeasurementParams$Builder;

    move-result-object v0

    .line 180
    invoke-virtual {p1}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getRangingParams()Landroid/ranging/ble/rssi/BleRssiRangingParams;

    move-result-object v1

    invoke-virtual {v1}, Landroid/ranging/ble/rssi/BleRssiRangingParams;->getRangingUpdateRate()I

    move-result v1

    .line 179
    invoke-static {v1}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->getBleRssiFrequency(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;->setFrequency(I)Landroid/bluetooth/le/DistanceMeasurementParams$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 181
    invoke-virtual {v0, v1}, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;->setMethodId(I)Landroid/bluetooth/le/DistanceMeasurementParams$Builder;

    move-result-object v0

    .line 182
    invoke-virtual {v0}, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;->build()Landroid/bluetooth/le/DistanceMeasurementParams;

    move-result-object v0

    .line 183
    new-instance v1, Lcom/android/server/ranging/common/DataNotificationManager;

    .line 184
    invoke-virtual {p1}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v2

    invoke-virtual {v2}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object v2

    .line 185
    invoke-virtual {p1}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v3

    invoke-virtual {v3}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/android/server/ranging/common/DataNotificationManager;-><init>(Landroid/ranging/DataNotificationConfig;Landroid/ranging/DataNotificationConfig;)V

    iput-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 189
    :try_start_db
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mDistanceMeasurementCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

    .line 188
    invoke-virtual {p2, v0, v1, v2}, Landroid/bluetooth/le/DistanceMeasurementManager;->startMeasurementSession(Landroid/bluetooth/le/DistanceMeasurementParams;Ljava/util/concurrent/Executor;Landroid/bluetooth/le/DistanceMeasurementSession$Callback;)Landroid/os/CancellationSignal;
    :try_end_e4
    .catch Ljava/lang/IllegalStateException; {:try_start_db .. :try_end_e4} :catch_11d

    .line 196
    iget-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-virtual {p1}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getPeerDevice()Landroid/ranging/RangingDevice;

    move-result-object p1

    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStarted(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    .line 197
    iget-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mConfig:Lcom/android/server/ranging/blerssi/BleRssiConfig;

    invoke-virtual {p1}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object p1

    invoke-virtual {p1}, Landroid/ranging/SessionConfig;->getRangingMeasurementsLimit()I

    move-result p1

    if-lez p1, :cond_11c

    .line 198
    iget-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object p3, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mConfig:Lcom/android/server/ranging/blerssi/BleRssiConfig;

    .line 201
    invoke-virtual {p3}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object p3

    invoke-virtual {p3}, Landroid/ranging/SessionConfig;->getRangingMeasurementsLimit()I

    move-result p3

    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mConfig:Lcom/android/server/ranging/blerssi/BleRssiConfig;

    .line 203
    invoke-virtual {p0}, Lcom/android/server/ranging/blerssi/BleRssiConfig;->getRangingParams()Landroid/ranging/ble/rssi/BleRssiRangingParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/ranging/ble/rssi/BleRssiRangingParams;->getRangingUpdateRate()I

    move-result p0

    .line 202
    invoke-static {p0}, Landroid/ranging/ble/rssi/BleRssiConstants;->getIntervalInMs(I)I

    move-result p0

    .line 198
    invoke-static {p1, p2, p3, p0}, Lcom/android/server/ranging/common/RangingUtils;->setMeasurementsLimitTimeout(Landroid/app/AlarmManager;Landroid/app/AlarmManager$OnAlarmListener;II)V

    :cond_11c
    return-void

    :catch_11d
    move-exception p1

    .line 191
    sget-object p2, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->TAG:Ljava/lang/String;

    const-string v0, "Error starting BLE RSSI session"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 192
    invoke-direct {p0, p3}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->closeForReason(I)V

    return-void

    .line 146
    :cond_129
    :goto_129
    const-string p1, "Peer device is null"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    invoke-direct {p0, p3}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->closeForReason(I)V

    return-void

    .line 139
    :cond_132
    const-string p1, "Tried to start adapter with invalid ranging parameters"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-interface {p0, p3}, Lcom/android/server/ranging/RangingAdapter$Callback;->onClosed(I)V

    return-void
.end method

.method public stop()V
    .registers 5

    .line 246
    sget-object v0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Stop called."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    iget-object v1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;->STARTED:Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;

    sget-object v3, Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;->STOPPED:Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 248
    const-string p0, "Attempted to stop adapter when it was already stopped"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 252
    :cond_19
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

    if-nez p0, :cond_23

    .line 253
    const-string p0, "Attempted to stop adapter when ranging session was already stopped"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 256
    :cond_23
    invoke-virtual {p0}, Landroid/bluetooth/le/DistanceMeasurementSession;->stopSession()I

    return-void
.end method
