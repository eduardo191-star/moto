.class public Lcom/android/server/audio/BtHelper;
.super Ljava/lang/Object;
.source "BtHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/audio/BtHelper$MyLeAudioCallback;
    }
.end annotation


# static fields
.field private static final BT_HEARING_AID_GAIN_MIN:I = -0x80

.field private static final BT_LE_AUDIO_MAX_VOL:I = 0xff

.field private static final BT_LE_AUDIO_MIN_VOL:I = 0x0

.field private static final DEVICE_TYPE_CARKIT:Ljava/lang/String; = "Carkit"

.field private static final DEVICE_TYPE_HEADSET:Ljava/lang/String; = "Headset"

.field private static final DEVICE_TYPE_HEARING_AID:Ljava/lang/String; = "HearingAid"

.field private static final DEVICE_TYPE_SPEAKER:Ljava/lang/String; = "Speaker"

.field static final EVENT_DEVICE_CONFIG_CHANGE:I = 0x0

.field private static final SCO_MODE_MAX:I = 0x2

.field static final SCO_MODE_UNDEFINED:I = -0x1

.field static final SCO_MODE_VIRTUAL_CALL:I = 0x0

.field private static final SCO_MODE_VR:I = 0x2

.field private static final SCO_STATE_ACTIVATE_REQ:I = 0x1

.field private static final SCO_STATE_ACTIVE_EXTERNAL:I = 0x2

.field private static final SCO_STATE_ACTIVE_INTERNAL:I = 0x3

.field private static final SCO_STATE_DEACTIVATE_REQ:I = 0x4

.field private static final SCO_STATE_DEACTIVATING:I = 0x5

.field private static final SCO_STATE_INACTIVE:I = 0x0

.field private static final TAG:Ljava/lang/String; = "AS.BtHelper"


# instance fields
.field private mA2dp:Landroid/bluetooth/BluetoothA2dp;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mA2dpCodecConfig:Landroid/bluetooth/BluetoothCodecConfig;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mAvrcpAbsVolSupported:Z

.field private mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

.field private final mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private mHearingAid:Landroid/bluetooth/BluetoothHearingAid;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mHidHost:Landroid/bluetooth/BluetoothHidHost;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mIsCgon:Z

.field private mLeAudio:Landroid/bluetooth/BluetoothLeAudio;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mLeAudioBroadcastCodec:I

.field mLeAudioCallback:Lcom/android/server/audio/BtHelper$MyLeAudioCallback;

.field private mLeAudioCodecConfig:Landroid/bluetooth/BluetoothLeAudioCodecConfig;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mResolvedScoAudioDevices:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/bluetooth/BluetoothDevice;",
            "Landroid/media/AudioDeviceAttributes;",
            ">;"
        }
    .end annotation
.end field

.field private mScoAudioMode:I

.field private mScoAudioState:I

.field private mScoConnectionState:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmDeviceBroker(Lcom/android/server/audio/BtHelper;)Lcom/android/server/audio/AudioDeviceBroker;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/audio/AudioDeviceBroker;Landroid/content/Context;)V
    .registers 5
    .param p1, "broker"    # Lcom/android/server/audio/AudioDeviceBroker;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "context"    # Landroid/content/Context;

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mResolvedScoAudioDevices:Ljava/util/Map;

    .line 95
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mHearingAid:Landroid/bluetooth/BluetoothHearingAid;

    .line 97
    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    .line 105
    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;

    .line 109
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudioBroadcastCodec:I

    .line 113
    iput-boolean v1, p0, Lcom/android/server/audio/BtHelper;->mAvrcpAbsVolSupported:Z

    .line 740
    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCallback:Lcom/android/server/audio/BtHelper$MyLeAudioCallback;

    .line 1071
    new-instance v0, Lcom/android/server/audio/BtHelper$1;

    invoke-direct {v0, p0}, Lcom/android/server/audio/BtHelper$1;-><init>(Lcom/android/server/audio/BtHelper;)V

    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    .line 83
    iput-object p1, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    .line 84
    iput-object p2, p0, Lcom/android/server/audio/BtHelper;->mContext:Landroid/content/Context;

    .line 85
    return-void
.end method

.method public static bluetoothCodecToEncodingString(I)Ljava/lang/String;
    .registers 3
    .param p0, "btCodecType"    # I

    .line 1359
    packed-switch p0, :pswitch_data_2c

    .line 1373
    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ENCODING_BT_CODEC_TYPE("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1371
    :pswitch_1a
    const-string v0, "ENCODING_OPUS"

    return-object v0

    .line 1369
    :pswitch_1d
    const-string v0, "ENCODING_LDAC"

    return-object v0

    .line 1367
    :pswitch_20
    const-string v0, "ENCODING_APTX_HD"

    return-object v0

    .line 1365
    :pswitch_23
    const-string v0, "ENCODING_APTX"

    return-object v0

    .line 1363
    :pswitch_26
    const-string v0, "ENCODING_AAC"

    return-object v0

    .line 1361
    :pswitch_29
    const-string v0, "ENCODING_SBC"

    return-object v0

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_3
        :pswitch_1a
    .end packed-switch
.end method

.method private broadcastScoConnectionState(I)V
    .registers 3
    .param p1, "state"    # I

    .line 943
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v0, p1}, Lcom/android/server/audio/AudioDeviceBroker;->postBroadcastScoConnectionState(I)V

    .line 944
    return-void
.end method

.method public static btDeviceClassToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "btDeviceClass"    # I

    .line 1470
    sparse-switch p0, :sswitch_data_4c

    .line 1510
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "0x%04x"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1508
    :sswitch_12
    const-string v0, "AUDIO_VIDEO_VIDEO_GAMING_TOY"

    return-object v0

    .line 1506
    :sswitch_15
    const-string v0, "AUDIO_VIDEO_RESERVED_0x0444"

    return-object v0

    .line 1504
    :sswitch_18
    const-string v0, "AUDIO_VIDEO_VIDEO_CONFERENCING"

    return-object v0

    .line 1502
    :sswitch_1b
    const-string v0, "AUDIO_VIDEO_VIDEO_DISPLAY_AND_LOUDSPEAKER"

    return-object v0

    .line 1500
    :sswitch_1e
    const-string v0, "AUDIO_VIDEO_VIDEO_MONITOR"

    return-object v0

    .line 1498
    :sswitch_21
    const-string v0, "AUDIO_VIDEO_CAMCORDER"

    return-object v0

    .line 1496
    :sswitch_24
    const-string v0, "AUDIO_VIDEO_VIDEO_CAMERA"

    return-object v0

    .line 1494
    :sswitch_27
    const-string v0, "AUDIO_VIDEO_VCR"

    return-object v0

    .line 1492
    :sswitch_2a
    const-string v0, "AUDIO_VIDEO_HIFI_AUDIO"

    return-object v0

    .line 1490
    :sswitch_2d
    const-string v0, "AUDIO_VIDEO_SET_TOP_BOX"

    return-object v0

    .line 1488
    :sswitch_30
    const-string v0, "AUDIO_VIDEO_CAR_AUDIO"

    return-object v0

    .line 1486
    :sswitch_33
    const-string v0, "AUDIO_VIDEO_PORTABLE_AUDIO"

    return-object v0

    .line 1484
    :sswitch_36
    const-string v0, "AUDIO_VIDEO_HEADPHONES"

    return-object v0

    .line 1482
    :sswitch_39
    const-string v0, "AUDIO_VIDEO_LOUDSPEAKER"

    return-object v0

    .line 1480
    :sswitch_3c
    const-string v0, "AUDIO_VIDEO_MICROPHONE"

    return-object v0

    .line 1478
    :sswitch_3f
    const-string v0, "AUDIO_VIDEO_RESERVED_0x040C"

    return-object v0

    .line 1476
    :sswitch_42
    const-string v0, "AUDIO_VIDEO_HANDSFREE"

    return-object v0

    .line 1474
    :sswitch_45
    const-string v0, "AUDIO_VIDEO_WEARABLE_HEADSET"

    return-object v0

    .line 1472
    :sswitch_48
    const-string v0, "AUDIO_VIDEO_UNCATEGORIZED"

    return-object v0

    nop

    :sswitch_data_4c
    .sparse-switch
        0x400 -> :sswitch_48
        0x404 -> :sswitch_45
        0x408 -> :sswitch_42
        0x40c -> :sswitch_3f
        0x410 -> :sswitch_3c
        0x414 -> :sswitch_39
        0x418 -> :sswitch_36
        0x41c -> :sswitch_33
        0x420 -> :sswitch_30
        0x424 -> :sswitch_2d
        0x428 -> :sswitch_2a
        0x42c -> :sswitch_27
        0x430 -> :sswitch_24
        0x434 -> :sswitch_21
        0x438 -> :sswitch_1e
        0x43c -> :sswitch_1b
        0x440 -> :sswitch_18
        0x444 -> :sswitch_15
        0x448 -> :sswitch_12
    .end sparse-switch
.end method

