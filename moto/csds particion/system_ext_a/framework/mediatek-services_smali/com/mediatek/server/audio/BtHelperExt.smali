.class public Lcom/mediatek/server/audio/BtHelperExt;
.super Ljava/lang/Object;
.source "BtHelperExt.java"


# static fields
.field static final LE_CG_MODE_HD_VIRTUAL_CALL:I = 0x4

.field static final LE_CG_MODE_MAX:I = 0x5

.field static final LE_CG_MODE_MD_CALL:I = 0x3

.field static final LE_CG_MODE_NORMAL_VIRTUAL_CALL:I = 0x5

.field static final LE_CG_MODE_RAW:I = 0x1

.field static final LE_CG_MODE_UNDEFINED:I = -0x1

.field static final LE_CG_MODE_VIRTUAL_CALL:I = 0x0

.field private static final LE_CG_STATE_ACTIVATE_REQ:I = 0x1

.field private static final LE_CG_STATE_ACTIVE_EXTERNAL:I = 0x2

.field private static final LE_CG_STATE_ACTIVE_INTERNAL:I = 0x3

.field private static final LE_CG_STATE_DEACTIVATE_REQ:I = 0x4

.field private static final LE_CG_STATE_DEACTIVATING:I = 0x5

.field private static final LE_CG_STATE_INACTIVE:I = 0x0

.field private static final TAG:Ljava/lang/String; = "AS.BtHelperExt"


# instance fields
.field private mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

.field private mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

.field private mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

.field mDeviceBroker:Ljava/lang/Object;

.field private mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

.field private mIsCgOn:Z

.field private mIsVendorBeforeAndroidU:Z

.field private mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

.field private mLeAudioProfile:Landroid/bluetooth/BluetoothLeAudio;

.field private mLeCallVcAbsVolSupported:Z

.field private mLeCgAudioMode:I

.field private mLeCgAudioState:I

.field private mLeCgConnectionState:I

.field private mLeVcAbsVolSupported:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmDeviceBrokerExt(Lcom/mediatek/server/audio/BtHelperExt;)Lcom/mediatek/server/audio/AudioDeviceBrokerExt;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    return-object p0
.end method

.method constructor <init>(Ljava/lang/Object;Lcom/mediatek/server/audio/AudioDeviceBrokerExt;)V
    .registers 5
    .param p1, "broker"    # Ljava/lang/Object;
    .param p2, "deviceBrokerExt"    # Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeVcAbsVolSupported:Z

    .line 83
    iput-boolean v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCallVcAbsVolSupported:Z

    .line 94
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 103
    iput-boolean v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mIsVendorBeforeAndroidU:Z

    .line 637
    new-instance v0, Lcom/mediatek/server/audio/BtHelperExt$1;

    invoke-direct {v0, p0}, Lcom/mediatek/server/audio/BtHelperExt$1;-><init>(Lcom/mediatek/server/audio/BtHelperExt;)V

    iput-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    .line 138
    iput-object p1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBroker:Ljava/lang/Object;

    .line 139
    iput-object p2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 140
    return-void
.end method

.method private broadcastScoConnectionState(I)V
    .registers 3
    .param p1, "state"    # I

    .line 904
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postBroadcastLeCgConnectionState(I)V

    .line 905
    return-void
.end method

