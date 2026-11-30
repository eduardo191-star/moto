.class public Lcom/mediatek/server/audio/AudioDeviceInventoryExt;
.super Ljava/lang/Object;
.source "AudioDeviceInventoryExt.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AS.AudioDeviceInventoryExt"

.field private static mApmConnectedDevices:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mCheckSendBecomingNoisyIntentIntMethod:Ljava/lang/reflect/Method;

.field private static mDeviceBroker:Ljava/lang/Object;

.field private static mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

.field private static mDeviceInventory:Lcom/android/server/audio/AudioDeviceInventory;

.field private static mDevicesLock:Ljava/lang/Object;

.field private static mDevicesLockField:Ljava/lang/reflect/Field;

.field private static mGetA2dpCodecMethod:Ljava/lang/reflect/Method;

.field private static mPostAccessoryPlugMediaUnmuteMethod:Ljava/lang/reflect/Method;

.field private static mPostApplyVolumeOnDeviceMethod:Ljava/lang/reflect/Method;

.field private static mPostBluetoothA2dpDeviceConfigChangeMethod:Ljava/lang/reflect/Method;

.field private static mPostSetVolumeIndexOnDeviceMethod:Ljava/lang/reflect/Method;

.field private static mSetBluetoothA2dpOnIntMethod:Ljava/lang/reflect/Method;


# instance fields
.field mAudioSystem:Lcom/android/server/audio/AudioSystemAdapter;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 78
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mDeviceBroker:Ljava/lang/Object;

    .line 79
    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mDevicesLockField:Ljava/lang/reflect/Field;

    .line 80
    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mDevicesLock:Ljava/lang/Object;

    .line 81
    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mCheckSendBecomingNoisyIntentIntMethod:Ljava/lang/reflect/Method;

    .line 83
    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mPostAccessoryPlugMediaUnmuteMethod:Ljava/lang/reflect/Method;

    .line 84
    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mSetBluetoothA2dpOnIntMethod:Ljava/lang/reflect/Method;

    .line 85
    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mPostApplyVolumeOnDeviceMethod:Ljava/lang/reflect/Method;

    .line 86
    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mPostSetVolumeIndexOnDeviceMethod:Ljava/lang/reflect/Method;

    .line 87
    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mGetA2dpCodecMethod:Ljava/lang/reflect/Method;

    .line 88
    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mPostBluetoothA2dpDeviceConfigChangeMethod:Ljava/lang/reflect/Method;

    .line 89
    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 93
    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mApmConnectedDevices:Landroid/util/ArrayMap;

    return-void
.end method