.method private static btHeadsetDeviceToAudioDevice(Landroid/bluetooth/BluetoothDevice;)Landroid/media/AudioDeviceAttributes;
    .registers 7
    .param p0, "btDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 963
    if-nez p0, :cond_c

    .line 964
    new-instance v0, Landroid/media/AudioDeviceAttributes;

    const/16 v1, 0x10

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Landroid/media/AudioDeviceAttributes;-><init>(ILjava/lang/String;)V

    return-object v0

    .line 966
    :cond_c
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    .line 967
    .local v0, "address":Ljava/lang/String;
    invoke-static {p0}, Lcom/android/server/audio/BtHelper;->getName(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;

    move-result-object v1

    .line 968
    .local v1, "name":Ljava/lang/String;
    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1c

    .line 969
    const-string v0, ""

    .line 971
    :cond_1c
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getBluetoothClass()Landroid/bluetooth/BluetoothClass;

    move-result-object v2

    .line 972
    .local v2, "btClass":Landroid/bluetooth/BluetoothClass;
    const/16 v3, 0x10

    .line 973
    .local v3, "nativeType":I
    if-eqz v2, :cond_32

    .line 974
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothClass;->getDeviceClass()I

    move-result v4

    sparse-switch v4, :sswitch_data_70

    goto :goto_32

    .line 980
    :sswitch_2c
    const/16 v3, 0x40

    goto :goto_32

    .line 977
    :sswitch_2f
    const/16 v3, 0x20

    .line 978
    nop

    .line 984
    :cond_32
    :goto_32
    sget-boolean v4, Lcom/android/server/audio/AudioService;->DEBUG_DEVICES:Z

    if-eqz v4, :cond_6a

    .line 985
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "btHeadsetDeviceToAudioDevice btDevice: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " btClass: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 986
    if-nez v2, :cond_4d

    const-string v5, "Unknown"

    goto :goto_4e

    :cond_4d
    move-object v5, v2

    :goto_4e
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " nativeType: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " address: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 985
    const-string v5, "AS.BtHelper"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    :cond_6a
    new-instance v4, Landroid/media/AudioDeviceAttributes;

    invoke-direct {v4, v3, v0, v1}, Landroid/media/AudioDeviceAttributes;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v4

    :sswitch_data_70
    .sparse-switch
        0x404 -> :sswitch_2f
        0x408 -> :sswitch_2f
        0x420 -> :sswitch_2c
    .end sparse-switch
.end method

.method private checkScoAudioState()V
    .registers 3

    .line 1299
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v0, :cond_1b

    iget v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    .line 1302
    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothHeadset;->getAudioState(Landroid/bluetooth/BluetoothDevice;)I

    move-result v0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1b

    .line 1304
    const/4 v0, 0x2

    iput v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 1306
    :cond_1b
    return-void
.end method

.method private static connectBluetoothScoAudioHelper(Landroid/bluetooth/BluetoothHeadset;Landroid/bluetooth/BluetoothDevice;I)Z
    .registers 4
    .param p0, "bluetoothHeadset"    # Landroid/bluetooth/BluetoothHeadset;
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "scoAudioMode"    # I

    .line 1288
    packed-switch p2, :pswitch_data_10

    .line 1294
    :pswitch_3
    const/4 v0, 0x0

    return v0

    .line 1292
    :pswitch_5
    invoke-virtual {p0, p1}, Landroid/bluetooth/BluetoothHeadset;->startVoiceRecognition(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v0

    return v0

    .line 1290
    :pswitch_a
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothHeadset;->startScoUsingVirtualVoiceCall()Z

    move-result v0

    return v0

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_a
        :pswitch_3
        :pswitch_5
    .end packed-switch
.end method

.method static deviceEventToString(I)Ljava/lang/String;
    .registers 4
    .param p0, "event"    # I

    .line 204
    packed-switch p0, :pswitch_data_1e

    .line 207
    new-instance v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "invalid event:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 205
    :pswitch_1b
    const-string v0, "DEVICE_CONFIG_CHANGE"

    return-object v0

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_1b
    .end packed-switch
.end method

.method private static disconnectBluetoothScoAudioHelper(Landroid/bluetooth/BluetoothHeadset;Landroid/bluetooth/BluetoothDevice;I)Z
    .registers 4
    .param p0, "bluetoothHeadset"    # Landroid/bluetooth/BluetoothHeadset;
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "scoAudioMode"    # I

    .line 1276
    packed-switch p2, :pswitch_data_10

    .line 1282
    :pswitch_3
    const/4 v0, 0x0

    return v0

    .line 1280
    :pswitch_5
    invoke-virtual {p0, p1}, Landroid/bluetooth/BluetoothHeadset;->stopVoiceRecognition(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v0

    return v0

    .line 1278
    :pswitch_a
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothHeadset;->stopScoUsingVirtualVoiceCall()Z

    move-result v0

    return v0

    nop

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_a
        :pswitch_3
        :pswitch_5
    .end packed-switch
.end method

.method private getAnonymizedAddress(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;
    .registers 3
    .param p1, "btDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 1029
    if-nez p1, :cond_5

    const-string v0, "(null)"

    goto :goto_9

    :cond_5
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAnonymizedAddress()Ljava/lang/String;

    move-result-object v0

    :goto_9
    return-object v0
.end method

.method static getBluetoothDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;
    .registers 3
    .param p0, "address"    # Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1395
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 1396
    .local v0, "adapter":Landroid/bluetooth/BluetoothAdapter;
    if-eqz v0, :cond_c

    invoke-static {p0}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    :cond_c
    goto :goto_12

    .line 1400
    :cond_d
    invoke-virtual {v0, p0}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    return-object v1

    .line 1397
    :goto_12
    const/4 v1, 0x0

    return-object v1
.end method

.method private getBluetoothHeadset()Z
    .registers 6

    .line 1309
    const/4 v0, 0x0

    .line 1310
    .local v0, "result":Z
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    .line 1311
    .local v1, "adapter":Landroid/bluetooth/BluetoothAdapter;
    if-eqz v1, :cond_14

    .line 1312
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    move-result v0

    .line 1319
    :cond_14
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    .line 1320
    if-eqz v0, :cond_1b

    const/16 v3, 0xbb8

    goto :goto_1c

    :cond_1b
    const/4 v3, 0x0

    .line 1319
    :goto_1c
    invoke-virtual {v2, v3}, Lcom/android/server/audio/AudioDeviceBroker;->handleFailureToConnectToBtHeadsetService(I)V

    .line 1321
    return v0
.end method

.method static getBtDeviceCategory(Ljava/lang/String;)I
    .registers 11
    .param p0, "address"    # Ljava/lang/String;

    .line 1405
    invoke-static {}, Landroid/media/audio/Flags;->automaticBtDeviceType()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 1406
    return v1

    .line 1409
    :cond_8
    invoke-static {p0}, Lcom/android/server/audio/BtHelper;->getBluetoothDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    .line 1410
    .local v0, "device":Landroid/bluetooth/BluetoothDevice;
    if-nez v0, :cond_f

    .line 1411
    return v1

    .line 1414
    :cond_f
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/bluetooth/BluetoothDevice;->getMetadata(I)[B

    move-result-object v2

    .line 1415
    .local v2, "deviceType":[B
    if-nez v2, :cond_18

    .line 1416
    return v1

    .line 1418
    :cond_18
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>([B)V

    .line 1419
    .local v3, "deviceCategory":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v4

    const/4 v5, 0x6

    const/4 v6, 0x4

    const/4 v7, 0x2

    const/4 v8, 0x5

    const/4 v9, 0x3

    sparse-switch v4, :sswitch_data_8e

    :cond_29
    goto :goto_70

    :sswitch_2a
    const-string v4, "Carkit"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    const/4 v4, 0x1

    goto :goto_71

    :sswitch_34
    const-string v4, "Untethered Headset"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    move v4, v9

    goto :goto_71

    :sswitch_3e
    const-string v4, "Watch"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    move v4, v8

    goto :goto_71

    :sswitch_48
    const-string v4, "Speaker"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    move v4, v6

    goto :goto_71

    :sswitch_52
    const-string v4, "HearingAid"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    move v4, v1

    goto :goto_71

    :sswitch_5c
    const-string v4, "Default"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    move v4, v5

    goto :goto_71

    :sswitch_66
    const-string v4, "Headset"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_29

    move v4, v7

    goto :goto_71

    :goto_70
    const/4 v4, -0x1

    :goto_71
    packed-switch v4, :pswitch_data_ac

    .line 1436
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getBluetoothClass()Landroid/bluetooth/BluetoothClass;

    move-result-object v4

    .line 1437
    .local v4, "deviceClass":Landroid/bluetooth/BluetoothClass;
    if-nez v4, :cond_7b

    .line 1438
    return v1

    .line 1441
    :cond_7b
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothClass;->getDeviceClass()I

    move-result v5

    sparse-switch v5, :sswitch_data_bc

    .line 1454
    return v1

    .line 1443
    :sswitch_83
    return v8

    .line 1452
    :sswitch_84
    const/4 v1, 0x7

    return v1

    .line 1447
    :sswitch_86
    return v7

    .line 1450
    :sswitch_87
    return v9

    .line 1430
    .end local v4    # "deviceClass":Landroid/bluetooth/BluetoothClass;
    :pswitch_88
    return v8

    .line 1428
    :pswitch_89
    return v7

    .line 1426
    :pswitch_8a
    return v9

    .line 1423
    :pswitch_8b
    return v6

    .line 1421
    :pswitch_8c
    return v5

    nop

    :sswitch_data_8e
    .sparse-switch
        -0x6d5fc59e -> :sswitch_66
        -0x40b391df -> :sswitch_5c
        -0x28153a78 -> :sswitch_52
        -0x147f0821 -> :sswitch_48
        0x4f7d4af -> :sswitch_3e
        0x6399a2c -> :sswitch_34
        0x77e10aa2 -> :sswitch_2a
    .end sparse-switch

    :pswitch_data_ac
    .packed-switch 0x0
        :pswitch_8c
        :pswitch_8b
        :pswitch_8a
        :pswitch_8a
        :pswitch_89
        :pswitch_88
    .end packed-switch

    :sswitch_data_bc
    .sparse-switch
        0x404 -> :sswitch_87
        0x414 -> :sswitch_86
        0x418 -> :sswitch_87
        0x41c -> :sswitch_86
        0x428 -> :sswitch_84
        0x43c -> :sswitch_86
        0x704 -> :sswitch_83
    .end sparse-switch
.end method

.method private declared-synchronized getCodec(Landroid/bluetooth/BluetoothDevice;I)Landroid/util/Pair;
    .registers 13
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "profile"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/bluetooth/BluetoothDevice;",
            "I)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 293
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    sparse-switch p2, :sswitch_data_180

    .line 358
    :try_start_7
    new-instance v0, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_16

    monitor-exit p0

    return-object v0

    .line 292
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "device":Landroid/bluetooth/BluetoothDevice;
    .end local p2    # "profile":I
    :catchall_16
    move-exception p1

    goto/16 :goto_17d

    .line 353
    .restart local p1    # "device":Landroid/bluetooth/BluetoothDevice;
    .restart local p2    # "profile":I
    :sswitch_19
    :try_start_19
    iget v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudioBroadcastCodec:I

    const/high16 v3, 0x2b000000

    if-eq v1, v3, :cond_20

    goto :goto_21

    :cond_20
    move v0, v2

    .line 354
    .local v0, "changed":Z
    :goto_21
    iput v3, p0, Lcom/android/server/audio/BtHelper;->mLeAudioBroadcastCodec:I

    .line 355
    new-instance v1, Landroid/util/Pair;

    iget v2, p0, Lcom/android/server/audio/BtHelper;->mLeAudioBroadcastCodec:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_32
    .catchall {:try_start_19 .. :try_end_32} :catchall_16

    monitor-exit p0

    return-object v1

    .line 322
    .end local v0    # "changed":Z
    :sswitch_34
    :try_start_34
    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCodecConfig:Landroid/bluetooth/BluetoothLeAudioCodecConfig;

    if-eqz v3, :cond_3a

    move v3, v0

    goto :goto_3b

    :cond_3a
    move v3, v2

    .line 323
    .local v3, "changed":Z
    :goto_3b
    iget-object v4, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    if-nez v4, :cond_50

    .line 324
    iput-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCodecConfig:Landroid/bluetooth/BluetoothLeAudioCodecConfig;

    .line 325
    new-instance v0, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_4e
    .catchall {:try_start_34 .. :try_end_4e} :catchall_16

    monitor-exit p0

    return-object v0

    .line 327
    :cond_50
    const/4 v4, 0x0

    .line 328
    .local v4, "btLeCodecStatus":Landroid/bluetooth/BluetoothLeAudioCodecStatus;
    :try_start_51
    iget-object v5, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v5, p1}, Landroid/bluetooth/BluetoothLeAudio;->getGroupId(Landroid/bluetooth/BluetoothDevice;)I

    move-result v5
    :try_end_57
    .catchall {:try_start_51 .. :try_end_57} :catchall_16

    .line 330
    .local v5, "groupId":I
    :try_start_57
    iget-object v6, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v6, v5}, Landroid/bluetooth/BluetoothLeAudio;->getCodecStatus(I)Landroid/bluetooth/BluetoothLeAudioCodecStatus;

    move-result-object v6
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_5d} :catch_5f
    .catchall {:try_start_57 .. :try_end_5d} :catchall_16

    move-object v4, v6

    .line 333
    goto :goto_77

    .line 331
    :catch_5f
    move-exception v6

    nop

    .line 332
    .local v6, "e":Ljava/lang/Exception;
    :try_start_61
    const-string v7, "AS.BtHelper"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Exception while getting status of "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 334
    .end local v6    # "e":Ljava/lang/Exception;
    :goto_77
    if-nez v4, :cond_a1

    .line 335
    const-string v0, "AS.BtHelper"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "getCodec, null LE codec status for device: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    iput-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCodecConfig:Landroid/bluetooth/BluetoothLeAudioCodecConfig;

    .line 337
    new-instance v0, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_9f
    .catchall {:try_start_61 .. :try_end_9f} :catchall_16

    monitor-exit p0

    return-object v0

    .line 339
    :cond_a1
    nop

    .line 340
    :try_start_a2
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothLeAudioCodecStatus;->getOutputCodecConfig()Landroid/bluetooth/BluetoothLeAudioCodecConfig;

    move-result-object v6

    .line 341
    .local v6, "btLeCodecConfig":Landroid/bluetooth/BluetoothLeAudioCodecConfig;
    if-nez v6, :cond_b9

    .line 342
    iput-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCodecConfig:Landroid/bluetooth/BluetoothLeAudioCodecConfig;

    .line 343
    new-instance v0, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_b7
    .catchall {:try_start_a2 .. :try_end_b7} :catchall_16

    monitor-exit p0

    return-object v0

    .line 345
    :cond_b9
    :try_start_b9
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCodecConfig:Landroid/bluetooth/BluetoothLeAudioCodecConfig;

    invoke-virtual {v6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c2

    goto :goto_c3

    :cond_c2
    move v0, v2

    .line 346
    .end local v3    # "changed":Z
    .restart local v0    # "changed":Z
    :goto_c3
    iput-object v6, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCodecConfig:Landroid/bluetooth/BluetoothLeAudioCodecConfig;

    .line 347
    new-instance v1, Landroid/util/Pair;

    .line 348
    invoke-virtual {v6}, Landroid/bluetooth/BluetoothLeAudioCodecConfig;->getCodecType()I

    move-result v2

    .line 347
    invoke-static {v2}, Landroid/media/AudioSystem;->bluetoothLeCodecToAudioFormat(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 348
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_da
    .catchall {:try_start_b9 .. :try_end_da} :catchall_16

    .line 347
    monitor-exit p0

    return-object v1

    .line 295
    .end local v0    # "changed":Z
    .end local v4    # "btLeCodecStatus":Landroid/bluetooth/BluetoothLeAudioCodecStatus;
    .end local v5    # "groupId":I
    .end local v6    # "btLeCodecConfig":Landroid/bluetooth/BluetoothLeAudioCodecConfig;
    :sswitch_dc
    :try_start_dc
    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mA2dpCodecConfig:Landroid/bluetooth/BluetoothCodecConfig;

    if-eqz v3, :cond_e2

    move v3, v0

    goto :goto_e3

    :cond_e2
    move v3, v2

    .line 296
    .restart local v3    # "changed":Z
    :goto_e3
    iget-object v4, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;

    if-nez v4, :cond_f8

    .line 297
    iput-object v1, p0, Lcom/android/server/audio/BtHelper;->mA2dpCodecConfig:Landroid/bluetooth/BluetoothCodecConfig;

    .line 298
    new-instance v0, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_f6
    .catchall {:try_start_dc .. :try_end_f6} :catchall_16

    monitor-exit p0

    return-object v0

    .line 300
    :cond_f8
    const/4 v4, 0x0

    .line 302
    .local v4, "btCodecStatus":Landroid/bluetooth/BluetoothCodecStatus;
    :try_start_f9
    iget-object v5, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;

    invoke-virtual {v5, p1}, Landroid/bluetooth/BluetoothA2dp;->getCodecStatus(Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothCodecStatus;

    move-result-object v5
    :try_end_ff
    .catch Ljava/lang/Exception; {:try_start_f9 .. :try_end_ff} :catch_101
    .catchall {:try_start_f9 .. :try_end_ff} :catchall_16

    move-object v4, v5

    .line 305
    goto :goto_119

    .line 303
    :catch_101
    move-exception v5

    nop

    .line 304
    .local v5, "e":Ljava/lang/Exception;
    :try_start_103
    const-string v6, "AS.BtHelper"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Exception while getting status of "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 306
    .end local v5    # "e":Ljava/lang/Exception;
    :goto_119
    if-nez v4, :cond_143

    .line 307
    const-string v0, "AS.BtHelper"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "getCodec, null A2DP codec status for device: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    iput-object v1, p0, Lcom/android/server/audio/BtHelper;->mA2dpCodecConfig:Landroid/bluetooth/BluetoothCodecConfig;

    .line 309
    new-instance v0, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_141
    .catchall {:try_start_103 .. :try_end_141} :catchall_16

    monitor-exit p0

    return-object v0

    .line 311
    :cond_143
    :try_start_143
    invoke-virtual {v4}, Landroid/bluetooth/BluetoothCodecStatus;->getCodecConfig()Landroid/bluetooth/BluetoothCodecConfig;

    move-result-object v5

    .line 312
    .local v5, "btCodecConfig":Landroid/bluetooth/BluetoothCodecConfig;
    if-nez v5, :cond_15a

    .line 313
    iput-object v1, p0, Lcom/android/server/audio/BtHelper;->mA2dpCodecConfig:Landroid/bluetooth/BluetoothCodecConfig;

    .line 314
    new-instance v0, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_158
    .catchall {:try_start_143 .. :try_end_158} :catchall_16

    monitor-exit p0

    return-object v0

    .line 316
    :cond_15a
    :try_start_15a
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mA2dpCodecConfig:Landroid/bluetooth/BluetoothCodecConfig;

    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_163

    goto :goto_164

    :cond_163
    move v0, v2

    .line 317
    .end local v3    # "changed":Z
    .restart local v0    # "changed":Z
    :goto_164
    iput-object v5, p0, Lcom/android/server/audio/BtHelper;->mA2dpCodecConfig:Landroid/bluetooth/BluetoothCodecConfig;

    .line 318
    new-instance v1, Landroid/util/Pair;

    .line 319
    invoke-virtual {v5}, Landroid/bluetooth/BluetoothCodecConfig;->getCodecType()I

    move-result v2

    .line 318
    invoke-static {v2}, Landroid/media/AudioSystem;->bluetoothA2dpCodecToAudioFormat(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 319
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_17b
    .catchall {:try_start_15a .. :try_end_17b} :catchall_16

    .line 318
    monitor-exit p0

    return-object v1

    .line 292
    .end local v0    # "changed":Z
    .end local v4    # "btCodecStatus":Landroid/bluetooth/BluetoothCodecStatus;
    .end local v5    # "btCodecConfig":Landroid/bluetooth/BluetoothCodecConfig;
    .end local p1    # "device":Landroid/bluetooth/BluetoothDevice;
    .end local p2    # "profile":I
    :goto_17d
    monitor-exit p0

    throw p1

    nop

    :sswitch_data_180
    .sparse-switch
        0x2 -> :sswitch_dc
        0x16 -> :sswitch_34
        0x1a -> :sswitch_19
    .end sparse-switch
.end method

.method private getHeadsetAudioDevice(Landroid/bluetooth/BluetoothDevice;)Landroid/media/AudioDeviceAttributes;
    .registers 4
    .param p1, "btDevice"    # Landroid/bluetooth/BluetoothDevice;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 954
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mResolvedScoAudioDevices:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioDeviceAttributes;

    .line 955
    .local v0, "deviceAttr":Landroid/media/AudioDeviceAttributes;
    if-eqz v0, :cond_b

    .line 957
    return-object v0

    .line 959
    :cond_b
    invoke-static {p1}, Lcom/android/server/audio/BtHelper;->btHeadsetDeviceToAudioDevice(Landroid/bluetooth/BluetoothDevice;)Landroid/media/AudioDeviceAttributes;

    move-result-object v1

    return-object v1
.end method

.method static getName(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;
    .registers 3
    .param p0, "device"    # Landroid/bluetooth/BluetoothDevice;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 212
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    .line 213
    .local v0, "deviceName":Ljava/lang/String;
    if-nez v0, :cond_9

    .line 214
    const-string v1, ""

    return-object v1

    .line 216
    :cond_9
    return-object v0
.end method

.method static getPreferredAudioProfiles(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 3
    .param p0, "address"    # Ljava/lang/String;

    .line 1389
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 1390
    .local v0, "adapter":Landroid/bluetooth/BluetoothAdapter;
    invoke-virtual {v0, p0}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->getPreferredAudioProfiles(Landroid/bluetooth/BluetoothDevice;)Landroid/os/Bundle;

    move-result-object v1

    return-object v1
.end method

.method static getProfileFromType(I)I
    .registers 2
    .param p0, "deviceType"    # I

    .line 1378
    invoke-static {p0}, Landroid/media/AudioSystem;->isBluetoothA2dpOutDevice(I)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1379
    const/4 v0, 0x2

    return v0

    .line 1380
    :cond_8
    invoke-static {p0}, Landroid/media/AudioSystem;->isBluetoothScoDevice(I)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1381
    const/4 v0, 0x1

    return v0

    .line 1382
    :cond_10
    invoke-static {p0}, Landroid/media/AudioSystem;->isBluetoothLeDevice(I)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 1383
    const/16 v0, 0x16

    return v0

    .line 1385
    :cond_19
    const/4 v0, 0x0

    return v0
.end method

.method private handleBtScoActiveDeviceChange(Landroid/bluetooth/BluetoothDevice;Z)Z
    .registers 16
    .param p1, "btDevice"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "isActive"    # Z

    .line 993
    const/4 v0, 0x1

    if-nez p1, :cond_4

    .line 994
    return v0

    .line 996
    :cond_4
    const v1, -0x7ffffff8

    .line 997
    .local v1, "inDevice":I
    invoke-static {p1}, Lcom/android/server/audio/BtHelper;->btHeadsetDeviceToAudioDevice(Landroid/bluetooth/BluetoothDevice;)Landroid/media/AudioDeviceAttributes;

    move-result-object v2

    .line 998
    .local v2, "audioDevice":Landroid/media/AudioDeviceAttributes;
    const/4 v3, 0x0

    .line 999
    .local v3, "result":Z
    const/4 v4, 0x0

    if-eqz p2, :cond_17

    .line 1000
    iget-object v5, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v5, v2, p2, p1}, Lcom/android/server/audio/AudioDeviceBroker;->handleDeviceConnection(Landroid/media/AudioDeviceAttributes;ZLandroid/bluetooth/BluetoothDevice;)Z

    move-result v5

    or-int/2addr v3, v5

    goto :goto_3f

    .line 1002
    :cond_17
    const/16 v5, 0x20

    const/16 v6, 0x40

    const/16 v7, 0x10

    filled-new-array {v7, v5, v6}, [I

    move-result-object v5

    .line 1007
    .local v5, "outDeviceTypes":[I
    array-length v6, v5

    move v7, v4

    :goto_23
    nop

    if-ge v7, v6, :cond_3f

    aget v8, v5, v7

    .line 1008
    .local v8, "outDeviceType":I
    iget-object v9, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    new-instance v10, Landroid/media/AudioDeviceAttributes;

    .line 1009
    invoke-virtual {v2}, Landroid/media/AudioDeviceAttributes;->getAddress()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2}, Landroid/media/AudioDeviceAttributes;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v8, v11, v12}, Landroid/media/AudioDeviceAttributes;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 1008
    invoke-virtual {v9, v10, p2, p1}, Lcom/android/server/audio/AudioDeviceBroker;->handleDeviceConnection(Landroid/media/AudioDeviceAttributes;ZLandroid/bluetooth/BluetoothDevice;)Z

    move-result v9

    or-int/2addr v3, v9

    .line 1007
    .end local v8    # "outDeviceType":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_23

    .line 1014
    .end local v5    # "outDeviceTypes":[I
    :cond_3f
    :goto_3f
    iget-object v5, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    new-instance v6, Landroid/media/AudioDeviceAttributes;

    .line 1015
    invoke-virtual {v2}, Landroid/media/AudioDeviceAttributes;->getAddress()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2}, Landroid/media/AudioDeviceAttributes;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v1, v7, v8}, Landroid/media/AudioDeviceAttributes;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 1014
    invoke-virtual {v5, v6, p2, p1}, Lcom/android/server/audio/AudioDeviceBroker;->handleDeviceConnection(Landroid/media/AudioDeviceAttributes;ZLandroid/bluetooth/BluetoothDevice;)Z

    move-result v5

    if-eqz v5, :cond_57

    if-eqz v3, :cond_57

    goto :goto_58

    :cond_57
    move v0, v4

    .line 1017
    .end local v3    # "result":Z
    .local v0, "result":Z
    :goto_58
    if-eqz v0, :cond_67

    .line 1018
    if-eqz p2, :cond_62

    .line 1019
    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mResolvedScoAudioDevices:Ljava/util/Map;

    invoke-interface {v3, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_67

    .line 1021
    :cond_62
    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mResolvedScoAudioDevices:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1024
    :cond_67
    :goto_67
    return v0
.end method

.method private onHeadsetProfileConnected(Landroid/bluetooth/BluetoothHeadset;)V
    .registers 7
    .param p1, "headset"    # Landroid/bluetooth/BluetoothHeadset;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "AudioDeviceBroker.this.mDeviceStateLock"
        }
    .end annotation

    .line 892
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v0}, Lcom/android/server/audio/AudioDeviceBroker;->handleCancelFailureToConnectToBtHeadsetService()V

    .line 893
    iput-object p1, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    .line 894
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 895
    .local v0, "adapter":Landroid/bluetooth/BluetoothAdapter;
    const/4 v1, 0x1

    if-eqz v0, :cond_2c

    .line 896
    nop

    .line 897
    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothAdapter;->getActiveDevices(I)Ljava/util/List;

    move-result-object v2

    .line 898
    .local v2, "activeDevices":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_17
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    nop

    if-eqz v4, :cond_2b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/bluetooth/BluetoothDevice;

    .line 899
    .local v4, "device":Landroid/bluetooth/BluetoothDevice;
    if-nez v4, :cond_27

    .line 900
    goto :goto_17

    .line 902
    :cond_27
    invoke-virtual {p0, v4}, Lcom/android/server/audio/BtHelper;->onSetBtScoActiveDevice(Landroid/bluetooth/BluetoothDevice;)V

    .line 903
    .end local v4    # "device":Landroid/bluetooth/BluetoothDevice;
    goto :goto_17

    .line 904
    .end local v2    # "activeDevices":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    :cond_2b
    goto :goto_34

    .line 905
    :cond_2c
    const-string v2, "AS.BtHelper"

    const-string/jumbo v3, "onHeadsetProfileConnected: Null BluetoothAdapter"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 909
    :goto_34
    invoke-direct {p0}, Lcom/android/server/audio/BtHelper;->checkScoAudioState()V

    .line 910
    iget v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    if-eq v2, v1, :cond_41

    iget v1, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_41

    .line 912
    return-void

    .line 914
    :cond_41
    const/4 v1, 0x0

    .line 915
    .local v1, "status":Z
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v2, :cond_6b

    .line 916
    iget v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    sparse-switch v2, :sswitch_data_74

    goto :goto_6b

    .line 926
    :sswitch_4c
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    iget v4, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    invoke-static {v2, v3, v4}, Lcom/android/server/audio/BtHelper;->disconnectBluetoothScoAudioHelper(Landroid/bluetooth/BluetoothHeadset;Landroid/bluetooth/BluetoothDevice;I)Z

    move-result v1

    .line 929
    if-eqz v1, :cond_6b

    .line 930
    const/4 v2, 0x5

    iput v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    goto :goto_6b

    .line 918
    :sswitch_5c
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    iget v4, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    invoke-static {v2, v3, v4}, Lcom/android/server/audio/BtHelper;->connectBluetoothScoAudioHelper(Landroid/bluetooth/BluetoothHeadset;Landroid/bluetooth/BluetoothDevice;I)Z

    move-result v1

    .line 921
    if-eqz v1, :cond_6b

    .line 922
    const/4 v2, 0x3

    iput v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 935
    :cond_6b
    :goto_6b
    if-nez v1, :cond_73

    .line 936
    const/4 v2, 0x0

    iput v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 937
    invoke-direct {p0, v2}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 939
    :cond_73
    return-void

    :sswitch_data_74
    .sparse-switch
        0x1 -> :sswitch_5c
        0x4 -> :sswitch_4c
    .end sparse-switch
.end method

.method public static onNotifyPreferredAudioProfileApplied(Landroid/bluetooth/BluetoothDevice;)V
    .registers 2
    .param p0, "btDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 1463
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/bluetooth/BluetoothAdapter;->notifyActiveDeviceChangeApplied(Landroid/bluetooth/BluetoothDevice;)I

    .line 1464
    return-void
.end method

.method private onScoAudioStateChanged(I)V
    .registers 10
    .param p1, "state"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "AudioDeviceBroker.this.mDeviceStateLock"
        }
    .end annotation

    .line 460
    const/4 v0, 0x0

    .line 461
    .local v0, "broadcast":Z
    const/4 v1, -0x1

    .line 462
    .local v1, "scoAudioState":I
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->isScoManagedByAudio()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, "BtHelper.onScoAudioStateChanged"

    if-eqz v2, :cond_23

    .line 463
    packed-switch p1, :pswitch_data_ac

    .line 475
    :pswitch_11
    goto/16 :goto_7b

    .line 465
    :pswitch_13
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2, v4, v5}, Lcom/android/server/audio/AudioDeviceBroker;->setBluetoothScoOn(ZLjava/lang/String;)V

    .line 466
    const/4 v1, 0x1

    .line 467
    const/4 v0, 0x1

    .line 468
    goto :goto_7b

    .line 470
    :pswitch_1b
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2, v3, v5}, Lcom/android/server/audio/AudioDeviceBroker;->setBluetoothScoOn(ZLjava/lang/String;)V

    .line 471
    const/4 v1, 0x0

    .line 472
    const/4 v0, 0x1

    .line 473
    goto :goto_7b

    .line 478
    :cond_23
    const/4 v2, 0x4

    const/4 v6, 0x2

    const/4 v7, 0x3

    packed-switch p1, :pswitch_data_b6

    goto :goto_7b

    .line 480
    :pswitch_2a
    const/4 v1, 0x1

    .line 481
    iget v3, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    if-eq v3, v7, :cond_36

    iget v3, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    if-eq v3, v2, :cond_36

    .line 483
    iput v6, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    goto :goto_3f

    .line 484
    :cond_36
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->isBluetoothScoRequested()Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 486
    const/4 v0, 0x1

    .line 488
    :cond_3f
    :goto_3f
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2, v4, v5}, Lcom/android/server/audio/AudioDeviceBroker;->setBluetoothScoOn(ZLjava/lang/String;)V

    .line 489
    goto :goto_7b

    .line 515
    :pswitch_45
    iget v3, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    if-eq v3, v7, :cond_7b

    iget v3, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    if-eq v3, v2, :cond_7b

    .line 517
    iput v6, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    goto :goto_7b

    .line 491
    :pswitch_50
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2, v3, v5}, Lcom/android/server/audio/AudioDeviceBroker;->setBluetoothScoOn(ZLjava/lang/String;)V

    .line 492
    const/4 v1, 0x0

    .line 499
    iget v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    if-ne v2, v4, :cond_73

    .line 500
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    if-eqz v2, :cond_73

    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v2, :cond_73

    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    iget-object v4, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    iget v5, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    .line 501
    invoke-static {v2, v4, v5}, Lcom/android/server/audio/BtHelper;->connectBluetoothScoAudioHelper(Landroid/bluetooth/BluetoothHeadset;Landroid/bluetooth/BluetoothDevice;I)Z

    move-result v2

    if-eqz v2, :cond_73

    .line 503
    iput v7, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 504
    const/4 v1, 0x2

    .line 505
    const/4 v0, 0x1

    .line 506
    goto :goto_7b

    .line 509
    :cond_73
    iget v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    if-eq v2, v6, :cond_78

    .line 510
    const/4 v0, 0x1

    .line 512
    :cond_78
    iput v3, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 513
    nop

    .line 524
    :cond_7b
    :goto_7b
    if-eqz v0, :cond_aa

    .line 525
    invoke-direct {p0, v1}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 528
    sget-boolean v2, Lcom/android/server/audio/AudioService;->DEBUG_DEVICES:Z

    if-eqz v2, :cond_9b

    .line 529
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "receiveBtEvent(): BR SCOAudioStateChanged, scoAudioState="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AS.BtHelper"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    :cond_9b
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.media.SCO_AUDIO_STATE_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 533
    .local v2, "newIntent":Landroid/content/Intent;
    const-string v3, "android.media.extra.SCO_AUDIO_STATE"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 534
    invoke-direct {p0, v2}, Lcom/android/server/audio/BtHelper;->sendStickyBroadcastToAll(Landroid/content/Intent;)V

    .line 536
    .end local v2    # "newIntent":Landroid/content/Intent;
    :cond_aa
    return-void

    nop

    :pswitch_data_ac
    .packed-switch 0xa
        :pswitch_1b
        :pswitch_11
        :pswitch_13
    .end packed-switch

    :pswitch_data_b6
    .packed-switch 0xa
        :pswitch_50
        :pswitch_45
        :pswitch_2a
    .end packed-switch
.end method

.method private postBluetoothActiveDevice(Landroid/bluetooth/BluetoothDevice;Landroid/media/BluetoothProfileConnectionInfo;)V
    .registers 7
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "bpci"    # Landroid/media/BluetoothProfileConnectionInfo;

    .line 861
    new-instance v0, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceChangedData;

    const/4 v1, 0x0

    const-string/jumbo v2, "mBluetoothProfileServiceListener"

    invoke-direct {v0, p1, v1, p2, v2}, Lcom/android/server/audio/AudioDeviceBroker$BtDeviceChangedData;-><init>(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/BluetoothDevice;Landroid/media/BluetoothProfileConnectionInfo;Ljava/lang/String;)V

    .line 863
    .local v0, "data":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceChangedData;
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    const/4 v2, 0x2

    invoke-virtual {v1, v0, p1, v2}, Lcom/android/server/audio/AudioDeviceBroker;->createBtDeviceInfo(Lcom/android/server/audio/AudioDeviceBroker$BtDeviceChangedData;Landroid/bluetooth/BluetoothDevice;I)Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;

    move-result-object v1

    .line 865
    .local v1, "info":Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lcom/android/server/audio/AudioDeviceBroker;->postBluetoothActiveDevice(Lcom/android/server/audio/AudioDeviceBroker$BtDeviceInfo;I)V

    .line 866
    return-void
.end method

.method private requestScoState(II)Z
    .registers 11
    .param p1, "state"    # I
    .param p2, "scoAudioMode"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "BtHelper.this"
        }
    .end annotation

    .line 1123
    invoke-direct {p0}, Lcom/android/server/audio/BtHelper;->checkScoAudioState()V

    .line 1124
    const/16 v0, 0xc

    const-string v1, ", scoAudioMode="

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x1

    const-string v5, "AS.BtHelper"

    const/4 v6, 0x0

    if-ne p1, v0, :cond_115

    .line 1127
    iget v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    if-eq v0, v3, :cond_16

    .line 1128
    invoke-direct {p0, v2}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1130
    :cond_16
    iget v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    packed-switch v0, :pswitch_data_1a0

    .line 1201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestScoState: failed to connect in state "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1203
    invoke-direct {p0, v6}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1204
    return v6

    .line 1178
    :pswitch_3c
    iput v4, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 1179
    goto/16 :goto_19f

    .line 1181
    :pswitch_40
    iput v3, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 1182
    invoke-direct {p0, v4}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1183
    goto/16 :goto_19f

    .line 1185
    :pswitch_47
    const-string/jumbo v0, "requestScoState: already in ACTIVE mode, simply return"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1186
    goto/16 :goto_19f

    .line 1198
    :pswitch_4f
    invoke-direct {p0, v4}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1199
    goto/16 :goto_19f

    .line 1189
    :pswitch_54
    const-string/jumbo v0, "requestScoState: already in req mode, simply return"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1190
    goto/16 :goto_19f

    .line 1132
    :pswitch_5c
    iput p2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    .line 1133
    const/4 v0, -0x1

    if-ne p2, v0, :cond_94

    .line 1134
    iput v6, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    .line 1135
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v0, :cond_94

    .line 1136
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    .line 1137
    invoke-virtual {v0}, Lcom/android/server/audio/AudioDeviceBroker;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "bluetooth_sco_channel_"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    .line 1139
    invoke-virtual {v7}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1136
    invoke-static {v0, v1, v6}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    .line 1141
    iget v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    if-gt v0, v2, :cond_92

    iget v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    if-gez v0, :cond_94

    .line 1142
    :cond_92
    iput v6, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    .line 1146
    :cond_94
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    if-nez v0, :cond_bd

    .line 1147
    invoke-direct {p0}, Lcom/android/server/audio/BtHelper;->getBluetoothHeadset()Z

    move-result v0

    if-eqz v0, :cond_a2

    .line 1148
    iput v4, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    goto/16 :goto_19f

    .line 1150
    :cond_a2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "requestScoState: getBluetoothHeadset failed during connection, mScoAudioMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1152
    invoke-direct {p0, v6}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1154
    return v6

    .line 1158
    :cond_bd
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_dc

    .line 1159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "requestScoState: no active device while connecting, mScoAudioMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1161
    invoke-direct {p0, v6}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1163
    return v6

    .line 1165
    :cond_dc
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    iget v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    invoke-static {v0, v1, v2}, Lcom/android/server/audio/BtHelper;->connectBluetoothScoAudioHelper(Landroid/bluetooth/BluetoothHeadset;Landroid/bluetooth/BluetoothDevice;I)Z

    move-result v0

    if-eqz v0, :cond_ec

    .line 1167
    iput v3, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    goto/16 :goto_19f

    .line 1169
    :cond_ec
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "requestScoState: connect to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    .line 1170
    invoke-direct {p0, v1}, Lcom/android/server/audio/BtHelper;->getAnonymizedAddress(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " failed, mScoAudioMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1169
    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1172
    invoke-direct {p0, v6}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1174
    return v6

    .line 1206
    :cond_115
    const/16 v0, 0xa

    if-ne p1, v0, :cond_19f

    .line 1207
    iget v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    packed-switch v0, :pswitch_data_1b0

    .line 1253
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestScoState: failed to disconnect in state "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1255
    invoke-direct {p0, v6}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1256
    return v6

    .line 1211
    :pswitch_13f
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    if-nez v0, :cond_16a

    .line 1212
    invoke-direct {p0}, Lcom/android/server/audio/BtHelper;->getBluetoothHeadset()Z

    move-result v0

    if-eqz v0, :cond_14d

    .line 1213
    const/4 v0, 0x4

    iput v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    goto :goto_19f

    .line 1215
    :cond_14d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "requestScoState: getBluetoothHeadset failed during disconnection, mScoAudioMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1217
    iput v6, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 1218
    invoke-direct {p0, v6}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1220
    return v6

    .line 1224
    :cond_16a
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_174

    .line 1225
    iput v6, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 1226
    invoke-direct {p0, v6}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1228
    goto :goto_19f

    .line 1231
    :cond_174
    iget v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    if-ne v0, v2, :cond_183

    .line 1232
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v0}, Lcom/android/server/audio/AudioDeviceBroker;->getAudioModeOwnerMode()I

    move-result v0

    .line 1233
    .local v0, "mode":I
    if-eq v0, v3, :cond_183

    if-eqz v0, :cond_183

    .line 1235
    goto :goto_19f

    .line 1239
    .end local v0    # "mode":I
    :cond_183
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    iget v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    invoke-static {v0, v1, v2}, Lcom/android/server/audio/BtHelper;->disconnectBluetoothScoAudioHelper(Landroid/bluetooth/BluetoothHeadset;Landroid/bluetooth/BluetoothDevice;I)Z

    move-result v0

    if-eqz v0, :cond_193

    .line 1241
    const/4 v0, 0x5

    iput v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    goto :goto_19f

    .line 1243
    :cond_193
    iput v6, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 1244
    invoke-direct {p0, v6}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1247
    goto :goto_19f

    .line 1249
    :pswitch_199
    iput v6, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 1250
    invoke-direct {p0, v6}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 1251
    nop

    .line 1259
    :cond_19f
    :goto_19f
    return v4

    :pswitch_data_1a0
    .packed-switch 0x0
        :pswitch_5c
        :pswitch_54
        :pswitch_4f
        :pswitch_47
        :pswitch_40
        :pswitch_3c
    .end packed-switch

    :pswitch_data_1b0
    .packed-switch 0x1
        :pswitch_199
        :pswitch_13f
        :pswitch_13f
    .end packed-switch
