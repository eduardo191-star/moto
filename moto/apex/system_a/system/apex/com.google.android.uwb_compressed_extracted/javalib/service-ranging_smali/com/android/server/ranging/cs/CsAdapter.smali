.class public Lcom/android/server/ranging/cs/CsAdapter;
.super Ljava/lang/Object;
.source "CsAdapter.java"

# interfaces
.implements Lcom/android/server/ranging/RangingAdapter;


# static fields
.field private static final TAG:Ljava/lang/String; = "CsAdapter"


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

.field private mConfig:Lcom/android/server/ranging/cs/CsConfig;

.field private final mContext:Landroid/content/Context;

.field private mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

.field public mDistanceMeasurementCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

.field private final mLock:Ljava/lang/Object;

.field private final mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

.field private mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

.field private mRangingDevice:Landroid/ranging/RangingDevice;

.field private final mRangingInjector:Lcom/android/server/ranging/RangingInjector;

.field private mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

.field private mStartCancellationSignal:Landroid/os/CancellationSignal;

.field private final mStateMachine:Lcom/android/server/ranging/common/StateMachine;


# direct methods
.method public static synthetic $r8$lambda$dWZVjyw_b2t3sboXmWCYUmcn6BE(Lcom/android/server/ranging/cs/CsAdapter;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/cs/CsAdapter;->lambda$new$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmCallbacks(Lcom/android/server/ranging/cs/CsAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDataNotificationManager(Lcom/android/server/ranging/cs/CsAdapter;)Lcom/android/server/ranging/common/DataNotificationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/ranging/cs/CsAdapter;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingDevice(Lcom/android/server/ranging/cs/CsAdapter;)Landroid/ranging/RangingDevice;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mRangingDevice:Landroid/ranging/RangingDevice;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateMachine(Lcom/android/server/ranging/cs/CsAdapter;)Lcom/android/server/ranging/common/StateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmSession(Lcom/android/server/ranging/cs/CsAdapter;Landroid/bluetooth/le/DistanceMeasurementSession;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseForReason(Lcom/android/server/ranging/cs/CsAdapter;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/cs/CsAdapter;->closeForReason(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/ranging/cs/CsAdapter;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/ranging/RangingInjector;Ljava/lang/Object;)V
    .registers 6

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 299
    new-instance v0, Lcom/android/server/ranging/cs/CsAdapter$1;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/cs/CsAdapter$1;-><init>(Lcom/android/server/ranging/cs/CsAdapter;)V

    iput-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mDistanceMeasurementCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

    .line 100
    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->CS:Lcom/android/server/ranging/RangingTechnology;

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/RangingTechnology;->isSupported(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 103
    iput-object p1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mContext:Landroid/content/Context;

    .line 104
    const-class v0, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 105
    new-instance v0, Lcom/android/server/ranging/common/StateMachine;

    sget-object v1, Lcom/android/server/ranging/cs/CsAdapter$State;->STOPPED:Lcom/android/server/ranging/cs/CsAdapter$State;

    invoke-direct {v0, v1, p3}, Lcom/android/server/ranging/common/StateMachine;-><init>(Ljava/lang/Enum;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 106
    iput-object p3, p0, Lcom/android/server/ranging/cs/CsAdapter;->mLock:Ljava/lang/Object;

    const/4 p3, 0x0

    .line 107
    iput-object p3, p0, Lcom/android/server/ranging/cs/CsAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 108
    iput-object p3, p0, Lcom/android/server/ranging/cs/CsAdapter;->mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

    .line 109
    iput-object p2, p0, Lcom/android/server/ranging/cs/CsAdapter;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 110
    new-instance p2, Lcom/android/server/ranging/common/DataNotificationManager;

    new-instance p3, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {p3}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    .line 111
    invoke-virtual {p3}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object p3

    new-instance v0, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {v0}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    .line 112
    invoke-virtual {v0}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object v0

    invoke-direct {p2, p3, v0}, Lcom/android/server/ranging/common/DataNotificationManager;-><init>(Landroid/ranging/DataNotificationConfig;Landroid/ranging/DataNotificationConfig;)V

    iput-object p2, p0, Lcom/android/server/ranging/cs/CsAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 114
    const-class p2, Landroid/app/AlarmManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mAlarmManager:Landroid/app/AlarmManager;

    .line 115
    new-instance p1, Lcom/android/server/ranging/cs/CsAdapter$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/cs/CsAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/cs/CsAdapter;)V

    iput-object p1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

    return-void

    .line 101
    :cond_5f
    const-string p0, "BT_CS system feature not found."

    invoke-static {p0}, Landroid/ranging/RangingData$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private clear()V
    .registers 3

    .line 285
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mConfig:Lcom/android/server/ranging/cs/CsConfig;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/android/server/ranging/cs/CsConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/SessionConfig;->getRangingMeasurementsLimit()I

    move-result v0

    if-lez v0, :cond_15

    .line 286
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    :cond_15
    const/4 v0, 0x0

    .line 288
    iput-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

    .line 289
    iput-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mStartCancellationSignal:Landroid/os/CancellationSignal;

    .line 290
    iput-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 291
    iput-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mConfig:Lcom/android/server/ranging/cs/CsConfig;

    return-void
.end method

.method private closeForReason(I)V
    .registers 4

    .line 277
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mRangingDevice:Landroid/ranging/RangingDevice;

    if-eqz v0, :cond_d

    .line 278
    iget-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v0

    invoke-interface {v1, v0, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStopped(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;I)V

    .line 280
    :cond_d
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-interface {v0, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onClosed(I)V

    .line 281
    invoke-direct {p0}, Lcom/android/server/ranging/cs/CsAdapter;->clear()V

    return-void
.end method

.method private getFrequency(I)I
    .registers 4

    .line 0
    const/4 p0, 0x0

    const/4 v0, 0x2

    if-ne p1, v0, :cond_5

    return p0

    :cond_5
    const/4 v1, 0x1

    if-ne p1, v1, :cond_9

    return v1

    :cond_9
    const/4 v1, 0x3

    if-ne p1, v1, :cond_d

    return v0

    :cond_d
    return p0
.end method

.method private synthetic lambda$new$0()V
    .registers 3

    .line 116
    sget-object v0, Lcom/android/server/ranging/cs/CsAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Measurements limit exceeded. Stopping the session"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/cs/CsAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/ranging/cs/CsAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/cs/CsAdapter;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public appInBackgroundTimeout()V
    .registers 3

    .line 242
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/cs/CsAdapter$State;->STOPPED:Lcom/android/server/ranging/cs/CsAdapter$State;

    if-eq v0, v1, :cond_11

    .line 243
    invoke-virtual {p0}, Lcom/android/server/ranging/cs/CsAdapter;->stop()V

    :cond_11
    return-void
.end method

.method public appMovedToBackground()V
    .registers 3

    .line 228
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/cs/CsAdapter$State;->STOPPED:Lcom/android/server/ranging/cs/CsAdapter$State;

    if-eq v0, v1, :cond_13

    .line 229
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    invoke-virtual {p0}, Lcom/android/server/ranging/common/DataNotificationManager;->updateConfigAppMovedToBackground()V

    :cond_13
    return-void
.end method

.method public appMovedToForeground()V
    .registers 3

    .line 235
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/cs/CsAdapter$State;->STOPPED:Lcom/android/server/ranging/cs/CsAdapter$State;

    if-eq v0, v1, :cond_13

    .line 236
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    invoke-virtual {p0}, Lcom/android/server/ranging/common/DataNotificationManager;->updateConfigAppMovedToForeground()V

    :cond_13
    return-void
.end method

.method public setSession(Landroid/bluetooth/le/DistanceMeasurementSession;)V
    .registers 2

    .line 132
    iput-object p1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

    return-void
.end method

.method public start(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Landroid/content/AttributionSource;Lcom/android/server/ranging/RangingAdapter$Callback;)V
    .registers 10

    .line 141
    sget-object v0, Lcom/android/server/ranging/cs/CsAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Start called."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iput-object p3, p0, Lcom/android/server/ranging/cs/CsAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    .line 143
    iput-object p2, p0, Lcom/android/server/ranging/cs/CsAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    if-eqz p2, :cond_29

    .line 144
    iget-object p3, p0, Lcom/android/server/ranging/cs/CsAdapter;->mRangingInjector:Lcom/android/server/ranging/RangingInjector;

    .line 145
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getUid()I

    move-result p2

    iget-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mNonPrivilegedAttributionSource:Landroid/content/AttributionSource;

    .line 146
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 144
    invoke-virtual {p3, p2, v1}, Lcom/android/server/ranging/RangingInjector;->isForegroundAppOrService(ILjava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_29

    .line 147
    const-string p1, "Background ranging is not supported"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x7

    .line 148
    invoke-direct {p0, p1}, Lcom/android/server/ranging/cs/CsAdapter;->closeForReason(I)V

    return-void

    .line 151
    :cond_29
    instance-of p2, p1, Lcom/android/server/ranging/cs/CsConfig;

    const/4 p3, 0x6

    if-eqz p2, :cond_156

    check-cast p1, Lcom/android/server/ranging/cs/CsConfig;

    .line 156
    invoke-virtual {p1}, Lcom/android/server/ranging/cs/CsConfig;->getRangingParams()Landroid/ranging/ble/cs/BleCsRangingParams;

    move-result-object p2

    .line 157
    invoke-virtual {p1}, Lcom/android/server/ranging/cs/CsConfig;->getPeerDevice()Landroid/ranging/RangingDevice;

    move-result-object v1

    if-eqz v1, :cond_14d

    .line 158
    invoke-virtual {p2}, Landroid/ranging/ble/cs/BleCsRangingParams;->getPeerBluetoothAddress()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_42

    goto/16 :goto_14d

    .line 163
    :cond_42
    iget-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_56

    .line 164
    const-string p1, "Failed to start ranging, Bluetooth is turned off!"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x3

    .line 165
    invoke-direct {p0, p1}, Lcom/android/server/ranging/cs/CsAdapter;->closeForReason(I)V

    return-void

    .line 168
    :cond_56
    iget-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/cs/CsAdapter$State;->STOPPED:Lcom/android/server/ranging/cs/CsAdapter$State;

    sget-object v3, Lcom/android/server/ranging/cs/CsAdapter$State;->STARTED:Lcom/android/server/ranging/cs/CsAdapter$State;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result v1

    if-nez v1, :cond_6b

    .line 169
    const-string p1, "Attempted to start adapter when it was already started"

    invoke-static {v0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    invoke-direct {p0, p3}, Lcom/android/server/ranging/cs/CsAdapter;->closeForReason(I)V

    return-void

    .line 173
    :cond_6b
    iput-object p1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mConfig:Lcom/android/server/ranging/cs/CsConfig;

    .line 174
    invoke-virtual {p1}, Lcom/android/server/ranging/cs/CsConfig;->getPeerDevice()Landroid/ranging/RangingDevice;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mRangingDevice:Landroid/ranging/RangingDevice;

    .line 175
    invoke-virtual {p1}, Lcom/android/server/ranging/cs/CsConfig;->getPeerBluetoothDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    if-eqz v1, :cond_85

    .line 176
    invoke-virtual {p1}, Lcom/android/server/ranging/cs/CsConfig;->getPeerBluetoothDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    .line 177
    const-string v1, "BluetoothDevice is provided. Using it instead of the address."

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_96

    .line 180
    :cond_85
    iget-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 181
    invoke-virtual {p2}, Landroid/ranging/ble/cs/BleCsRangingParams;->getPeerBluetoothAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    .line 182
    const-string v1, "BluetoothDevice not provided, using provided BLE address"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    :goto_96
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 185
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getDistanceMeasurementManager()Landroid/bluetooth/le/DistanceMeasurementManager;

    move-result-object v0

    .line 186
    invoke-static {}, Landroid/bluetooth/le/DistanceMeasurementParams;->getMaxDurationSeconds()I

    move-result v1

    .line 187
    invoke-virtual {p2}, Landroid/ranging/ble/cs/BleCsRangingParams;->getRangingUpdateRate()I

    move-result v2

    invoke-direct {p0, v2}, Lcom/android/server/ranging/cs/CsAdapter;->getFrequency(I)I

    move-result v2

    .line 190
    new-instance v3, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;

    iget-object v4, p0, Lcom/android/server/ranging/cs/CsAdapter;->mPeerBluetoothDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-direct {v3, v4}, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;-><init>(Landroid/bluetooth/BluetoothDevice;)V

    new-instance v4, Landroid/bluetooth/le/ChannelSoundingParams$Builder;

    invoke-direct {v4}, Landroid/bluetooth/le/ChannelSoundingParams$Builder;-><init>()V

    .line 193
    invoke-virtual {p2}, Landroid/ranging/ble/cs/BleCsRangingParams;->getLocationType()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/bluetooth/le/ChannelSoundingParams$Builder;->setLocationType(I)Landroid/bluetooth/le/ChannelSoundingParams$Builder;

    move-result-object v4

    .line 194
    invoke-virtual {p2}, Landroid/ranging/ble/cs/BleCsRangingParams;->getSecurityLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/bluetooth/le/ChannelSoundingParams$Builder;->setCsSecurityLevel(I)Landroid/bluetooth/le/ChannelSoundingParams$Builder;

    move-result-object v4

    .line 195
    invoke-virtual {p2}, Landroid/ranging/ble/cs/BleCsRangingParams;->getSightType()I

    move-result p2

    invoke-virtual {v4, p2}, Landroid/bluetooth/le/ChannelSoundingParams$Builder;->setSightType(I)Landroid/bluetooth/le/ChannelSoundingParams$Builder;

    move-result-object p2

    .line 196
    invoke-virtual {p2}, Landroid/bluetooth/le/ChannelSoundingParams$Builder;->build()Landroid/bluetooth/le/ChannelSoundingParams;

    move-result-object p2

    .line 192
    invoke-virtual {v3, p2}, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;->setChannelSoundingParams(Landroid/bluetooth/le/ChannelSoundingParams;)Landroid/bluetooth/le/DistanceMeasurementParams$Builder;

    move-result-object p2

    .line 197
    invoke-virtual {p2, v1}, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;->setDurationSeconds(I)Landroid/bluetooth/le/DistanceMeasurementParams$Builder;

    move-result-object p2

    .line 198
    invoke-virtual {p2, v2}, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;->setFrequency(I)Landroid/bluetooth/le/DistanceMeasurementParams$Builder;

    move-result-object p2

    const/4 v1, 0x2

    .line 199
    invoke-virtual {p2, v1}, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;->setMethodId(I)Landroid/bluetooth/le/DistanceMeasurementParams$Builder;

    move-result-object p2

    .line 200
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementParams$Builder;->build()Landroid/bluetooth/le/DistanceMeasurementParams;

    move-result-object p2

    .line 202
    new-instance v1, Lcom/android/server/ranging/common/DataNotificationManager;

    .line 203
    invoke-virtual {p1}, Lcom/android/server/ranging/cs/CsConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v2

    invoke-virtual {v2}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object v2

    .line 204
    invoke-virtual {p1}, Lcom/android/server/ranging/cs/CsConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object v3

    invoke-virtual {v3}, Landroid/ranging/SessionConfig;->getDataNotificationConfig()Landroid/ranging/DataNotificationConfig;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/android/server/ranging/common/DataNotificationManager;-><init>(Landroid/ranging/DataNotificationConfig;Landroid/ranging/DataNotificationConfig;)V

    iput-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mDataNotificationManager:Lcom/android/server/ranging/common/DataNotificationManager;

    .line 208
    :try_start_fc
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/ranging/cs/CsAdapter;->mDistanceMeasurementCallback:Landroid/bluetooth/le/DistanceMeasurementSession$Callback;

    .line 207
    invoke-virtual {v0, p2, v1, v2}, Landroid/bluetooth/le/DistanceMeasurementManager;->startMeasurementSession(Landroid/bluetooth/le/DistanceMeasurementParams;Ljava/util/concurrent/Executor;Landroid/bluetooth/le/DistanceMeasurementSession$Callback;)Landroid/os/CancellationSignal;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/ranging/cs/CsAdapter;->mStartCancellationSignal:Landroid/os/CancellationSignal;
    :try_end_108
    .catch Ljava/lang/IllegalStateException; {:try_start_fc .. :try_end_108} :catch_141

    .line 215
    iget-object p2, p0, Lcom/android/server/ranging/cs/CsAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-virtual {p1}, Lcom/android/server/ranging/cs/CsConfig;->getPeerDevice()Landroid/ranging/RangingDevice;

    move-result-object p1

    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStarted(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    .line 216
    iget-object p1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mConfig:Lcom/android/server/ranging/cs/CsConfig;

    invoke-virtual {p1}, Lcom/android/server/ranging/cs/CsConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object p1

    invoke-virtual {p1}, Landroid/ranging/SessionConfig;->getRangingMeasurementsLimit()I

    move-result p1

    if-lez p1, :cond_140

    .line 217
    iget-object p1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object p2, p0, Lcom/android/server/ranging/cs/CsAdapter;->mMeasurementLimitListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object p3, p0, Lcom/android/server/ranging/cs/CsAdapter;->mConfig:Lcom/android/server/ranging/cs/CsConfig;

    .line 220
    invoke-virtual {p3}, Lcom/android/server/ranging/cs/CsConfig;->getSessionConfig()Landroid/ranging/SessionConfig;

    move-result-object p3

    invoke-virtual {p3}, Landroid/ranging/SessionConfig;->getRangingMeasurementsLimit()I

    move-result p3

    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mConfig:Lcom/android/server/ranging/cs/CsConfig;

    .line 222
    invoke-virtual {p0}, Lcom/android/server/ranging/cs/CsConfig;->getRangingParams()Landroid/ranging/ble/cs/BleCsRangingParams;

    move-result-object p0

    invoke-virtual {p0}, Landroid/ranging/ble/cs/BleCsRangingParams;->getRangingUpdateRate()I

    move-result p0

    .line 221
    invoke-static {p0}, Landroid/ranging/ble/cs/BleCsConstants;->getIntervalInMs(I)I

    move-result p0

    .line 217
    invoke-static {p1, p2, p3, p0}, Lcom/android/server/ranging/common/RangingUtils;->setMeasurementsLimitTimeout(Landroid/app/AlarmManager;Landroid/app/AlarmManager$OnAlarmListener;II)V

    :cond_140
    return-void

    :catch_141
    move-exception p1

    .line 210
    sget-object p2, Lcom/android/server/ranging/cs/CsAdapter;->TAG:Ljava/lang/String;

    const-string v0, "Error starting CS session"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 211
    invoke-direct {p0, p3}, Lcom/android/server/ranging/cs/CsAdapter;->closeForReason(I)V

    return-void

    .line 159
    :cond_14d
    :goto_14d
    const-string p1, "Peer device is null"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    invoke-direct {p0, p3}, Lcom/android/server/ranging/cs/CsAdapter;->closeForReason(I)V

    return-void

    .line 152
    :cond_156
    const-string p1, "Tried to start adapter with invalid ranging parameters"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mCallbacks:Lcom/android/server/ranging/RangingAdapter$Callback;

    invoke-interface {p0, p3}, Lcom/android/server/ranging/RangingAdapter$Callback;->onClosed(I)V

    return-void
.end method

.method public stop()V
    .registers 5

    .line 249
    sget-object v0, Lcom/android/server/ranging/cs/CsAdapter;->TAG:Ljava/lang/String;

    const-string v1, "Stop called."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    iget-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/cs/CsAdapter$State;->STARTED:Lcom/android/server/ranging/cs/CsAdapter$State;

    sget-object v3, Lcom/android/server/ranging/cs/CsAdapter$State;->STOPPED:Lcom/android/server/ranging/cs/CsAdapter$State;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 251
    const-string p0, "Attempted to stop adapter when it was already stopped"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 254
    :cond_19
    iget-object v1, p0, Lcom/android/server/ranging/cs/CsAdapter;->mStartCancellationSignal:Landroid/os/CancellationSignal;

    if-nez v1, :cond_27

    iget-object v2, p0, Lcom/android/server/ranging/cs/CsAdapter;->mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

    if-nez v2, :cond_27

    .line 255
    const-string p0, "Attempted to stop adapter when ranging session was already stopped"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 258
    :cond_27
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter;->mSession:Landroid/bluetooth/le/DistanceMeasurementSession;

    if-nez p0, :cond_2f

    .line 259
    invoke-virtual {v1}, Landroid/os/CancellationSignal;->cancel()V

    return-void

    .line 261
    :cond_2f
    invoke-virtual {p0}, Landroid/bluetooth/le/DistanceMeasurementSession;->stopSession()I

    return-void
.end method