.method constructor <init>(Lcom/android/server/audio/AudioService;Lcom/android/server/audio/AudioSystemAdapter;Ljava/lang/Object;Lcom/mediatek/server/audio/AudioDeviceBrokerExt;Lcom/android/server/audio/AudioDeviceInventory;)V
    .registers 13
    .param p1, "service"    # Lcom/android/server/audio/AudioService;
    .param p2, "audioSystem"    # Lcom/android/server/audio/AudioSystemAdapter;
    .param p3, "deviceBroker"    # Ljava/lang/Object;
    .param p4, "deviceBrokerExt"    # Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .param p5, "deviceInventory"    # Lcom/android/server/audio/AudioDeviceInventory;

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mAudioSystem:Lcom/android/server/audio/AudioSystemAdapter;

    .line 100
    sput-object p3, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mDeviceBroker:Ljava/lang/Object;

    .line 101
    iput-object p2, p0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mAudioSystem:Lcom/android/server/audio/AudioSystemAdapter;

    .line 102
    sput-object p5, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mDeviceInventory:Lcom/android/server/audio/AudioDeviceInventory;

    .line 103
    sput-object p4, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 104
    sget-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mDeviceInventory:Lcom/android/server/audio/AudioDeviceInventory;

    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const-string v3, "checkSendBecomingNoisyIntentInt"

    invoke-static {v0, v3, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mCheckSendBecomingNoisyIntentIntMethod:Ljava/lang/reflect/Method;

    .line 113
    new-array v0, v5, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v4

    const-string v2, "postAccessoryPlugMediaUnmute"

    invoke-static {p3, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mPostAccessoryPlugMediaUnmuteMethod:Ljava/lang/reflect/Method;

    .line 116
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v4

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v5

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v6

    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v1

    const-string v2, "postSetVolumeIndexOnDevice"

    invoke-static {p3, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mPostSetVolumeIndexOnDeviceMethod:Ljava/lang/reflect/Method;

    .line 122
    new-array v0, v1, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v4

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v5

    const-class v1, Ljava/lang/String;

    aput-object v1, v0, v6

    const-string v1, "postApplyVolumeOnDevice"

    invoke-static {p3, v1, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mPostApplyVolumeOnDeviceMethod:Ljava/lang/reflect/Method;

    .line 127
    const-string v0, "mDevicesLock"

    new-array v1, v4, [Ljava/lang/Class;

    invoke-static {p5, v0, v1}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mDevicesLock:Ljava/lang/Object;

    .line 131
    return-void
.end method

.method private checkSendBecomingNoisyIntentInt(III)I
    .registers 10
    .param p1, "device"    # I
    .param p2, "state"    # I
    .param p3, "musicDevice"    # I

    .line 140
    const/4 v0, 0x0

    .line 141
    .local v0, "delay":I
    sget-object v1, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mCheckSendBecomingNoisyIntentIntMethod:Ljava/lang/reflect/Method;

    sget-object v2, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mDeviceInventory:Lcom/android/server/audio/AudioDeviceInventory;

    .line 142
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 143
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v3

    .line 141
    invoke-static {v1, v2, v3}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 144
    return v0
.end method


# virtual methods
.method setBluetoothLeAudioDeviceConnectionState(Landroid/bluetooth/BluetoothDevice;IZI)I
    .registers 9
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "state"    # I
    .param p3, "suppressNoisyIntent"    # Z
    .param p4, "musicDevice"    # I

    .line 176
    const/4 v0, 0x0

    .line 177
    .local v0, "delay":I
    sget-object v1, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mDevicesLock:Ljava/lang/Object;

    monitor-enter v1

    .line 178
    if-nez p3, :cond_15

    .line 180
    const/4 v2, 0x2

    if-ne p2, v2, :cond_b

    const/4 v2, 0x1

    goto :goto_c

    :cond_b
    const/4 v2, 0x0

    .line 181
    .local v2, "intState":I
    :goto_c
    const/high16 v3, 0x20000000

    :try_start_e
    invoke-direct {p0, v3, v2, p4}, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->checkSendBecomingNoisyIntentInt(III)I

    move-result v3

    move v0, v3

    .line 183
    monitor-exit v1

    return v0

    .line 185
    .end local v2    # "intState":I
    :cond_15
    monitor-exit v1

    return v0

    .line 186
    :catchall_17
    move-exception v2

    monitor-exit v1
    :try_end_19
    .catchall {:try_start_e .. :try_end_19} :catchall_17

    throw v2
.end method

.method setPreferredDevicesForStrategySync(ILjava/util/List;)I
    .registers 12
    .param p1, "strategy"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/media/AudioDeviceAttributes;",
            ">;)I"
        }
    .end annotation

    .line 149
    .local p2, "devices":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioDeviceAttributes;>;"
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 151
    .local v0, "identity":J
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setPreferredDevicesForStrategySync, strategy: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " devices: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "AS.AudioDeviceInventoryExt"

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 154
    .local v5, "diff":J
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioDeviceInventoryExt;->mAudioSystem:Lcom/android/server/audio/AudioSystemAdapter;

    const/4 v7, 0x1

    invoke-virtual {v2, p1, v7, p2}, Lcom/android/server/audio/AudioSystemAdapter;->setDevicesRoleForStrategy(IILjava/util/List;)I

    move-result v2

    .line 156
    .local v2, "status":I
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 158
    if-nez v2, :cond_6e

    .line 159
    sget-boolean v7, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v7, :cond_90

    .line 160
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, ", APM made devices: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "preferred device in"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 162
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v5

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "ms"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 160
    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_90

    .line 165
    :cond_6e
    sget-boolean v7, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v7, :cond_90

    .line 166
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, ", APM fail to set devices: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 170
    :cond_90
    :goto_90
    return v2
.end method