.end method

.method public static scoAudioModeToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "scoAudioMode"    # I

    .line 168
    packed-switch p0, :pswitch_data_24

    .line 176
    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SCO_MODE_("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 174
    :pswitch_1a
    const-string v0, "SCO_MODE_VR"

    return-object v0

    .line 172
    :pswitch_1d
    const-string v0, "SCO_MODE_VIRTUAL_CALL"

    return-object v0

    .line 170
    :pswitch_20
    const-string v0, "SCO_MODE_UNDEFINED"

    return-object v0

    nop

    :pswitch_data_24
    .packed-switch -0x1
        :pswitch_20
        :pswitch_1d
        :pswitch_3
        :pswitch_1a
    .end packed-switch
.end method

.method public static scoAudioStateToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "scoAudioState"    # I

    .line 184
    packed-switch p0, :pswitch_data_2a

    .line 196
    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SCO_STATE_("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 194
    :pswitch_1a
    const-string v0, "SCO_STATE_DEACTIVATING"

    return-object v0

    .line 192
    :pswitch_1d
    const-string v0, "SCO_STATE_ACTIVE_INTERNAL"

    return-object v0

    .line 190
    :pswitch_20
    const-string v0, "SCO_STATE_ACTIVE_EXTERNAL"

    return-object v0

    .line 188
    :pswitch_23
    const-string v0, "SCO_STATE_ACTIVATE_REQ"

    return-object v0

    .line 186
    :pswitch_26
    const-string v0, "SCO_STATE_INACTIVE"

    return-object v0

    nop

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_3
        :pswitch_1a
    .end packed-switch
.end method

.method private sendStickyBroadcastToAll(Landroid/content/Intent;)V
    .registers 6
    .param p1, "intent"    # Landroid/content/Intent;

    .line 1265
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1266
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1268
    .local v0, "ident":J
    :try_start_9
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v2, p1, v3}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_19

    .line 1270
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1271
    nop

    .line 1272
    return-void

    .line 1270
    :catchall_19
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1271
    throw v2
.end method


# virtual methods
.method dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 1516
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "mBluetoothHeadset: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1517
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "mBluetoothHeadsetDevice: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1518
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v0, :cond_65

    .line 1519
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothDevice;->getBluetoothClass()Landroid/bluetooth/BluetoothClass;

    move-result-object v0

    .line 1520
    .local v0, "bluetoothClass":Landroid/bluetooth/BluetoothClass;
    if-eqz v0, :cond_65

    .line 1521
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "mBluetoothHeadsetDevice.DeviceClass: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1522
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothClass;->getDeviceClass()I

    move-result v3

    invoke-static {v3}, Lcom/android/server/audio/BtHelper;->btDeviceClassToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1521
    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1525
    .end local v0    # "bluetoothClass":Landroid/bluetooth/BluetoothClass;
    :cond_65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "mScoAudioState: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    invoke-static {v2}, Lcom/android/server/audio/BtHelper;->scoAudioStateToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1526
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "mScoAudioMode: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/audio/BtHelper;->mScoAudioMode:I

    invoke-static {v2}, Lcom/android/server/audio/BtHelper;->scoAudioModeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1527
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "mHearingAid: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mHearingAid:Landroid/bluetooth/BluetoothHearingAid;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1528
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "mLeAudio: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1529
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "mA2dp: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1530
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "mAvrcpAbsVolSupported: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/audio/BtHelper;->mAvrcpAbsVolSupported:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1531
    return-void
.end method

.method declared-synchronized getCodecWithFallback(Landroid/bluetooth/BluetoothDevice;IZLjava/lang/String;)Landroid/util/Pair;
    .registers 11
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "profile"    # I
    .param p3, "isLeOutput"    # Z
    .param p4, "source"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/bluetooth/BluetoothDevice;",
            "IZ",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 396
    const/4 v0, 0x2

    if-eq p2, v0, :cond_20

    if-eqz p3, :cond_e

    const/16 v1, 0x16

    if-eq p2, v1, :cond_20

    const/16 v1, 0x1a

    if-eq p2, v1, :cond_20

    .line 399
    :cond_e
    :try_start_e
    new-instance v0, Landroid/util/Pair;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_1e

    monitor-exit p0

    return-object v0

    .line 395
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "device":Landroid/bluetooth/BluetoothDevice;
    .end local p2    # "profile":I
    .end local p3    # "isLeOutput":Z
    .end local p4    # "source":Ljava/lang/String;
    :catchall_1e
    move-exception p1

    goto :goto_75

    .line 401
    .restart local p1    # "device":Landroid/bluetooth/BluetoothDevice;
    .restart local p2    # "profile":I
    .restart local p3    # "isLeOutput":Z
    .restart local p4    # "source":Ljava/lang/String;
    :cond_20
    nop

    .line 402
    :try_start_21
    invoke-direct {p0, p1, p2}, Lcom/android/server/audio/BtHelper;->getCodec(Landroid/bluetooth/BluetoothDevice;I)Landroid/util/Pair;

    move-result-object v1

    .line 403
    .local v1, "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_73

    .line 404
    sget-object v2, Lcom/android/server/audio/AudioService;->sDeviceLogger:Lcom/android/server/utils/EventLogger;

    new-instance v3, Lcom/android/server/utils/EventLogger$StringEvent;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "getCodec DEFAULT from "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " fallback to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 406
    nop

    nop

    if-ne p2, v0, :cond_4d

    const-string v5, "SBC"

    goto :goto_4f

    :cond_4d
    const-string v5, "LC3"

    :goto_4f
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/android/server/utils/EventLogger$StringEvent;-><init>(Ljava/lang/String;)V

    .line 404
    invoke-virtual {v2, v3}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    .line 407
    new-instance v2, Landroid/util/Pair;

    if-ne p2, v0, :cond_63

    .line 408
    const/high16 v0, 0x1f000000

    goto :goto_65

    :cond_63
    const/high16 v0, 0x2b000000

    .line 407
    :goto_65
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 408
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_71
    .catchall {:try_start_21 .. :try_end_71} :catchall_1e

    .line 407
    monitor-exit p0

    return-object v2

    .line 411
    :cond_73
    monitor-exit p0

    return-object v1

    .line 395
    .end local v1    # "codecAndChanged":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    .end local p1    # "device":Landroid/bluetooth/BluetoothDevice;
    .end local p2    # "profile":I
    .end local p3    # "isLeOutput":Z
    .end local p4    # "source":Ljava/lang/String;
    :goto_75
    monitor-exit p0

    throw p1
.end method

.method getHeadsetAudioDevice()Landroid/media/AudioDeviceAttributes;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 947
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_6

    .line 948
    const/4 v0, 0x0

    return-object v0

    .line 950
    :cond_6
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-direct {p0, v0}, Lcom/android/server/audio/BtHelper;->getHeadsetAudioDevice(Landroid/bluetooth/BluetoothDevice;)Landroid/media/AudioDeviceAttributes;

    move-result-object v0

    return-object v0
.end method

.method getLeAudioDeviceGroupId(Landroid/bluetooth/BluetoothDevice;)I
    .registers 3
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 1325
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    if-eqz v0, :cond_6

    if-nez p1, :cond_7

    :cond_6
    goto :goto_e

    .line 1328
    :cond_7
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothLeAudio;->getGroupId(Landroid/bluetooth/BluetoothDevice;)I

    move-result v0

    return v0

    .line 1326
    :goto_e
    const/4 v0, -0x1

    return v0
.end method

.method getLeAudioGroupAddresses(I)Ljava/util/List;
    .registers 10
    .param p1, "groupId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1338
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1339
    .local v0, "addresses":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    .line 1340
    .local v1, "adapter":Landroid/bluetooth/BluetoothAdapter;
    if-eqz v1, :cond_f

    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    if-nez v2, :cond_10

    :cond_f
    goto :goto_42

    .line 1343
    :cond_10
    const/16 v2, 0x16

    invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothAdapter;->getActiveDevices(I)Ljava/util/List;

    move-result-object v2

    .line 1344
    .local v2, "activeDevices":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_41

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/bluetooth/BluetoothDevice;

    .line 1345
    .local v4, "device":Landroid/bluetooth/BluetoothDevice;
    if-eqz v4, :cond_40

    iget-object v5, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v5, v4}, Landroid/bluetooth/BluetoothLeAudio;->getGroupId(Landroid/bluetooth/BluetoothDevice;)I

    move-result v5

    if-ne v5, p1, :cond_40

    .line 1346
    new-instance v5, Landroid/util/Pair;

    invoke-virtual {v4}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Landroid/bluetooth/BluetoothDevice;->getIdentityAddress()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1348
    .end local v4    # "device":Landroid/bluetooth/BluetoothDevice;
    :cond_40
    goto :goto_1a

    .line 1349
    :cond_41
    return-object v0

    .line 1341
    .end local v2    # "activeDevices":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    :goto_42
    return-object v0