.method private btLeTbsDeviceToAudioDevice(Landroid/bluetooth/BluetoothDevice;)Landroid/media/AudioDeviceAttributes;
    .registers 7
    .param p1, "btDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 540
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v0

    .line 541
    .local v0, "address":Ljava/lang/String;
    invoke-static {v0}, Landroid/bluetooth/BluetoothAdapter;->checkBluetoothAddress(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    .line 542
    const-string v0, ""

    .line 544
    :cond_c
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getBluetoothClass()Landroid/bluetooth/BluetoothClass;

    move-result-object v1

    .line 545
    .local v1, "btClass":Landroid/bluetooth/BluetoothClass;
    const/high16 v2, 0x20000000

    .line 546
    .local v2, "nativeType":I
    if-eqz v1, :cond_22

    .line 547
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothClass;->getDeviceClass()I

    move-result v3

    sparse-switch v3, :sswitch_data_68

    goto :goto_22

    .line 553
    :sswitch_1c
    const/high16 v2, 0x20000000

    goto :goto_22

    .line 550
    :sswitch_1f
    const/high16 v2, 0x20000000

    .line 551
    nop

    .line 557
    :cond_22
    :goto_22
    sget-boolean v3, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v3, :cond_62

    .line 558
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "btHeadsetDeviceToAudioDevice btDevice: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " btClass: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 559
    if-nez v1, :cond_40

    const-string v4, "Unknown"

    goto :goto_41

    :cond_40
    move-object v4, v1

    :goto_41
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " nativeType: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " address: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 558
    const-string v4, "AS.BtHelperExt"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    :cond_62
    new-instance v3, Landroid/media/AudioDeviceAttributes;

    invoke-direct {v3, v2, v0}, Landroid/media/AudioDeviceAttributes;-><init>(ILjava/lang/String;)V

    return-object v3

    :sswitch_data_68
    .sparse-switch
        0x404 -> :sswitch_1f
        0x408 -> :sswitch_1f
        0x420 -> :sswitch_1c
    .end sparse-switch
.end method

.method public static cgAudioModeToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "cgAudioMode"    # I

    .line 958
    packed-switch p0, :pswitch_data_30

    .line 972
    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LE_CG_MODE_("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 970
    :pswitch_1d
    const-string v0, "LE_CG_MODE_NORMAL_VIRTUAL_CALL"

    return-object v0

    .line 968
    :pswitch_20
    const-string v0, "LE_CG_MODE_HD_VIRTUAL_CALL"

    return-object v0

    .line 966
    :pswitch_23
    const-string v0, "LE_CG_MODE_MD_CALL"

    return-object v0

    .line 964
    :pswitch_26
    const-string v0, "LE_CG_MODE_RAW"

    return-object v0

    .line 962
    :pswitch_29
    const-string v0, "LE_CG_MODE_VIRTUAL_CALL"

    return-object v0

    .line 960
    :pswitch_2c
    const-string v0, "LE_CG_MODE_UNDEFINED"

    return-object v0

    nop

    :pswitch_data_30
    .packed-switch -0x1
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_3
        :pswitch_23
        :pswitch_20
        :pswitch_1d
    .end packed-switch
.end method

.method public static cgAudioStateToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "cgAudioState"    # I

    .line 977
    packed-switch p0, :pswitch_data_30

    .line 991
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LE_CG_STATE_("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 989
    :pswitch_1d
    const-string v0, "LE_CG_STATE_DEACTIVATING"

    return-object v0

    .line 987
    :pswitch_20
    const-string v0, "LE_CG_STATE_DEACTIVATE_REQ"

    return-object v0

    .line 985
    :pswitch_23
    const-string v0, "LE_CG_STATE_ACTIVE_INTERNAL"

    return-object v0

    .line 983
    :pswitch_26
    const-string v0, "LE_CG_STATE_ACTIVE_EXTERNAL"

    return-object v0

    .line 981
    :pswitch_29
    const-string v0, "LE_CG_STATE_ACTIVATE_REQ"

    return-object v0

    .line 979
    :pswitch_2c
    const-string v0, "LE_CG_STATE_INACTIVE"

    return-object v0

    nop

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
    .end packed-switch
.end method

.method private checkCgAudioState()V
    .registers 3

    .line 418
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v0, :cond_1b

    iget v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    .line 421
    invoke-virtual {v0, v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->getAudioState(Landroid/bluetooth/BluetoothDevice;)I

    move-result v0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1b

    .line 423
    const/4 v0, 0x2

    iput v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 425
    :cond_1b
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_59

    .line 426
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkCgAudioState() mLeCgAudioMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    .line 427
    invoke-static {v1}, Lcom/mediatek/server/audio/BtHelperExt;->cgAudioModeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mLeCgAudioState ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 428
    invoke-static {v1}, Lcom/mediatek/server/audio/BtHelperExt;->cgAudioStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mBluetoothLeTbsDevice ="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 426
    const-string v1, "AS.BtHelperExt"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    :cond_59
    return-void
.end method

.method private connectBluetoothLeCgAudioHelper(Lcom/mediatek/bt/BluetoothLeCallControl;Landroid/bluetooth/BluetoothDevice;I)Z
    .registers 8
    .param p1, "bluetoothLeCallControl"    # Lcom/mediatek/bt/BluetoothLeCallControl;
    .param p2, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p3, "leCgAudioMode"    # I

    .line 377
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    const/4 v1, 0x0

    const-string v2, "AS.BtHelperExt"

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v0, p2}, Landroid/bluetooth/BluetoothLeAudio;->getAudioLocationOfSrc(Landroid/bluetooth/BluetoothDevice;)I

    move-result v0

    if-nez v0, :cond_15

    .line 379
    const-string v0, "connectBluetoothLeCgAudioHelper: remote device not support cg feature"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    return v1

    .line 382
    :cond_15
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_3d

    .line 383
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "connectBluetoothLeCgAudioHelper, leCgAudioMode="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 384
    invoke-static {p3}, Lcom/mediatek/server/audio/BtHelperExt;->cgAudioModeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ",device="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 383
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    :cond_3d
    const-string v0, "startIsoUsingVirtualVoiceCall()"

    packed-switch p3, :pswitch_data_8c

    .line 409
    :pswitch_42
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_8b

    .line 410
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CG connection failed due to unknown CG Mode leCgAudioMode="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 411
    invoke-static {p3}, Lcom/mediatek/server/audio/BtHelperExt;->cgAudioModeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 410
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8b

    .line 397
    :pswitch_61
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v1, :cond_68

    .line 398
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    :cond_68
    nop

    .line 401
    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->startIsoUsingVirtualVoiceCall(I)Z

    move-result v0

    .line 400
    return v0

    .line 404
    :pswitch_70
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_79

    .line 405
    const-string v0, "connectAudio()"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    :cond_79
    invoke-virtual {p1}, Lcom/mediatek/bt/BluetoothLeCallControl;->connectAudio()Z

    move-result v0

    return v0

    .line 390
    :pswitch_7e
    sget-boolean v3, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v3, :cond_85

    .line 391
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    :cond_85
    nop

    .line 394
    invoke-virtual {p1, v1}, Lcom/mediatek/bt/BluetoothLeCallControl;->startIsoUsingVirtualVoiceCall(I)Z

    move-result v0

    .line 393
    return v0

    .line 413
    :cond_8b
    :goto_8b
    return v1

    :pswitch_data_8c
    .packed-switch 0x0
        :pswitch_7e
        :pswitch_42
        :pswitch_42
        :pswitch_70
        :pswitch_61
        :pswitch_7e
    .end packed-switch
.end method

.method private disconnectBluetoothLeCgAudioHelper(Lcom/mediatek/bt/BluetoothLeCallControl;Landroid/bluetooth/BluetoothDevice;I)Z
    .registers 7
    .param p1, "bluetoothLeCallControl"    # Lcom/mediatek/bt/BluetoothLeCallControl;
    .param p2, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p3, "leCgAudioMode"    # I

    .line 348
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    const-string v1, "AS.BtHelperExt"

    if-eqz v0, :cond_2a

    .line 349
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "disconnectBluetoothLeCgAudioHelper, leCgAudioMode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 350
    invoke-static {p3}, Lcom/mediatek/server/audio/BtHelperExt;->cgAudioModeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",device="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 349
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    :cond_2a
    packed-switch p3, :pswitch_data_6a

    .line 367
    :pswitch_2d
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_68

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CG disconnection failed due to unknown CG Mode leCgAudioMode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 369
    invoke-static {p3}, Lcom/mediatek/server/audio/BtHelperExt;->cgAudioModeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 368
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_68

    .line 362
    :pswitch_4c
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_55

    .line 363
    const-string v0, "disconnectAudio()"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    :cond_55
    invoke-virtual {p1}, Lcom/mediatek/bt/BluetoothLeCallControl;->disconnectAudio()Z

    move-result v0

    return v0

    .line 357
    :pswitch_5a
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_63

    .line 358
    const-string v0, "stopIsoUsingVirtualVoiceCall()"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    :cond_63
    invoke-virtual {p1}, Lcom/mediatek/bt/BluetoothLeCallControl;->stopIsoUsingVirtualVoiceCall()Z

    move-result v0

    return v0

    .line 371
    :cond_68
    :goto_68
    const/4 v0, 0x0

    return v0

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_5a
        :pswitch_2d
        :pswitch_2d
        :pswitch_4c
        :pswitch_5a
        :pswitch_5a
    .end packed-switch
.end method

.method private getAnonymizedAddress(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;
    .registers 3
    .param p1, "btDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 632
    if-nez p1, :cond_5

    const-string v0, "(null)"

    goto :goto_9

    :cond_5
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAnonymizedAddress()Ljava/lang/String;

    move-result-object v0

    :goto_9
    return-object v0
.end method

.method private getBluetoothTbs()Z
    .registers 6

    .line 744
    const/4 v0, 0x0

    .line 745
    .local v0, "result":Z
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    .line 746
    .local v1, "adapter":Landroid/bluetooth/BluetoothAdapter;
    if-eqz v1, :cond_15

    .line 747
    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/16 v4, 0x1b

    invoke-virtual {v1, v2, v3, v4}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    move-result v0

    .line 750
    :cond_15
    sget-boolean v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_VOL:Z

    if-eqz v2, :cond_31

    .line 751
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getBluetoothTbs() result = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AS.BtHelperExt"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 758
    :cond_31
    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 759
    if-eqz v0, :cond_38

    const/16 v3, 0xbb8

    goto :goto_39

    :cond_38
    const/4 v3, 0x0

    .line 758
    :goto_39
    invoke-virtual {v2, v3}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->handleFailureToConnectToBluetoothTbsService(I)V

    .line 761
    return v0
.end method

.method static getName(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;
    .registers 3
    .param p0, "device"    # Landroid/bluetooth/BluetoothDevice;

    .line 143
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    .line 144
    .local v0, "deviceName":Ljava/lang/String;
    if-nez v0, :cond_9

    .line 145
    const-string v1, ""

    return-object v1

    .line 147
    :cond_9
    return-object v0
.end method

.method private isSupportFakeHfp()Z
    .registers 4

    .line 596
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->getDefaultAppAcceptList()Lcom/mediatek/bt/BluetoothAppAcceptList;

    move-result-object v0

    .line 597
    .local v0, "appAcceptList":Lcom/mediatek/bt/BluetoothAppAcceptList;
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v1, :cond_24

    .line 598
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleFakeScoActiveDeviceChange, support = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->isEnabled()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AS.BtHelperExt"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    :cond_24
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->isEnabled()Z

    move-result v1

    return v1
.end method

.method private requestLeCgState(II)Z
    .registers 11
    .param p1, "state"    # I
    .param p2, "cGAudioMode"    # I

    .line 768
    invoke-direct {p0}, Lcom/mediatek/server/audio/BtHelperExt;->checkCgAudioState()V

    .line 769
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestScoState: state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cGAudioMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "AS.BtHelperExt"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 771
    const/16 v0, 0xc

    const/4 v3, 0x5

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne p1, v0, :cond_162

    .line 774
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 775
    iget v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    const/4 v6, 0x3

    const/4 v7, -0x1

    packed-switch v0, :pswitch_data_1e0

    .line 852
    :pswitch_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "requestLeCgState: failed to connect in state "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 854
    invoke-direct {p0, v5}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 855
    return v5

    .line 823
    :pswitch_5b
    iput v4, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 832
    iget v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    if-eq p2, v0, :cond_1de

    if-ne p2, v7, :cond_1de

    .line 834
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_91

    .line 835
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestLeCgState: deactivating -> ACTIVATE_REQ, Audio Mode changed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    .line 837
    invoke-static {v1}, Lcom/mediatek/server/audio/BtHelperExt;->cgAudioModeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 839
    invoke-static {p2}, Lcom/mediatek/server/audio/BtHelperExt;->cgAudioModeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 835
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 841
    :cond_91
    iput p2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    goto/16 :goto_1de

    .line 845
    :pswitch_95
    iput v6, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 846
    invoke-direct {p0, v4}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 847
    goto/16 :goto_1de

    .line 849
    :pswitch_9c
    const-string v0, "requestLeCgState: already in ACTIVE mode, simply return"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 850
    goto/16 :goto_1de

    .line 777
    :pswitch_a3
    iput p2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    .line 778
    if-ne p2, v7, :cond_dc

    .line 779
    iput v5, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    .line 780
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v0, :cond_dc

    .line 781
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 782
    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "bluetooth_sco_channel_"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v7, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    .line 784
    invoke-virtual {v7}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 781
    invoke-static {v0, v1, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    .line 786
    iget v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    if-gt v0, v3, :cond_da

    iget v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    if-gez v0, :cond_dc

    .line 787
    :cond_da
    iput v5, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    .line 791
    :cond_dc
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    if-nez v0, :cond_106

    .line 792
    invoke-direct {p0}, Lcom/mediatek/server/audio/BtHelperExt;->getBluetoothTbs()Z

    move-result v0

    if-eqz v0, :cond_ea

    .line 793
    iput v4, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    goto/16 :goto_1de

    .line 795
    :cond_ea
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestScoState: getBluetoothTbs() failed during connection, mLeCgAudioMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 797
    invoke-direct {p0, v5}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 799
    return v5

    .line 803
    :cond_106
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_126

    .line 804
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestScoState: no active device while connecting, mLeCgAudioMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 806
    invoke-direct {p0, v5}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 808
    return v5

    .line 810
    :cond_126
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    iget v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    invoke-direct {p0, v0, v1, v3}, Lcom/mediatek/server/audio/BtHelperExt;->connectBluetoothLeCgAudioHelper(Lcom/mediatek/bt/BluetoothLeCallControl;Landroid/bluetooth/BluetoothDevice;I)Z

    move-result v0

    if-eqz v0, :cond_136

    .line 812
    iput v6, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    goto/16 :goto_1de

    .line 814
    :cond_136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestScoState: connect to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    .line 815
    invoke-direct {p0, v1}, Lcom/mediatek/server/audio/BtHelperExt;->getAnonymizedAddress(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " failed, mLeCgAudioMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 814
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 817
    invoke-direct {p0, v5}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 819
    return v5

    .line 857
    :cond_162
    const/16 v0, 0xa

    if-ne p1, v0, :cond_1de

    .line 858
    iget v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    packed-switch v0, :pswitch_data_1f0

    .line 894
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "requestLeCgState: failed to disconnect in state "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 896
    invoke-direct {p0, v5}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 897
    return v5

    .line 861
    :pswitch_18f
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    if-nez v0, :cond_1bb

    .line 862
    invoke-direct {p0}, Lcom/mediatek/server/audio/BtHelperExt;->getBluetoothTbs()Z

    move-result v0

    if-eqz v0, :cond_19d

    .line 863
    const/4 v0, 0x4

    iput v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    goto :goto_1de

    .line 865
    :cond_19d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requestScoState: getBluetoothHeadset failed during disconnection, mLeCgAudioMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 867
    iput v5, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 868
    invoke-direct {p0, v5}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 870
    return v5

    .line 874
    :cond_1bb
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_1c5

    .line 875
    iput v5, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 876
    invoke-direct {p0, v5}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 878
    goto :goto_1de

    .line 880
    :cond_1c5
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-direct {p0, v0, v1, p2}, Lcom/mediatek/server/audio/BtHelperExt;->disconnectBluetoothLeCgAudioHelper(Lcom/mediatek/bt/BluetoothLeCallControl;Landroid/bluetooth/BluetoothDevice;I)Z

    move-result v0

    if-eqz v0, :cond_1d2

    .line 882
    iput v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    goto :goto_1de

    .line 884
    :cond_1d2
    iput v5, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 885
    invoke-direct {p0, v5}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 888
    goto :goto_1de

    .line 890
    :pswitch_1d8
    iput v5, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 891
    invoke-direct {p0, v5}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 892
    nop

    .line 900
    :cond_1de
    :goto_1de
    return v4

    nop

    :pswitch_data_1e0
    .packed-switch 0x0
        :pswitch_a3
        :pswitch_37
        :pswitch_37
        :pswitch_9c
        :pswitch_95
        :pswitch_5b
    .end packed-switch

    :pswitch_data_1f0
    .packed-switch 0x1
        :pswitch_1d8
        :pswitch_18f
        :pswitch_18f
    .end packed-switch
.end method

.method private sendStickyBroadcastToAll(Landroid/content/Intent;)V
    .registers 6
    .param p1, "intent"    # Landroid/content/Intent;

    .line 335
    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 336
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 338
    .local v0, "ident":J
    :try_start_9
    invoke-static {}, Lcom/mediatek/bt/BluetoothAppAcceptList;->getDefaultAppAcceptList()Lcom/mediatek/bt/BluetoothAppAcceptList;

    move-result-object v2

    .line 339
    .local v2, "appAcceptList":Lcom/mediatek/bt/BluetoothAppAcceptList;
    iget-object v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v3}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3, p1}, Lcom/mediatek/bt/BluetoothAppAcceptList;->sendStickyBroadcast(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_1b

    .line 342
    .end local v2    # "appAcceptList":Lcom/mediatek/bt/BluetoothAppAcceptList;
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 343
    nop

    .line 344
    return-void

    .line 342
    :catchall_1b
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 343
    throw v2
.end method

.method private setBLeCgActiveDevice(Landroid/bluetooth/BluetoothDevice;)V
    .registers 5
    .param p1, "btDevice"    # Landroid/bluetooth/BluetoothDevice;

    .line 501
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setBLeCgActiveDevice: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-direct {p0, v1}, Lcom/mediatek/server/audio/BtHelperExt;->getAnonymizedAddress(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 502
    invoke-direct {p0, p1}, Lcom/mediatek/server/audio/BtHelperExt;->getAnonymizedAddress(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 501
    const-string v1, "AS.BtHelperExt"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    .line 504
    .local v0, "previousActiveDevice":Landroid/bluetooth/BluetoothDevice;
    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 505
    return-void

    .line 517
    :cond_35
    iput-object p1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    .line 518
    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v1, :cond_47

    .line 519
    invoke-virtual {p0}, Lcom/mediatek/server/audio/BtHelperExt;->resetBluetoothLeCg()V

    .line 520
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCallVcAbsVolSupported:Z

    .line 521
    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 522
    invoke-virtual {v2, v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setBleCallVcSupportsAbsoluteVolume(Z)V

    .line 523
    return-void

    .line 525
    :cond_47
    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->restartCgInCall()V

    .line 527
    return-void
.end method


# virtual methods
.method declared-synchronized disconnectAllBluetoothProfiles()V
    .registers 3

    monitor-enter p0

    .line 658
    :try_start_1
    const-string v0, "AS.BtHelperExt"

    const-string v1, "disconnectAllBluetoothProfiles"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postBtTbsProfileDisconnected()V
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    .line 660
    monitor-exit p0

    return-void

    .line 657
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :catchall_f
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized disconnectBleTbs()V
    .registers 3

    monitor-enter p0

    .line 490
    :try_start_1
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_c

    .line 491
    const-string v0, "AS.BtHelperExt"

    const-string v1, "disconnectBleTbs()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :cond_c
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/BtHelperExt;->setBLeCgActiveDevice(Landroid/bluetooth/BluetoothDevice;)V

    .line 494
    iput-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_14

    .line 495
    monitor-exit p0

    return-void

    .line 489
    :catchall_14
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getCgAudioMode()I
    .registers 4

    monitor-enter p0

    .line 943
    :try_start_1
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_23

    .line 944
    const-string v0, "AS.BtHelperExt"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAudioMode() mCgAudioMode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    .line 945
    invoke-static {v2}, Lcom/mediatek/server/audio/BtHelperExt;->cgAudioModeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 944
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 947
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :cond_23
    iget v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I
    :try_end_25
    .catchall {:try_start_1 .. :try_end_25} :catchall_27

    monitor-exit p0

    return v0

    .line 942
    :catchall_27
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method getLeTbsAudioDevice()Landroid/media/AudioDeviceAttributes;
    .registers 2

    .line 920
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    if-nez v0, :cond_6

    .line 921
    const/4 v0, 0x0

    return-object v0

    .line 923
    :cond_6
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/BtHelperExt;->btLeTbsDeviceToAudioDevice(Landroid/bluetooth/BluetoothDevice;)Landroid/media/AudioDeviceAttributes;

    move-result-object v0

    return-object v0
.end method

.method declared-synchronized isBluetoothLeCgOn()Z
    .registers 4

    monitor-enter p0

    .line 931
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_17

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 932
    monitor-exit p0

    return v1

    .line 934
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v2}, Lcom/mediatek/bt/BluetoothLeCallControl;->getAudioState(Landroid/bluetooth/BluetoothDevice;)I

    move-result v0
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_17

    const/16 v2, 0xc

    if-ne v0, v2, :cond_15

    const/4 v1, 0x1

    :cond_15
    monitor-exit p0

    return v1

    .line 930
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :catchall_17
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized isBluetoothLeTbsDeviceActive()Z
    .registers 2

    monitor-enter p0

    .line 711
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_a

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    monitor-exit p0

    return v0

    .line 711
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :catchall_a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method isInbandRingingEnabled()Z
    .registers 2

    .line 951
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    if-nez v0, :cond_6

    .line 952
    const/4 v0, 0x0

    return v0

    .line 954
    :cond_6
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    invoke-virtual {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->isInbandRingingEnabled()Z

    move-result v0

    return v0
.end method

.method declared-synchronized isLeVcAbsoluteVolumeSupported()Z
    .registers 2

    monitor-enter p0

    .line 663
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeVcAbsVolSupported:Z
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_e

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :cond_b
    const/4 v0, 0x0

    :goto_c
    monitor-exit p0

    return v0

    .line 663
    :catchall_e
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isVendorBeforeAndroidU()Z
    .registers 2

    .line 1028
    iget-boolean v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mIsVendorBeforeAndroidU:Z

    return v0
.end method

.method public notifyCgState(Z)V
    .registers 5
    .param p1, "isCgOn"    # Z

    .line 1000
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    const-string v1, "AS.BtHelperExt"

    if-nez v0, :cond_f

    .line 1001
    const-string v0, "notifyCgState, mBluetoothLeCallControl is null"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1002
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mIsCgOn:Z

    .line 1003
    return-void

    .line 1005
    :cond_f
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_35

    .line 1006
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyCgState, isCgOn="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ,mIsCgOn="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mIsCgOn:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1008
    :cond_35
    iget-boolean v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mIsCgOn:Z

    if-ne p1, v0, :cond_3a

    .line 1009
    return-void

    .line 1011
    :cond_3a
    invoke-direct {p0}, Lcom/mediatek/server/audio/BtHelperExt;->isSupportFakeHfp()Z

    move-result v0

    if-nez v0, :cond_41

    .line 1012
    return-void

    .line 1014
    :cond_41
    iput-boolean p1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mIsCgOn:Z

    .line 1015
    if-eqz p1, :cond_4b

    .line 1016
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    invoke-virtual {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->connectCgAudio()Z

    goto :goto_50

    .line 1018
    :cond_4b
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    invoke-virtual {v0}, Lcom/mediatek/bt/BluetoothLeCallControl;->disconnectCgAudio()Z

    .line 1020
    :goto_50
    return-void
.end method

.method declared-synchronized onBroadcastLeCgConnectionState(I)V
    .registers 5
    .param p1, "state"    # I

    monitor-enter p0

    .line 908
    :try_start_1
    iget v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgConnectionState:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_21

    if-ne p1, v0, :cond_7

    .line 909
    monitor-exit p0

    return-void

    .line 911
    :cond_7
    :try_start_7
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.ACTION_SCO_AUDIO_STATE_UPDATED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 912
    .local v0, "newIntent":Landroid/content/Intent;
    const-string v1, "android.media.extra.SCO_AUDIO_STATE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 913
    const-string v1, "android.media.extra.SCO_AUDIO_PREVIOUS_STATE"

    iget v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgConnectionState:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 915
    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/BtHelperExt;->sendStickyBroadcastToAll(Landroid/content/Intent;)V

    .line 916
    iput p1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgConnectionState:I
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_21

    .line 917
    monitor-exit p0

    return-void

    .line 907
    .end local v0    # "newIntent":Landroid/content/Intent;
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    .end local p1    # "state":I
    :catchall_21
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method onCgAudioStateChanged(I)V
    .registers 11
    .param p1, "btState"    # I

    .line 241
    const/4 v0, 0x0

    .line 242
    .local v0, "broadcast":Z
    const/4 v1, -0x1

    .line 243
    .local v1, "LeCgAudioState":I
    sget-boolean v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    const-string v3, "AS.BtHelperExt"

    if-eqz v2, :cond_37

    .line 244
    const/16 v2, 0xc

    if-ne p1, v2, :cond_f

    .line 245
    const-string v2, "AudioConnected"

    goto :goto_11

    :cond_f
    const-string v2, "AudioDisconnected"

    .line 246
    .local v2, "btStateInfo":Ljava/lang/String;
    :goto_11
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onCgAudioStateChanged ACTION_AUDIO_STATE_CHANGED, btState="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "{"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "}"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    .end local v2    # "btStateInfo":Ljava/lang/String;
    :cond_37
    iget-boolean v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mIsVendorBeforeAndroidU:Z

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_b2

    .line 250
    const/4 v2, 0x4

    const-string v6, "BtHelper.receiveBtEvent"

    const/4 v7, 0x3

    const/4 v8, 0x2

    packed-switch p1, :pswitch_data_f8

    .line 301
    goto/16 :goto_c8

    .line 252
    :pswitch_47
    const/4 v1, 0x1

    .line 253
    iget v5, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    if-eq v5, v7, :cond_53

    iget v5, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    if-eq v5, v2, :cond_53

    .line 255
    iput v8, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    goto :goto_5c

    .line 256
    :cond_53
    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBluetoothLeCgRequested()Z

    move-result v2

    if-eqz v2, :cond_5c

    .line 258
    const/4 v0, 0x1

    .line 260
    :cond_5c
    :goto_5c
    iput-boolean v4, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCallVcAbsVolSupported:Z

    .line 261
    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 262
    invoke-virtual {v2, v4}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setBleCallVcSupportsAbsoluteVolume(Z)V

    .line 263
    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v2, v4, v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setBluetoothLeCgOn(ZLjava/lang/String;)V

    .line 264
    goto :goto_c8

    .line 295
    :pswitch_69
    iget v4, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    if-eq v4, v7, :cond_c8

    iget v4, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    if-eq v4, v2, :cond_c8

    .line 297
    iput v8, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    goto :goto_c8

    .line 266
    :pswitch_74
    iput-boolean v5, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCallVcAbsVolSupported:Z

    .line 267
    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 268
    invoke-virtual {v2, v5}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setBleCallVcSupportsAbsoluteVolume(Z)V

    .line 269
    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v2, v5, v6}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setBluetoothLeCgOn(ZLjava/lang/String;)V

    .line 270
    const/4 v1, 0x0

    .line 277
    iget v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    if-eq v2, v4, :cond_91

    iget v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    if-ne v2, v8, :cond_aa

    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 279
    invoke-virtual {v2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBluetoothLeCgRequested()Z

    move-result v2

    if-eqz v2, :cond_aa

    .line 280
    :cond_91
    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    if-eqz v2, :cond_aa

    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v2, :cond_aa

    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    iget-object v4, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    iget v6, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    .line 281
    invoke-direct {p0, v2, v4, v6}, Lcom/mediatek/server/audio/BtHelperExt;->connectBluetoothLeCgAudioHelper(Lcom/mediatek/bt/BluetoothLeCallControl;Landroid/bluetooth/BluetoothDevice;I)Z

    move-result v2

    if-eqz v2, :cond_aa

    .line 283
    iput v7, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 284
    const/4 v1, 0x2

    .line 285
    const/4 v0, 0x1

    .line 286
    goto :goto_c8

    .line 289
    :cond_aa
    iget v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    if-eq v2, v8, :cond_af

    .line 290
    const/4 v0, 0x1

    .line 292
    :cond_af
    iput v5, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 293
    goto :goto_c8

    .line 304
    :cond_b2
    const-string v2, "BtHelperExt.receiveBtEvent"

    packed-switch p1, :pswitch_data_102

    :pswitch_b7
    goto :goto_c8

    .line 306
    :pswitch_b8
    const/4 v1, 0x1

    .line 307
    iget-object v5, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v5, v4, v2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setBluetoothLeCgOn(ZLjava/lang/String;)V

    .line 308
    const/4 v0, 0x1

    .line 309
    goto :goto_c8

    .line 311
    :pswitch_c0
    const/4 v1, 0x0

    .line 312
    iget-object v4, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v4, v5, v2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setBluetoothLeCgOn(ZLjava/lang/String;)V

    .line 313
    const/4 v0, 0x1

    .line 314
    nop

    .line 320
    :cond_c8
    :goto_c8
    if-eqz v0, :cond_f6

    .line 321
    invoke-direct {p0, v1}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 324
    sget-boolean v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v2, :cond_e7

    .line 325
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "receiveBtEvent(): BR cgAudioStateChanged, LeCgAudioState="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    :cond_e7
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.media.SCO_AUDIO_STATE_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 329
    .local v2, "newIntent":Landroid/content/Intent;
    const-string v3, "android.media.extra.SCO_AUDIO_STATE"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 330
    invoke-direct {p0, v2}, Lcom/mediatek/server/audio/BtHelperExt;->sendStickyBroadcastToAll(Landroid/content/Intent;)V

    .line 332
    .end local v2    # "newIntent":Landroid/content/Intent;
    :cond_f6
    return-void

    nop

    :pswitch_data_f8
    .packed-switch 0xa
        :pswitch_74
        :pswitch_69
        :pswitch_47
    .end packed-switch

    :pswitch_data_102
    .packed-switch 0xa
        :pswitch_c0
        :pswitch_b7
        :pswitch_b8
    .end packed-switch
.end method

.method declared-synchronized onLeProfileConnected(Landroid/bluetooth/BluetoothProfile;)V
    .registers 10
    .param p1, "LeAudio"    # Landroid/bluetooth/BluetoothProfile;

    monitor-enter p0

    .line 181
    :try_start_1
    const-string v0, "AS.BtHelperExt"

    const-string v1, "onLeProfileConnected"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    move-object v0, p1

    check-cast v0, Landroid/bluetooth/BluetoothLeAudio;

    iput-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    .line 183
    invoke-interface {p1}, Landroid/bluetooth/BluetoothProfile;->getConnectedDevices()Ljava/util/List;

    move-result-object v0

    .line 184
    .local v0, "deviceList":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_31

    if-eqz v1, :cond_19

    .line 185
    monitor-exit p0

    return-void

    .line 187
    :cond_19
    const/4 v1, 0x0

    :try_start_1a
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .line 188
    .local v1, "btDevice":Landroid/bluetooth/BluetoothDevice;
    nop

    .line 189
    invoke-interface {p1, v1}, Landroid/bluetooth/BluetoothProfile;->getConnectionState(Landroid/bluetooth/BluetoothDevice;)I

    move-result v4

    .line 190
    .local v4, "state":I
    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    const-string v7, "mBluetoothProfileServiceListener"

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, v1

    invoke-virtual/range {v2 .. v7}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postBluetoothLeAudioDeviceConnectionState(Landroid/bluetooth/BluetoothDevice;IZILjava/lang/String;)V
    :try_end_2f
    .catchall {:try_start_1a .. :try_end_2f} :catchall_31

    .line 195
    monitor-exit p0

    return-void

    .line 180
    .end local v0    # "deviceList":Ljava/util/List;, "Ljava/util/List<Landroid/bluetooth/BluetoothDevice;>;"
    .end local v1    # "btDevice":Landroid/bluetooth/BluetoothDevice;
    .end local v4    # "state":I
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    .end local p1    # "LeAudio":Landroid/bluetooth/BluetoothProfile;
    :catchall_31
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized onLeTbsProfileConnected(Lcom/mediatek/bt/BluetoothLeCallControl;)V
    .registers 6
    .param p1, "bluetoothLeTbs"    # Lcom/mediatek/bt/BluetoothLeCallControl;

    monitor-enter p0

    .line 435
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->handleCancelFailureToConnectToBluetoothTbsService()V

    .line 436
    iput-object p1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    .line 437
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v0, :cond_24

    .line 438
    const-string v0, "AS.BtHelperExt"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLeTbsProfileConnected bluetoothLeTbs = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :cond_24
    iget-boolean v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mIsVendorBeforeAndroidU:Z
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_6f

    if-nez v0, :cond_2a

    .line 441
    monitor-exit p0

    return-void

    .line 455
    .restart local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :cond_2a
    :try_start_2a
    invoke-direct {p0}, Lcom/mediatek/server/audio/BtHelperExt;->checkCgAudioState()V

    .line 456
    iget v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_39

    iget v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I
    :try_end_34
    .catchall {:try_start_2a .. :try_end_34} :catchall_6f

    const/4 v1, 0x4

    if-eq v0, v1, :cond_39

    .line 458
    monitor-exit p0

    return-void

    .line 460
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :cond_39
    const/4 v0, 0x0

    .line 461
    .local v0, "status":Z
    :try_start_3a
    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v1, :cond_65

    .line 462
    iget v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    sparse-switch v1, :sswitch_data_72

    goto :goto_65

    .line 472
    :sswitch_44
    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    iget v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    invoke-direct {p0, v1, v2, v3}, Lcom/mediatek/server/audio/BtHelperExt;->disconnectBluetoothLeCgAudioHelper(Lcom/mediatek/bt/BluetoothLeCallControl;Landroid/bluetooth/BluetoothDevice;I)Z

    move-result v1

    move v0, v1

    .line 475
    if-eqz v0, :cond_65

    .line 476
    const/4 v1, 0x5

    iput v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    goto :goto_65

    .line 464
    :sswitch_55
    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeCallControl:Lcom/mediatek/bt/BluetoothLeCallControl;

    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothLeTbsDevice:Landroid/bluetooth/BluetoothDevice;

    iget v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    invoke-direct {p0, v1, v2, v3}, Lcom/mediatek/server/audio/BtHelperExt;->connectBluetoothLeCgAudioHelper(Lcom/mediatek/bt/BluetoothLeCallControl;Landroid/bluetooth/BluetoothDevice;I)Z

    move-result v1

    move v0, v1

    .line 467
    if-eqz v0, :cond_65

    .line 468
    const/4 v1, 0x3

    iput v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 481
    :cond_65
    :goto_65
    if-nez v0, :cond_6d

    .line 482
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 483
    invoke-direct {p0, v1}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V
    :try_end_6d
    .catchall {:try_start_3a .. :try_end_6d} :catchall_6f

    .line 485
    :cond_6d
    monitor-exit p0

    return-void

    .line 434
    .end local v0    # "status":Z
    .end local p1    # "bluetoothLeTbs":Lcom/mediatek/bt/BluetoothLeCallControl;
    :catchall_6f
    move-exception p1

    monitor-exit p0

    throw p1

    :sswitch_data_72
    .sparse-switch
        0x1 -> :sswitch_55
        0x4 -> :sswitch_44
    .end sparse-switch
.end method

.method declared-synchronized onSystemReady()V
    .registers 7

    monitor-enter p0

    .line 155
    :try_start_1
    const-string v0, "AS.BtHelperExt"

    const-string v1, "onSystemReady"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    const-string v0, "ro.board.first_api_level"

    const/16 v1, 0x22

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 157
    .local v0, "firstApiLevel":I
    nop

    .line 158
    const/16 v1, 0x21

    const/4 v2, 0x0

    if-gt v0, v1, :cond_18

    const/4 v1, 0x1

    goto :goto_19

    :cond_18
    move v1, v2

    :goto_19
    iput-boolean v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mIsVendorBeforeAndroidU:Z

    .line 162
    const/4 v1, -0x1

    iput v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgConnectionState:I

    .line 163
    invoke-virtual {p0}, Lcom/mediatek/server/audio/BtHelperExt;->resetBluetoothLeCg()V

    .line 166
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.media.SCO_AUDIO_STATE_CHANGED"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 167
    .local v1, "newIntent":Landroid/content/Intent;
    const-string v3, "android.media.extra.SCO_AUDIO_STATE"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 169
    invoke-direct {p0, v1}, Lcom/mediatek/server/audio/BtHelperExt;->sendStickyBroadcastToAll(Landroid/content/Intent;)V

    .line 171
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v2

    .line 172
    .local v2, "adapter":Landroid/bluetooth/BluetoothAdapter;
    if-eqz v2, :cond_50

    .line 173
    iget-object v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v3}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/16 v5, 0x1b

    invoke-virtual {v2, v3, v4, v5}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z

    .line 175
    iget-object v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v3}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/server/audio/BtHelperExt;->mBluetoothProfileServiceListener:Landroid/bluetooth/BluetoothProfile$ServiceListener;

    const/16 v5, 0x16

    invoke-virtual {v2, v3, v4, v5}, Landroid/bluetooth/BluetoothAdapter;->getProfileProxy(Landroid/content/Context;Landroid/bluetooth/BluetoothProfile$ServiceListener;I)Z
    :try_end_50
    .catchall {:try_start_1 .. :try_end_50} :catchall_52

    .line 178
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :cond_50
    monitor-exit p0

    return-void

    .line 154
    .end local v0    # "firstApiLevel":I
    .end local v1    # "newIntent":Landroid/content/Intent;
    .end local v2    # "adapter":Landroid/bluetooth/BluetoothAdapter;
    :catchall_52
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized receiveBtEvent(Landroid/content/Intent;)V
    .registers 10
    .param p1, "intent"    # Landroid/content/Intent;

    monitor-enter p0

    .line 200
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 202
    .local v0, "action":Ljava/lang/String;
    const-string v1, "AS.BtHelperExt"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "receiveBtEvent action: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " mLeCgAudioMode: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    .line 203
    invoke-static {v3}, Lcom/mediatek/server/audio/BtHelperExt;->cgAudioModeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 202
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    const-string v1, "android.bluetooth.action.LE_AUDIO_ACTIVE_DEVICE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_76

    .line 205
    const-string v1, "android.bluetooth.device.extra.DEVICE"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .line 206
    .local v1, "btDevice":Landroid/bluetooth/BluetoothDevice;
    sget-boolean v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v2, :cond_59

    .line 207
    const-string v2, "AS.BtHelperExt"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "receiveBtEvent() BTactiveDeviceChanged, btDevice="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :cond_59
    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    if-eqz v2, :cond_72

    iget-object v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeAudio:Landroid/bluetooth/BluetoothLeAudio;

    invoke-virtual {v2, v1}, Landroid/bluetooth/BluetoothLeAudio;->getAudioLocationOfSrc(Landroid/bluetooth/BluetoothDevice;)I

    move-result v2

    if-nez v2, :cond_72

    .line 211
    const-string v2, "AS.BtHelperExt"

    const-string v3, "receiveBtEvent: remote device not support cg feature"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/mediatek/server/audio/BtHelperExt;->setBLeCgActiveDevice(Landroid/bluetooth/BluetoothDevice;)V
    :try_end_70
    .catchall {:try_start_1 .. :try_end_70} :catchall_d7

    .line 213
    monitor-exit p0

    return-void

    .line 215
    :cond_72
    :try_start_72
    invoke-direct {p0, v1}, Lcom/mediatek/server/audio/BtHelperExt;->setBLeCgActiveDevice(Landroid/bluetooth/BluetoothDevice;)V

    .end local v1    # "btDevice":Landroid/bluetooth/BluetoothDevice;
    goto :goto_d4

    .line 216
    :cond_76
    const-string v1, "com.mediatek.bt.action.AUDIO_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d4

    .line 217
    const-string v1, "android.bluetooth.profile.extra.STATE"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 218
    .local v1, "btState":I
    const-string v2, "android.bluetooth.device.extra.DEVICE"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothDevice;

    .line 220
    .local v2, "btDevice":Landroid/bluetooth/BluetoothDevice;
    iget-object v3, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v3, v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postCgAudioStateChanged(I)V

    .line 221
    const/4 v3, 0x0

    .line 222
    .local v3, "address":Ljava/lang/String;
    if-eqz v2, :cond_9a

    .line 223
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothDevice;->getAnonymizedAddress()Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    .line 225
    :cond_9a
    sget-boolean v4, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    if-eqz v4, :cond_d5

    .line 226
    const/16 v4, 0xc

    if-ne v1, v4, :cond_a5

    .line 227
    const-string v4, "AudioConnected"

    goto :goto_a7

    :cond_a5
    const-string v4, "AudioDisconnected"

    .line 228
    .local v4, "btStateInfo":Ljava/lang/String;
    :goto_a7
    const-string v5, "AS.BtHelperExt"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "receiveBtEvent() ACTION_AUDIO_STATE_CHANGED, btState="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "{"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "}address="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d3
    .catchall {:try_start_72 .. :try_end_d3} :catchall_d7

    goto :goto_d5

    .line 216
    .end local v1    # "btState":I
    .end local v2    # "btDevice":Landroid/bluetooth/BluetoothDevice;
    .end local v3    # "address":Ljava/lang/String;
    .end local v4    # "btStateInfo":Ljava/lang/String;
    :cond_d4
    :goto_d4
    nop

    .line 232
    :cond_d5
    :goto_d5
    monitor-exit p0

    return-void

    .line 199
    .end local v0    # "action":Ljava/lang/String;
    .end local p1    # "intent":Landroid/content/Intent;
    :catchall_d7
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized resetBluetoothLeCg()V
    .registers 4

    monitor-enter p0

    .line 532
    const/4 v0, 0x0

    :try_start_2
    iput v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioState:I

    .line 533
    invoke-direct {p0, v0}, Lcom/mediatek/server/audio/BtHelperExt;->broadcastScoConnectionState(I)V

    .line 534
    const-string v1, "BTAudiosuspend=false"

    invoke-static {v1}, Landroid/media/AudioSystem;->setParameters(Ljava/lang/String;)I

    .line 535
    iget-object v1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    const-string v2, "resetBluetoothLeCg"

    invoke-virtual {v1, v0, v2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setBluetoothLeCgOn(ZLjava/lang/String;)V

    .line 536
    invoke-virtual {p0, v0}, Lcom/mediatek/server/audio/BtHelperExt;->notifyCgState(Z)V
    :try_end_16
    .catchall {:try_start_2 .. :try_end_16} :catchall_18

    .line 537
    monitor-exit p0

    return-void

    .line 531
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :catchall_18
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized setLeVcAbsoluteVolumeSupported(Z)V
    .registers 5
    .param p1, "supported"    # Z

    monitor-enter p0

    .line 667
    :try_start_1
    iput-boolean p1, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeVcAbsVolSupported:Z

    .line 668
    const-string v0, "AS.BtHelperExt"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setLeVcAbsoluteVolumeSupported supported="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeVcAbsVolSupported:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    .line 669
    monitor-exit p0

    return-void

    .line 666
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    .end local p1    # "supported":Z
    :catchall_1f
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized startBluetoothLeCg(ILjava/lang/String;)Z
    .registers 6
    .param p1, "LeCgAudioMode"    # I
    .param p2, "eventSource"    # Ljava/lang/String;

    monitor-enter p0

    .line 718
    :try_start_1
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_VOL:Z

    if-eqz v0, :cond_27

    .line 719
    const-string v0, "AS.BtHelperExt"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startBluetoothLeCg() LeCgAudioMode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",eventSource = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :cond_27
    const/16 v0, 0xc

    invoke-direct {p0, v0, p1}, Lcom/mediatek/server/audio/BtHelperExt;->requestLeCgState(II)Z

    move-result v0
    :try_end_2d
    .catchall {:try_start_1 .. :try_end_2d} :catchall_2f

    monitor-exit p0

    return v0

    .line 717
    .end local p1    # "LeCgAudioMode":I
    .end local p2    # "eventSource":Ljava/lang/String;
    :catchall_2f
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized stopBluetoothLeCg(Ljava/lang/String;)Z
    .registers 5
    .param p1, "eventSource"    # Ljava/lang/String;

    monitor-enter p0

    .line 728
    :try_start_1
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_VOL:Z

    if-eqz v0, :cond_1d

    .line 729
    const-string v0, "AS.BtHelperExt"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stopBluetoothLeCg() eventSource = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 731
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :cond_1d
    iget v0, p0, Lcom/mediatek/server/audio/BtHelperExt;->mLeCgAudioMode:I

    const/16 v1, 0xa

    invoke-direct {p0, v1, v0}, Lcom/mediatek/server/audio/BtHelperExt;->requestLeCgState(II)Z

    move-result v0
    :try_end_25
    .catchall {:try_start_1 .. :try_end_25} :catchall_27

    monitor-exit p0

    return v0

    .line 727
    .end local p1    # "eventSource":Ljava/lang/String;
    :catchall_27
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized stopBluetoothLeCg(Ljava/lang/String;I)Z
    .registers 6
    .param p1, "eventSource"    # Ljava/lang/String;
    .param p2, "leMode"    # I

    monitor-enter p0

    .line 737
    :try_start_1
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_VOL:Z

    if-eqz v0, :cond_1d

    .line 738
    const-string v0, "AS.BtHelperExt"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stopBluetoothLeCg() eventSource = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    .end local p0    # "this":Lcom/mediatek/server/audio/BtHelperExt;
    :cond_1d
    const/16 v0, 0xa

    invoke-direct {p0, v0, p2}, Lcom/mediatek/server/audio/BtHelperExt;->requestLeCgState(II)Z

    move-result v0
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_25

    monitor-exit p0

    return v0

    .line 736
    .end local p1    # "eventSource":Ljava/lang/String;
    .end local p2    # "leMode":I
    :catchall_25
    move-exception p1

    monitor-exit p0

    throw p1
.end method
