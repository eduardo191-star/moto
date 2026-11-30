.class public Lcom/android/server/audio/SpatializerHelper;
.super Ljava/lang/Object;
.source "SpatializerHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/audio/SpatializerHelper$SpatializerHeadTrackingCallback;,
        Lcom/android/server/audio/SpatializerHelper$SpatializerCallback;,
        Lcom/android/server/audio/SpatializerHelper$HelperDynamicSensorCallback;,
        Lcom/android/server/audio/SpatializerHelper$HeadtrackerInfo;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = true

.field private static final DEBUG_MORE:Z = false

.field private static final DEFAULT_ATTRIBUTES:Landroid/media/AudioAttributes;

.field private static final DEFAULT_FORMAT:Landroid/media/AudioFormat;

.field private static final METRICS_DEVICE_PREFIX:Ljava/lang/String; = "audio.spatializer.device."

.field static final SPAT_MODE_FOR_DEVICE_TYPE:Landroid/util/SparseIntArray;

.field static final STATE_DISABLED_AVAILABLE:I = 0x6

.field static final STATE_DISABLED_UNAVAILABLE:I = 0x3

.field static final STATE_ENABLED_AVAILABLE:I = 0x5

.field static final STATE_ENABLED_UNAVAILABLE:I = 0x4

.field static final STATE_NOT_SUPPORTED:I = 0x1

.field static final STATE_UNINITIALIZED:I = 0x0

.field private static final TAG:Ljava/lang/String; = "AS.SpatializerHelper"

.field private static sRoutingDevices:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/media/AudioDeviceAttributes;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mASA:Lcom/android/server/audio/AudioSystemAdapter;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private mActualHeadTrackingMode:I

.field private final mAudioService:Lcom/android/server/audio/AudioService;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field mBinauralEnabledDefault:Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private mBinauralSupported:Z

.field private mCapableSpatLevel:I

.field private mDesiredHeadTrackingMode:I

.field private mDesiredHeadTrackingModeWhenEnabled:I

.field private mDeviceAddress:Ljava/lang/String;

.field private final mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private mDynSensorCallback:Lcom/android/server/audio/SpatializerHelper$HelperDynamicSensorCallback;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mFeatureEnabled:Z

.field final mHeadPoseCallbacks:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Landroid/media/ISpatializerHeadToSoundStagePoseCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mHeadTrackerAvailable:Z

.field final mHeadTrackerCallbacks:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Landroid/media/ISpatializerHeadTrackerAvailableCallback;",
            ">;"
        }
    .end annotation
.end field

.field mHeadTrackingEnabledDefault:Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field final mHeadTrackingModeCallbacks:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Landroid/media/ISpatializerHeadTrackingModeCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mIsHeadTrackingSupported:Z

.field final mOutputCallbacks:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Landroid/media/ISpatializerOutputCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mSACapableDeviceTypes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mSensorAddress:Ljava/lang/String;

.field private mSensorManager:Landroid/hardware/SensorManager;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mSpat:Landroid/media/ISpatializer;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mSpatCallback:Lcom/android/server/audio/SpatializerHelper$SpatializerCallback;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mSpatHeadTrackingCallback:Lcom/android/server/audio/SpatializerHelper$SpatializerHeadTrackingCallback;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mSpatLevel:I

.field private mSpatOutput:I

.field private mSpatialAudioState:Z

.field private mState:I