.end method

.method declared-synchronized isBluetoothScoOn()Z
    .registers 4

    monitor-enter p0

    .line 543
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_b

    goto :goto_1c

    .line 546
    :cond_b
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v2}, Landroid/bluetooth/BluetoothHeadset;->getAudioState(Landroid/bluetooth/BluetoothDevice;)I

    move-result v0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_1a

    const/16 v2, 0xc

    if-ne v0, v2, :cond_18

    const/4 v1, 0x1

    :cond_18
    monitor-exit p0

    return v1

    .line 542
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    :catchall_1a
    move-exception v0

    goto :goto_1e

    .line 544
    :cond_1c
    :goto_1c
    monitor-exit p0

    return v1

    .line 542
    :goto_1e
    monitor-exit p0

    throw v0
.end method

.method declared-synchronized isInbandRingingEnabled()Z
    .registers 5

    monitor-enter p0

    .line 552
    const/4 v0, 0x0

    .line 553
    .local v0, "status":Z
    :try_start_2
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    if-eqz v1, :cond_14

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v1, :cond_14

    .line 554
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothHeadset;->isInbandRingingEnabled()Z

    move-result v1

    move v0, v1

    goto :goto_14

    .line 551
    .end local v0    # "status":Z
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    :catchall_12
    move-exception v0

    goto :goto_31

    .line 556
    .restart local v0    # "status":Z
    :cond_14
    :goto_14
    sget-boolean v1, Lcom/android/server/audio/AudioService;->DEBUG_DEVICES:Z

    if-eqz v1, :cond_2f

    .line 557
    const-string v1, "AS.BtHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "isInbandRingingEnabled() = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2f
    .catchall {:try_start_2 .. :try_end_2f} :catchall_12

    .line 559
    :cond_2f
    monitor-exit p0

    return v0

    .line 551
    .end local v0    # "status":Z
    :goto_31
    monitor-exit p0

    throw v0
.end method

.method declared-synchronized isNextBtActiveDeviceAvailableForMusic()Z
    .registers 5
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "AudioDeviceBroker.mDeviceStateLock"
        }
    .end annotation

    monitor-enter p0

    .line 370
    const/4 v0, 0x0

    .line 371
    .local v0, "status":Z
    :try_start_2
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;

    if-eqz v1, :cond_2f

    .line 372
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothA2dp;->isFallbackDeviceUsable()Z

    move-result v1

    move v0, v1

    .line 373
    sget-boolean v1, Lcom/android/server/audio/AudioService;->DEBUG_DEVICES:Z

    if-eqz v1, :cond_2a

    .line 374
    const-string v1, "AS.BtHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "A2DP isFallbackDeviceUsable()="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_2 .. :try_end_27} :catchall_28

    goto :goto_2a

    .line 369
    .end local v0    # "status":Z
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    :catchall_28
    move-exception v0

    goto :goto_57

    .line 376
    .restart local v0    # "status":Z
    :cond_2a
    :goto_2a
    const/4 v1, 0x1

    if-ne v0, v1, :cond_2f

    .line 377
    monitor-exit p0

    return v0

    .line 380
    :cond_2f
    :try_start_2f
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    if-eqz v1, :cond_55

    .line 381
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothLeAudio;->isFallbackDeviceUsable()Z

    move-result v1

    move v0, v1

    .line 382
    sget-boolean v1, Lcom/android/server/audio/AudioService;->DEBUG_DEVICES:Z

    if-eqz v1, :cond_55

    .line 383
    const-string v1, "AS.BtHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "mLeAudio isFallbackDeviceUsable()="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_55
    .catchall {:try_start_2f .. :try_end_55} :catchall_28

    .line 386
    :cond_55
    monitor-exit p0

    return v0

    .line 369
    .end local v0    # "status":Z
    :goto_57
    monitor-exit p0

    throw v0
.end method

.method declared-synchronized isProfilePoxyConnected(I)Z
    .registers 5
    .param p1, "profile"    # I

    monitor-enter p0

    .line 869
    const/4 v0, 0x0

    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_28

    .line 884
    monitor-exit p0

    return v1

    .line 877
    :sswitch_8
    :try_start_8
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;
    :try_end_a
    .catchall {:try_start_8 .. :try_end_a} :catchall_f

    if-eqz v2, :cond_d

    move v0, v1

    :cond_d
    monitor-exit p0

    return v0

    .line 868
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "profile":I
    :catchall_f
    move-exception p1

    goto :goto_26

    .line 875
    .restart local p1    # "profile":I
    :sswitch_11
    :try_start_11
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mHearingAid:Landroid/bluetooth/BluetoothHearingAid;
    :try_end_13
    .catchall {:try_start_11 .. :try_end_13} :catchall_f

    if-eqz v2, :cond_16

    move v0, v1

    :cond_16
    monitor-exit p0

    return v0

    .line 873
    :sswitch_18
    :try_start_18
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;
    :try_end_1a
    .catchall {:try_start_18 .. :try_end_1a} :catchall_f

    if-eqz v2, :cond_1d

    move v0, v1

    :cond_1d
    monitor-exit p0

    return v0

    .line 871
    :sswitch_1f
    :try_start_1f
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;
    :try_end_21
    .catchall {:try_start_1f .. :try_end_21} :catchall_f

    if-eqz v2, :cond_24

    move v0, v1

    :cond_24
    monitor-exit p0

    return v0

    .line 868
    .end local p1    # "profile":I
    :goto_26
    monitor-exit p0

    throw p1

    :sswitch_data_28
    .sparse-switch
        0x1 -> :sswitch_1f
        0x2 -> :sswitch_18
        0x15 -> :sswitch_11
        0x16 -> :sswitch_8
    .end sparse-switch
.end method