.field final mStateCallbacks:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Landroid/media/ISpatializerCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mSupportedHeadTrackingModes:[I

.field mTransauralEnabledDefault:Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private mTransauralSupported:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmActualHeadTrackingMode(Lcom/android/server/audio/SpatializerHelper;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/audio/SpatializerHelper;->mActualHeadTrackingMode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSpatOutput(Lcom/android/server/audio/SpatializerHelper;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatOutput:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmActualHeadTrackingMode(Lcom/android/server/audio/SpatializerHelper;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/audio/SpatializerHelper;->mActualHeadTrackingMode:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSpatLevel(Lcom/android/server/audio/SpatializerHelper;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatLevel:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSpatOutput(Lcom/android/server/audio/SpatializerHelper;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatOutput:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mdispatchActualHeadTrackingMode(Lcom/android/server/audio/SpatializerHelper;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->dispatchActualHeadTrackingMode(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdispatchOutputUpdate(Lcom/android/server/audio/SpatializerHelper;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->dispatchOutputUpdate(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdispatchPoseUpdate(Lcom/android/server/audio/SpatializerHelper;[F)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->dispatchPoseUpdate([F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpostInitSensors(Lcom/android/server/audio/SpatializerHelper;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->postInitSensors()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smheadTrackingModeTypeToSpatializerInt(B)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/audio/SpatializerHelper;->headTrackingModeTypeToSpatializerInt(B)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smloglogi(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smspatializationLevelToSpatializerInt(B)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/audio/SpatializerHelper;->spatializationLevelToSpatializerInt(B)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 88
    new-instance v0, Lcom/android/server/audio/SpatializerHelper$1;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Lcom/android/server/audio/SpatializerHelper$1;-><init>(I)V

    sput-object v0, Lcom/android/server/audio/SpatializerHelper;->SPAT_MODE_FOR_DEVICE_TYPE:Landroid/util/SparseIntArray;

    .line 152
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 153
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 154
    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    sput-object v0, Lcom/android/server/audio/SpatializerHelper;->DEFAULT_ATTRIBUTES:Landroid/media/AudioAttributes;

    .line 155
    new-instance v0, Landroid/media/AudioFormat$Builder;

    invoke-direct {v0}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 156
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    .line 157
    const v1, 0xbb80

    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    .line 158
    const/16 v1, 0xfc

    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    .line 159
    invoke-virtual {v0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v0

    sput-object v0, Lcom/android/server/audio/SpatializerHelper;->DEFAULT_FORMAT:Landroid/media/AudioFormat;

    .line 162
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lcom/android/server/audio/SpatializerHelper;->sRoutingDevices:Ljava/util/ArrayList;

    return-void
.end method

.method constructor <init>(Lcom/android/server/audio/AudioService;Lcom/android/server/audio/AudioSystemAdapter;Lcom/android/server/audio/AudioDeviceBroker;ZZZ)V
    .registers 10
    .param p1, "mother"    # Lcom/android/server/audio/AudioService;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "asa"    # Lcom/android/server/audio/AudioSystemAdapter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "deviceBroker"    # Lcom/android/server/audio/AudioDeviceBroker;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "binauralEnabledDefault"    # Z
    .param p5, "transauralEnabledDefault"    # Z
    .param p6, "headTrackingEnabledDefault"    # Z

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 126
    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mFeatureEnabled:Z

    .line 128
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatLevel:I

    .line 129
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mCapableSpatLevel:I

    .line 131
    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mTransauralSupported:Z

    .line 132
    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mBinauralSupported:Z

    .line 133
    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    .line 134
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSupportedHeadTrackingModes:[I

    .line 135
    const/4 v1, -0x2

    iput v1, p0, Lcom/android/server/audio/SpatializerHelper;->mActualHeadTrackingMode:I

    .line 136
    const/4 v1, 0x1

    iput v1, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingMode:I

    .line 137
    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerAvailable:Z

    .line 143
    iput v1, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingModeWhenEnabled:I

    .line 144
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatOutput:I

    .line 147
    new-instance v1, Lcom/android/server/audio/SpatializerHelper$SpatializerHeadTrackingCallback;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/audio/SpatializerHelper$SpatializerHeadTrackingCallback;-><init>(Lcom/android/server/audio/SpatializerHelper;Lcom/android/server/audio/SpatializerHelper$SpatializerHeadTrackingCallback-IA;)V

    iput-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatHeadTrackingCallback:Lcom/android/server/audio/SpatializerHelper$SpatializerHeadTrackingCallback;

    .line 165
    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatialAudioState:Z

    .line 166
    const-string v1, ""

    iput-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceAddress:Ljava/lang/String;

    .line 167
    iput-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorAddress:Ljava/lang/String;

    .line 176
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSACapableDeviceTypes:Ljava/util/ArrayList;

    .line 893
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mStateCallbacks:Landroid/os/RemoteCallbackList;

    .line 1115
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackingModeCallbacks:Landroid/os/RemoteCallbackList;

    .line 1128
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerCallbacks:Landroid/os/RemoteCallbackList;

    .line 1373
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadPoseCallbacks:Landroid/os/RemoteCallbackList;

    .line 1478
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mOutputCallbacks:Landroid/os/RemoteCallbackList;

    .line 183
    iput-object p1, p0, Lcom/android/server/audio/SpatializerHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    .line 184
    iput-object p2, p0, Lcom/android/server/audio/SpatializerHelper;->mASA:Lcom/android/server/audio/AudioSystemAdapter;

    .line 185
    iput-object p3, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    .line 187
    iput-boolean p4, p0, Lcom/android/server/audio/SpatializerHelper;->mBinauralEnabledDefault:Z

    .line 188
    iput-boolean p5, p0, Lcom/android/server/audio/SpatializerHelper;->mTransauralEnabledDefault:Z

    .line 189
    iput-boolean p6, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackingEnabledDefault:Z

    .line 190
    return-void
.end method

.method private addCompatibleAudioDevice(Landroid/media/AudioDeviceAttributes;ZZ)V
    .registers 11
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "forceEnable"    # Z
    .param p3, "forceInit"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation

    .line 555
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->isDeviceCompatibleWithSpatializationModes(Landroid/media/AudioDeviceAttributes;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 556
    return-void

    .line 558
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addCompatibleAudioDevice: dev="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 559
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->findSACompatibleDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Lcom/android/server/audio/AdiDeviceState;

    move-result-object v0

    .line 560
    .local v0, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    const/4 v1, 0x0

    .line 561
    .local v1, "updatedDevice":Lcom/android/server/audio/AdiDeviceState;
    const/4 v2, 0x1

    if-eqz v0, :cond_35

    .line 562
    if-eqz p3, :cond_28

    .line 563
    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->initSAState(Lcom/android/server/audio/AdiDeviceState;)V

    .line 565
    :cond_28
    if-eqz p2, :cond_70

    invoke-virtual {v0}, Lcom/android/server/audio/AdiDeviceState;->isSAEnabled()Z

    move-result v3

    if-nez v3, :cond_70

    .line 566
    move-object v1, v0

    .line 567
    invoke-virtual {v1, v2}, Lcom/android/server/audio/AdiDeviceState;->setSAEnabled(Z)V

    goto :goto_70

    .line 571
    :cond_35
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v3

    .line 572
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getInternalType()I

    move-result v4

    .line 571
    invoke-static {v3, v4}, Lcom/android/server/audio/SpatializerHelper;->getCanonicalDeviceType(II)I

    move-result v3

    .line 573
    .local v3, "canonicalDeviceType":I
    if-nez v3, :cond_5a

    .line 574
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "addCompatibleAudioDevice with incompatible AudioDeviceAttributes "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "AS.SpatializerHelper"

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    return-void

    .line 578
    :cond_5a
    new-instance v4, Lcom/android/server/audio/AdiDeviceState;

    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getInternalType()I

    move-result v5

    .line 579
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getAddress()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v3, v5, v6}, Lcom/android/server/audio/AdiDeviceState;-><init>(IILjava/lang/String;)V

    move-object v1, v4

    .line 580
    invoke-direct {p0, v1}, Lcom/android/server/audio/SpatializerHelper;->initSAState(Lcom/android/server/audio/AdiDeviceState;)V

    .line 581
    iget-object v4, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v4, v1, v2}, Lcom/android/server/audio/AudioDeviceBroker;->addOrUpdateDeviceSAStateInInventory(Lcom/android/server/audio/AdiDeviceState;Z)V

    .line 584
    .end local v3    # "canonicalDeviceType":I
    :cond_70
    :goto_70
    if-eqz v1, :cond_7f

    .line 585
    invoke-virtual {p0}, Lcom/android/server/audio/SpatializerHelper;->onRoutingUpdated()V

    .line 586
    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->postPersistAudioDeviceSettings()V

    .line 587
    const-string v2, "addCompatibleAudioDevice"

    invoke-static {v1, v2}, Lcom/android/server/audio/SpatializerHelper;->logDeviceState(Lcom/android/server/audio/AdiDeviceState;Ljava/lang/String;)V

    .line 589
    :cond_7f
    return-void
.end method

.method private declared-synchronized addWirelessDeviceIfNew(Landroid/media/AudioDeviceAttributes;)V
    .registers 6
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 721
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->isDeviceCompatibleWithSpatializationModes(Landroid/media/AudioDeviceAttributes;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_35

    if-nez v0, :cond_9

    .line 722
    monitor-exit p0

    return-void

    .line 724
    :cond_9
    :try_start_9
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->findSACompatibleDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Lcom/android/server/audio/AdiDeviceState;

    move-result-object v0

    if-nez v0, :cond_57

    .line 726
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v0

    .line 727
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getInternalType()I

    move-result v1

    .line 726
    invoke-static {v0, v1}, Lcom/android/server/audio/SpatializerHelper;->getCanonicalDeviceType(II)I

    move-result v0

    .line 728
    .local v0, "canonicalDeviceType":I
    if-nez v0, :cond_37

    .line 729
    const-string v1, "AS.SpatializerHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "addWirelessDeviceIfNew with incompatible AudioDeviceAttributes "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_33
    .catchall {:try_start_9 .. :try_end_33} :catchall_35

    .line 731
    monitor-exit p0

    return-void

    .line 720
    .end local v0    # "canonicalDeviceType":I
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :catchall_35
    move-exception p1

    goto :goto_59

    .line 733
    .restart local v0    # "canonicalDeviceType":I
    .restart local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :cond_37
    :try_start_37
    new-instance v1, Lcom/android/server/audio/AdiDeviceState;

    .line 734
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getInternalType()I

    move-result v2

    .line 735
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getAddress()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v0, v2, v3}, Lcom/android/server/audio/AdiDeviceState;-><init>(IILjava/lang/String;)V

    .line 736
    .local v1, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    invoke-direct {p0, v1}, Lcom/android/server/audio/SpatializerHelper;->initSAState(Lcom/android/server/audio/AdiDeviceState;)V

    .line 737
    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Lcom/android/server/audio/AudioDeviceBroker;->addOrUpdateDeviceSAStateInInventory(Lcom/android/server/audio/AdiDeviceState;Z)V

    .line 738
    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->postPersistAudioDeviceSettings()V

    .line 739
    const-string v2, "addWirelessDeviceIfNew"

    invoke-static {v1, v2}, Lcom/android/server/audio/SpatializerHelper;->logDeviceState(Lcom/android/server/audio/AdiDeviceState;Ljava/lang/String;)V
    :try_end_57
    .catchall {:try_start_37 .. :try_end_57} :catchall_35

    .line 741
    .end local v0    # "canonicalDeviceType":I
    .end local v1    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    :cond_57
    monitor-exit p0

    return-void

    .line 720
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :goto_59
    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized canBeSpatializedOnDevice(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;Ljava/util/ArrayList;)Z
    .registers 6
    .param p1, "attributes"    # Landroid/media/AudioAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "format"    # Landroid/media/AudioFormat;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/util/ArrayList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/media/AudioAttributes;",
            "Landroid/media/AudioFormat;",
            "Ljava/util/ArrayList<",
            "Landroid/media/AudioDeviceAttributes;",
            ">;)Z"
        }
    .end annotation

    .local p3, "devices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    monitor-enter p0

    .line 808
    :try_start_1
    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_28

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 809
    monitor-exit p0

    return v1

    .line 811
    :cond_a
    :try_start_a
    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioDeviceAttributes;

    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->isDeviceCompatibleWithSpatializationModes(Landroid/media/AudioDeviceAttributes;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 812
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Landroid/media/AudioDeviceAttributes;

    .line 813
    .local v0, "devArray":[Landroid/media/AudioDeviceAttributes;
    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/media/AudioDeviceAttributes;

    invoke-static {p1, p2, v1}, Landroid/media/AudioSystem;->canBeSpatialized(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;[Landroid/media/AudioDeviceAttributes;)Z

    move-result v1
    :try_end_26
    .catchall {:try_start_a .. :try_end_26} :catchall_28

    monitor-exit p0

    return v1

    .line 807
    .end local v0    # "devArray":[Landroid/media/AudioDeviceAttributes;
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "attributes":Landroid/media/AudioAttributes;
    .end local p2    # "format":Landroid/media/AudioFormat;
    .end local p3    # "devices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    :catchall_28
    move-exception p1

    goto :goto_2c

    .line 815
    .restart local p1    # "attributes":Landroid/media/AudioAttributes;
    .restart local p2    # "format":Landroid/media/AudioFormat;
    .restart local p3    # "devices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    :cond_2a
    monitor-exit p0

    return v1

    .line 807
    .end local p1    # "attributes":Landroid/media/AudioAttributes;
    .end local p2    # "format":Landroid/media/AudioFormat;
    .end local p3    # "devices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    :goto_2c
    monitor-exit p0

    throw p1
.end method

.method private checkSpatializer(Ljava/lang/String;)Z
    .registers 5
    .param p1, "funcName"    # Ljava/lang/String;

    .line 1305
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_32

    :pswitch_6
    goto :goto_2f

    .line 1313
    :pswitch_7
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    if-nez v0, :cond_2f

    .line 1315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkSpatializer(): called from "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "(), native spatializer should not be null in state: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "AS.SpatializerHelper"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1317
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->postReset()V

    .line 1318
    return v1

    .line 1322
    :cond_2f
    :goto_2f
    const/4 v0, 0x1

    return v0

    .line 1308
    :pswitch_31
    return v1

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_31
        :pswitch_31
        :pswitch_6
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
    .end packed-switch
.end method

.method private checkSpatializerForHeadTracking(Ljava/lang/String;)Z
    .registers 3
    .param p1, "funcName"    # Ljava/lang/String;

    .line 1326
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->checkSpatializer(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private createSpat()V
    .registers 4

    .line 1032
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    if-nez v0, :cond_4d

    .line 1033
    new-instance v0, Lcom/android/server/audio/SpatializerHelper$SpatializerCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/audio/SpatializerHelper$SpatializerCallback;-><init>(Lcom/android/server/audio/SpatializerHelper;Lcom/android/server/audio/SpatializerHelper$SpatializerCallback-IA;)V

    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatCallback:Lcom/android/server/audio/SpatializerHelper$SpatializerCallback;

    .line 1034
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatCallback:Lcom/android/server/audio/SpatializerHelper$SpatializerCallback;

    invoke-static {v0}, Landroid/media/AudioSystem;->getSpatializer(Landroid/media/INativeSpatializerCallback;)Landroid/media/ISpatializer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    .line 1035
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    const-string v1, "AS.SpatializerHelper"

    if-nez v0, :cond_23

    .line 1036
    const-string v0, "createSpat(): No Spatializer found"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1037
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->postReset()V

    .line 1038
    return-void

    .line 1042
    :cond_23
    :try_start_23
    iget-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    if-eqz v0, :cond_3d

    .line 1043
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    .line 1044
    invoke-interface {v0}, Landroid/media/ISpatializer;->getActualHeadTrackingMode()B

    move-result v0

    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->headTrackingModeTypeToSpatializerInt(B)I

    move-result v0

    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mActualHeadTrackingMode:I

    .line 1045
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatHeadTrackingCallback:Lcom/android/server/audio/SpatializerHelper$SpatializerHeadTrackingCallback;

    invoke-interface {v0, v2}, Landroid/media/ISpatializer;->registerHeadTrackingCallback(Landroid/media/ISpatializerHeadTrackingCallback;)V
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_3a} :catch_3b

    goto :goto_3d

    .line 1047
    :catch_3b
    move-exception v0

    goto :goto_3e

    .line 1052
    :cond_3d
    :goto_3d
    goto :goto_4d

    .line 1047
    :goto_3e
    nop

    .line 1048
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "Can\'t configure head tracking"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1049
    const/4 v1, 0x1

    iput v1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 1050
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/server/audio/SpatializerHelper;->mCapableSpatLevel:I

    .line 1051
    const/4 v1, -0x2

    iput v1, p0, Lcom/android/server/audio/SpatializerHelper;->mActualHeadTrackingMode:I

    .line 1054
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_4d
    :goto_4d
    return-void
.end method

.method private dispatchActualHeadTrackingMode(I)V
    .registers 7
    .param p1, "newMode"    # I

    .line 1330
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackingModeCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1331
    .local v0, "nbCallbacks":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_34

    .line 1333
    :try_start_9
    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackingModeCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/media/ISpatializerHeadTrackingModeCallback;

    .line 1334
    invoke-interface {v2, p1}, Landroid/media/ISpatializerHeadTrackingModeCallback;->dispatchSpatializerActualHeadTrackingModeChanged(I)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_14} :catch_15

    .line 1338
    goto :goto_31

    .line 1335
    :catch_15
    move-exception v2

    .line 1336
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error in dispatchSpatializerActualHeadTrackingModeChanged("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "AS.SpatializerHelper"

    invoke-static {v4, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1331
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_34
    nop

    .line 1340
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackingModeCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1341
    return-void
.end method

.method private dispatchDesiredHeadTrackingMode(I)V
    .registers 7
    .param p1, "newMode"    # I

    .line 1344
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackingModeCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1345
    .local v0, "nbCallbacks":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_34

    .line 1347
    :try_start_9
    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackingModeCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/media/ISpatializerHeadTrackingModeCallback;

    .line 1348
    invoke-interface {v2, p1}, Landroid/media/ISpatializerHeadTrackingModeCallback;->dispatchSpatializerDesiredHeadTrackingModeChanged(I)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_14} :catch_15

    .line 1352
    goto :goto_31

    .line 1349
    :catch_15
    move-exception v2

    .line 1350
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error in dispatchSpatializerDesiredHeadTrackingModeChanged("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "AS.SpatializerHelper"

    invoke-static {v4, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1345
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_34
    nop

    .line 1354
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackingModeCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1355
    return-void
.end method

.method private dispatchHeadTrackerAvailable(Z)V
    .registers 7
    .param p1, "available"    # Z

    .line 1358
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1359
    .local v0, "nbCallbacks":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_34

    .line 1361
    :try_start_9
    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/media/ISpatializerHeadTrackerAvailableCallback;

    .line 1362
    invoke-interface {v2, p1}, Landroid/media/ISpatializerHeadTrackerAvailableCallback;->dispatchSpatializerHeadTrackerAvailable(Z)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_14} :catch_15

    .line 1366
    goto :goto_31

    .line 1363
    :catch_15
    move-exception v2

    .line 1364
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error in dispatchSpatializerHeadTrackerAvailable("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "AS.SpatializerHelper"

    invoke-static {v4, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1359
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_34
    nop

    .line 1368
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1369
    return-void
.end method

.method private dispatchOutputUpdate(I)V
    .registers 7
    .param p1, "output"    # I

    .line 1492
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mOutputCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1493
    .local v0, "nbCallbacks":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_20

    .line 1495
    :try_start_9
    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mOutputCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/media/ISpatializerOutputCallback;

    invoke-interface {v2, p1}, Landroid/media/ISpatializerOutputCallback;->dispatchSpatializerOutputChanged(I)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_14} :catch_15

    .line 1498
    goto :goto_1d

    .line 1496
    :catch_15
    move-exception v2

    .line 1497
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "AS.SpatializerHelper"

    const-string v4, "Error in dispatchOutputUpdate"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1493
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_20
    nop

    .line 1500
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mOutputCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1501
    return-void
.end method

.method private dispatchPoseUpdate([F)V
    .registers 7
    .param p1, "pose"    # [F

    .line 1387
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadPoseCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 1388
    .local v0, "nbCallbacks":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_20

    .line 1390
    :try_start_9
    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadPoseCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/media/ISpatializerHeadToSoundStagePoseCallback;

    .line 1391
    invoke-interface {v2, p1}, Landroid/media/ISpatializerHeadToSoundStagePoseCallback;->dispatchPoseChanged([F)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_14} :catch_15

    .line 1394
    goto :goto_1d

    .line 1392
    :catch_15
    move-exception v2

    .line 1393
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "AS.SpatializerHelper"

    const-string v4, "Error in dispatchPoseChanged"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1388
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_20
    nop

    .line 1396
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadPoseCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1397
    return-void
.end method

.method private declared-synchronized evaluateState(Landroid/media/AudioDeviceAttributes;)Landroid/util/Pair;
    .registers 9
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/media/AudioDeviceAttributes;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 686
    :try_start_1
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v0

    .line 688
    .local v0, "deviceType":I
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSACapableDeviceTypes:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_3a

    .line 689
    const-string v1, "AS.SpatializerHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Device incompatible with Spatial Audio dev:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    new-instance v1, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_35
    .catchall {:try_start_1 .. :try_end_35} :catchall_37

    monitor-exit p0

    return-object v1

    .line 685
    .end local v0    # "deviceType":I
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :catchall_37
    move-exception p1

    goto/16 :goto_c8

    .line 693
    .restart local v0    # "deviceType":I
    .restart local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :cond_3a
    :try_start_3a
    sget-object v1, Lcom/android/server/audio/SpatializerHelper;->SPAT_MODE_FOR_DEVICE_TYPE:Landroid/util/SparseIntArray;

    const/high16 v3, -0x80000000

    invoke-virtual {v1, v0, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    .line 694
    .local v1, "spatMode":I
    if-ne v1, v3, :cond_6a

    .line 696
    const-string v3, "AS.SpatializerHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "no spatialization mode found for device type:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 697
    new-instance v3, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v3, v4, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_68
    .catchall {:try_start_3a .. :try_end_68} :catchall_37

    monitor-exit p0

    return-object v3

    .line 699
    :cond_6a
    :try_start_6a
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->findSACompatibleDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Lcom/android/server/audio/AdiDeviceState;

    move-result-object v3

    .line 700
    .local v3, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    if-nez v3, :cond_96

    .line 702
    const-string v4, "AS.SpatializerHelper"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "no spatialization device state found for Spatial Audio device:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 703
    new-instance v4, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v4, v5, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_94
    .catchall {:try_start_6a .. :try_end_94} :catchall_37

    monitor-exit p0

    return-object v4

    .line 705
    :cond_96
    const/4 v4, 0x1

    .line 706
    .local v4, "available":Z
    :try_start_97
    invoke-static {v0}, Landroid/media/AudioSystem;->isBluetoothDevice(I)Z

    move-result v5

    if-eqz v5, :cond_b5

    .line 709
    invoke-virtual {v3}, Lcom/android/server/audio/AdiDeviceState;->getAudioDeviceCategory()I

    move-result v5

    if-eqz v5, :cond_ad

    .line 710
    invoke-virtual {v3}, Lcom/android/server/audio/AdiDeviceState;->getAudioDeviceCategory()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_ab

    goto :goto_ad

    .line 713
    :cond_ab
    const/4 v4, 0x0

    goto :goto_b5

    .line 711
    :cond_ad
    :goto_ad
    if-nez v1, :cond_b4

    iget-boolean v5, p0, Lcom/android/server/audio/SpatializerHelper;->mBinauralSupported:Z

    if-eqz v5, :cond_b4

    const/4 v2, 0x1

    :cond_b4
    move v4, v2

    .line 717
    :cond_b5
    :goto_b5
    new-instance v2, Landroid/util/Pair;

    invoke-virtual {v3}, Lcom/android/server/audio/AdiDeviceState;->isSAEnabled()Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-direct {v2, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_c6
    .catchall {:try_start_97 .. :try_end_c6} :catchall_37

    monitor-exit p0

    return-object v2

    .line 685
    .end local v0    # "deviceType":I
    .end local v1    # "spatMode":I
    .end local v3    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .end local v4    # "available":Z
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :goto_c8
    monitor-exit p0

    throw p1
.end method

.method private findSACompatibleDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Lcom/android/server/audio/AdiDeviceState;
    .registers 5
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "this"
        }
    .end annotation

    .line 666
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    .line 668
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v1

    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getInternalType()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/server/audio/SpatializerHelper;->getCanonicalDeviceType(II)I

    move-result v1

    .line 667
    invoke-virtual {v0, p1, v1}, Lcom/android/server/audio/AudioDeviceBroker;->findDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;I)Lcom/android/server/audio/AdiDeviceState;

    move-result-object v0

    .line 669
    .local v0, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    const/4 v1, 0x0

    if-nez v0, :cond_16

    .line 670
    return-object v1

    .line 673
    :cond_16
    invoke-virtual {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->isSADevice(Lcom/android/server/audio/AdiDeviceState;)Z

    move-result v2

    if-nez v2, :cond_1d

    .line 674
    return-object v1

    .line 677
    :cond_1d
    return-object v0
.end method

.method private static getCanonicalDeviceType(II)I
    .registers 4
    .param p0, "deviceType"    # I
    .param p1, "internalDeviceType"    # I

    .line 647
    invoke-static {p1}, Landroid/media/AudioSystem;->isBluetoothDevice(I)Z

    move-result v0

    if-eqz v0, :cond_7

    return p0

    .line 649
    :cond_7
    sget-object v0, Lcom/android/server/audio/SpatializerHelper;->SPAT_MODE_FOR_DEVICE_TYPE:Landroid/util/SparseIntArray;

    const/high16 v1, -0x80000000

    invoke-virtual {v0, p0, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 650
    .local v0, "spatMode":I
    const/4 v1, 0x1

    if-ne v0, v1, :cond_14

    .line 651
    const/4 v1, 0x2

    return v1

    .line 652
    :cond_14
    if-nez v0, :cond_18

    .line 653
    const/4 v1, 0x4

    return v1

    .line 655
    :cond_18
    const/4 v1, 0x0

    return v1
.end method

.method private getHeadSensorHandleUpdateTracker()I
    .registers 18

    .line 1661
    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 1662
    .local v1, "htSensor":Landroid/hardware/Sensor;
    sget-object v2, Lcom/android/server/audio/SpatializerHelper;->sRoutingDevices:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_13

    .line 1663
    const-string/jumbo v2, "getHeadSensorHandleUpdateTracker: no device, no head tracker"

    invoke-static {v2}, Lcom/android/server/audio/SpatializerHelper;->logloge(Ljava/lang/String;)Ljava/lang/String;

    .line 1664
    return v3

    .line 1666
    :cond_13
    sget-object v2, Lcom/android/server/audio/SpatializerHelper;->sRoutingDevices:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioDeviceAttributes;

    .line 1667
    .local v2, "currentDevice":Landroid/media/AudioDeviceAttributes;
    iget-object v4, v0, Lcom/android/server/audio/SpatializerHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v4, v2}, Lcom/android/server/audio/AudioService;->getDeviceIdentityAddresses(Landroid/media/AudioDeviceAttributes;)Ljava/util/List;

    move-result-object v4

    .line 1673
    .local v4, "deviceAddresses":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v5, v0, Lcom/android/server/audio/SpatializerHelper;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v6, 0x25

    invoke-virtual {v5, v6}, Landroid/hardware/SensorManager;->getDynamicSensorList(I)Ljava/util/List;

    move-result-object v5

    .line 1674
    .local v5, "sensors":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/Sensor;>;"
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    nop

    if-eqz v7, :cond_1ad

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 1675
    .local v7, "address":Ljava/lang/String;
    new-instance v8, Landroid/media/AudioDeviceAttributes;

    .line 1676
    invoke-virtual {v2}, Landroid/media/AudioDeviceAttributes;->getInternalType()I

    move-result v9

    invoke-direct {v8, v9, v7}, Landroid/media/AudioDeviceAttributes;-><init>(ILjava/lang/String;)V

    .line 1675
    invoke-static {v8}, Lcom/android/server/audio/UuidUtils;->uuidFromAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Ljava/util/UUID;

    move-result-object v8

    .line 1677
    .local v8, "routingDeviceUuid":Ljava/util/UUID;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "getHeadSensorHandleUpdateTracker, routingDeviceUuid:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "AS.SpatializerHelper"

    invoke-static {v10, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1678
    invoke-static {}, Lcom/android/media/audio/Flags;->dsaOverBtLeAudio()Z

    .line 1679
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_66
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    nop

    if-eqz v11, :cond_be

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/hardware/Sensor;

    .line 1680
    .local v11, "sensor":Landroid/hardware/Sensor;
    invoke-virtual {v11}, Landroid/hardware/Sensor;->getUuid()Ljava/util/UUID;

    move-result-object v12

    .line 1681
    .local v12, "uuid":Ljava/util/UUID;
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "getHeadSensorHandleUpdateTracker, sensor uuid1:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1682
    invoke-virtual {v12, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_b2

    .line 1683
    move-object v1, v11

    .line 1684
    new-instance v13, Lcom/android/server/audio/SpatializerHelper$HeadtrackerInfo;

    invoke-direct {v13, v11}, Lcom/android/server/audio/SpatializerHelper$HeadtrackerInfo;-><init>(Landroid/hardware/Sensor;)V

    .line 1685
    .local v13, "info":Lcom/android/server/audio/SpatializerHelper$HeadtrackerInfo;
    invoke-virtual {v2}, Landroid/media/AudioDeviceAttributes;->getInternalType()I

    move-result v14

    invoke-static {v14}, Landroid/media/AudioSystem;->isBluetoothLeDevice(I)Z

    move-result v14

    if-eqz v14, :cond_aa

    .line 1686
    invoke-virtual {v13}, Lcom/android/server/audio/SpatializerHelper$HeadtrackerInfo;->getMajorVersion()I

    move-result v14

    const/4 v15, 0x2

    if-ne v14, v15, :cond_b2

    .line 1688
    goto :goto_be

    .line 1692
    :cond_aa
    invoke-virtual {v13}, Lcom/android/server/audio/SpatializerHelper$HeadtrackerInfo;->getMajorVersion()I

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_b2

    .line 1694
    goto :goto_be

    .line 1697
    .end local v13    # "info":Lcom/android/server/audio/SpatializerHelper$HeadtrackerInfo;
    :cond_b2
    if-nez v1, :cond_bd

    sget-object v13, Lcom/android/server/audio/UuidUtils;->STANDALONE_UUID:Ljava/util/UUID;

    invoke-virtual {v12, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_bd

    .line 1698
    move-object v1, v11

    .line 1701
    .end local v11    # "sensor":Landroid/hardware/Sensor;
    .end local v12    # "uuid":Ljava/util/UUID;
    :cond_bd
    goto :goto_66

    .line 1702
    :cond_be
    :goto_be
    if-eqz v1, :cond_1aa

    .line 1703
    invoke-virtual {v1}, Landroid/hardware/Sensor;->getUuid()Ljava/util/UUID;

    move-result-object v9

    sget-object v11, Lcom/android/server/audio/UuidUtils;->STANDALONE_UUID:Ljava/util/UUID;

    invoke-virtual {v9, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ce

    .line 1704
    goto/16 :goto_1ad

    .line 1706
    :cond_ce
    invoke-virtual {v0, v2}, Lcom/android/server/audio/SpatializerHelper;->setHasHeadTracker(Landroid/media/AudioDeviceAttributes;)Z

    move-result v9

    .line 1708
    .local v9, "enable":Z
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroid/media/AudioDeviceAttributes;->getAddress()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1709
    invoke-virtual {v2}, Landroid/media/AudioDeviceAttributes;->getInternalType()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1710
    .local v11, "tempAddress":Ljava/lang/String;
    invoke-virtual {v1}, Landroid/hardware/Sensor;->getUuid()Ljava/util/UUID;

    move-result-object v12

    invoke-direct {v0, v12}, Lcom/android/server/audio/SpatializerHelper;->getSensorAddress(Ljava/util/UUID;)Ljava/lang/String;

    move-result-object v12

    .line 1711
    .local v12, "addressSensor":Ljava/lang/String;
    invoke-direct {v0, v2}, Lcom/android/server/audio/SpatializerHelper;->getSensorAddress(Landroid/media/AudioDeviceAttributes;)Ljava/lang/String;

    move-result-object v13

    .line 1712
    .local v13, "addressSensor2":Ljava/lang/String;
    invoke-virtual {v13, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_143

    .line 1713
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_104
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    nop

    if-eqz v15, :cond_143

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/hardware/Sensor;

    .line 1714
    .local v15, "mSensor":Landroid/hardware/Sensor;
    invoke-virtual {v15}, Landroid/hardware/Sensor;->getUuid()Ljava/util/UUID;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/android/server/audio/SpatializerHelper;->getSensorAddress(Ljava/util/UUID;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_141

    .line 1715
    move-object v1, v15

    .line 1716
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v1

    .end local v1    # "htSensor":Landroid/hardware/Sensor;
    .local v16, "htSensor":Landroid/hardware/Sensor;
    const-string/jumbo v1, "getHeadSensorHandleUpdateTracker, change sensor:"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " to sensor:"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v1, v16

    .line 1719
    .end local v15    # "mSensor":Landroid/hardware/Sensor;
    .end local v16    # "htSensor":Landroid/hardware/Sensor;
    .restart local v1    # "htSensor":Landroid/hardware/Sensor;
    :cond_141
    const/4 v3, -0x1

    goto :goto_104

    .line 1721
    :cond_143
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "getHeadSensorHandleUpdateTracker, enable1:"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v14, " mSpatialAudioState:"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v14, v0, Lcom/android/server/audio/SpatializerHelper;->mSpatialAudioState:Z

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v14, " tempAddress:"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " mDeviceAddress:"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v0, Lcom/android/server/audio/SpatializerHelper;->mDeviceAddress:Ljava/lang/String;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " addressSensor:"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " mSensorAddress:"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v0, Lcom/android/server/audio/SpatializerHelper;->mSensorAddress:Ljava/lang/String;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1727
    iget-object v3, v0, Lcom/android/server/audio/SpatializerHelper;->mDeviceAddress:Ljava/lang/String;

    invoke-virtual {v11, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19a

    iget-boolean v3, v0, Lcom/android/server/audio/SpatializerHelper;->mSpatialAudioState:Z

    if-ne v3, v9, :cond_19a

    iget-object v3, v0, Lcom/android/server/audio/SpatializerHelper;->mSensorAddress:Ljava/lang/String;

    .line 1728
    invoke-virtual {v13, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19f

    .line 1729
    :cond_19a
    iget-object v3, v0, Lcom/android/server/audio/SpatializerHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v3, v13, v9}, Lcom/android/server/audio/AudioService;->setSpatialAudioState(Ljava/lang/String;Z)V

    .line 1731
    :cond_19f
    iput-boolean v9, v0, Lcom/android/server/audio/SpatializerHelper;->mSpatialAudioState:Z

    .line 1732
    iput-object v11, v0, Lcom/android/server/audio/SpatializerHelper;->mDeviceAddress:Ljava/lang/String;

    .line 1733
    iput-object v13, v0, Lcom/android/server/audio/SpatializerHelper;->mSensorAddress:Ljava/lang/String;

    .line 1735
    if-eqz v9, :cond_1a8

    .line 1736
    goto :goto_1ad

    .line 1738
    :cond_1a8
    const/4 v1, 0x0

    .line 1740
    .end local v9    # "enable":Z
    .end local v11    # "tempAddress":Ljava/lang/String;
    .end local v12    # "addressSensor":Ljava/lang/String;
    .end local v13    # "addressSensor2":Ljava/lang/String;
    nop

    .line 1790
    .end local v7    # "address":Ljava/lang/String;
    .end local v8    # "routingDeviceUuid":Ljava/util/UUID;
    :cond_1aa
    const/4 v3, -0x1

    goto/16 :goto_2e

    .line 1791
    :cond_1ad
    :goto_1ad
    if-eqz v1, :cond_1b4

    invoke-virtual {v1}, Landroid/hardware/Sensor;->getHandle()I

    move-result v3

    goto :goto_1b5

    :cond_1b4
    const/4 v3, -0x1

    :goto_1b5
    return v3
.end method

.method private getRoutingDevices(Landroid/media/AudioAttributes;)Ljava/util/ArrayList;
    .registers 6
    .param p1, "aa"    # Landroid/media/AudioAttributes;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/media/AudioAttributes;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/media/AudioDeviceAttributes;",
            ">;"
        }
    .end annotation

    .line 1899
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mASA:Lcom/android/server/audio/AudioSystemAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/android/server/audio/AudioSystemAdapter;->getDevicesForAttributes(Landroid/media/AudioAttributes;Z)Ljava/util/ArrayList;

    move-result-object v0

    .line 1901
    .local v0, "devices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_21

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioDeviceAttributes;

    .line 1902
    .local v3, "ada":Landroid/media/AudioDeviceAttributes;
    if-nez v3, :cond_1f

    .line 1904
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    return-object v2

    .line 1902
    :cond_1f
    nop

    .line 1906
    .end local v3    # "ada":Landroid/media/AudioDeviceAttributes;
    goto :goto_b

    .line 1907
    :cond_21
    return-object v0
.end method

.method private getScreenSensorHandle()I
    .registers 4

    .line 1884
    const/4 v0, -0x1

    .line 1885
    .local v0, "screenHandle":I
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v2, 0xb

    invoke-virtual {v1, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    .line 1886
    .local v1, "screenSensor":Landroid/hardware/Sensor;
    if-eqz v1, :cond_f

    .line 1887
    invoke-virtual {v1}, Landroid/hardware/Sensor;->getHandle()I

    move-result v0

    .line 1889
    :cond_f
    return v0
.end method

.method private getSensorAddress(Landroid/media/AudioDeviceAttributes;)Ljava/lang/String;
    .registers 14
    .param p1, "currentDevice"    # Landroid/media/AudioDeviceAttributes;

    .line 1817
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    iget-object v0, v0, Lcom/android/server/audio/AudioService;->mContext:Landroid/content/Context;

    .line 1818
    const-string/jumbo v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    .line 1819
    .local v0, "sensorManager":Landroid/hardware/SensorManager;
    if-nez v0, :cond_14

    .line 1820
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getAddress()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1822
    :cond_14
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v1, p1}, Lcom/android/server/audio/AudioService;->getDeviceIdentityAddresses(Landroid/media/AudioDeviceAttributes;)Ljava/util/List;

    move-result-object v1

    .line 1823
    .local v1, "deviceAddresses":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/16 v2, 0x25

    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getDynamicSensorList(I)Ljava/util/List;

    move-result-object v2

    .line 1825
    .local v2, "sensors":Ljava/util/List;, "Ljava/util/List<Landroid/hardware/Sensor;>;"
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    const-string v5, "AS.SpatializerHelper"

    if-le v3, v4, :cond_70

    iget-boolean v3, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatialAudioState:Z

    if-eqz v3, :cond_70

    .line 1826
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_31
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    nop

    if-eqz v4, :cond_70

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/Sensor;

    .line 1827
    .local v4, "mSensor":Landroid/hardware/Sensor;
    invoke-virtual {v4}, Landroid/hardware/Sensor;->getUuid()Ljava/util/UUID;

    move-result-object v6

    .line 1828
    .local v6, "uuid":Ljava/util/UUID;
    invoke-direct {p0, v6}, Lcom/android/server/audio/SpatializerHelper;->getSensorAddress(Ljava/util/UUID;)Ljava/lang/String;

    move-result-object v7

    .line 1829
    .local v7, "sensorAddr":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "getSensorAddress, sensorAddr:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " mSensorAddress:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorAddress:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1831
    iget-object v8, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorAddress:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6e

    .line 1832
    return-object v7

    .line 1831
    :cond_6e
    nop

    .line 1834
    .end local v4    # "mSensor":Landroid/hardware/Sensor;
    .end local v6    # "uuid":Ljava/util/UUID;
    .end local v7    # "sensorAddr":Ljava/lang/String;
    goto :goto_31

    .line 1836
    :cond_70
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_74
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_cd

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1837
    .local v4, "address":Ljava/lang/String;
    new-instance v6, Landroid/media/AudioDeviceAttributes;

    .line 1838
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getInternalType()I

    move-result v7

    invoke-direct {v6, v7, v4}, Landroid/media/AudioDeviceAttributes;-><init>(ILjava/lang/String;)V

    .line 1837
    invoke-static {v6}, Lcom/android/server/audio/UuidUtils;->uuidFromAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Ljava/util/UUID;

    move-result-object v6

    .line 1839
    .local v6, "routingDeviceUuid":Ljava/util/UUID;
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_91
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    nop

    if-eqz v8, :cond_cc

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/Sensor;

    .line 1840
    .local v8, "mSensor":Landroid/hardware/Sensor;
    invoke-virtual {v8}, Landroid/hardware/Sensor;->getUuid()Ljava/util/UUID;

    move-result-object v9

    .line 1841
    .local v9, "uuid":Ljava/util/UUID;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "getSensorAddress, sensor uuid:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " routingDeviceUuid:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1843
    invoke-virtual {v9, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_ca

    .line 1844
    invoke-direct {p0, v9}, Lcom/android/server/audio/SpatializerHelper;->getSensorAddress(Ljava/util/UUID;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 1843
    :cond_ca
    nop

    .line 1846
    .end local v8    # "mSensor":Landroid/hardware/Sensor;
    .end local v9    # "uuid":Ljava/util/UUID;
    goto :goto_91

    .line 1847
    .end local v4    # "address":Ljava/lang/String;
    .end local v6    # "routingDeviceUuid":Ljava/util/UUID;
    :cond_cc
    goto :goto_74

    .line 1849
    :cond_cd
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getAddress()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private getSensorAddress(Ljava/util/UUID;)Ljava/lang/String;
    .registers 7
    .param p1, "uuid"    # Ljava/util/UUID;

    .line 1796
    const/4 v0, 0x0

    .line 1797
    .local v0, "sensorStrs":[Ljava/lang/String;
    if-eqz p1, :cond_d

    .line 1798
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1800
    :cond_d
    const-string v1, ""

    .line 1801
    .local v1, "sensorStr":Ljava/lang/String;
    array-length v2, v0

    if-lez v2, :cond_17

    .line 1802
    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v0, v2

    .line 1804
    :cond_17
    const/4 v2, 0x0

    .line 1805
    .local v2, "index":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1806
    .local v3, "addresSensor":Ljava/lang/StringBuilder;
    :cond_1d
    :goto_1d
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_3e

    .line 1807
    add-int/lit8 v4, v2, 0x2

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1808
    add-int/lit8 v2, v2, 0x2

    .line 1809
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_1d

    .line 1810
    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1d

    .line 1813
    :cond_3e
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method private static headTrackingModeTypeToSpatializerInt(B)I
    .registers 4
    .param p0, "mode"    # B

    .line 1575
    packed-switch p0, :pswitch_data_22

    .line 1585
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected head tracking mode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1583
    :pswitch_1a
    const/4 v0, 0x2

    return v0

    .line 1581
    :pswitch_1c
    const/4 v0, 0x1

    return v0

    .line 1579
    :pswitch_1e
    const/4 v0, -0x1

    return v0

    .line 1577
    :pswitch_20
    const/4 v0, 0x0

    return v0

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
    .end packed-switch
.end method

.method private initSAState(Lcom/android/server/audio/AdiDeviceState;)V
    .registers 5
    .param p1, "device"    # Lcom/android/server/audio/AdiDeviceState;

    .line 592
    if-nez p1, :cond_3

    .line 593
    return-void

    .line 596
    :cond_3
    sget-object v0, Lcom/android/server/audio/SpatializerHelper;->SPAT_MODE_FOR_DEVICE_TYPE:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Lcom/android/server/audio/AdiDeviceState;->getDeviceType()I

    move-result v1

    const/high16 v2, -0x80000000

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 598
    .local v0, "spatMode":I
    if-nez v0, :cond_14

    .line 599
    iget-boolean v1, p0, Lcom/android/server/audio/SpatializerHelper;->mBinauralEnabledDefault:Z

    goto :goto_1b

    .line 600
    :cond_14
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1a

    .line 601
    iget-boolean v1, p0, Lcom/android/server/audio/SpatializerHelper;->mTransauralEnabledDefault:Z

    goto :goto_1b

    .line 602
    :cond_1a
    const/4 v1, 0x0

    .line 598
    :goto_1b
    invoke-virtual {p1, v1}, Lcom/android/server/audio/AdiDeviceState;->setSAEnabled(Z)V

    .line 603
    iget-boolean v1, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackingEnabledDefault:Z

    invoke-virtual {p1, v1}, Lcom/android/server/audio/AdiDeviceState;->setHeadTrackerEnabled(Z)V

    .line 604
    return-void
.end method

.method private isAvailableForAdiDeviceState(Lcom/android/server/audio/AdiDeviceState;)Z
    .registers 5
    .param p1, "deviceState"    # Lcom/android/server/audio/AdiDeviceState;

    .line 794
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 795
    return v0

    .line 798
    :cond_4
    invoke-virtual {p1}, Lcom/android/server/audio/AdiDeviceState;->getInternalDeviceType()I

    move-result v1

    invoke-static {v1}, Landroid/media/AudioSystem;->isBluetoothDevice(I)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 799
    invoke-virtual {p1}, Lcom/android/server/audio/AdiDeviceState;->getAudioDeviceCategory()I

    move-result v1

    if-eqz v1, :cond_1c

    .line 800
    invoke-virtual {p1}, Lcom/android/server/audio/AdiDeviceState;->getAudioDeviceCategory()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1c

    .line 801
    return v0

    .line 803
    :cond_1c
    const/4 v0, 0x1

    return v0
.end method

.method private isDeviceCompatibleWithSpatializationModes(Landroid/media/AudioDeviceAttributes;)Z
    .registers 5
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 822
    sget-object v0, Lcom/android/server/audio/SpatializerHelper;->SPAT_MODE_FOR_DEVICE_TYPE:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v1

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    int-to-byte v0, v0

    .line 824
    .local v0, "modeForDevice":B
    const/4 v1, 0x1

    if-nez v0, :cond_13

    iget-boolean v2, p0, Lcom/android/server/audio/SpatializerHelper;->mBinauralSupported:Z

    if-nez v2, :cond_19

    :cond_13
    if-ne v0, v1, :cond_1a

    iget-boolean v2, p0, Lcom/android/server/audio/SpatializerHelper;->mTransauralSupported:Z

    if-eqz v2, :cond_1a

    .line 827
    :cond_19
    return v1

    .line 829
    :cond_1a
    const/4 v1, 0x0

    return v1
.end method

.method static logDeviceState(Lcom/android/server/audio/AdiDeviceState;Ljava/lang/String;)V
    .registers 9
    .param p0, "deviceState"    # Lcom/android/server/audio/AdiDeviceState;
    .param p1, "event"    # Ljava/lang/String;

    .line 614
    nop

    .line 615
    invoke-virtual {p0}, Lcom/android/server/audio/AdiDeviceState;->getDeviceType()I

    move-result v0

    .line 614
    invoke-static {v0}, Landroid/media/AudioDeviceInfo;->convertDeviceTypeToInternalDevice(I)I

    move-result v0

    .line 616
    .local v0, "deviceType":I
    invoke-static {v0}, Landroid/media/AudioSystem;->getDeviceName(I)Ljava/lang/String;

    move-result-object v1

    .line 617
    .local v1, "deviceName":Ljava/lang/String;
    new-instance v2, Landroid/media/MediaMetrics$Item;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "audio.spatializer.device."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/media/MediaMetrics$Item;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/media/MediaMetrics$Property;->ADDRESS:Landroid/media/MediaMetrics$Key;

    .line 618
    invoke-virtual {p0}, Lcom/android/server/audio/AdiDeviceState;->getDeviceAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaMetrics$Item;->set(Landroid/media/MediaMetrics$Key;Ljava/lang/Object;)Landroid/media/MediaMetrics$Item;

    move-result-object v2

    sget-object v3, Landroid/media/MediaMetrics$Property;->ENABLED:Landroid/media/MediaMetrics$Key;

    .line 619
    invoke-virtual {p0}, Lcom/android/server/audio/AdiDeviceState;->isSAEnabled()Z

    move-result v4

    const-string v5, "false"

    const-string/jumbo v6, "true"

    if-eqz v4, :cond_3c

    move-object v4, v6

    goto :goto_3d

    :cond_3c
    move-object v4, v5

    :goto_3d
    invoke-virtual {v2, v3, v4}, Landroid/media/MediaMetrics$Item;->set(Landroid/media/MediaMetrics$Key;Ljava/lang/Object;)Landroid/media/MediaMetrics$Item;

    move-result-object v2

    sget-object v3, Landroid/media/MediaMetrics$Property;->EVENT:Landroid/media/MediaMetrics$Key;

    .line 620
    invoke-static {p1}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaMetrics$Item;->set(Landroid/media/MediaMetrics$Key;Ljava/lang/Object;)Landroid/media/MediaMetrics$Item;

    move-result-object v2

    sget-object v3, Landroid/media/MediaMetrics$Property;->HAS_HEAD_TRACKER:Landroid/media/MediaMetrics$Key;

    .line 622
    invoke-virtual {p0}, Lcom/android/server/audio/AdiDeviceState;->hasHeadTracker()Z

    move-result v4

    if-eqz v4, :cond_55

    move-object v4, v6

    goto :goto_56

    .line 623
    :cond_55
    move-object v4, v5

    .line 621
    :goto_56
    invoke-virtual {v2, v3, v4}, Landroid/media/MediaMetrics$Item;->set(Landroid/media/MediaMetrics$Key;Ljava/lang/Object;)Landroid/media/MediaMetrics$Item;

    move-result-object v2

    sget-object v3, Landroid/media/MediaMetrics$Property;->HEAD_TRACKER_ENABLED:Landroid/media/MediaMetrics$Key;

    .line 625
    invoke-virtual {p0}, Lcom/android/server/audio/AdiDeviceState;->isHeadTrackerEnabled()Z

    move-result v4

    if-eqz v4, :cond_63

    move-object v5, v6

    .line 624
    :cond_63
    invoke-virtual {v2, v3, v5}, Landroid/media/MediaMetrics$Item;->set(Landroid/media/MediaMetrics$Key;Ljava/lang/Object;)Landroid/media/MediaMetrics$Item;

    move-result-object v2

    .line 626
    invoke-virtual {v2}, Landroid/media/MediaMetrics$Item;->record()Z

    .line 627
    return-void
.end method

.method private static logd(Ljava/lang/String;)V
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 77
    const-string v0, "AS.SpatializerHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    return-void
.end method

.method private static logloge(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "msg"    # Ljava/lang/String;

    .line 1915
    sget-object v0, Lcom/android/server/audio/AudioService;->sSpatialLogger:Lcom/android/server/utils/EventLogger;

    const/4 v1, 0x1

    const-string v2, "AS.SpatializerHelper"

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/server/utils/EventLogger;->enqueueAndLog(Ljava/lang/String;ILjava/lang/String;)V

    .line 1916
    return-object p0
.end method

.method private static loglogi(Ljava/lang/String;)V
    .registers 4
    .param p0, "msg"    # Ljava/lang/String;

    .line 1911
    sget-object v0, Lcom/android/server/audio/AudioService;->sSpatialLogger:Lcom/android/server/utils/EventLogger;

    const/4 v1, 0x0

    const-string v2, "AS.SpatializerHelper"

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/server/utils/EventLogger;->enqueueAndLog(Ljava/lang/String;ILjava/lang/String;)V

    .line 1912
    return-void
.end method

.method private postInitSensors()V
    .registers 2

    .line 1506
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v0}, Lcom/android/server/audio/AudioService;->postInitSpatializerHeadTrackingSensors()V

    .line 1507
    return-void
.end method

.method private postReset()V
    .registers 2

    .line 434
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-virtual {v0}, Lcom/android/server/audio/AudioService;->postResetSpatializer()V

    .line 435
    return-void
.end method

.method private releaseSpat()V
    .registers 5

    .line 1060
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    if-eqz v0, :cond_26

    .line 1061
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatCallback:Lcom/android/server/audio/SpatializerHelper$SpatializerCallback;

    .line 1063
    :try_start_7
    iget-boolean v1, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    if-eqz v1, :cond_13

    .line 1064
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v1, v0}, Landroid/media/ISpatializer;->registerHeadTrackingCallback(Landroid/media/ISpatializerHeadTrackingCallback;)V

    goto :goto_13

    .line 1068
    :catch_11
    move-exception v1

    goto :goto_1c

    .line 1066
    :cond_13
    :goto_13
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerAvailable:Z

    .line 1067
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v1}, Landroid/media/ISpatializer;->release()V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_1b} :catch_11

    .line 1070
    goto :goto_24

    .line 1068
    :goto_1c
    nop

    .line 1069
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "AS.SpatializerHelper"

    const-string v3, "Can\'t set release spatializer cleanly"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1071
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_24
    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    .line 1073
    :cond_26
    return-void
.end method

.method private resetCapabilities()V
    .registers 2

    .line 345
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mCapableSpatLevel:I

    .line 346
    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mBinauralSupported:Z

    .line 347
    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mTransauralSupported:Z

    .line 348
    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    .line 349
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSupportedHeadTrackingModes:[I

    .line 350
    return-void
.end method

.method private declared-synchronized setDispatchAvailableState(Z)V
    .registers 7
    .param p1, "available"    # Z

    monitor-enter p0

    .line 966
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    packed-switch v0, :pswitch_data_11e

    :pswitch_6
    goto/16 :goto_92

    .line 992
    :pswitch_8
    if-eqz p1, :cond_32

    .line 994
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setDispatchAvailableState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") no dispatch: mState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 995
    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->spatStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 994
    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V
    :try_end_2d
    .catchall {:try_start_1 .. :try_end_2d} :catchall_2f

    .line 996
    monitor-exit p0

    return-void

    .line 965
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "available":Z
    :catchall_2f
    move-exception p1

    goto/16 :goto_11c

    .line 998
    .restart local p1    # "available":Z
    :cond_32
    const/4 v0, 0x3

    :try_start_33
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 999
    goto :goto_92

    .line 1002
    :pswitch_36
    if-eqz p1, :cond_5d

    .line 1004
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setDispatchAvailableState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") no dispatch: mState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 1005
    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->spatStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1004
    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V
    :try_end_5b
    .catchall {:try_start_33 .. :try_end_5b} :catchall_2f

    .line 1006
    monitor-exit p0

    return-void

    .line 1008
    :cond_5d
    const/4 v0, 0x4

    :try_start_5e
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    goto :goto_92

    .line 982
    :pswitch_61
    if-eqz p1, :cond_67

    .line 983
    const/4 v0, 0x5

    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 984
    goto :goto_92

    .line 987
    :cond_67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setDispatchAvailableState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") no dispatch: mState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 988
    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->spatStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 987
    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V
    :try_end_8a
    .catchall {:try_start_5e .. :try_end_8a} :catchall_2f

    .line 989
    monitor-exit p0

    return-void

    .line 972
    :pswitch_8c
    if-eqz p1, :cond_de

    .line 973
    const/4 v0, 0x6

    :try_start_8f
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 974
    nop

    .line 1012
    :goto_92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setDispatchAvailableState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") mState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->spatStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 1013
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mStateCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0
    :try_end_bb
    .catchall {:try_start_8f .. :try_end_bb} :catchall_2f

    .line 1014
    .local v0, "nbCallbacks":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_bc
    if-ge v1, v0, :cond_d6

    .line 1016
    :try_start_be
    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mStateCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/media/ISpatializerCallback;

    .line 1017
    invoke-interface {v2, p1}, Landroid/media/ISpatializerCallback;->dispatchSpatializerAvailableChanged(Z)V
    :try_end_c9
    .catch Landroid/os/RemoteException; {:try_start_be .. :try_end_c9} :catch_ca
    .catchall {:try_start_be .. :try_end_c9} :catchall_2f

    .line 1020
    goto :goto_d3

    .line 1018
    :catch_ca
    move-exception v2

    nop

    .line 1019
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_cc
    const-string v3, "AS.SpatializerHelper"

    const-string v4, "Error in dispatchSpatializerEnabledChanged"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1014
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_d3
    add-int/lit8 v1, v1, 0x1

    goto :goto_bc

    :cond_d6
    nop

    .line 1022
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mStateCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_dc
    .catchall {:try_start_cc .. :try_end_dc} :catchall_2f

    .line 1023
    monitor-exit p0

    return-void

    .line 977
    .end local v0    # "nbCallbacks":I
    :cond_de
    :try_start_de
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setDispatchAvailableState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") no dispatch: mState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 978
    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->spatStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 977
    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V
    :try_end_101
    .catchall {:try_start_de .. :try_end_101} :catchall_2f

    .line 979
    monitor-exit p0

    return-void

    .line 969
    :pswitch_103
    :try_start_103
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Should not update available state in state:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_11c
    .catchall {:try_start_103 .. :try_end_11c} :catchall_2f

    .line 965
    .end local p1    # "available":Z
    :goto_11c
    monitor-exit p0

    throw p1

    :pswitch_data_11e
    .packed-switch 0x0
        :pswitch_103
        :pswitch_103
        :pswitch_6
        :pswitch_8c
        :pswitch_61
        :pswitch_36
        :pswitch_8
    .end packed-switch
.end method

.method private declared-synchronized setDispatchFeatureEnabledState(ZLjava/lang/String;)V
    .registers 8
    .param p1, "featureEnabled"    # Z
    .param p2, "source"    # Ljava/lang/String;

    monitor-enter p0

    .line 912
    if-eqz p1, :cond_5e

    .line 913
    :try_start_3
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    packed-switch v0, :pswitch_data_104

    .line 928
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid mState:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " for enabled true"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 911
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "featureEnabled":Z
    .end local p2    # "source":Ljava/lang/String;
    :catchall_26
    move-exception p1

    goto/16 :goto_102

    .line 918
    .restart local p1    # "featureEnabled":Z
    .restart local p2    # "source":Ljava/lang/String;
    :pswitch_29
    const/4 v0, 0x5

    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 919
    goto :goto_89

    .line 923
    :pswitch_2d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setDispatchFeatureEnabledState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") no dispatch: mState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 925
    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->spatStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " src:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 923
    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V
    :try_end_58
    .catchall {:try_start_3 .. :try_end_58} :catchall_26

    .line 926
    monitor-exit p0

    return-void

    .line 915
    :pswitch_5a
    const/4 v0, 0x4

    :try_start_5b
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 916
    goto :goto_89

    .line 932
    :cond_5e
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    packed-switch v0, :pswitch_data_110

    .line 947
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid mState:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " for enabled false"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 937
    :pswitch_81
    const/4 v0, 0x6

    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 938
    goto :goto_89

    .line 934
    :pswitch_85
    const/4 v0, 0x3

    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 935
    nop

    .line 951
    :goto_89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setDispatchFeatureEnabledState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") mState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 952
    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->spatStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 951
    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 953
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mStateCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0
    :try_end_b2
    .catchall {:try_start_5b .. :try_end_b2} :catchall_26

    .line 954
    .local v0, "nbCallbacks":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b3
    if-ge v1, v0, :cond_cd

    .line 956
    :try_start_b5
    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mStateCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/media/ISpatializerCallback;

    .line 957
    invoke-interface {v2, p1}, Landroid/media/ISpatializerCallback;->dispatchSpatializerEnabledChanged(Z)V
    :try_end_c0
    .catch Landroid/os/RemoteException; {:try_start_b5 .. :try_end_c0} :catch_c1
    .catchall {:try_start_b5 .. :try_end_c0} :catchall_26

    .line 960
    goto :goto_ca

    .line 958
    :catch_c1
    move-exception v2

    nop

    .line 959
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_c3
    const-string v3, "AS.SpatializerHelper"

    const-string v4, "Error in dispatchSpatializerEnabledChanged"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 954
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_ca
    add-int/lit8 v1, v1, 0x1

    goto :goto_b3

    :cond_cd
    nop

    .line 962
    .end local v1    # "i":I
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mStateCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V
    :try_end_d3
    .catchall {:try_start_c3 .. :try_end_d3} :catchall_26

    .line 963
    monitor-exit p0

    return-void

    .line 942
    .end local v0    # "nbCallbacks":I
    :pswitch_d5
    :try_start_d5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setDispatchFeatureEnabledState("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") no dispatch: mState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 943
    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->spatStateString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " src:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 942
    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V
    :try_end_100
    .catchall {:try_start_d5 .. :try_end_100} :catchall_26

    .line 945
    monitor-exit p0

    return-void

    .line 911
    .end local p1    # "featureEnabled":Z
    .end local p2    # "source":Ljava/lang/String;
    :goto_102
    monitor-exit p0

    throw p1

    :pswitch_data_104
    .packed-switch 0x3
        :pswitch_5a
        :pswitch_2d
        :pswitch_2d
        :pswitch_29
    .end packed-switch

    :pswitch_data_110
    .packed-switch 0x3
        :pswitch_d5
        :pswitch_85
        :pswitch_81
        :pswitch_d5
    .end packed-switch
.end method

.method private static spatStateString(I)Ljava/lang/String;
    .registers 2
    .param p0, "state"    # I

    .line 1642
    packed-switch p0, :pswitch_data_1a

    .line 1656
    :pswitch_3
    const-string/jumbo v0, "invalid state"

    return-object v0

    .line 1654
    :pswitch_7
    const-string v0, "STATE_DISABLED_AVAILABLE"

    return-object v0

    .line 1652
    :pswitch_a
    const-string v0, "STATE_ENABLED_AVAILABLE"

    return-object v0

    .line 1650
    :pswitch_d
    const-string v0, "STATE_ENABLED_UNAVAILABLE"

    return-object v0

    .line 1648
    :pswitch_10
    const-string v0, "STATE_DISABLED_UNAVAILABLE"

    return-object v0

    .line 1646
    :pswitch_13
    const-string v0, "STATE_NOT_SUPPORTED"

    return-object v0

    .line 1644
    :pswitch_16
    const-string v0, "STATE_UNINITIALIZED"

    return-object v0

    nop

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_16
        :pswitch_13
        :pswitch_3
        :pswitch_10
        :pswitch_d
        :pswitch_a
        :pswitch_7
    .end packed-switch
.end method

.method private static spatializationLevelToSpatializerInt(B)I
    .registers 4
    .param p0, "level"    # B

    .line 1605
    packed-switch p0, :pswitch_data_20

    .line 1613
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected spatializer level:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1611
    :pswitch_1a
    const/4 v0, 0x2

    return v0

    .line 1609
    :pswitch_1c
    const/4 v0, 0x1

    return v0

    .line 1607
    :pswitch_1e
    const/4 v0, 0x0

    return v0

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
    .end packed-switch
.end method

.method private static spatializerIntToHeadTrackingModeType(I)B
    .registers 4
    .param p0, "sdkMode"    # I

    .line 1590
    packed-switch p0, :pswitch_data_22

    .line 1600
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected head tracking mode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1598
    :pswitch_1a
    const/4 v0, 0x3

    return v0

    .line 1596
    :pswitch_1c
    const/4 v0, 0x2

    return v0

    .line 1592
    :pswitch_1e
    const/4 v0, 0x0

    return v0

    .line 1594
    :pswitch_20
    const/4 v0, 0x1

    return v0

    :pswitch_data_22
    .packed-switch -0x1
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
    .end packed-switch
.end method


# virtual methods
.method declared-synchronized addCompatibleAudioDevice(Landroid/media/AudioDeviceAttributes;)V
    .registers 4
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 540
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_3
    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/audio/SpatializerHelper;->addCompatibleAudioDevice(Landroid/media/AudioDeviceAttributes;ZZ)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_8

    .line 541
    monitor-exit p0

    return-void

    .line 539
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized canBeSpatialized(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;)Z
    .registers 7
    .param p1, "attributes"    # Landroid/media/AudioAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "format"    # Landroid/media/AudioFormat;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1079
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_98

    .line 1092
    :pswitch_7
    invoke-virtual {p1}, Landroid/media/AudioAttributes;->getUsage()I

    move-result v0

    sparse-switch v0, :sswitch_data_a6

    .line 1097
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "canBeSpatialized false due to usage:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/media/AudioAttributes;->getUsage()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->logd(Ljava/lang/String;)V
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_28

    .line 1098
    monitor-exit p0

    return v1

    .line 1078
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "attributes":Landroid/media/AudioAttributes;
    .end local p2    # "format":Landroid/media/AudioFormat;
    :catchall_28
    move-exception p1

    goto :goto_95

    .line 1095
    .restart local p1    # "attributes":Landroid/media/AudioAttributes;
    .restart local p2    # "format":Landroid/media/AudioFormat;
    :sswitch_2a
    nop

    .line 1102
    :try_start_2b
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->getRoutingDevices(Landroid/media/AudioAttributes;)Ljava/util/ArrayList;

    move-result-object v0

    .line 1103
    .local v0, "devices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 1104
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "canBeSpatialized got no device for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/audio/SpatializerHelper;->logloge(Ljava/lang/String;)Ljava/lang/String;
    :try_end_49
    .catchall {:try_start_2b .. :try_end_49} :catchall_28

    .line 1105
    monitor-exit p0

    return v1

    .line 1107
    :cond_4b
    :try_start_4b
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/audio/SpatializerHelper;->canBeSpatializedOnDevice(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;Ljava/util/ArrayList;)Z

    move-result v1

    .line 1108
    .local v1, "able":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "canBeSpatialized usage:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/media/AudioAttributes;->getUsage()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " format:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1109
    invoke-virtual {p2}, Landroid/media/AudioFormat;->toLogFriendlyString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " returning "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1108
    invoke-static {v2}, Lcom/android/server/audio/SpatializerHelper;->logd(Ljava/lang/String;)V
    :try_end_7b
    .catchall {:try_start_4b .. :try_end_7b} :catchall_28

    .line 1110
    monitor-exit p0

    return v1

    .line 1084
    .end local v0    # "devices":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    .end local v1    # "able":Z
    :pswitch_7d
    :try_start_7d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "canBeSpatialized false due to state:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->logd(Ljava/lang/String;)V
    :try_end_93
    .catchall {:try_start_7d .. :try_end_93} :catchall_28

    .line 1085
    monitor-exit p0

    return v1

    .line 1078
    .end local p1    # "attributes":Landroid/media/AudioAttributes;
    .end local p2    # "format":Landroid/media/AudioFormat;
    :goto_95
    monitor-exit p0

    throw p1

    nop

    :pswitch_data_98
    .packed-switch 0x0
        :pswitch_7d
        :pswitch_7d
        :pswitch_7
        :pswitch_7d
        :pswitch_7d
    .end packed-switch

    :sswitch_data_a6
    .sparse-switch
        0x1 -> :sswitch_2a
        0xe -> :sswitch_2a
    .end sparse-switch
.end method

.method dump(Ljava/io/PrintWriter;)V
    .registers 8
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 1618
    const-string v0, "SpatializerHelper:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1619
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\tmState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1620
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\tmSpatLevel:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1621
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\tmCapableSpatLevel:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mCapableSpatLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1622
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\tmIsHeadTrackingSupported:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1623
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1624
    .local v0, "modesString":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSupportedHeadTrackingModes:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_66
    if-ge v3, v2, :cond_79

    aget v4, v1, v3

    .line 1625
    .local v4, "mode":I
    invoke-static {v4}, Landroid/media/Spatializer;->headtrackingModeToString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1624
    .end local v4    # "mode":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_66

    .line 1627
    :cond_79
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\tsupported head tracking modes:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1628
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\tmDesiredHeadTrackingMode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingMode:I

    .line 1629
    invoke-static {v2}, Landroid/media/Spatializer;->headtrackingModeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1628
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1630
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\tmActualHeadTrackingMode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mActualHeadTrackingMode:I

    .line 1631
    invoke-static {v2}, Landroid/media/Spatializer;->headtrackingModeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1630
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1632
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\theadtracker available:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerAvailable:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1633
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\tsupports binaural:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/audio/SpatializerHelper;->mBinauralSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " / transaural:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/audio/SpatializerHelper;->mTransauralSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1635
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\tmSpatOutput:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatOutput:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1636
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\thas FEATURE_AUDIO_SPATIAL_HEADTRACKING_LOW_LATENCY:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    iget-object v2, v2, Lcom/android/server/audio/AudioService;->mContext:Landroid/content/Context;

    .line 1637
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "android.hardware.audio.spatial.headtracking.low_latency"

    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1636
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1639
    return-void
.end method

.method declared-synchronized forceStateForTest(I)V
    .registers 2
    .param p1, "state"    # I

    monitor-enter p0

    .line 1922
    :try_start_1
    iput p1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 1923
    monitor-exit p0

    return-void

    .line 1921
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "state":I
    :catchall_5
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized getActualHeadTrackingMode()I
    .registers 2

    monitor-enter p0

    .line 1145
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mActualHeadTrackingMode:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getCapableImmersiveAudioLevel()I
    .registers 2

    monitor-enter p0

    .line 890
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mCapableSpatLevel:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getCompatibleAudioDevices()Ljava/util/List;
    .registers 5
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/media/AudioDeviceAttributes;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 530
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 531
    .local v0, "compatList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioDeviceBroker;->getImmutableDeviceInventory()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/audio/AdiDeviceState;

    .line 532
    .local v2, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    invoke-virtual {v2}, Lcom/android/server/audio/AdiDeviceState;->isSAEnabled()Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-virtual {p0, v2}, Lcom/android/server/audio/SpatializerHelper;->isSADevice(Lcom/android/server/audio/AdiDeviceState;)Z

    move-result v3

    if-eqz v3, :cond_32

    .line 533
    invoke-virtual {v2}, Lcom/android/server/audio/AdiDeviceState;->getAudioDeviceAttributes()Landroid/media/AudioDeviceAttributes;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2f
    .catchall {:try_start_1 .. :try_end_2f} :catchall_30

    goto :goto_32

    .line 529
    .end local v0    # "compatList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    .end local v2    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_30
    move-exception v0

    goto :goto_35

    .line 535
    .restart local v0    # "compatList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    :cond_32
    :goto_32
    goto :goto_10

    .line 536
    :cond_33
    monitor-exit p0

    return-object v0

    .line 529
    .end local v0    # "compatList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/media/AudioDeviceAttributes;>;"
    :goto_35
    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getDesiredHeadTrackingMode()I
    .registers 2

    monitor-enter p0

    .line 1149
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingMode:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getEffectParameter(I[B)V
    .registers 7
    .param p1, "key"    # I
    .param p2, "value"    # [B
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1426
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    packed-switch v0, :pswitch_data_6e

    :pswitch_6
    goto :goto_30

    .line 1435
    :pswitch_7
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    if-nez v0, :cond_30

    .line 1436
    const-string v0, "AS.SpatializerHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "getParameter("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "): null spatializer in state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c
    .catchall {:try_start_1 .. :try_end_2c} :catchall_2e

    .line 1437
    monitor-exit p0

    return-void

    .line 1425
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "key":I
    .end local p2    # "value":[B
    :catchall_2e
    move-exception p1

    goto :goto_6c

    .line 1443
    .restart local p1    # "key":I
    .restart local p2    # "value":[B
    :cond_30
    :goto_30
    :try_start_30
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v0, p1, p2}, Landroid/media/ISpatializer;->getParameter(I[B)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_30 .. :try_end_35} :catch_36
    .catchall {:try_start_30 .. :try_end_35} :catchall_2e

    .line 1446
    goto :goto_4e

    .line 1444
    :catch_36
    move-exception v0

    nop

    .line 1445
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_38
    const-string v1, "AS.SpatializerHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error in getParameter for key:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4e
    .catchall {:try_start_38 .. :try_end_4e} :catchall_2e

    .line 1447
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_4e
    monitor-exit p0

    return-void

    .line 1429
    :pswitch_50
    :try_start_50
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t get parameter key:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " without a spatializer"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6c
    .catchall {:try_start_50 .. :try_end_6c} :catchall_2e

    .line 1425
    .end local p1    # "key":I
    .end local p2    # "value":[B
    :goto_6c
    monitor-exit p0

    throw p1

    :pswitch_data_6e
    .packed-switch 0x0
        :pswitch_50
        :pswitch_50
        :pswitch_6
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
    .end packed-switch
.end method

.method declared-synchronized getOutput()I
    .registers 4

    monitor-enter p0

    .line 1454
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    packed-switch v0, :pswitch_data_34

    :pswitch_6
    goto :goto_b

    .line 1463
    :pswitch_7
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_13

    if-eqz v0, :cond_21

    .line 1471
    :goto_b
    :try_start_b
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v0}, Landroid/media/ISpatializer;->getOutput()I

    move-result v0
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_11} :catch_15
    .catchall {:try_start_b .. :try_end_11} :catchall_13

    monitor-exit p0

    return v0

    .line 1453
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_13
    move-exception v0

    goto :goto_32

    .line 1472
    :catch_15
    move-exception v0

    nop

    .line 1473
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_17
    const-string v1, "AS.SpatializerHelper"

    const-string v2, "Error in getOutput"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1e
    .catchall {:try_start_17 .. :try_end_1e} :catchall_13

    .line 1474
    monitor-exit p0

    const/4 v1, 0x0

    return v1

    .line 1464
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_21
    :try_start_21
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "null Spatializer for getOutput"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1457
    :pswitch_2a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Can\'t get output without a spatializer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_32
    .catchall {:try_start_21 .. :try_end_32} :catchall_13

    .line 1453
    :goto_32
    monitor-exit p0

    throw v0

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_2a
        :pswitch_2a
        :pswitch_6
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
    .end packed-switch
.end method

.method declared-synchronized getSupportedHeadTrackingModes()[I
    .registers 2

    monitor-enter p0

    .line 1141
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSupportedHeadTrackingModes:[I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized hasHeadTracker(Landroid/media/AudioDeviceAttributes;)Z
    .registers 6
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1257
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    const/4 v1, 0x0

    if-nez v0, :cond_21

    .line 1258
    const-string v0, "AS.SpatializerHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "no headtracking support, hasHeadTracker always false for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    .line 1259
    monitor-exit p0

    return v1

    .line 1256
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :catchall_1f
    move-exception p1

    goto :goto_30

    .line 1261
    .restart local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :cond_21
    :try_start_21
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->findSACompatibleDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Lcom/android/server/audio/AdiDeviceState;

    move-result-object v0

    .line 1262
    .local v0, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Lcom/android/server/audio/AdiDeviceState;->hasHeadTracker()Z

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_1f

    if-eqz v2, :cond_2e

    const/4 v1, 0x1

    :cond_2e
    monitor-exit p0

    return v1

    .line 1256
    .end local v0    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :goto_30
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized init(Z)V
    .registers 15
    .param p1, "effectExpected"    # Z

    monitor-enter p0

    .line 193
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "init effectExpected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 194
    const/4 v0, 0x1

    if-nez p1, :cond_26

    .line 195
    const-string/jumbo v1, "init(): setting state to STATE_NOT_SUPPORTED due to effect not expected"

    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 196
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I
    :try_end_21
    .catchall {:try_start_1 .. :try_end_21} :catchall_23

    .line 197
    monitor-exit p0

    return-void

    .line 192
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "effectExpected":Z
    :catchall_23
    move-exception p1

    goto/16 :goto_20f

    .line 199
    .restart local p1    # "effectExpected":Z
    :cond_26
    :try_start_26
    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    if-nez v1, :cond_1f1

    .line 203
    new-instance v1, Lcom/android/server/audio/SpatializerHelper$SpatializerCallback;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/server/audio/SpatializerHelper$SpatializerCallback;-><init>(Lcom/android/server/audio/SpatializerHelper;Lcom/android/server/audio/SpatializerHelper$SpatializerCallback-IA;)V

    iput-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatCallback:Lcom/android/server/audio/SpatializerHelper$SpatializerCallback;

    .line 204
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatCallback:Lcom/android/server/audio/SpatializerHelper$SpatializerCallback;

    invoke-static {v1}, Landroid/media/AudioSystem;->getSpatializer(Landroid/media/INativeSpatializerCallback;)Landroid/media/ISpatializer;

    move-result-object v1

    .line 205
    .local v1, "spat":Landroid/media/ISpatializer;
    if-nez v1, :cond_44

    .line 206
    const-string/jumbo v2, "init(): No Spatializer found"

    invoke-static {v2}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 207
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I
    :try_end_42
    .catchall {:try_start_26 .. :try_end_42} :catchall_23

    .line 208
    monitor-exit p0

    return-void

    .line 211
    :cond_44
    :try_start_44
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->resetCapabilities()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_23

    .line 214
    :try_start_47
    invoke-interface {v1}, Landroid/media/ISpatializer;->getSupportedLevels()[B

    move-result-object v2
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_47 .. :try_end_4b} :catch_149
    .catchall {:try_start_47 .. :try_end_4b} :catchall_146

    .line 215
    .local v2, "levels":[B
    if-eqz v2, :cond_58

    :try_start_4d
    array-length v3, v2

    if-eqz v3, :cond_58

    array-length v3, v2

    const/4 v4, 0x0

    if-ne v3, v0, :cond_60

    aget-byte v3, v2, v4

    if-nez v3, :cond_60

    :cond_58
    goto/16 :goto_1bb

    .line 315
    .end local v2    # "levels":[B
    :catchall_5a
    move-exception v0

    goto/16 :goto_1ea

    .line 312
    :catch_5d
    move-exception v2

    goto/16 :goto_1cc

    .line 223
    .restart local v2    # "levels":[B
    :cond_60
    array-length v3, v2

    move v5, v4

    :goto_62
    if-ge v5, v3, :cond_8a

    aget-byte v6, v2, v5

    .line 224
    .local v6, "level":B
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "init(): found support for level: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 225
    if-ne v6, v0, :cond_86

    .line 226
    const-string/jumbo v3, "init(): setting capable level to LEVEL_MULTICHANNEL"

    invoke-static {v3}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 227
    iput v6, p0, Lcom/android/server/audio/SpatializerHelper;->mCapableSpatLevel:I

    .line 228
    goto :goto_8a

    .line 225
    :cond_86
    nop

    .line 223
    .end local v6    # "level":B
    add-int/lit8 v5, v5, 0x1

    goto :goto_62

    .line 235
    :cond_8a
    :goto_8a
    invoke-interface {v1}, Landroid/media/ISpatializer;->isHeadTrackingSupported()Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    .line 236
    iget-boolean v3, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    if-eqz v3, :cond_102

    .line 237
    invoke-interface {v1}, Landroid/media/ISpatializer;->getSupportedHeadTrackingModes()[B

    move-result-object v3

    .line 238
    .local v3, "values":[B
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 239
    .local v5, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    array-length v6, v3

    move v7, v4

    :goto_9f
    if-ge v7, v6, :cond_d5

    aget-byte v8, v3, v7

    .line 240
    .local v8, "value":B
    packed-switch v8, :pswitch_data_212

    .line 250
    const-string v9, "AS.SpatializerHelper"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Unexpected head tracking mode:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v12, "invalid mode"

    invoke-direct {v11, v12}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-static {v9, v10, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_d2

    .line 247
    :pswitch_c5
    invoke-static {v8}, Lcom/android/server/audio/SpatializerHelper;->headTrackingModeTypeToSpatializerInt(B)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 248
    goto :goto_d2

    .line 244
    :pswitch_d1
    nop

    .line 239
    .end local v8    # "value":B
    :goto_d2
    add-int/lit8 v7, v7, 0x1

    goto :goto_9f

    .line 255
    :cond_d5
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-array v6, v6, [I

    iput-object v6, p0, Lcom/android/server/audio/SpatializerHelper;->mSupportedHeadTrackingModes:[I

    .line 256
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_de
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_f5

    .line 257
    iget-object v7, p0, Lcom/android/server/audio/SpatializerHelper;->mSupportedHeadTrackingModes:[I

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    aput v8, v7, v6

    .line 256
    add-int/lit8 v6, v6, 0x1

    goto :goto_de

    :cond_f5
    nop

    .line 259
    .end local v6    # "i":I
    nop

    .line 260
    invoke-interface {v1}, Landroid/media/ISpatializer;->getActualHeadTrackingMode()B

    move-result v6

    invoke-static {v6}, Lcom/android/server/audio/SpatializerHelper;->headTrackingModeTypeToSpatializerInt(B)I

    move-result v6

    iput v6, p0, Lcom/android/server/audio/SpatializerHelper;->mActualHeadTrackingMode:I

    .line 261
    .end local v3    # "values":[B
    .end local v5    # "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    goto :goto_107

    .line 262
    :cond_102
    const/4 v3, -0x2

    iput v3, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingModeWhenEnabled:I

    .line 263
    iput v3, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingMode:I

    .line 266
    :goto_107
    invoke-interface {v1}, Landroid/media/ISpatializer;->getSupportedModes()[B

    move-result-object v3

    .line 267
    .local v3, "spatModes":[B
    array-length v5, v3

    move v6, v4

    :goto_10d
    if-ge v6, v5, :cond_133

    aget-byte v7, v3, v6

    .line 268
    .local v7, "mode":B
    packed-switch v7, :pswitch_data_21e

    .line 276
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "init(): Spatializer reports unknown supported mode:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/android/server/audio/SpatializerHelper;->logloge(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_130

    .line 273
    :pswitch_12a
    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mTransauralSupported:Z

    .line 274
    goto :goto_130

    .line 270
    :pswitch_12d
    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mBinauralSupported:Z

    .line 271
    nop

    .line 267
    .end local v7    # "mode":B
    :goto_130
    add-int/lit8 v6, v6, 0x1

    goto :goto_10d

    .line 281
    :cond_133
    iget-boolean v5, p0, Lcom/android/server/audio/SpatializerHelper;->mBinauralSupported:Z
    :try_end_135
    .catch Landroid/os/RemoteException; {:try_start_4d .. :try_end_135} :catch_5d
    .catchall {:try_start_4d .. :try_end_135} :catchall_5a

    if-nez v5, :cond_14c

    :try_start_137
    iget-boolean v5, p0, Lcom/android/server/audio/SpatializerHelper;->mTransauralSupported:Z

    if-nez v5, :cond_14c

    .line 282
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I
    :try_end_13d
    .catch Landroid/os/RemoteException; {:try_start_137 .. :try_end_13d} :catch_149
    .catchall {:try_start_137 .. :try_end_13d} :catchall_146

    .line 315
    nop

    .line 317
    :try_start_13e
    invoke-interface {v1}, Landroid/media/ISpatializer;->release()V
    :try_end_141
    .catch Landroid/os/RemoteException; {:try_start_13e .. :try_end_141} :catch_142
    .catchall {:try_start_13e .. :try_end_141} :catchall_23

    .line 318
    :goto_141
    goto :goto_144

    :catch_142
    move-exception v0

    goto :goto_141

    .line 283
    :goto_144
    monitor-exit p0

    return-void

    .line 315
    .end local v2    # "levels":[B
    .end local v3    # "spatModes":[B
    .restart local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_146
    move-exception v0

    goto/16 :goto_1ea

    .line 312
    :catch_149
    move-exception v2

    goto/16 :goto_1cc

    .line 287
    .restart local v2    # "levels":[B
    .restart local v3    # "spatModes":[B
    :cond_14c
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_14d
    :try_start_14d
    sget-object v6, Lcom/android/server/audio/SpatializerHelper;->SPAT_MODE_FOR_DEVICE_TYPE:Landroid/util/SparseIntArray;

    invoke-virtual {v6}, Landroid/util/SparseIntArray;->size()I

    move-result v6
    :try_end_153
    .catch Landroid/os/RemoteException; {:try_start_14d .. :try_end_153} :catch_5d
    .catchall {:try_start_14d .. :try_end_153} :catchall_5a

    if-ge v5, v6, :cond_179

    .line 288
    :try_start_155
    sget-object v6, Lcom/android/server/audio/SpatializerHelper;->SPAT_MODE_FOR_DEVICE_TYPE:Landroid/util/SparseIntArray;

    invoke-virtual {v6, v5}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v6

    .line 289
    .local v6, "mode":I
    if-nez v6, :cond_161

    iget-boolean v7, p0, Lcom/android/server/audio/SpatializerHelper;->mBinauralSupported:Z

    if-nez v7, :cond_167

    :cond_161
    if-ne v6, v0, :cond_176

    iget-boolean v7, p0, Lcom/android/server/audio/SpatializerHelper;->mTransauralSupported:Z

    if-eqz v7, :cond_176

    .line 292
    :cond_167
    iget-object v7, p0, Lcom/android/server/audio/SpatializerHelper;->mSACapableDeviceTypes:Ljava/util/ArrayList;

    sget-object v8, Lcom/android/server/audio/SpatializerHelper;->SPAT_MODE_FOR_DEVICE_TYPE:Landroid/util/SparseIntArray;

    invoke-virtual {v8, v5}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_176
    .catch Landroid/os/RemoteException; {:try_start_155 .. :try_end_176} :catch_149
    .catchall {:try_start_155 .. :try_end_176} :catchall_146

    .line 287
    .end local v6    # "mode":I
    :cond_176
    add-int/lit8 v5, v5, 0x1

    goto :goto_14d

    :cond_179
    nop

    .line 297
    .end local v5    # "i":I
    :try_start_17a
    iget-object v5, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v5}, Lcom/android/server/audio/AudioDeviceBroker;->getImmutableDeviceInventory()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_184
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6
    :try_end_188
    .catch Landroid/os/RemoteException; {:try_start_17a .. :try_end_188} :catch_5d
    .catchall {:try_start_17a .. :try_end_188} :catchall_5a

    if-eqz v6, :cond_19d

    :try_start_18a
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/audio/AdiDeviceState;

    .line 298
    .local v6, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    invoke-virtual {p0, v6}, Lcom/android/server/audio/SpatializerHelper;->isSADevice(Lcom/android/server/audio/AdiDeviceState;)Z

    move-result v7

    if-eqz v7, :cond_19c

    .line 299
    const-string/jumbo v7, "setSADeviceSettings"

    invoke-static {v6, v7}, Lcom/android/server/audio/SpatializerHelper;->logDeviceState(Lcom/android/server/audio/AdiDeviceState;Ljava/lang/String;)V
    :try_end_19c
    .catch Landroid/os/RemoteException; {:try_start_18a .. :try_end_19c} :catch_149
    .catchall {:try_start_18a .. :try_end_19c} :catchall_146

    .line 301
    .end local v6    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    :cond_19c
    goto :goto_184

    .line 305
    :cond_19d
    :try_start_19d
    new-instance v5, Landroid/media/AudioDeviceAttributes;

    const-string v6, ""

    const/4 v7, 0x2

    invoke-direct {v5, v7, v6}, Landroid/media/AudioDeviceAttributes;-><init>(ILjava/lang/String;)V

    invoke-direct {p0, v5, v4, v4}, Lcom/android/server/audio/SpatializerHelper;->addCompatibleAudioDevice(Landroid/media/AudioDeviceAttributes;ZZ)V

    .line 309
    new-instance v5, Landroid/media/AudioDeviceAttributes;

    const-string v6, ""

    const/16 v7, 0x8

    invoke-direct {v5, v7, v6}, Landroid/media/AudioDeviceAttributes;-><init>(ILjava/lang/String;)V

    invoke-direct {p0, v5, v4, v4}, Lcom/android/server/audio/SpatializerHelper;->addCompatibleAudioDevice(Landroid/media/AudioDeviceAttributes;ZZ)V
    :try_end_1b4
    .catch Landroid/os/RemoteException; {:try_start_19d .. :try_end_1b4} :catch_5d
    .catchall {:try_start_19d .. :try_end_1b4} :catchall_5a

    .line 315
    .end local v2    # "levels":[B
    .end local v3    # "spatModes":[B
    nop

    .line 317
    :try_start_1b5
    invoke-interface {v1}, Landroid/media/ISpatializer;->release()V
    :try_end_1b8
    .catch Landroid/os/RemoteException; {:try_start_1b5 .. :try_end_1b8} :catch_1b9
    .catchall {:try_start_1b5 .. :try_end_1b8} :catchall_23

    .line 318
    :goto_1b8
    goto :goto_1d5

    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catch_1b9
    move-exception v2

    goto :goto_1d5

    .line 219
    .restart local v2    # "levels":[B
    :goto_1bb
    :try_start_1bb
    const-string/jumbo v3, "init(): found Spatializer is useless"

    invoke-static {v3}, Lcom/android/server/audio/SpatializerHelper;->logloge(Ljava/lang/String;)Ljava/lang/String;

    .line 220
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I
    :try_end_1c3
    .catch Landroid/os/RemoteException; {:try_start_1bb .. :try_end_1c3} :catch_149
    .catchall {:try_start_1bb .. :try_end_1c3} :catchall_146

    .line 315
    nop

    .line 317
    :try_start_1c4
    invoke-interface {v1}, Landroid/media/ISpatializer;->release()V
    :try_end_1c7
    .catch Landroid/os/RemoteException; {:try_start_1c4 .. :try_end_1c7} :catch_1c8
    .catchall {:try_start_1c4 .. :try_end_1c7} :catchall_23

    .line 318
    :goto_1c7
    goto :goto_1ca

    :catch_1c8
    move-exception v0

    goto :goto_1c7

    .line 221
    :goto_1ca
    monitor-exit p0

    return-void

    .line 312
    .end local v2    # "levels":[B
    .restart local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :goto_1cc
    nop

    .line 313
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_1cd
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->resetCapabilities()V
    :try_end_1d0
    .catchall {:try_start_1cd .. :try_end_1d0} :catchall_5a

    .line 315
    .end local v2    # "e":Landroid/os/RemoteException;
    nop

    .line 317
    :try_start_1d1
    invoke-interface {v1}, Landroid/media/ISpatializer;->release()V
    :try_end_1d4
    .catch Landroid/os/RemoteException; {:try_start_1d1 .. :try_end_1d4} :catch_1b9
    .catchall {:try_start_1d1 .. :try_end_1d4} :catchall_23

    goto :goto_1b8

    .line 321
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :goto_1d5
    :try_start_1d5
    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mCapableSpatLevel:I

    if-nez v2, :cond_1dd

    .line 322
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I
    :try_end_1db
    .catchall {:try_start_1d5 .. :try_end_1db} :catchall_23

    .line 323
    monitor-exit p0

    return-void

    .line 325
    :cond_1dd
    const/4 v0, 0x3

    :try_start_1de
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 326
    sget-object v0, Lcom/android/server/audio/SpatializerHelper;->DEFAULT_ATTRIBUTES:Landroid/media/AudioAttributes;

    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->getRoutingDevices(Landroid/media/AudioAttributes;)Ljava/util/ArrayList;

    move-result-object v0

    sput-object v0, Lcom/android/server/audio/SpatializerHelper;->sRoutingDevices:Ljava/util/ArrayList;
    :try_end_1e8
    .catchall {:try_start_1de .. :try_end_1e8} :catchall_23

    .line 328
    monitor-exit p0

    return-void

    .line 317
    :goto_1ea
    :try_start_1ea
    invoke-interface {v1}, Landroid/media/ISpatializer;->release()V
    :try_end_1ed
    .catch Landroid/os/RemoteException; {:try_start_1ea .. :try_end_1ed} :catch_1ee
    .catchall {:try_start_1ea .. :try_end_1ed} :catchall_23

    .line 318
    :goto_1ed
    goto :goto_1f0

    :catch_1ee
    move-exception v2

    goto :goto_1ed

    .line 320
    :goto_1f0
    :try_start_1f0
    throw v0

    .line 200
    .end local v1    # "spat":Landroid/media/ISpatializer;
    :cond_1f1
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "init() called in state "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->logloge(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_20f
    .catchall {:try_start_1f0 .. :try_end_20f} :catchall_23

    .line 192
    .end local p1    # "effectExpected":Z
    :goto_20f
    monitor-exit p0

    throw p1

    nop

    :pswitch_data_212
    .packed-switch 0x0
        :pswitch_d1
        :pswitch_d1
        :pswitch_c5
        :pswitch_c5
    .end packed-switch

    :pswitch_data_21e
    .packed-switch 0x0
        :pswitch_12d
        :pswitch_12a
    .end packed-switch
.end method

.method declared-synchronized initForTest(ZZ)V
    .registers 3
    .param p1, "hasBinaural"    # Z
    .param p2, "hasTransaural"    # Z

    monitor-enter p0

    .line 1926
    :try_start_1
    iput-boolean p1, p0, Lcom/android/server/audio/SpatializerHelper;->mBinauralSupported:Z

    .line 1927
    iput-boolean p2, p0, Lcom/android/server/audio/SpatializerHelper;->mTransauralSupported:Z
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    .line 1928
    monitor-exit p0

    return-void

    .line 1925
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "hasBinaural":Z
    .end local p2    # "hasTransaural":Z
    :catchall_7
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized isAvailable()Z
    .registers 2

    monitor-enter p0

    .line 761
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_c

    packed-switch v0, :pswitch_data_10

    .line 770
    :pswitch_6
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 766
    :pswitch_9
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 760
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_c
    move-exception v0

    monitor-exit p0

    throw v0

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_9
        :pswitch_9
        :pswitch_6
        :pswitch_9
        :pswitch_9
    .end packed-switch
.end method

.method declared-synchronized isAvailableForDevice(Landroid/media/AudioDeviceAttributes;)Z
    .registers 4
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 785
    :try_start_1
    invoke-virtual {p1}, Landroid/media/AudioDeviceAttributes;->getRole()I

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_16

    const/4 v1, 0x2

    if-eq v0, v1, :cond_b

    .line 786
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 789
    :cond_b
    nop

    .line 790
    :try_start_c
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->findSACompatibleDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Lcom/android/server/audio/AdiDeviceState;

    move-result-object v0

    .line 789
    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->isAvailableForAdiDeviceState(Lcom/android/server/audio/AdiDeviceState;)Z

    move-result v0
    :try_end_14
    .catchall {:try_start_c .. :try_end_14} :catchall_16

    monitor-exit p0

    return v0

    .line 784
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :catchall_16
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized isEnabled()Z
    .registers 2

    monitor-enter p0

    .line 747
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_c

    packed-switch v0, :pswitch_data_10

    .line 756
    :pswitch_6
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 752
    :pswitch_9
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 746
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_c
    move-exception v0

    monitor-exit p0

    throw v0

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_9
        :pswitch_9
        :pswitch_6
        :pswitch_9
        :pswitch_6
        :pswitch_6
        :pswitch_9
    .end packed-switch
.end method

.method declared-synchronized isHeadTrackerAvailable()Z
    .registers 2

    monitor-enter p0

    .line 1301
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerAvailable:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized isHeadTrackerEnabled(Landroid/media/AudioDeviceAttributes;)Z
    .registers 6
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1291
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    const/4 v1, 0x0

    if-nez v0, :cond_21

    .line 1292
    const-string v0, "AS.SpatializerHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "no headtracking support, isHeadTrackerEnabled always false for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    .line 1293
    monitor-exit p0

    return v1

    .line 1290
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :catchall_1f
    move-exception p1

    goto :goto_38

    .line 1295
    .restart local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :cond_21
    :try_start_21
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->findSACompatibleDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Lcom/android/server/audio/AdiDeviceState;

    move-result-object v0

    .line 1296
    .local v0, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    if-eqz v0, :cond_35

    .line 1297
    invoke-virtual {v0}, Lcom/android/server/audio/AdiDeviceState;->hasHeadTracker()Z

    move-result v2

    if-eqz v2, :cond_35

    invoke-virtual {v0}, Lcom/android/server/audio/AdiDeviceState;->isHeadTrackerEnabled()Z

    move-result v2
    :try_end_31
    .catchall {:try_start_21 .. :try_end_31} :catchall_1f

    if-eqz v2, :cond_35

    const/4 v1, 0x1

    goto :goto_36

    :cond_35
    nop

    .line 1296
    :goto_36
    monitor-exit p0

    return v1

    .line 1290
    .end local v0    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :goto_38
    monitor-exit p0

    throw p1
.end method

.method isSADevice(Lcom/android/server/audio/AdiDeviceState;)Z
    .registers 5
    .param p1, "deviceState"    # Lcom/android/server/audio/AdiDeviceState;

    .line 833
    invoke-virtual {p1}, Lcom/android/server/audio/AdiDeviceState;->getDeviceType()I

    move-result v0

    invoke-virtual {p1}, Lcom/android/server/audio/AdiDeviceState;->getDeviceType()I

    move-result v1

    .line 834
    invoke-virtual {p1}, Lcom/android/server/audio/AdiDeviceState;->getInternalDeviceType()I

    move-result v2

    .line 833
    invoke-static {v1, v2}, Lcom/android/server/audio/SpatializerHelper;->getCanonicalDeviceType(II)I

    move-result v1

    if-ne v0, v1, :cond_1e

    .line 835
    invoke-virtual {p1}, Lcom/android/server/audio/AdiDeviceState;->getAudioDeviceAttributes()Landroid/media/AudioDeviceAttributes;

    move-result-object v0

    .line 834
    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->isDeviceCompatibleWithSpatializationModes(Landroid/media/AudioDeviceAttributes;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    .line 833
    :goto_1f
    return v0
.end method

.method declared-synchronized onInitSensors()V
    .registers 11

    monitor-enter p0

    .line 1510
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mFeatureEnabled:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatLevel:I

    if-eqz v0, :cond_10

    move v0, v2

    goto :goto_11

    .line 1509
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_d
    move-exception v0

    goto/16 :goto_165

    .line 1510
    :cond_10
    move v0, v1

    :goto_11
    nop

    .line 1511
    .local v0, "init":Z
    nop

    nop

    if-eqz v0, :cond_1a

    const-string/jumbo v3, "initializing"

    goto :goto_1d

    :cond_1a
    const-string/jumbo v3, "releasing"

    :goto_1d
    nop

    .line 1512
    .local v3, "action":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    if-nez v4, :cond_3e

    .line 1513
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "not "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " sensors, null spatializer"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->logloge(Ljava/lang/String;)Ljava/lang/String;
    :try_end_3c
    .catchall {:try_start_1 .. :try_end_3c} :catchall_d

    .line 1514
    monitor-exit p0

    return-void

    .line 1516
    :cond_3e
    :try_start_3e
    iget-boolean v4, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    if-nez v4, :cond_5e

    .line 1517
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "not "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " sensors, spatializer doesn\'t support headtracking"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->logloge(Ljava/lang/String;)Ljava/lang/String;
    :try_end_5c
    .catchall {:try_start_3e .. :try_end_5c} :catchall_d

    .line 1518
    monitor-exit p0

    return-void

    .line 1520
    :cond_5e
    const/4 v4, -0x1

    .line 1521
    .local v4, "headHandle":I
    const/4 v5, -0x1

    .line 1522
    .local v5, "screenHandle":I
    const/4 v6, 0x0

    if-eqz v0, :cond_cb

    .line 1523
    :try_start_63
    iget-object v7, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorManager:Landroid/hardware/SensorManager;
    :try_end_65
    .catchall {:try_start_63 .. :try_end_65} :catchall_d

    if-nez v7, :cond_94

    .line 1525
    :try_start_67
    iget-object v7, p0, Lcom/android/server/audio/SpatializerHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    iget-object v7, v7, Lcom/android/server/audio/AudioService;->mContext:Landroid/content/Context;

    const-string/jumbo v8, "sensor"

    .line 1526
    invoke-virtual {v7, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/hardware/SensorManager;

    iput-object v7, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorManager:Landroid/hardware/SensorManager;

    .line 1527
    new-instance v7, Lcom/android/server/audio/SpatializerHelper$HelperDynamicSensorCallback;

    invoke-direct {v7, p0, v6}, Lcom/android/server/audio/SpatializerHelper$HelperDynamicSensorCallback;-><init>(Lcom/android/server/audio/SpatializerHelper;Lcom/android/server/audio/SpatializerHelper$HelperDynamicSensorCallback-IA;)V

    iput-object v7, p0, Lcom/android/server/audio/SpatializerHelper;->mDynSensorCallback:Lcom/android/server/audio/SpatializerHelper$HelperDynamicSensorCallback;

    .line 1528
    iget-object v7, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v8, p0, Lcom/android/server/audio/SpatializerHelper;->mDynSensorCallback:Lcom/android/server/audio/SpatializerHelper$HelperDynamicSensorCallback;

    invoke-virtual {v7, v8}, Landroid/hardware/SensorManager;->registerDynamicSensorCallback(Landroid/hardware/SensorManager$DynamicSensorCallback;)V
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_67 .. :try_end_84} :catch_85
    .catchall {:try_start_67 .. :try_end_84} :catchall_d

    .line 1534
    goto :goto_94

    .line 1529
    :catch_85
    move-exception v1

    nop

    .line 1530
    .local v1, "e":Ljava/lang/Exception;
    :try_start_87
    const-string v2, "AS.SpatializerHelper"

    const-string v7, "Error with SensorManager, can\'t initialize sensors"

    invoke-static {v2, v7, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1531
    iput-object v6, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorManager:Landroid/hardware/SensorManager;

    .line 1532
    iput-object v6, p0, Lcom/android/server/audio/SpatializerHelper;->mDynSensorCallback:Lcom/android/server/audio/SpatializerHelper$HelperDynamicSensorCallback;
    :try_end_92
    .catchall {:try_start_87 .. :try_end_92} :catchall_d

    .line 1533
    monitor-exit p0

    return-void

    .line 1541
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_94
    :goto_94
    :try_start_94
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->getHeadSensorHandleUpdateTracker()I

    move-result v6

    move v4, v6

    .line 1542
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "head tracker sensor handle initialized to "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 1543
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->getScreenSensorHandle()I

    move-result v6

    move v5, v6

    .line 1544
    const-string v6, "AS.SpatializerHelper"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "found screen sensor handle initialized to "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_de

    .line 1546
    :cond_cb
    iget-object v7, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz v7, :cond_de

    iget-object v7, p0, Lcom/android/server/audio/SpatializerHelper;->mDynSensorCallback:Lcom/android/server/audio/SpatializerHelper$HelperDynamicSensorCallback;

    if-eqz v7, :cond_de

    .line 1547
    iget-object v7, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v8, p0, Lcom/android/server/audio/SpatializerHelper;->mDynSensorCallback:Lcom/android/server/audio/SpatializerHelper$HelperDynamicSensorCallback;

    invoke-virtual {v7, v8}, Landroid/hardware/SensorManager;->unregisterDynamicSensorCallback(Landroid/hardware/SensorManager$DynamicSensorCallback;)V

    .line 1548
    iput-object v6, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorManager:Landroid/hardware/SensorManager;

    .line 1549
    iput-object v6, p0, Lcom/android/server/audio/SpatializerHelper;->mDynSensorCallback:Lcom/android/server/audio/SpatializerHelper$HelperDynamicSensorCallback;
    :try_end_de
    .catchall {:try_start_94 .. :try_end_de} :catchall_d

    .line 1554
    :cond_de
    :goto_de
    :try_start_de
    const-string v6, "AS.SpatializerHelper"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "setScreenSensor:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1555
    iget-object v6, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v6, v5}, Landroid/media/ISpatializer;->setScreenSensor(I)V
    :try_end_fa
    .catch Ljava/lang/Exception; {:try_start_de .. :try_end_fa} :catch_fb
    .catchall {:try_start_de .. :try_end_fa} :catchall_d

    .line 1558
    goto :goto_113

    .line 1556
    :catch_fb
    move-exception v6

    nop

    .line 1557
    .local v6, "e":Ljava/lang/Exception;
    :try_start_fd
    const-string v7, "AS.SpatializerHelper"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Error calling setScreenSensor:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_113
    .catchall {:try_start_fd .. :try_end_113} :catchall_d

    .line 1560
    .end local v6    # "e":Ljava/lang/Exception;
    :goto_113
    :try_start_113
    const-string v6, "AS.SpatializerHelper"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "setHeadSensor:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1561
    iget-object v6, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v6, v4}, Landroid/media/ISpatializer;->setHeadSensor(I)V

    .line 1562
    iget-boolean v6, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerAvailable:Z

    const/4 v7, -0x1

    if-eq v4, v7, :cond_136

    move v8, v2

    goto :goto_137

    :cond_136
    move v8, v1

    :goto_137
    if-eq v6, v8, :cond_146

    .line 1563
    if-eq v4, v7, :cond_13c

    move v1, v2

    :cond_13c
    iput-boolean v1, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerAvailable:Z

    .line 1564
    iget-boolean v1, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerAvailable:Z

    invoke-direct {p0, v1}, Lcom/android/server/audio/SpatializerHelper;->dispatchHeadTrackerAvailable(Z)V
    :try_end_143
    .catch Ljava/lang/Exception; {:try_start_113 .. :try_end_143} :catch_144
    .catchall {:try_start_113 .. :try_end_143} :catchall_d

    goto :goto_146

    .line 1566
    :catch_144
    move-exception v1

    goto :goto_147

    .line 1568
    :cond_146
    :goto_146
    goto :goto_15e

    .line 1566
    :goto_147
    nop

    .line 1567
    .restart local v1    # "e":Ljava/lang/Exception;
    :try_start_148
    const-string v2, "AS.SpatializerHelper"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Error calling setHeadSensor:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1569
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_15e
    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingMode:I

    invoke-virtual {p0, v1}, Lcom/android/server/audio/SpatializerHelper;->setDesiredHeadTrackingMode(I)V
    :try_end_163
    .catchall {:try_start_148 .. :try_end_163} :catchall_d

    .line 1570
    monitor-exit p0

    return-void

    .line 1509
    .end local v0    # "init":Z
    .end local v3    # "action":Ljava/lang/String;
    .end local v4    # "headHandle":I
    .end local v5    # "screenHandle":I
    :goto_165
    monitor-exit p0

    throw v0
.end method

.method declared-synchronized onRoutingUpdated()V
    .registers 9

    monitor-enter p0

    .line 355
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    packed-switch v0, :pswitch_data_138

    .line 366
    sget-object v0, Lcom/android/server/audio/SpatializerHelper;->DEFAULT_ATTRIBUTES:Landroid/media/AudioAttributes;

    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->getRoutingDevices(Landroid/media/AudioAttributes;)Ljava/util/ArrayList;

    move-result-object v0

    sput-object v0, Lcom/android/server/audio/SpatializerHelper;->sRoutingDevices:Ljava/util/ArrayList;

    .line 369
    sget-object v0, Lcom/android/server/audio/SpatializerHelper;->sRoutingDevices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    .line 370
    const-string/jumbo v0, "onRoutingUpdated: no device, no Spatial Audio"

    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->logloge(Ljava/lang/String;)Ljava/lang/String;

    .line 371
    invoke-direct {p0, v1}, Lcom/android/server/audio/SpatializerHelper;->setDispatchAvailableState(Z)V
    :try_end_20
    .catchall {:try_start_1 .. :try_end_20} :catchall_22

    .line 373
    monitor-exit p0

    return-void

    .line 354
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_22
    move-exception v0

    goto/16 :goto_135

    .line 375
    :cond_25
    :try_start_25
    sget-object v0, Lcom/android/server/audio/SpatializerHelper;->sRoutingDevices:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioDeviceAttributes;

    .line 378
    .local v0, "currentDevice":Landroid/media/AudioDeviceAttributes;
    invoke-virtual {v0}, Landroid/media/AudioDeviceAttributes;->getInternalType()I

    move-result v2

    invoke-static {v2}, Landroid/media/AudioSystem;->isBluetoothDevice(I)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 379
    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->addWirelessDeviceIfNew(Landroid/media/AudioDeviceAttributes;)V

    .line 383
    :cond_3a
    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->evaluateState(Landroid/media/AudioDeviceAttributes;)Landroid/util/Pair;

    move-result-object v2

    .line 385
    .local v2, "enabledAvailable":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;"
    const/4 v3, 0x0

    .line 386
    .local v3, "able":Z
    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_75

    .line 388
    sget-object v4, Lcom/android/server/audio/SpatializerHelper;->DEFAULT_ATTRIBUTES:Landroid/media/AudioAttributes;

    sget-object v5, Lcom/android/server/audio/SpatializerHelper;->DEFAULT_FORMAT:Landroid/media/AudioFormat;

    sget-object v6, Lcom/android/server/audio/SpatializerHelper;->sRoutingDevices:Ljava/util/ArrayList;

    invoke-direct {p0, v4, v5, v6}, Lcom/android/server/audio/SpatializerHelper;->canBeSpatializedOnDevice(Landroid/media/AudioAttributes;Landroid/media/AudioFormat;Ljava/util/ArrayList;)Z

    move-result v4

    move v3, v4

    .line 389
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onRoutingUpdated: can spatialize media 5.1:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, " on device:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 391
    invoke-direct {p0, v3}, Lcom/android/server/audio/SpatializerHelper;->setDispatchAvailableState(Z)V

    goto :goto_92

    .line 393
    :cond_75
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onRoutingUpdated: device:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " not available for Spatial Audio"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 395
    invoke-direct {p0, v1}, Lcom/android/server/audio/SpatializerHelper;->setDispatchAvailableState(Z)V

    .line 398
    :goto_92
    iget-boolean v4, p0, Lcom/android/server/audio/SpatializerHelper;->mFeatureEnabled:Z

    const/4 v5, 0x1

    if-eqz v4, :cond_a5

    if-eqz v3, :cond_a5

    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_a5

    move v4, v5

    goto :goto_a6

    :cond_a5
    move v4, v1

    :goto_a6
    nop

    .line 399
    .local v4, "enabled":Z
    if-eqz v4, :cond_be

    .line 400
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Enabling Spatial Audio since enabled for media device:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    goto :goto_d2

    .line 403
    :cond_be
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Disabling Spatial Audio since disabled for media device:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 406
    :goto_d2
    iget-object v6, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    if-eqz v6, :cond_11e

    .line 407
    if-eqz v4, :cond_da

    move v1, v5

    goto :goto_db

    .line 408
    :cond_da
    nop

    :goto_db
    nop

    .line 409
    .local v1, "level":B
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Setting spatialization level to: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V
    :try_end_f0
    .catchall {:try_start_25 .. :try_end_f0} :catchall_22

    .line 411
    :try_start_f0
    iget-object v6, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v6, v1}, Landroid/media/ISpatializer;->setLevel(B)V

    .line 413
    if-eqz v4, :cond_10f

    invoke-virtual {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->isHeadTrackerEnabled(Landroid/media/AudioDeviceAttributes;)Z

    move-result v6

    if-eqz v6, :cond_10f

    .line 414
    const-string/jumbo v6, "setSpatialAudioState: true"

    invoke-static {v6}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 415
    iget-object v6, p0, Lcom/android/server/audio/SpatializerHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->getSensorAddress(Landroid/media/AudioDeviceAttributes;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7, v5}, Lcom/android/server/audio/AudioService;->setSpatialAudioState(Ljava/lang/String;Z)V
    :try_end_10c
    .catch Landroid/os/RemoteException; {:try_start_f0 .. :try_end_10c} :catch_10d
    .catchall {:try_start_f0 .. :try_end_10c} :catchall_22

    goto :goto_10f

    .line 417
    :catch_10d
    move-exception v5

    goto :goto_110

    .line 422
    :cond_10f
    :goto_10f
    goto :goto_11e

    .line 417
    :goto_110
    nop

    .line 418
    .local v5, "e":Landroid/os/RemoteException;
    :try_start_111
    const-string v6, "AS.SpatializerHelper"

    const-string/jumbo v7, "onRoutingUpdated() Can\'t set spatializer level"

    invoke-static {v6, v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 420
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->postReset()V
    :try_end_11c
    .catchall {:try_start_111 .. :try_end_11c} :catchall_22

    .line 421
    monitor-exit p0

    return-void

    .line 425
    .end local v1    # "level":B
    .end local v5    # "e":Landroid/os/RemoteException;
    :cond_11e
    :goto_11e
    :try_start_11e
    const-string/jumbo v1, "onRoutingUpdated"

    invoke-direct {p0, v4, v1}, Lcom/android/server/audio/SpatializerHelper;->setDispatchFeatureEnabledState(ZLjava/lang/String;)V

    .line 427
    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingMode:I

    const/4 v5, -0x2

    if-eq v1, v5, :cond_131

    iget v1, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingMode:I

    const/4 v5, -0x1

    if-eq v1, v5, :cond_131

    .line 429
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->postInitSensors()V
    :try_end_131
    .catchall {:try_start_11e .. :try_end_131} :catchall_22

    .line 431
    :cond_131
    monitor-exit p0

    return-void

    .line 358
    .end local v0    # "currentDevice":Landroid/media/AudioDeviceAttributes;
    .end local v2    # "enabledAvailable":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Boolean;Ljava/lang/Boolean;>;"
    .end local v3    # "able":Z
    .end local v4    # "enabled":Z
    :pswitch_133
    monitor-exit p0

    return-void

    .line 354
    :goto_135
    monitor-exit p0

    throw v0

    nop

    :pswitch_data_138
    .packed-switch 0x0
        :pswitch_133
        :pswitch_133
    .end packed-switch
.end method

.method declared-synchronized recenterHeadTracker()V
    .registers 4

    monitor-enter p0

    .line 1167
    :try_start_1
    const-string/jumbo v0, "recenterHeadTracker"

    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->checkSpatializerForHeadTracking(Ljava/lang/String;)Z

    move-result v0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_12

    if-nez v0, :cond_c

    .line 1168
    monitor-exit p0

    return-void

    .line 1171
    :cond_c
    :try_start_c
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v0}, Landroid/media/ISpatializer;->recenterHeadTracker()V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_11} :catch_14
    .catchall {:try_start_c .. :try_end_11} :catchall_12

    .line 1174
    goto :goto_1d

    .line 1166
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :catchall_12
    move-exception v0

    goto :goto_1f

    .line 1172
    :catch_14
    move-exception v0

    nop

    .line 1173
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_16
    const-string v1, "AS.SpatializerHelper"

    const-string v2, "Error calling recenterHeadTracker"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1d
    .catchall {:try_start_16 .. :try_end_1d} :catchall_12

    .line 1175
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1d
    monitor-exit p0

    return-void

    .line 1166
    :goto_1f
    monitor-exit p0

    throw v0
.end method

.method declared-synchronized refreshDevice(Landroid/media/AudioDeviceAttributes;Z)V
    .registers 5
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "initState"    # Z

    monitor-enter p0

    .line 775
    :try_start_1
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->findSACompatibleDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Lcom/android/server/audio/AdiDeviceState;

    move-result-object v0

    .line 776
    .local v0, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->isAvailableForAdiDeviceState(Lcom/android/server/audio/AdiDeviceState;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 777
    invoke-virtual {v0}, Lcom/android/server/audio/AdiDeviceState;->isSAEnabled()Z

    move-result v1

    invoke-direct {p0, p1, v1, p2}, Lcom/android/server/audio/SpatializerHelper;->addCompatibleAudioDevice(Landroid/media/AudioDeviceAttributes;ZZ)V

    .line 778
    invoke-virtual {v0}, Lcom/android/server/audio/AdiDeviceState;->isHeadTrackerEnabled()Z

    move-result v1

    invoke-virtual {p0, v1, p1}, Lcom/android/server/audio/SpatializerHelper;->setHeadTrackerEnabled(ZLandroid/media/AudioDeviceAttributes;)V

    goto :goto_1f

    .line 774
    .end local v0    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    .end local p2    # "initState":Z
    :catchall_1a
    move-exception p1

    goto :goto_21

    .line 780
    .restart local v0    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .restart local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    .restart local p2    # "initState":Z
    :cond_1c
    invoke-virtual {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->removeCompatibleAudioDevice(Landroid/media/AudioDeviceAttributes;)V
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_1a

    .line 782
    :goto_1f
    monitor-exit p0

    return-void

    .line 774
    .end local v0    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    .end local p2    # "initState":Z
    :goto_21
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized registerHeadToSoundstagePoseCallback(Landroid/media/ISpatializerHeadToSoundStagePoseCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/media/ISpatializerHeadToSoundStagePoseCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1378
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadPoseCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 1379
    monitor-exit p0

    return-void

    .line 1377
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "callback":Landroid/media/ISpatializerHeadToSoundStagePoseCallback;
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized registerHeadTrackerAvailableCallback(Landroid/media/ISpatializerHeadTrackerAvailableCallback;Z)V
    .registers 4
    .param p1, "cb"    # Landroid/media/ISpatializerHeadTrackerAvailableCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "register"    # Z

    monitor-enter p0

    .line 1133
    if-eqz p2, :cond_b

    .line 1134
    :try_start_3
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    goto :goto_10

    .line 1132
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "cb":Landroid/media/ISpatializerHeadTrackerAvailableCallback;
    .end local p2    # "register":Z
    :catchall_9
    move-exception p1

    goto :goto_12

    .line 1136
    .restart local p1    # "cb":Landroid/media/ISpatializerHeadTrackerAvailableCallback;
    .restart local p2    # "register":Z
    :cond_b
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_9

    .line 1138
    :goto_10
    monitor-exit p0

    return-void

    .line 1132
    .end local p1    # "cb":Landroid/media/ISpatializerHeadTrackerAvailableCallback;
    .end local p2    # "register":Z
    :goto_12
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized registerHeadTrackingModeCallback(Landroid/media/ISpatializerHeadTrackingModeCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/media/ISpatializerHeadTrackingModeCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1120
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackingModeCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 1121
    monitor-exit p0

    return-void

    .line 1119
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "callback":Landroid/media/ISpatializerHeadTrackingModeCallback;
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized registerSpatializerOutputCallback(Landroid/media/ISpatializerOutputCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/media/ISpatializerOutputCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1483
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mOutputCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 1484
    monitor-exit p0

    return-void

    .line 1482
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "callback":Landroid/media/ISpatializerOutputCallback;
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized registerStateCallback(Landroid/media/ISpatializerCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/media/ISpatializerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 898
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mStateCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 899
    monitor-exit p0

    return-void

    .line 897
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "callback":Landroid/media/ISpatializerCallback;
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized removeCompatibleAudioDevice(Landroid/media/AudioDeviceAttributes;)V
    .registers 4
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 630
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "removeCompatibleAudioDevice: dev="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 632
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->findSACompatibleDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Lcom/android/server/audio/AdiDeviceState;

    move-result-object v0

    .line 633
    .local v0, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    if-eqz v0, :cond_37

    invoke-virtual {v0}, Lcom/android/server/audio/AdiDeviceState;->isSAEnabled()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 634
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/audio/AdiDeviceState;->setSAEnabled(Z)V

    .line 635
    invoke-virtual {p0}, Lcom/android/server/audio/SpatializerHelper;->onRoutingUpdated()V

    .line 636
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioDeviceBroker;->postPersistAudioDeviceSettings()V

    .line 637
    const-string/jumbo v1, "removeCompatibleAudioDevice"

    invoke-static {v0, v1}, Lcom/android/server/audio/SpatializerHelper;->logDeviceState(Lcom/android/server/audio/AdiDeviceState;Ljava/lang/String;)V
    :try_end_34
    .catchall {:try_start_1 .. :try_end_34} :catchall_35

    goto :goto_37

    .line 629
    .end local v0    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :catchall_35
    move-exception p1

    goto :goto_39

    .line 639
    .restart local v0    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .restart local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :cond_37
    :goto_37
    monitor-exit p0

    return-void

    .line 629
    .end local v0    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :goto_39
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized reset(Z)V
    .registers 4
    .param p1, "featureEnabled"    # Z

    monitor-enter p0

    .line 335
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Resetting featureEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 336
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->releaseSpat()V

    .line 337
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    .line 338
    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatLevel:I

    .line 339
    const/4 v0, -0x2

    iput v0, p0, Lcom/android/server/audio/SpatializerHelper;->mActualHeadTrackingMode:I

    .line 340
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->init(Z)V

    .line 341
    invoke-virtual {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->setSpatializerEnabledInt(Z)V
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_29

    .line 342
    monitor-exit p0

    return-void

    .line 334
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "featureEnabled":Z
    :catchall_29
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method resetSpatialAudioState()V
    .registers 2

    .line 1853
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatialAudioState:Z

    .line 1854
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceAddress:Ljava/lang/String;

    .line 1855
    iput-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSensorAddress:Ljava/lang/String;

    .line 1856
    return-void
.end method

.method declared-synchronized setDesiredHeadTrackingMode(I)V
    .registers 5
    .param p1, "mode"    # I

    monitor-enter p0

    .line 1200
    :try_start_1
    const-string/jumbo v0, "setDesiredHeadTrackingMode"

    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->checkSpatializerForHeadTracking(Ljava/lang/String;)Z

    move-result v0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_12

    if-nez v0, :cond_c

    .line 1201
    monitor-exit p0

    return-void

    .line 1203
    :cond_c
    const/4 v0, -0x1

    if-eq p1, v0, :cond_14

    .line 1204
    :try_start_f
    iput p1, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingModeWhenEnabled:I
    :try_end_11
    .catchall {:try_start_f .. :try_end_11} :catchall_12

    goto :goto_14

    .line 1199
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "mode":I
    :catchall_12
    move-exception p1

    goto :goto_54

    .line 1207
    .restart local p1    # "mode":I
    :cond_14
    :goto_14
    :try_start_14
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingMode:I

    if-eq v0, p1, :cond_20

    .line 1208
    iput p1, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingMode:I

    .line 1209
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->dispatchDesiredHeadTrackingMode(I)V

    goto :goto_20

    .line 1214
    :catch_1e
    move-exception v0

    goto :goto_4a

    .line 1211
    :cond_20
    :goto_20
    const-string v0, "AS.SpatializerHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setDesiredHeadTrackingMode("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1212
    invoke-static {p1}, Landroid/media/Spatializer;->headtrackingModeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1211
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1213
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-static {p1}, Lcom/android/server/audio/SpatializerHelper;->spatializerIntToHeadTrackingModeType(I)B

    move-result v1

    invoke-interface {v0, v1}, Landroid/media/ISpatializer;->setDesiredHeadTrackingMode(B)V
    :try_end_49
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_49} :catch_1e
    .catchall {:try_start_14 .. :try_end_49} :catchall_12

    .line 1216
    goto :goto_52

    .line 1214
    :goto_4a
    nop

    .line 1215
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_4b
    const-string v1, "AS.SpatializerHelper"

    const-string v2, "Error calling setDesiredHeadTrackingMode"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_52
    .catchall {:try_start_4b .. :try_end_52} :catchall_12

    .line 1217
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_52
    monitor-exit p0

    return-void

    .line 1199
    .end local p1    # "mode":I
    :goto_54
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setDisplayOrientation(F)V
    .registers 5
    .param p1, "displayOrientation"    # F

    monitor-enter p0

    .line 1178
    :try_start_1
    const-string/jumbo v0, "setDisplayOrientation"

    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->checkSpatializer(Ljava/lang/String;)Z

    move-result v0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_12

    if-nez v0, :cond_c

    .line 1179
    monitor-exit p0

    return-void

    .line 1182
    :cond_c
    :try_start_c
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v0, p1}, Landroid/media/ISpatializer;->setDisplayOrientation(F)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_11} :catch_14
    .catchall {:try_start_c .. :try_end_11} :catchall_12

    .line 1185
    goto :goto_1d

    .line 1177
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "displayOrientation":F
    :catchall_12
    move-exception p1

    goto :goto_1f

    .line 1183
    .restart local p1    # "displayOrientation":F
    :catch_14
    move-exception v0

    nop

    .line 1184
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_16
    const-string v1, "AS.SpatializerHelper"

    const-string v2, "Error calling setDisplayOrientation"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1d
    .catchall {:try_start_16 .. :try_end_1d} :catchall_12

    .line 1186
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1d
    monitor-exit p0

    return-void

    .line 1177
    .end local p1    # "displayOrientation":F
    :goto_1f
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setEffectParameter(I[B)V
    .registers 7
    .param p1, "key"    # I
    .param p2, "value"    # [B
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1402
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    packed-switch v0, :pswitch_data_6e

    :pswitch_6
    goto :goto_30

    .line 1411
    :pswitch_7
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    if-nez v0, :cond_30

    .line 1412
    const-string v0, "AS.SpatializerHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setParameter("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "): null spatializer in state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c
    .catchall {:try_start_1 .. :try_end_2c} :catchall_2e

    .line 1413
    monitor-exit p0

    return-void

    .line 1401
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "key":I
    .end local p2    # "value":[B
    :catchall_2e
    move-exception p1

    goto :goto_6c

    .line 1419
    .restart local p1    # "key":I
    .restart local p2    # "value":[B
    :cond_30
    :goto_30
    :try_start_30
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v0, p1, p2}, Landroid/media/ISpatializer;->setParameter(I[B)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_30 .. :try_end_35} :catch_36
    .catchall {:try_start_30 .. :try_end_35} :catchall_2e

    .line 1422
    goto :goto_4e

    .line 1420
    :catch_36
    move-exception v0

    nop

    .line 1421
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_38
    const-string v1, "AS.SpatializerHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error in setParameter for key:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4e
    .catchall {:try_start_38 .. :try_end_4e} :catchall_2e

    .line 1423
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_4e
    monitor-exit p0

    return-void

    .line 1405
    :pswitch_50
    :try_start_50
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t set parameter key:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " without a spatializer"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6c
    .catchall {:try_start_50 .. :try_end_6c} :catchall_2e

    .line 1401
    .end local p1    # "key":I
    .end local p2    # "value":[B
    :goto_6c
    monitor-exit p0

    throw p1

    :pswitch_data_6e
    .packed-switch 0x0
        :pswitch_50
        :pswitch_50
        :pswitch_6
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
    .end packed-switch
.end method

.method declared-synchronized setFeatureEnabled(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    monitor-enter p0

    .line 839
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setFeatureEnabled("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ") was featureEnabled:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/audio/SpatializerHelper;->mFeatureEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/audio/SpatializerHelper;->loglogi(Ljava/lang/String;)V

    .line 840
    iget-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mFeatureEnabled:Z
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_3a

    if-ne v0, p1, :cond_26

    .line 841
    monitor-exit p0

    return-void

    .line 843
    :cond_26
    :try_start_26
    iput-boolean p1, p0, Lcom/android/server/audio/SpatializerHelper;->mFeatureEnabled:Z

    .line 844
    iget-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mFeatureEnabled:Z

    if-eqz v0, :cond_47

    .line 845
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3c

    .line 846
    const-string v0, "AS.SpatializerHelper"

    const-string v1, "Can\'t enabled Spatial Audio, unsupported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catchall {:try_start_26 .. :try_end_38} :catchall_3a

    .line 847
    monitor-exit p0

    return-void

    .line 838
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "enabled":Z
    :catchall_3a
    move-exception p1

    goto :goto_4d

    .line 849
    .restart local p1    # "enabled":Z
    :cond_3c
    :try_start_3c
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    if-nez v0, :cond_43

    .line 850
    invoke-virtual {p0, v1}, Lcom/android/server/audio/SpatializerHelper;->init(Z)V

    .line 852
    :cond_43
    invoke-virtual {p0, v1}, Lcom/android/server/audio/SpatializerHelper;->setSpatializerEnabledInt(Z)V

    goto :goto_4b

    .line 854
    :cond_47
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->setSpatializerEnabledInt(Z)V
    :try_end_4b
    .catchall {:try_start_3c .. :try_end_4b} :catchall_3a

    .line 856
    :goto_4b
    monitor-exit p0

    return-void

    .line 838
    .end local p1    # "enabled":Z
    :goto_4d
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setFoldState(Z)V
    .registers 5
    .param p1, "folded"    # Z

    monitor-enter p0

    .line 1189
    :try_start_1
    const-string/jumbo v0, "setFoldState"

    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->checkSpatializer(Ljava/lang/String;)Z

    move-result v0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_12

    if-nez v0, :cond_c

    .line 1190
    monitor-exit p0

    return-void

    .line 1193
    :cond_c
    :try_start_c
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v0, p1}, Landroid/media/ISpatializer;->setFoldState(Z)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_11} :catch_14
    .catchall {:try_start_c .. :try_end_11} :catchall_12

    .line 1196
    goto :goto_1d

    .line 1188
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "folded":Z
    :catchall_12
    move-exception p1

    goto :goto_1f

    .line 1194
    .restart local p1    # "folded":Z
    :catch_14
    move-exception v0

    nop

    .line 1195
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_16
    const-string v1, "AS.SpatializerHelper"

    const-string v2, "Error calling setFoldState"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1d
    .catchall {:try_start_16 .. :try_end_1d} :catchall_12

    .line 1197
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1d
    monitor-exit p0

    return-void

    .line 1188
    .end local p1    # "folded":Z
    :goto_1f
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setGlobalTransform([F)V
    .registers 5
    .param p1, "transform"    # [F
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1153
    :try_start_1
    array-length v0, p1

    const/4 v1, 0x6

    if-ne v0, v1, :cond_23

    .line 1156
    const-string/jumbo v0, "setGlobalTransform"

    invoke-direct {p0, v0}, Lcom/android/server/audio/SpatializerHelper;->checkSpatializerForHeadTracking(Ljava/lang/String;)Z

    move-result v0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_16

    if-nez v0, :cond_10

    .line 1157
    monitor-exit p0

    return-void

    .line 1160
    :cond_10
    :try_start_10
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mSpat:Landroid/media/ISpatializer;

    invoke-interface {v0, p1}, Landroid/media/ISpatializer;->setGlobalTransform([F)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_16

    .line 1163
    goto :goto_21

    .line 1152
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "transform":[F
    :catchall_16
    move-exception p1

    goto :goto_3c

    .line 1161
    .restart local p1    # "transform":[F
    :catch_18
    move-exception v0

    nop

    .line 1162
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_1a
    const-string v1, "AS.SpatializerHelper"

    const-string v2, "Error calling setGlobalTransform"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_21
    .catchall {:try_start_1a .. :try_end_21} :catchall_16

    .line 1164
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_21
    monitor-exit p0

    return-void

    .line 1154
    :cond_23
    :try_start_23
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "invalid array size"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3c
    .catchall {:try_start_23 .. :try_end_3c} :catchall_16

    .line 1152
    .end local p1    # "transform":[F
    :goto_3c
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setHasHeadTracker(Landroid/media/AudioDeviceAttributes;)Z
    .registers 7
    .param p1, "ada"    # Landroid/media/AudioDeviceAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1271
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    const/4 v1, 0x0

    if-nez v0, :cond_21

    .line 1272
    const-string v0, "AS.SpatializerHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "no headtracking support, setHasHeadTracker always false for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    .line 1273
    monitor-exit p0

    return v1

    .line 1270
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :catchall_1f
    move-exception p1

    goto :goto_76

    .line 1275
    .restart local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :cond_21
    :try_start_21
    invoke-direct {p0, p1}, Lcom/android/server/audio/SpatializerHelper;->findSACompatibleDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Lcom/android/server/audio/AdiDeviceState;

    move-result-object v0

    .line 1276
    .local v0, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    if-eqz v0, :cond_5d

    .line 1277
    invoke-virtual {v0}, Lcom/android/server/audio/AdiDeviceState;->hasHeadTracker()Z

    move-result v1

    if-nez v1, :cond_3c

    .line 1278
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/audio/AdiDeviceState;->setHasHeadTracker(Z)V

    .line 1279
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioDeviceBroker;->postPersistAudioDeviceSettings()V

    .line 1280
    const-string/jumbo v1, "setHasHeadTracker"

    invoke-static {v0, v1}, Lcom/android/server/audio/SpatializerHelper;->logDeviceState(Lcom/android/server/audio/AdiDeviceState;Ljava/lang/String;)V

    .line 1282
    :cond_3c
    const-string v1, "AS.SpatializerHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setHasHeadTracker, isHeadTrackerEnabled:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1283
    invoke-virtual {v0}, Lcom/android/server/audio/AdiDeviceState;->isHeadTrackerEnabled()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1282
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1284
    invoke-virtual {v0}, Lcom/android/server/audio/AdiDeviceState;->isHeadTrackerEnabled()Z

    move-result v1
    :try_end_5b
    .catchall {:try_start_21 .. :try_end_5b} :catchall_1f

    monitor-exit p0

    return v1

    .line 1286
    :cond_5d
    :try_start_5d
    const-string v2, "AS.SpatializerHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "setHasHeadTracker: device not found for:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_74
    .catchall {:try_start_5d .. :try_end_74} :catchall_1f

    .line 1287
    monitor-exit p0

    return v1

    .line 1270
    .end local v0    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .end local p1    # "ada":Landroid/media/AudioDeviceAttributes;
    :goto_76
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setHeadTrackerEnabled(ZLandroid/media/AudioDeviceAttributes;)V
    .registers 7
    .param p1, "enabled"    # Z
    .param p2, "ada"    # Landroid/media/AudioDeviceAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1220
    :try_start_1
    iget-boolean v0, p0, Lcom/android/server/audio/SpatializerHelper;->mIsHeadTrackingSupported:Z

    if-nez v0, :cond_28

    .line 1221
    const-string v0, "AS.SpatializerHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "no headtracking support, ignoring setHeadTrackerEnabled to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_28

    .line 1219
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "enabled":Z
    .end local p2    # "ada":Landroid/media/AudioDeviceAttributes;
    :catchall_25
    move-exception p1

    goto/16 :goto_d8

    .line 1224
    .restart local p1    # "enabled":Z
    .restart local p2    # "ada":Landroid/media/AudioDeviceAttributes;
    :cond_28
    :goto_28
    invoke-direct {p0, p2}, Lcom/android/server/audio/SpatializerHelper;->findSACompatibleDeviceStateForAudioDeviceAttributes(Landroid/media/AudioDeviceAttributes;)Lcom/android/server/audio/AdiDeviceState;

    move-result-object v0
    :try_end_2c
    .catchall {:try_start_1 .. :try_end_2c} :catchall_25

    .line 1225
    .local v0, "deviceState":Lcom/android/server/audio/AdiDeviceState;
    if-nez v0, :cond_30

    monitor-exit p0

    return-void

    .line 1226
    .restart local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :cond_30
    :try_start_30
    invoke-virtual {v0}, Lcom/android/server/audio/AdiDeviceState;->hasHeadTracker()Z

    move-result v1

    if-nez v1, :cond_5b

    .line 1227
    const-string v1, "AS.SpatializerHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Called setHeadTrackerEnabled enabled:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " device:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " on a device without headtracker"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_59
    .catchall {:try_start_30 .. :try_end_59} :catchall_25

    .line 1229
    monitor-exit p0

    return-void

    .line 1231
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :cond_5b
    :try_start_5b
    const-string v1, "AS.SpatializerHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setHeadTrackerEnabled enabled:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " device:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1232
    invoke-virtual {v0, p1}, Lcom/android/server/audio/AdiDeviceState;->setHeadTrackerEnabled(Z)V

    .line 1233
    iget-object v1, p0, Lcom/android/server/audio/SpatializerHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioDeviceBroker;->postPersistAudioDeviceSettings()V

    .line 1234
    const-string/jumbo v1, "setHeadTrackerEnabled"

    invoke-static {v0, v1}, Lcom/android/server/audio/SpatializerHelper;->logDeviceState(Lcom/android/server/audio/AdiDeviceState;Ljava/lang/String;)V

    .line 1237
    sget-object v1, Lcom/android/server/audio/SpatializerHelper;->sRoutingDevices:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_98

    .line 1238
    const-string/jumbo v1, "setHeadTrackerEnabled: no device, bailing"

    invoke-static {v1}, Lcom/android/server/audio/SpatializerHelper;->logloge(Ljava/lang/String;)Ljava/lang/String;
    :try_end_96
    .catchall {:try_start_5b .. :try_end_96} :catchall_25

    .line 1239
    monitor-exit p0

    return-void

    .line 1241
    :cond_98
    :try_start_98
    sget-object v1, Lcom/android/server/audio/SpatializerHelper;->sRoutingDevices:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioDeviceAttributes;

    .line 1242
    .local v1, "currentDevice":Landroid/media/AudioDeviceAttributes;
    invoke-virtual {v1}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v2

    invoke-virtual {p2}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v3

    if-ne v2, v3, :cond_d6

    .line 1243
    invoke-virtual {v1}, Landroid/media/AudioDeviceAttributes;->getAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Landroid/media/AudioDeviceAttributes;->getAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d6

    .line 1244
    if-eqz p1, :cond_be

    iget v2, p0, Lcom/android/server/audio/SpatializerHelper;->mDesiredHeadTrackingModeWhenEnabled:I

    goto :goto_bf

    .line 1245
    :cond_be
    const/4 v2, -0x1

    .line 1244
    :goto_bf
    invoke-virtual {p0, v2}, Lcom/android/server/audio/SpatializerHelper;->setDesiredHeadTrackingMode(I)V

    .line 1247
    iget-object v2, p0, Lcom/android/server/audio/SpatializerHelper;->mAudioService:Lcom/android/server/audio/AudioService;

    invoke-direct {p0, v1}, Lcom/android/server/audio/SpatializerHelper;->getSensorAddress(Landroid/media/AudioDeviceAttributes;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Lcom/android/server/audio/AudioService;->setSpatialAudioState(Ljava/lang/String;Z)V

    .line 1248
    iput-boolean p1, p0, Lcom/android/server/audio/SpatializerHelper;->mSpatialAudioState:Z

    .line 1250
    if-eqz p1, :cond_d6

    iget-boolean v2, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackerAvailable:Z

    if-nez v2, :cond_d6

    .line 1251
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->postInitSensors()V
    :try_end_d6
    .catchall {:try_start_98 .. :try_end_d6} :catchall_25

    .line 1254
    :cond_d6
    monitor-exit p0

    return-void

    .line 1219
    .end local v0    # "deviceState":Lcom/android/server/audio/AdiDeviceState;
    .end local v1    # "currentDevice":Landroid/media/AudioDeviceAttributes;
    .end local p1    # "enabled":Z
    .end local p2    # "ada":Landroid/media/AudioDeviceAttributes;
    :goto_d8
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setSpatializerEnabledInt(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    monitor-enter p0

    .line 859
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/SpatializerHelper;->mState:I

    packed-switch v0, :pswitch_data_38

    :pswitch_6
    goto :goto_2b

    .line 881
    :pswitch_7
    if-nez p1, :cond_2b

    .line 882
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->releaseSpat()V

    .line 883
    const-string/jumbo v0, "setSpatializerEnabledInt"

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lcom/android/server/audio/SpatializerHelper;->setDispatchFeatureEnabledState(ZLjava/lang/String;)V

    goto :goto_2b

    .line 858
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "enabled":Z
    :catchall_14
    move-exception p1

    goto :goto_35

    .line 872
    .restart local p1    # "enabled":Z
    :pswitch_16
    if-eqz p1, :cond_2b

    .line 873
    invoke-direct {p0}, Lcom/android/server/audio/SpatializerHelper;->createSpat()V

    .line 874
    invoke-virtual {p0}, Lcom/android/server/audio/SpatializerHelper;->onRoutingUpdated()V

    goto :goto_2b

    .line 866
    :pswitch_1f
    if-eqz p1, :cond_2b

    .line 867
    const-string v0, "AS.SpatializerHelper"

    const-string v1, "Can\'t enable when unsupported"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_14

    goto :goto_2b

    .line 861
    :pswitch_29
    if-nez p1, :cond_2d

    .line 887
    :cond_2b
    :goto_2b
    monitor-exit p0

    return-void

    .line 862
    .restart local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    :cond_2d
    :try_start_2d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Can\'t enable when uninitialized"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_35
    .catchall {:try_start_2d .. :try_end_35} :catchall_14

    .line 858
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "enabled":Z
    :goto_35
    monitor-exit p0

    throw p1

    nop

    :pswitch_data_38
    .packed-switch 0x0
        :pswitch_29
        :pswitch_1f
        :pswitch_6
        :pswitch_16
        :pswitch_7
        :pswitch_7
        :pswitch_16
    .end packed-switch
.end method

.method declared-synchronized unregisterHeadToSoundstagePoseCallback(Landroid/media/ISpatializerHeadToSoundStagePoseCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/media/ISpatializerHeadToSoundStagePoseCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1383
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadPoseCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 1384
    monitor-exit p0

    return-void

    .line 1382
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "callback":Landroid/media/ISpatializerHeadToSoundStagePoseCallback;
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized unregisterHeadTrackingModeCallback(Landroid/media/ISpatializerHeadTrackingModeCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/media/ISpatializerHeadTrackingModeCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1125
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mHeadTrackingModeCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 1126
    monitor-exit p0

    return-void

    .line 1124
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "callback":Landroid/media/ISpatializerHeadTrackingModeCallback;
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized unregisterSpatializerOutputCallback(Landroid/media/ISpatializerOutputCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/media/ISpatializerOutputCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 1488
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mOutputCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 1489
    monitor-exit p0

    return-void

    .line 1487
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "callback":Landroid/media/ISpatializerOutputCallback;
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized unregisterStateCallback(Landroid/media/ISpatializerCallback;)V
    .registers 3
    .param p1, "callback"    # Landroid/media/ISpatializerCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    monitor-enter p0

    .line 903
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/SpatializerHelper;->mStateCallbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 904
    monitor-exit p0

    return-void

    .line 902
    .end local p0    # "this":Lcom/android/server/audio/SpatializerHelper;
    .end local p1    # "callback":Landroid/media/ISpatializerCallback;
    :catchall_8
    move-exception p1

    monitor-exit p0

    throw p1
.end method