.method declared-synchronized onAudioServerDiedRestoreA2dp()V
    .registers 5

    monitor-enter p0

    .line 255
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v0}, Lcom/android/server/audio/AudioDeviceBroker;->getBluetoothA2dpEnabled()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 256
    const/4 v0, 0x0

    goto :goto_d

    :cond_b
    const/16 v0, 0xa

    .line 257
    .local v0, "forMed":I
    :goto_d
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    const-string/jumbo v2, "onAudioServerDied()"

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v0, v2}, Lcom/android/server/audio/AudioDeviceBroker;->setForceUse_Async(IILjava/lang/String;)V
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_18

    .line 258
    monitor-exit p0

    return-void

    .line 254
    .end local v0    # "forMed":I
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    :catchall_18
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized onBroadcastScoConnectionState(I)V
    .registers 5
    .param p1, "state"    # I

    monitor-enter p0

    .line 650
    :try_start_1
    iget v0, p0, Lcom/android/server/audio/BtHelper;->mScoConnectionState:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_21

    if-ne p1, v0, :cond_7

    .line 651
    monitor-exit p0

    return-void

    .line 653
    :cond_7
    :try_start_7
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.ACTION_SCO_AUDIO_STATE_UPDATED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 654
    .local v0, "newIntent":Landroid/content/Intent;
    const-string v1, "android.media.extra.SCO_AUDIO_STATE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 655
    const-string v1, "android.media.extra.SCO_AUDIO_PREVIOUS_STATE"

    iget v2, p0, Lcom/android/server/audio/BtHelper;->mScoConnectionState:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 657
    invoke-direct {p0, v0}, Lcom/android/server/audio/BtHelper;->sendStickyBroadcastToAll(Landroid/content/Intent;)V

    .line 658
    iput p1, p0, Lcom/android/server/audio/BtHelper;->mScoConnectionState:I
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_21

    .line 659
    monitor-exit p0

    return-void

    .line 649
    .end local v0    # "newIntent":Landroid/content/Intent;
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "state":I
    :catchall_21
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized onBtProfileConnected(ILandroid/bluetooth/BluetoothProfile;)V
    .registers 13
    .param p1, "profile"    # I
    .param p2, "proxy"    # Landroid/bluetooth/BluetoothProfile;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "AudioDeviceBroker.this.mDeviceStateLock"
        }
    .end annotation

    monitor-enter p0

    .line 745
    :try_start_1
    sget-object v0, Lcom/android/server/audio/AudioService;->sDeviceLogger:Lcom/android/server/utils/EventLogger;

    new-instance v1, Lcom/android/server/utils/EventLogger$StringEvent;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BT profile "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 746
    invoke-static {p1}, Landroid/bluetooth/BluetoothProfile;->getProfileName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " connected to proxy "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/server/utils/EventLogger$StringEvent;-><init>(Ljava/lang/String;)V

    const-string v2, "AS.BtHelper"

    .line 747
    invoke-virtual {v1, v2}, Lcom/android/server/utils/EventLogger$Event;->printLog(Ljava/lang/String;)Lcom/android/server/utils/EventLogger$Event;

    move-result-object v1

    .line 745
    invoke-virtual {v0, v1}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    .line 748
    if-nez p2, :cond_4c

    .line 749
    const-string v0, "AS.BtHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onBtProfileConnected: null proxy for profile: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_47
    .catchall {:try_start_1 .. :try_end_47} :catchall_49

    .line 750
    monitor-exit p0

    return-void

    .line 744
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "profile":I
    .end local p2    # "proxy":Landroid/bluetooth/BluetoothProfile;
    :catchall_49
    move-exception p1

    goto/16 :goto_1ad

    .line 752
    .restart local p1    # "profile":I
    .restart local p2    # "proxy":Landroid/bluetooth/BluetoothProfile;
    :cond_4c
    sparse-switch p1, :sswitch_data_1b0

    .line 790
    :try_start_4f
    const-string v0, "AS.BtHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onBtProfileConnected: Not a valid profile to connect "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 791
    invoke-static {p1}, Landroid/bluetooth/BluetoothProfile;->getProfileName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 790
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6a
    .catchall {:try_start_4f .. :try_end_6a} :catchall_49

    .line 792
    monitor-exit p0

    return-void

    .line 769
    :sswitch_6c
    :try_start_6c
    move-object v0, p2

    check-cast v0, Landroid/bluetooth/BluetoothLeAudio;

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_75
    .catchall {:try_start_6c .. :try_end_75} :catchall_49

    if-eqz v0, :cond_79

    .line 770
    monitor-exit p0

    return-void

    .line 772
    .restart local p0    # "this":Lcom/android/server/audio/BtHelper;
    :cond_79
    :try_start_79
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    if-eqz v0, :cond_88

    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCallback:Lcom/android/server/audio/BtHelper$MyLeAudioCallback;

    if-eqz v0, :cond_88

    .line 773
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCallback:Lcom/android/server/audio/BtHelper$MyLeAudioCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothLeAudio;->unregisterCallback(Landroid/bluetooth/BluetoothLeAudio$Callback;)V

    .line 775
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    :cond_88
    move-object v0, p2

    check-cast v0, Landroid/bluetooth/BluetoothLeAudio;

    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    .line 776
    new-instance v0, Lcom/android/server/audio/BtHelper$MyLeAudioCallback;

    invoke-direct {v0, p0}, Lcom/android/server/audio/BtHelper$MyLeAudioCallback;-><init>(Lcom/android/server/audio/BtHelper;)V

    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCallback:Lcom/android/server/audio/BtHelper$MyLeAudioCallback;

    .line 777
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mContext:Landroid/content/Context;

    .line 778
    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCallback:Lcom/android/server/audio/BtHelper$MyLeAudioCallback;

    .line 777
    invoke-virtual {v0, v1, v2}, Landroid/bluetooth/BluetoothLeAudio;->registerCallback(Ljava/util/concurrent/Executor;Landroid/bluetooth/BluetoothLeAudio$Callback;)V

    .line 779
    goto :goto_d0

    .line 763
    :sswitch_a2
    move-object v0, p2

    check-cast v0, Landroid/bluetooth/BluetoothHearingAid;

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mHearingAid:Landroid/bluetooth/BluetoothHearingAid;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_ab
    .catchall {:try_start_79 .. :try_end_ab} :catchall_49

    if-eqz v0, :cond_af

    .line 764
    monitor-exit p0

    return-void

    .line 766
    .restart local p0    # "this":Lcom/android/server/audio/BtHelper;
    :cond_af
    :try_start_af
    move-object v0, p2

    check-cast v0, Landroid/bluetooth/BluetoothHearingAid;

    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mHearingAid:Landroid/bluetooth/BluetoothHearingAid;
    :try_end_b4
    .catchall {:try_start_af .. :try_end_b4} :catchall_49

    .line 767
    goto :goto_d0

    .line 783
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    :sswitch_b5
    monitor-exit p0

    return-void

    .line 786
    .restart local p0    # "this":Lcom/android/server/audio/BtHelper;
    :sswitch_b7
    :try_start_b7
    move-object v0, p2

    check-cast v0, Landroid/bluetooth/BluetoothHidHost;

    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mHidHost:Landroid/bluetooth/BluetoothHidHost;

    .line 787
    goto :goto_d0

    .line 757
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    :sswitch_bd
    move-object v0, p2

    check-cast v0, Landroid/bluetooth/BluetoothA2dp;

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_c6
    .catchall {:try_start_b7 .. :try_end_c6} :catchall_49

    if-eqz v0, :cond_ca

    .line 758
    monitor-exit p0

    return-void

    .line 760
    .restart local p0    # "this":Lcom/android/server/audio/BtHelper;
    :cond_ca
    :try_start_ca
    move-object v0, p2

    check-cast v0, Landroid/bluetooth/BluetoothA2dp;

    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;

    .line 761
    nop

    .line 796
    :goto_d0
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 797
    .local v0, "adapter":Landroid/bluetooth/BluetoothAdapter;
    if-nez v0, :cond_f3

    .line 798
    const-string v1, "AS.BtHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onBtProfileConnected: Null BluetoothAdapter when connecting profile: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 799
    invoke-static {p1}, Landroid/bluetooth/BluetoothProfile;->getProfileName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 798
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f1
    .catchall {:try_start_ca .. :try_end_f1} :catchall_49

    .line 800
    monitor-exit p0

    return-void

    .line 803
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    :cond_f3
    const/4 v1, 0x4

    if-ne p1, v1, :cond_f8

    .line 804
    monitor-exit p0

    return-void

    .line 806
    .restart local p0    # "this":Lcom/android/server/audio/BtHelper;
    :cond_f8
    :try_start_f8
    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothAdapter;->getActiveDevices(I)Ljava/util/List;

    move-result-object v1

    .line 807
    .local v1, "activeDevices":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1a3

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_10b

    goto/16 :goto_1a3

    .line 810
    :cond_10b
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/BluetoothDevice;

    .line 811
    .local v3, "device":Landroid/bluetooth/BluetoothDevice;
    sparse-switch p1, :sswitch_data_1ce

    .line 854
    const-string v2, "AS.BtHelper"

    const-string v4, "Invalid profile! onBtProfileConnected"

    invoke-static {v2, v4}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1a1

    .line 823
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    :sswitch_11d
    iget-object v4, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v4, v3}, Landroid/bluetooth/BluetoothLeAudio;->getGroupId(Landroid/bluetooth/BluetoothDevice;)I

    move-result v4
    :try_end_123
    .catchall {:try_start_f8 .. :try_end_123} :catchall_49

    .line 824
    .local v4, "groupId":I
    const/4 v5, 0x0

    .line 826
    .local v5, "btLeCodecStatus":Landroid/bluetooth/BluetoothLeAudioCodecStatus;
    :try_start_124
    iget-object v6, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v6, v4}, Landroid/bluetooth/BluetoothLeAudio;->getCodecStatus(I)Landroid/bluetooth/BluetoothLeAudioCodecStatus;

    move-result-object v6
    :try_end_12a
    .catch Ljava/lang/Exception; {:try_start_124 .. :try_end_12a} :catch_12c
    .catchall {:try_start_124 .. :try_end_12a} :catchall_49

    move-object v5, v6

    .line 829
    goto :goto_144

    .line 827
    :catch_12c
    move-exception v6

    nop

    .line 828
    .local v6, "e":Ljava/lang/Exception;
    :try_start_12e
    const-string v7, "AS.BtHelper"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Exception while getting status of "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 830
    .end local v6    # "e":Ljava/lang/Exception;
    :goto_144
    if-nez v5, :cond_166

    .line 831
    const-string v2, "AS.BtHelper"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "onBtProfileConnected null LE codec status for groupId: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", device: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 833
    goto :goto_1a1

    .line 835
    :cond_166
    nop

    .line 836
    invoke-virtual {v5}, Landroid/bluetooth/BluetoothLeAudioCodecStatus;->getOutputCodecSelectableCapabilities()Ljava/util/List;

    move-result-object v6

    .line 837
    .local v6, "outputCodecConfigs":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;"
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_17a

    .line 838
    nop

    .line 839
    const/4 v7, 0x1

    invoke-static {v2, v7}, Landroid/media/BluetoothProfileConnectionInfo;->createLeAudioInfo(ZZ)Landroid/media/BluetoothProfileConnectionInfo;

    move-result-object v7

    .line 841
    .local v7, "bpci":Landroid/media/BluetoothProfileConnectionInfo;
    invoke-direct {p0, v3, v7}, Lcom/android/server/audio/BtHelper;->postBluetoothActiveDevice(Landroid/bluetooth/BluetoothDevice;Landroid/media/BluetoothProfileConnectionInfo;)V

    .line 843
    .end local v7    # "bpci":Landroid/media/BluetoothProfileConnectionInfo;
    :cond_17a
    nop

    .line 844
    invoke-virtual {v5}, Landroid/bluetooth/BluetoothLeAudioCodecStatus;->getInputCodecSelectableCapabilities()Ljava/util/List;

    move-result-object v7

    .line 845
    .local v7, "inputCodecConfigs":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;"
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_18d

    .line 846
    nop

    .line 847
    invoke-static {v2, v2}, Landroid/media/BluetoothProfileConnectionInfo;->createLeAudioInfo(ZZ)Landroid/media/BluetoothProfileConnectionInfo;

    move-result-object v2

    .line 849
    .local v2, "bpci":Landroid/media/BluetoothProfileConnectionInfo;
    invoke-direct {p0, v3, v2}, Lcom/android/server/audio/BtHelper;->postBluetoothActiveDevice(Landroid/bluetooth/BluetoothDevice;Landroid/media/BluetoothProfileConnectionInfo;)V

    .line 851
    .end local v2    # "bpci":Landroid/media/BluetoothProfileConnectionInfo;
    .end local v4    # "groupId":I
    .end local v5    # "btLeCodecStatus":Landroid/bluetooth/BluetoothLeAudioCodecStatus;
    .end local v6    # "outputCodecConfigs":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;"
    .end local v7    # "inputCodecConfigs":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothLeAudioCodecConfig;>;"
    :cond_18d
    goto :goto_1a1

    .line 818
    :sswitch_18e
    nop

    .line 819
    invoke-static {v2}, Landroid/media/BluetoothProfileConnectionInfo;->createHearingAidInfo(Z)Landroid/media/BluetoothProfileConnectionInfo;

    move-result-object v2

    .line 820
    .restart local v2    # "bpci":Landroid/media/BluetoothProfileConnectionInfo;
    invoke-direct {p0, v3, v2}, Lcom/android/server/audio/BtHelper;->postBluetoothActiveDevice(Landroid/bluetooth/BluetoothDevice;Landroid/media/BluetoothProfileConnectionInfo;)V

    .line 821
    .end local v2    # "bpci":Landroid/media/BluetoothProfileConnectionInfo;
    goto :goto_1a1

    .line 813
    :sswitch_197
    nop

    .line 814
    const/4 v4, -0x1

    invoke-static {v2, v4}, Landroid/media/BluetoothProfileConnectionInfo;->createA2dpInfo(ZI)Landroid/media/BluetoothProfileConnectionInfo;

    move-result-object v2

    .line 815
    .restart local v2    # "bpci":Landroid/media/BluetoothProfileConnectionInfo;
    invoke-direct {p0, v3, v2}, Lcom/android/server/audio/BtHelper;->postBluetoothActiveDevice(Landroid/bluetooth/BluetoothDevice;Landroid/media/BluetoothProfileConnectionInfo;)V
    :try_end_1a0
    .catchall {:try_start_12e .. :try_end_1a0} :catchall_49

    .line 816
    .end local v2    # "bpci":Landroid/media/BluetoothProfileConnectionInfo;
    nop

    .line 857
    :goto_1a1
    monitor-exit p0

    return-void

    .line 808
    .end local v3    # "device":Landroid/bluetooth/BluetoothDevice;
    :cond_1a3
    :goto_1a3
    monitor-exit p0

    return-void

    .line 754
    .end local v0    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local v1    # "activeDevices":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    :sswitch_1a5
    :try_start_1a5
    move-object v0, p2

    check-cast v0, Landroid/bluetooth/BluetoothHeadset;

    invoke-direct {p0, v0}, Lcom/android/server/audio/BtHelper;->onHeadsetProfileConnected(Landroid/bluetooth/BluetoothHeadset;)V
    :try_end_1ab
    .catchall {:try_start_1a5 .. :try_end_1ab} :catchall_49

    .line 755
    monitor-exit p0

    return-void

    .line 744
    .end local p1    # "profile":I
    .end local p2    # "proxy":Landroid/bluetooth/BluetoothProfile;
    :goto_1ad
    monitor-exit p0

    throw p1

    nop

    :sswitch_data_1b0
    .sparse-switch
        0x1 -> :sswitch_1a5
        0x2 -> :sswitch_bd
        0x4 -> :sswitch_b7
        0xb -> :sswitch_b5
        0x15 -> :sswitch_a2
        0x16 -> :sswitch_6c
        0x1a -> :sswitch_b5
    .end sparse-switch

    :sswitch_data_1ce
    .sparse-switch
        0x2 -> :sswitch_197
        0x15 -> :sswitch_18e
        0x16 -> :sswitch_11d
    .end sparse-switch
.end method

.method declared-synchronized onBtProfileDisconnected(I)V
    .registers 6
    .param p1, "profile"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "AudioDeviceBroker.this.mDeviceStateLock"
        }
    .end annotation

    monitor-enter p0

    .line 676
    :try_start_1
    sget-object v0, Lcom/android/server/audio/AudioService;->sDeviceLogger:Lcom/android/server/utils/EventLogger;

    new-instance v1, Lcom/android/server/utils/EventLogger$StringEvent;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BT profile "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 677
    invoke-static {p1}, Landroid/bluetooth/BluetoothProfile;->getProfileName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " disconnected"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/server/utils/EventLogger$StringEvent;-><init>(Ljava/lang/String;)V

    const-string v2, "AS.BtHelper"

    .line 678
    invoke-virtual {v1, v2}, Lcom/android/server/utils/EventLogger$Event;->printLog(Ljava/lang/String;)Lcom/android/server/utils/EventLogger$Event;

    move-result-object v1

    .line 676
    invoke-virtual {v0, v1}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    .line 679
    const/4 v0, 0x0

    sparse-switch p1, :sswitch_data_7a

    .line 710
    const-string v0, "AS.BtHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onBtProfileDisconnected: Not a valid profile to disconnect "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 711
    invoke-static {p1}, Landroid/bluetooth/BluetoothProfile;->getProfileName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 710
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_76

    .line 675
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "profile":I
    :catchall_4b
    move-exception p1

    goto :goto_78

    .line 699
    .restart local p1    # "profile":I
    :sswitch_4d
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudioBroadcastCodec:I

    .line 700
    goto :goto_76

    .line 691
    :sswitch_51
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    if-eqz v1, :cond_60

    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCallback:Lcom/android/server/audio/BtHelper$MyLeAudioCallback;

    if-eqz v1, :cond_60

    .line 692
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCallback:Lcom/android/server/audio/BtHelper$MyLeAudioCallback;

    invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothLeAudio;->unregisterCallback(Landroid/bluetooth/BluetoothLeAudio$Callback;)V

    .line 694
    :cond_60
    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    .line 695
    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCallback:Lcom/android/server/audio/BtHelper$MyLeAudioCallback;

    .line 696
    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudioCodecConfig:Landroid/bluetooth/BluetoothLeAudioCodecConfig;

    .line 697
    goto :goto_76

    .line 688
    :sswitch_67
    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mHearingAid:Landroid/bluetooth/BluetoothHearingAid;

    .line 689
    goto :goto_76

    .line 703
    :sswitch_6a
    goto :goto_76

    .line 706
    :sswitch_6b
    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mHidHost:Landroid/bluetooth/BluetoothHidHost;

    .line 707
    goto :goto_76

    .line 684
    :sswitch_6e
    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;

    .line 685
    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mA2dpCodecConfig:Landroid/bluetooth/BluetoothCodecConfig;

    .line 686
    goto :goto_76

    .line 681
    :sswitch_73
    iput-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadset:Landroid/bluetooth/BluetoothHeadset;
    :try_end_75
    .catchall {:try_start_1 .. :try_end_75} :catchall_4b

    .line 682
    nop

    .line 714
    :goto_76
    monitor-exit p0

    return-void

    .line 675
    .end local p1    # "profile":I
    :goto_78
    monitor-exit p0

    throw p1

    :sswitch_data_7a
    .sparse-switch
        0x1 -> :sswitch_73
        0x2 -> :sswitch_6e
        0x4 -> :sswitch_6b
        0xb -> :sswitch_6a
        0x15 -> :sswitch_67
        0x16 -> :sswitch_51
        0x1a -> :sswitch_4d
    .end sparse-switch
.end method

.method declared-synchronized onReceiveBtEvent(Landroid/content/Intent;)V
    .registers 8
    .param p1, "intent"    # Landroid/content/Intent;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "AudioDeviceBroker.this.mDeviceStateLock"
        }
    .end annotation

    monitor-enter p0

    .line 417
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 419
    .local v0, "action":Ljava/lang/String;
    const-string v1, "AS.BtHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onReceiveBtEvent action: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " mScoAudioState: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    const-string v1, "android.bluetooth.headset.profile.action.ACTIVE_DEVICE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a5

    .line 421
    const-string v1, "android.bluetooth.device.extra.DEVICE"

    const-class v2, Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .line 423
    .local v1, "btDevice":Landroid/bluetooth/BluetoothDevice;
    sget-boolean v2, Lcom/android/server/audio/AudioService;->DEBUG_DEVICES:Z

    if-eqz v2, :cond_57

    .line 424
    const-string v2, "AS.BtHelper"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "receiveBtEvent() BTactiveDeviceChanged, btDevice="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_57

    .line 416
    .end local v0    # "action":Ljava/lang/String;
    .end local v1    # "btDevice":Landroid/bluetooth/BluetoothDevice;
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "intent":Landroid/content/Intent;
    :catchall_54
    move-exception p1

    goto/16 :goto_e9

    .line 426
    .restart local v0    # "action":Ljava/lang/String;
    .restart local v1    # "btDevice":Landroid/bluetooth/BluetoothDevice;
    .restart local p1    # "intent":Landroid/content/Intent;
    :cond_57
    :goto_57
    if-eqz v1, :cond_84

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lcom/android/server/audio/BtHelper;->isProfilePoxyConnected(I)Z

    move-result v2

    if-nez v2, :cond_84

    .line 427
    sget-object v2, Lcom/android/server/audio/AudioService;->sDeviceLogger:Lcom/android/server/utils/EventLogger;

    new-instance v3, Lcom/android/server/utils/EventLogger$StringEvent;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onReceiveBtEvent ACTION_ACTIVE_DEVICE_CHANGED received with null profile proxy for device: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/android/server/utils/EventLogger$StringEvent;-><init>(Ljava/lang/String;)V

    const-string v4, "AS.BtHelper"

    .line 430
    invoke-virtual {v3, v4}, Lcom/android/server/utils/EventLogger$Event;->printLog(Ljava/lang/String;)Lcom/android/server/utils/EventLogger$Event;

    move-result-object v3

    .line 427
    invoke-virtual {v2, v3}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V
    :try_end_82
    .catchall {:try_start_1 .. :try_end_82} :catchall_54

    .line 431
    monitor-exit p0

    return-void

    .line 435
    :cond_84
    :try_start_84
    const-string v2, "android.bluetooth.device.extra.NAME"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 436
    .local v2, "broadcastType":Ljava/lang/String;
    if-eqz v2, :cond_a1

    const-string v3, "fake_hfp_broadcast"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a1

    .line 437
    sget-boolean v3, Lcom/android/server/audio/AudioService;->DEBUG_DEVICES:Z

    if-eqz v3, :cond_9f

    .line 438
    const-string v3, "AS.BtHelper"

    const-string v4, "Fake HFP active device broadcast,return"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9f
    .catchall {:try_start_84 .. :try_end_9f} :catchall_54

    .line 440
    :cond_9f
    monitor-exit p0

    return-void

    .line 442
    :cond_a1
    :try_start_a1
    invoke-virtual {p0, v1}, Lcom/android/server/audio/BtHelper;->onSetBtScoActiveDevice(Landroid/bluetooth/BluetoothDevice;)V

    .line 443
    .end local v1    # "btDevice":Landroid/bluetooth/BluetoothDevice;
    .end local v2    # "broadcastType":Ljava/lang/String;
    :cond_a4
    goto :goto_e7

    :cond_a5
    const-string v1, "android.bluetooth.headset.profile.action.AUDIO_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a4

    .line 444
    const-string v1, "android.bluetooth.profile.extra.STATE"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 445
    .local v1, "btState":I
    const/16 v2, 0xc

    if-ne v1, v2, :cond_bb

    .line 446
    const-string v2, "AudioConnected"

    goto :goto_bd

    :cond_bb
    const-string v2, "AudioDisconnected"

    :goto_bd
    nop

    .line 447
    .local v2, "btStateInfo":Ljava/lang/String;
    const-string v3, "AS.BtHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "receiveBtEvent ACTION_AUDIO_STATE_CHANGED: btState="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "{"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v5, "}"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    invoke-direct {p0, v1}, Lcom/android/server/audio/BtHelper;->onScoAudioStateChanged(I)V
    :try_end_e7
    .catchall {:try_start_a1 .. :try_end_e7} :catchall_54

    .line 451
    .end local v1    # "btState":I
    .end local v2    # "btStateInfo":Ljava/lang/String;
    :goto_e7
    monitor-exit p0

    return-void

    .line 416
    .end local v0    # "action":Ljava/lang/String;
    .end local p1    # "intent":Landroid/content/Intent;
    :goto_e9
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized onSetBtScoActiveDevice(Landroid/bluetooth/BluetoothDevice;)V
    .registers 6
    .param p1, "btDevice"    # Landroid/bluetooth/BluetoothDevice;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "AudioDeviceBroker.this.mDeviceStateLock"
        }
    .end annotation

    monitor-enter p0

    .line 1035
    :try_start_1
    const-string v0, "AS.BtHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSetBtScoActiveDevice: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-direct {p0, v2}, Lcom/android/server/audio/BtHelper;->getAnonymizedAddress(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1036
    invoke-direct {p0, p1}, Lcom/android/server/audio/BtHelper;->getAnonymizedAddress(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1035
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1037
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    .line 1038
    .local v0, "previousActiveDevice":Landroid/bluetooth/BluetoothDevice;
    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_40

    if-eqz v1, :cond_34

    .line 1039
    monitor-exit p0

    return-void

    .line 1043
    :cond_34
    :try_start_34
    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_42

    .line 1044
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioDeviceBroker;->resetBluetoothScoOfApp()V

    goto :goto_42

    .line 1034
    .end local v0    # "previousActiveDevice":Landroid/bluetooth/BluetoothDevice;
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "btDevice":Landroid/bluetooth/BluetoothDevice;
    :catchall_40
    move-exception p1

    goto :goto_9d

    .line 1046
    .restart local v0    # "previousActiveDevice":Landroid/bluetooth/BluetoothDevice;
    .restart local p1    # "btDevice":Landroid/bluetooth/BluetoothDevice;
    :cond_42
    :goto_42
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/audio/BtHelper;->handleBtScoActiveDeviceChange(Landroid/bluetooth/BluetoothDevice;Z)Z

    move-result v1

    if-nez v1, :cond_64

    .line 1047
    const-string v1, "AS.BtHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onSetBtScoActiveDevice() failed to remove previous device "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1048
    invoke-direct {p0, v0}, Lcom/android/server/audio/BtHelper;->getAnonymizedAddress(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1047
    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1050
    :cond_64
    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lcom/android/server/audio/BtHelper;->handleBtScoActiveDeviceChange(Landroid/bluetooth/BluetoothDevice;Z)Z

    move-result v1

    if-nez v1, :cond_87

    .line 1051
    const-string v1, "AS.BtHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onSetBtScoActiveDevice() failed to add new device "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1052
    invoke-direct {p0, p1}, Lcom/android/server/audio/BtHelper;->getAnonymizedAddress(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1051
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1054
    const/4 p1, 0x0

    .line 1056
    :cond_87
    iput-object p1, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    .line 1057
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mBluetoothHeadsetDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v1, :cond_96

    .line 1061
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioDeviceBroker;->resetBluetoothScoOfApp()V

    .line 1062
    invoke-virtual {p0}, Lcom/android/server/audio/BtHelper;->resetBluetoothSco()V

    goto :goto_9b

    .line 1065
    :cond_96
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v1}, Lcom/android/server/audio/AudioDeviceBroker;->restartScoInVoipCall()V
    :try_end_9b
    .catchall {:try_start_34 .. :try_end_9b} :catchall_40

    .line 1067
    :goto_9b
    monitor-exit p0

    return-void

    .line 1034
    .end local v0    # "previousActiveDevice":Landroid/bluetooth/BluetoothDevice;
    .end local p1    # "btDevice":Landroid/bluetooth/BluetoothDevice;
    :goto_9d
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized onSystemReady()V
    .registers 6
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "AudioDeviceBroker.this.mDeviceStateLock"
        }
    .end annotation

    monitor-enter p0

    .line 225
    const/4 v0, -0x1

    :try_start_2
    iput v0, p0, Lcom/android/server/audio/BtHelper;->mScoConnectionState:I

    .line 226
    invoke-virtual {p0}, Lcom/android/server/audio/BtHelper;->resetBluetoothSco()V

    .line 227
    invoke-direct {p0}, Lcom/android/server/audio/BtHelper;->getBluetoothHeadset()Z

    .line 231
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.SCO_AUDIO_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 232
    .local v0, "newIntent":Landroid/content/Intent;
    const-string v1, "android.media.extra.SCO_AUDIO_STATE"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 234
    invoke-direct {p0, v0}, Lcom/android/server/audio/BtHelper;->sendStickyBroadcastToAll(Landroid/content/Intent;)V

    .line 236
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    .line 237
    .local v1, "adapter":Landroid/bluetooth/BluetoothAdapter;
    if-eqz v1, :cond_6f

    .line 238
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/4 v4, 0x2

    invoke-virtual {v1, v2, v3, v4}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    .line 240
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/16 v4, 0xb

    invoke-virtual {v1, v2, v3, v4}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    .line 242
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/16 v4, 0x15

    invoke-virtual {v1, v2, v3, v4}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    .line 244
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/16 v4, 0x16

    invoke-virtual {v1, v2, v3, v4}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    .line 246
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/16 v4, 0x1a

    invoke-virtual {v1, v2, v3, v4}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    .line 249
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v2}, Lcom/android/server/audio/AudioDeviceBroker;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/audio/BtHelper;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/4 v4, 0x4

    invoke-virtual {v1, v2, v3, v4}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z
    :try_end_6c
    .catchall {:try_start_2 .. :try_end_6c} :catchall_6d

    goto :goto_6f

    .line 224
    .end local v0    # "newIntent":Landroid/content/Intent;
    .end local v1    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    :catchall_6d
    move-exception v0

    goto :goto_71

    .line 252
    .restart local v0    # "newIntent":Landroid/content/Intent;
    .restart local v1    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    :cond_6f
    :goto_6f
    monitor-exit p0

    return-void

    .line 224
    .end local v0    # "newIntent":Landroid/content/Intent;
    .end local v1    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    :goto_71
    monitor-exit p0

    throw v0
.end method

.method declared-synchronized resetBluetoothSco()V
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "AudioDeviceBroker.this.mDeviceStateLock"
        }
    .end annotation

    monitor-enter p0

    .line 664
    const/4 v0, 0x0

    :try_start_2
    iput v0, p0, Lcom/android/server/audio/BtHelper;->mScoAudioState:I

    .line 665
    invoke-direct {p0, v0}, Lcom/android/server/audio/BtHelper;->broadcastScoConnectionState(I)V

    .line 667
    const-string v1, "BTAudiosuspend=false"

    invoke-static {v1}, Landroid/media/AudioSystem;->setParameters(Ljava/lang/String;)I

    .line 668
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v1, v0}, Lcom/android/server/audio/AudioDeviceBroker;->clearA2dpSuspended(Z)V

    .line 669
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    invoke-virtual {v1, v0}, Lcom/android/server/audio/AudioDeviceBroker;->clearLeAudioSuspended(Z)V

    .line 670
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mDeviceBroker:Lcom/android/server/audio/AudioDeviceBroker;

    const-string/jumbo v2, "resetBluetoothSco"

    invoke-virtual {v1, v0, v2}, Lcom/android/server/audio/AudioDeviceBroker;->setBluetoothScoOn(ZLjava/lang/String;)V
    :try_end_1e
    .catchall {:try_start_2 .. :try_end_1e} :catchall_20

    .line 671
    monitor-exit p0

    return-void

    .line 663
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    :catchall_20
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setAvrcpAbsoluteVolumeIndex(I)V
    .registers 5
    .param p1, "index"    # I

    monitor-enter p0

    .line 266
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;

    if-nez v0, :cond_21

    .line 267
    sget-boolean v0, Lcom/android/server/audio/AudioService;->DEBUG_VOL:Z

    if-eqz v0, :cond_1f

    .line 268
    sget-object v0, Lcom/android/server/audio/AudioService;->sVolumeLogger:Lcom/android/server/utils/EventLogger;

    new-instance v1, Lcom/android/server/utils/EventLogger$StringEvent;

    const-string/jumbo v2, "setAvrcpAbsoluteVolumeIndex: bailing due to null mA2dp"

    invoke-direct {v1, v2}, Lcom/android/server/utils/EventLogger$StringEvent;-><init>(Ljava/lang/String;)V

    const-string v2, "AS.BtHelper"

    .line 269
    invoke-virtual {v1, v2}, Lcom/android/server/utils/EventLogger$Event;->printLog(Ljava/lang/String;)Lcom/android/server/utils/EventLogger$Event;

    move-result-object v1

    .line 268
    invoke-virtual {v0, v1}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1d

    goto :goto_1f

    .line 265
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "index":I
    :catchall_1d
    move-exception p1

    goto :goto_71

    .line 271
    .restart local p1    # "index":I
    :cond_1f
    :goto_1f
    monitor-exit p0

    return-void

    .line 273
    :cond_21
    :try_start_21
    iget-boolean v0, p0, Lcom/android/server/audio/BtHelper;->mAvrcpAbsVolSupported:Z

    if-nez v0, :cond_3a

    .line 274
    sget-object v0, Lcom/android/server/audio/AudioService;->sVolumeLogger:Lcom/android/server/utils/EventLogger;

    new-instance v1, Lcom/android/server/utils/EventLogger$StringEvent;

    const-string/jumbo v2, "setAvrcpAbsoluteVolumeIndex: abs vol not supported "

    invoke-direct {v1, v2}, Lcom/android/server/utils/EventLogger$StringEvent;-><init>(Ljava/lang/String;)V

    const-string v2, "AS.BtHelper"

    .line 275
    invoke-virtual {v1, v2}, Lcom/android/server/utils/EventLogger$Event;->printLog(Ljava/lang/String;)Lcom/android/server/utils/EventLogger$Event;

    move-result-object v1

    .line 274
    invoke-virtual {v0, v1}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V
    :try_end_38
    .catchall {:try_start_21 .. :try_end_38} :catchall_1d

    .line 276
    monitor-exit p0

    return-void

    .line 278
    :cond_3a
    :try_start_3a
    sget-boolean v0, Lcom/android/server/audio/AudioService;->DEBUG_VOL:Z

    if-eqz v0, :cond_55

    .line 279
    const-string v0, "AS.BtHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setAvrcpAbsoluteVolumeIndex index="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    :cond_55
    sget-object v0, Lcom/android/server/audio/AudioService;->sVolumeLogger:Lcom/android/server/utils/EventLogger;

    new-instance v1, Lcom/android/server/audio/AudioServiceEvents$VolumeEvent;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p1}, Lcom/android/server/audio/AudioServiceEvents$VolumeEvent;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V
    :try_end_60
    .catchall {:try_start_3a .. :try_end_60} :catchall_1d

    .line 284
    :try_start_60
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mA2dp:Landroid/bluetooth/BluetoothA2dp;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothA2dp;->setAvrcpAbsoluteVolume(I)V
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_65} :catch_66
    .catchall {:try_start_60 .. :try_end_65} :catchall_1d

    .line 287
    goto :goto_6f

    .line 285
    :catch_66
    move-exception v0

    nop

    .line 286
    .local v0, "e":Ljava/lang/Exception;
    :try_start_68
    const-string v1, "AS.BtHelper"

    const-string v2, "Exception while changing abs volume"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6f
    .catchall {:try_start_68 .. :try_end_6f} :catchall_1d

    .line 288
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_6f
    monitor-exit p0

    return-void

    .line 265
    .end local p1    # "index":I
    :goto_71
    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setAvrcpAbsoluteVolumeSupported(Z)V
    .registers 5
    .param p1, "supported"    # Z

    monitor-enter p0

    .line 261
    :try_start_1
    iput-boolean p1, p0, Lcom/android/server/audio/BtHelper;->mAvrcpAbsVolSupported:Z

    .line 262
    const-string v0, "AS.BtHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setAvrcpAbsoluteVolumeSupported supported="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1c

    .line 263
    monitor-exit p0

    return-void

    .line 260
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "supported":Z
    :catchall_1c
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized setHearingAidVolume(IIZ)V
    .registers 8
    .param p1, "index"    # I
    .param p2, "streamType"    # I
    .param p3, "isHeadAidConnected"    # Z

    monitor-enter p0

    .line 621
    :try_start_1
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mHearingAid:Landroid/bluetooth/BluetoothHearingAid;

    if-nez v0, :cond_16

    .line 622
    sget-boolean v0, Lcom/android/server/audio/AudioService;->DEBUG_VOL:Z

    if-eqz v0, :cond_14

    .line 623
    const-string v0, "AS.BtHelper"

    const-string/jumbo v1, "setHearingAidVolume: null mHearingAid"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_12

    goto :goto_14

    .line 620
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "index":I
    .end local p2    # "streamType":I
    .end local p3    # "isHeadAidConnected":Z
    :catchall_12
    move-exception p1

    goto :goto_66

    .line 625
    .restart local p1    # "index":I
    .restart local p2    # "streamType":I
    .restart local p3    # "isHeadAidConnected":Z
    :cond_14
    :goto_14
    monitor-exit p0

    return-void

    .line 628
    :cond_16
    :try_start_16
    div-int/lit8 v0, p1, 0xa

    const/high16 v1, 0x8000000

    invoke-static {p2, v0, v1}, Landroid/media/AudioSystem;->getStreamVolumeDB(III)F

    move-result v0

    float-to-int v0, v0

    .line 630
    .local v0, "gainDB":I
    const/16 v1, -0x80

    if-ge v0, v1, :cond_25

    .line 631
    const/16 v0, -0x80

    .line 633
    :cond_25
    sget-boolean v1, Lcom/android/server/audio/AudioService;->DEBUG_VOL:Z

    if-eqz v1, :cond_48

    .line 634
    const-string v1, "AS.BtHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setHearingAidVolume: calling mHearingAid.setVolume idx="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " gain="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 638
    :cond_48
    if-eqz p3, :cond_55

    .line 639
    sget-object v1, Lcom/android/server/audio/AudioService;->sVolumeLogger:Lcom/android/server/utils/EventLogger;

    new-instance v2, Lcom/android/server/audio/AudioServiceEvents$VolumeEvent;

    const/4 v3, 0x3

    invoke-direct {v2, v3, p1, v0}, Lcom/android/server/audio/AudioServiceEvents$VolumeEvent;-><init>(III)V

    invoke-virtual {v1, v2}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V
    :try_end_55
    .catchall {:try_start_16 .. :try_end_55} :catchall_12

    .line 643
    :cond_55
    :try_start_55
    iget-object v1, p0, Lcom/android/server/audio/BtHelper;->mHearingAid:Landroid/bluetooth/BluetoothHearingAid;

    invoke-virtual {v1, v0}, Landroid/bluetooth/BluetoothHearingAid;->setVolume(I)V
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_5a} :catch_5b
    .catchall {:try_start_55 .. :try_end_5a} :catchall_12

    .line 646
    goto :goto_64

    .line 644
    :catch_5b
    move-exception v1

    nop

    .line 645
    .local v1, "e":Ljava/lang/Exception;
    :try_start_5d
    const-string v2, "AS.BtHelper"

    const-string v3, "Exception while setting hearing aid volume"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_64
    .catchall {:try_start_5d .. :try_end_64} :catchall_12

    .line 647
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_64
    monitor-exit p0

    return-void

    .line 620
    .end local v0    # "gainDB":I
    .end local p1    # "index":I
    .end local p2    # "streamType":I
    .end local p3    # "isHeadAidConnected":Z
    :goto_66
    monitor-exit p0

    throw p1
.end method

.method setLeAudioVolume(III)V
    .registers 14
    .param p1, "index"    # I
    .param p2, "maxIndex"    # I
    .param p3, "streamType"    # I

    .line 596
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    const-string v1, "AS.BtHelper"

    if-nez v0, :cond_11

    .line 597
    sget-boolean v0, Lcom/android/server/audio/AudioService;->DEBUG_VOL:Z

    if-eqz v0, :cond_10

    .line 598
    const-string/jumbo v0, "setLeAudioVolume: null mLeAudio"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    :cond_10
    return-void

    .line 603
    :cond_11
    int-to-double v2, p1

    const-wide v4, 0x406fe00000000000L    # 255.0

    mul-double/2addr v2, v4

    int-to-double v4, p2

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v0, v2

    .line 605
    .local v0, "volume":I
    sget-boolean v2, Lcom/android/server/audio/AudioService;->DEBUG_VOL:Z

    if-eqz v2, :cond_40

    .line 606
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setLeAudioVolume: calling mLeAudio.setVolume idx="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " volume="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    :cond_40
    sget-object v2, Lcom/android/server/audio/AudioService;->sVolumeLogger:Lcom/android/server/utils/EventLogger;

    new-instance v9, Lcom/android/server/audio/AudioServiceEvents$VolumeEvent;

    const/16 v4, 0xa

    const/4 v8, 0x0

    move-object v3, v9

    move v5, p3

    move v6, p1

    move v7, p2

    invoke-direct/range {v3 .. v8}, Lcom/android/server/audio/AudioServiceEvents$VolumeEvent;-><init>(IIIILjava/lang/String;)V

    invoke-virtual {v2, v9}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    .line 613
    :try_start_51
    iget-object v2, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v2, v0}, Landroid/bluetooth/BluetoothLeAudio;->setVolume(I)V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_56} :catch_57

    .line 616
    goto :goto_5d

    .line 614
    :catch_57
    move-exception v2

    .line 615
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "Exception while setting LE volume"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 617
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_5d
    return-void
.end method

.method setSpatialAudioState(Ljava/lang/String;Z)V
    .registers 6
    .param p1, "addresss"    # Ljava/lang/String;
    .param p2, "state"    # Z

    .line 1535
    sget-boolean v0, Lcom/android/server/audio/AudioService;->DEBUG_DEVICES:Z

    const-string v1, "AS.BtHelper"

    if-eqz v0, :cond_23

    .line 1536
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setSpatialAudioState, device address:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ,state:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1538
    :cond_23
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mHidHost:Landroid/bluetooth/BluetoothHidHost;

    if-nez v0, :cond_32

    .line 1539
    sget-boolean v0, Lcom/android/server/audio/AudioService;->DEBUG_VOL:Z

    if-eqz v0, :cond_31

    .line 1540
    const-string/jumbo v0, "setSpatialAudioState, mHidHost is null"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1542
    :cond_31
    return-void

    .line 1544
    :cond_32
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mHidHost:Landroid/bluetooth/BluetoothHidHost;

    invoke-virtual {v0, p1, p2}, Landroid/bluetooth/BluetoothHidHost;->setSpatialAudioMode(Ljava/lang/String;Z)V

    .line 1545
    return-void
.end method

.method declared-synchronized startBluetoothSco(ILjava/lang/String;)Z
    .registers 5
    .param p1, "scoAudioMode"    # I
    .param p2, "eventSource"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "AudioDeviceBroker.this.mDeviceStateLock"
        }
    .end annotation

    monitor-enter p0

    .line 567
    :try_start_1
    sget-object v0, Lcom/android/server/audio/AudioService;->sDeviceLogger:Lcom/android/server/utils/EventLogger;

    new-instance v1, Lcom/android/server/utils/EventLogger$StringEvent;

    invoke-direct {v1, p2}, Lcom/android/server/utils/EventLogger$StringEvent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    .line 568
    const/16 v0, 0xc

    invoke-direct {p0, v0, p1}, Lcom/android/server/audio/BtHelper;->requestScoState(II)Z

    move-result v0
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_13

    monitor-exit p0

    return v0

    .line 566
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "scoAudioMode":I
    .end local p2    # "eventSource":Ljava/lang/String;
    :catchall_13
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized stopBluetoothSco(Ljava/lang/String;)Z
    .registers 4
    .param p1, "eventSource"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "AudioDeviceBroker.this.mDeviceStateLock"
        }
    .end annotation

    monitor-enter p0

    .line 574
    :try_start_1
    sget-object v0, Lcom/android/server/audio/AudioService;->sDeviceLogger:Lcom/android/server/utils/EventLogger;

    new-instance v1, Lcom/android/server/utils/EventLogger$StringEvent;

    invoke-direct {v1, p1}, Lcom/android/server/utils/EventLogger$StringEvent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/android/server/utils/EventLogger;->enqueue(Lcom/android/server/utils/EventLogger$Event;)V

    .line 575
    const/16 v0, 0xa

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/server/audio/BtHelper;->requestScoState(II)Z

    move-result v0
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    monitor-exit p0

    return v0

    .line 573
    .end local p0    # "this":Lcom/android/server/audio/BtHelper;
    .end local p1    # "eventSource":Ljava/lang/String;
    :catchall_14
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method updateBleCGStateToBt(Z)V
    .registers 5
    .param p1, "isCgOn"    # Z

    .line 580
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    const-string v1, "AS.BtHelper"

    if-nez v0, :cond_10

    .line 581
    const-string/jumbo v0, "mLeAudio: null mLeAudio"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/audio/BtHelper;->mIsCgon:Z

    .line 583
    return-void

    .line 585
    :cond_10
    sget-boolean v0, Lcom/android/server/audio/AudioService;->DEBUG_VOL:Z

    if-eqz v0, :cond_33

    .line 586
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateBleCGStateToBt, isCgOn:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", mIsCgon:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/audio/BtHelper;->mIsCgon:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    :cond_33
    iget-boolean v0, p0, Lcom/android/server/audio/BtHelper;->mIsCgon:Z

    if-eq p1, v0, :cond_3c

    .line 589
    iget-object v0, p0, Lcom/android/server/audio/BtHelper;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothLeAudio;->notifyBluetoothCallState(Z)V

    .line 591
    :cond_3c
    iput-boolean p1, p0, Lcom/android/server/audio/BtHelper;->mIsCgon:Z

    .line 592
    return-void
.end method
