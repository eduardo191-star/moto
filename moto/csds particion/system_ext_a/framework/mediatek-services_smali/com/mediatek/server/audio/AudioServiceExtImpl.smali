.class public Lcom/mediatek/server/audio/AudioServiceExtImpl;
.super Lcom/mediatek/server/audio/AudioServiceExt;
.source "AudioServiceExtImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/server/audio/AudioServiceExtImpl$ConnectionState;,
        Lcom/mediatek/server/audio/AudioServiceExtImpl$BtProfileConnectionState;
    }
.end annotation


# static fields
.field static final CONNECTION_STATE_CONNECTED:I = 0x1

.field static final CONNECTION_STATE_DISCONNECTED:I = 0x0

.field protected static final DEBUG_AP:Z

.field protected static final DEBUG_DEVICES:Z

.field protected static final DEBUG_MODE:Z

.field protected static final DEBUG_VOL:Z

.field protected static final LOGD:Z

.field private static final TAG:Ljava/lang/String; = "AS.AudioServiceExt"

.field private static sAudioHandlerField:Ljava/lang/reflect/Field;

.field private static sAudioService:Lcom/android/server/audio/AudioService;

.field private static sSendMsgMethod:Ljava/lang/reflect/Method;


# instance fields
.field private getAudioModeOwnerHandlerMethod:Ljava/lang/reflect/Method;

.field private mAudioHandler:Landroid/os/Handler;

.field private mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

.field mBleCgVolume:I

.field private mBtLeCgOnByApp:Z

.field private mContext:Landroid/content/Context;

.field private mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

.field private mIsBleCgFeatureSupported:Z

.field private mIsSystemReadyStatus:Z

.field private volatile mLeVcSupportsAbsoluteVolume:Z

.field private mMode:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mPlaybackMonitor:Lcom/android/server/audio/PlaybackActivityMonitor;

.field private mPlaybackMonitorField:Ljava/lang/reflect/Field;

.field private mPlaybackMonitorObj:Ljava/lang/Object;

.field private mStreamStatesField:Ljava/lang/reflect/Field;

.field private mStreamStatesObj:Ljava/lang/Object;

.field private mVoiceActivityMonitor:Landroid/media/IPlaybackConfigDispatcher;

.field private mVoiceActivityMonitorField:Ljava/lang/reflect/Field;

.field private mVoiceActivityMonitorObj:Ljava/lang/Object;

.field private mVoicePlaybackActive:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mleCallVcSupportsAbsoluteVolumeField:Ljava/lang/reflect/Field;

.field private mleVcSupportsAbsoluteVolumeField:Ljava/lang/reflect/Field;

.field private registerPlaybackCallbackMethod:Ljava/lang/reflect/Method;

.field private unregisterPlaybackCallbackMethod:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 92
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    .line 93
    const-string v1, "userdebug"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    :goto_18
    sput-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    .line 96
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    sput-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_MODE:Z

    .line 99
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    sput-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_AP:Z

    .line 102
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    sput-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_VOL:Z

    .line 105
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    sput-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->DEBUG_DEVICES:Z

    .line 112
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->sAudioService:Lcom/android/server/audio/AudioService;

    .line 113
    sput-object v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->sSendMsgMethod:Ljava/lang/reflect/Method;

    .line 114
    sput-object v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->sAudioHandlerField:Ljava/lang/reflect/Field;

    return-void
.end method

.method public constructor <init>()V
    .registers 6

    .line 165
    invoke-direct {p0}, Lcom/mediatek/server/audio/AudioServiceExt;-><init>()V

    .line 107
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mIsBleCgFeatureSupported:Z

    .line 110
    iput-boolean v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mLeVcSupportsAbsoluteVolume:Z

    .line 111
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 115
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mAudioHandler:Landroid/os/Handler;

    .line 116
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mStreamStatesField:Ljava/lang/reflect/Field;

    .line 117
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mPlaybackMonitorField:Ljava/lang/reflect/Field;

    .line 118
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mVoiceActivityMonitorField:Ljava/lang/reflect/Field;

    .line 124
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mStreamStatesObj:Ljava/lang/Object;

    .line 125
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->registerPlaybackCallbackMethod:Ljava/lang/reflect/Method;

    .line 126
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->unregisterPlaybackCallbackMethod:Ljava/lang/reflect/Method;

    .line 127
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getAudioModeOwnerHandlerMethod:Ljava/lang/reflect/Method;

    .line 130
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mAudioServiceExtImpl:Lcom/mediatek/server/audio/AudioServiceExtImpl;

    .line 131
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mVoicePlaybackActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 134
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mleCallVcSupportsAbsoluteVolumeField:Ljava/lang/reflect/Field;

    .line 135
    iput-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mleVcSupportsAbsoluteVolumeField:Ljava/lang/reflect/Field;

    .line 565
    iput v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mBleCgVolume:I

    .line 683
    iput-boolean v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mIsSystemReadyStatus:Z

    .line 166
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    const-string v1, "AS.AudioServiceExt"

    if-eqz v0, :cond_32

    .line 167
    const-string v0, "AudioServiceExtImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    :cond_32
    const-string v0, "persist.vendor.bluetooth.leaudio_mode"

    .line 170
    .local v0, "LEAUDIO_MODE_PROPERTY":Ljava/lang/String;
    const-string v2, "ums-cg"

    .line 171
    .local v2, "SUPPORT_LEAUDIO_CG_MODE":Ljava/lang/String;
    const-string v3, ""

    invoke-static {v0, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 172
    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_45

    .line 173
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mIsBleCgFeatureSupported:Z

    .line 175
    :cond_45
    sget-boolean v3, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v3, :cond_61

    .line 176
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isBleCgFeatureSupported() status="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mIsBleCgFeatureSupported:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    :cond_61
    return-void
.end method

.method private static sendMsg(Landroid/os/Handler;IIIILjava/lang/Object;I)V
    .registers 16
    .param p0, "handler"    # Landroid/os/Handler;
    .param p1, "msg"    # I
    .param p2, "existingMsgPolicy"    # I
    .param p3, "arg1"    # I
    .param p4, "arg2"    # I
    .param p5, "obj"    # Ljava/lang/Object;
    .param p6, "delay"    # I

    .line 554
    sget-object v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->sSendMsgMethod:Ljava/lang/reflect/Method;

    sget-object v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->sAudioService:Lcom/android/server/audio/AudioService;

    sget-object v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->sAudioHandlerField:Ljava/lang/reflect/Field;

    .line 557
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 558
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 559
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 560
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 562
    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object v7, p5

    filled-new-array/range {v2 .. v8}, [Ljava/lang/Object;

    move-result-object v2

    .line 554
    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 563
    return-void
.end method


# virtual methods
.method public getBleIntentFilters(Landroid/content/IntentFilter;)V
    .registers 5
    .param p1, "intentFilter"    # Landroid/content/IntentFilter;

    .line 329
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v0

    if-nez v0, :cond_7

    .line 330
    return-void

    .line 332
    :cond_7
    invoke-virtual {p1}, Landroid/content/IntentFilter;->countActions()I

    move-result v0

    .line 333
    .local v0, "filtersCountBefore":I
    const-string v1, "android.bluetooth.action.LE_AUDIO_ACTIVE_DEVICE_CHANGED"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 334
    const-string v1, "com.mediatek.bt.action.AUDIO_STATE_CHANGED"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 335
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v1, :cond_3f

    .line 336
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getBleIntentFilters() Before="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",after="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 337
    invoke-virtual {p1}, Landroid/content/IntentFilter;->countActions()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 336
    const-string v2, "AS.AudioServiceExt"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 339
    :cond_3f
    return-void
.end method

.method public getLeAudioDevice()Landroid/media/AudioDeviceAttributes;
    .registers 4

    .line 617
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-eqz v0, :cond_2e

    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_2e

    .line 620
    :cond_b
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->getLeAudioDevice()Landroid/media/AudioDeviceAttributes;

    move-result-object v0

    .line 621
    .local v0, "device":Landroid/media/AudioDeviceAttributes;
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v1, :cond_2d

    .line 622
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLeAudioDevice device="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AS.AudioServiceExt"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 624
    :cond_2d
    return-object v0

    .line 618
    .end local v0    # "device":Landroid/media/AudioDeviceAttributes;
    :cond_2e
    :goto_2e
    const/4 v0, 0x0

    return-object v0
.end method

.method getMode()I
    .registers 2

    .line 524
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mMode:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    move-result v0

    packed-switch v0, :pswitch_data_10

    .line 531
    const/4 v0, 0x0

    return v0

    .line 526
    :pswitch_b
    const/4 v0, 0x3

    return v0

    .line 528
    :pswitch_d
    const/4 v0, 0x2

    return v0

    nop

    :pswitch_data_10
    .packed-switch 0x2
        :pswitch_d
        :pswitch_b
    .end packed-switch
.end method

.method public getModeCb()Landroid/os/IBinder;
    .registers 6

    .line 289
    const/4 v0, 0x0

    .line 290
    .local v0, "mCb":Landroid/os/IBinder;
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getAudioModeOwnerHandlerMethod:Ljava/lang/reflect/Method;

    sget-object v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->sAudioService:Lcom/android/server/audio/AudioService;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    .line 291
    invoke-static {v1, v2, v4}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 294
    .local v1, "currentModeHandlerObject":Ljava/lang/Object;
    if-eqz v1, :cond_22

    .line 295
    new-array v2, v3, [Ljava/lang/Class;

    .line 296
    const-string v4, "getBinder"

    invoke-static {v1, v4, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 298
    .local v2, "getBinderMethod":Ljava/lang/reflect/Method;
    if-eqz v2, :cond_22

    .line 299
    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2, v1, v3}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v0, v3

    check-cast v0, Landroid/os/IBinder;

    .line 301
    return-object v0

    .line 304
    .end local v2    # "getBinderMethod":Ljava/lang/reflect/Method;
    :cond_22
    return-object v0
.end method

.method getModePid()I
    .registers 6

    .line 308
    const/4 v0, 0x0

    .line 309
    .local v0, "mModePid":I
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getAudioModeOwnerHandlerMethod:Ljava/lang/reflect/Method;

    sget-object v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->sAudioService:Lcom/android/server/audio/AudioService;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    .line 310
    invoke-static {v1, v2, v4}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 313
    .local v1, "currentModeHandlerObject":Ljava/lang/Object;
    if-eqz v1, :cond_25

    .line 314
    new-array v2, v3, [Ljava/lang/Class;

    .line 315
    const-string v4, "getPid"

    invoke-static {v1, v4, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 317
    .local v2, "getPidMethod":Ljava/lang/reflect/Method;
    if-eqz v2, :cond_25

    .line 318
    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2, v1, v3}, Lcom/mediatek/server/audio/ReflectionHelper;->callMethod(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 320
    return v0

    .line 323
    .end local v2    # "getPidMethod":Ljava/lang/reflect/Method;
    :cond_25
    return v0
.end method

.method public handleMessageExt(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 596
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_5

    .line 597
    return-void

    .line 599
    :cond_5
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v0, :cond_23

    .line 600
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessageExt messageID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AS.AudioServiceExt"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    :cond_23
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postHandleMessageExt(Landroid/os/Message;)V

    .line 603
    return-void
.end method

.method public init(Landroid/content/Context;Lcom/android/server/audio/AudioService;Lcom/android/server/audio/AudioSystemAdapter;Lcom/android/server/audio/SystemServerAdapter;Ljava/lang/Object;)V
    .registers 15
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "audioService"    # Lcom/android/server/audio/AudioService;
    .param p3, "audioSystem"    # Lcom/android/server/audio/AudioSystemAdapter;
    .param p4, "systemServer"    # Lcom/android/server/audio/SystemServerAdapter;
    .param p5, "deviceBroker"    # Ljava/lang/Object;

    .line 199
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    const-string v1, "AS.AudioServiceExt"

    if-eqz v0, :cond_44

    .line 200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "init()--context="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",audioService="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", audioSystem="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",systemServer"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ",deviceBroker"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    :cond_44
    sput-object p2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->sAudioService:Lcom/android/server/audio/AudioService;

    .line 207
    iput-object p1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mContext:Landroid/content/Context;

    .line 208
    new-instance v0, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    move-object v2, v0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p0

    move-object v6, p3

    move-object v7, p5

    move-object v8, p4

    invoke-direct/range {v2 .. v8}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;-><init>(Landroid/content/Context;Lcom/android/server/audio/AudioService;Lcom/mediatek/server/audio/AudioServiceExtImpl;Lcom/android/server/audio/AudioSystemAdapter;Ljava/lang/Object;Lcom/android/server/audio/SystemServerAdapter;)V

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 211
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Class;

    const-class v2, Landroid/os/Handler;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v0, v4

    const/4 v2, 0x2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v0, v2

    const/4 v2, 0x3

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v0, v2

    const/4 v2, 0x4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v0, v2

    const/4 v2, 0x5

    const-class v5, Ljava/lang/Object;

    aput-object v5, v0, v2

    const/4 v2, 0x6

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v0, v2

    const-string v2, "sendMsg"

    invoke-static {p2, v2, v0}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->sSendMsgMethod:Ljava/lang/reflect/Method;

    .line 220
    const-string v0, "mAudioHandler"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-static {p2, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mAudioHandler:Landroid/os/Handler;

    .line 222
    const-string v0, "mMode"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-static {p2, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mMode:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 224
    const-string v0, "mVoicePlaybackActive"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-static {p2, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getFieldObject(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mVoicePlaybackActive:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 226
    const-string v0, "mleCallVcSupportsAbsoluteVolume"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-static {p2, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getField(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mleCallVcSupportsAbsoluteVolumeField:Ljava/lang/reflect/Field;

    .line 228
    const-string v0, "mleVcSupportsAbsoluteVolume"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-static {p2, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getField(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mleVcSupportsAbsoluteVolumeField:Ljava/lang/reflect/Field;

    .line 230
    const-string v0, "getAudioModeOwnerHandler"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-static {p2, v0, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->getMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getAudioModeOwnerHandlerMethod:Ljava/lang/reflect/Method;

    .line 232
    iput-boolean v4, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mIsSystemReadyStatus:Z

    .line 233
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v0, :cond_d1

    .line 234
    const-string v0, "init()--Done"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    :cond_d1
    return-void
.end method

.method public isBleAudioFeatureSupported()Z
    .registers 4

    .line 183
    const/4 v0, 0x1

    .line 184
    .local v0, "status":Z
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v1, :cond_1f

    if-nez v0, :cond_1f

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isBleAudioEnable() status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AS.AudioServiceExt"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    :cond_1f
    return v0
.end method

.method public isBleCgFeatureSupported()Z
    .registers 2

    .line 191
    iget-boolean v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mIsBleCgFeatureSupported:Z

    return v0
.end method

.method public isBluetoothLeCgActive()Z
    .registers 5

    .line 629
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    const/4 v1, 0x0

    if-eqz v0, :cond_38

    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_38

    .line 633
    :cond_c
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBluetoothLeTbsDeviceActive()Z

    move-result v0

    .line 634
    .local v0, "deviceStatus":Z
    if-nez v0, :cond_15

    .line 635
    return v1

    .line 638
    :cond_15
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBluetoothLeCgActive()Z

    move-result v1

    .line 639
    .local v1, "status":Z
    sget-boolean v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v2, :cond_37

    .line 640
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isBluetoothLeCgActive status="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AS.AudioServiceExt"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 642
    :cond_37
    return v1

    .line 630
    .end local v0    # "deviceStatus":Z
    .end local v1    # "status":Z
    :cond_38
    :goto_38
    return v1
.end method

.method public isBluetoothLeCgOn()Z
    .registers 4

    .line 362
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v0

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_b

    goto :goto_2e

    .line 365
    :cond_b
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBluetoothLeCgOn()Z

    move-result v0

    .line 366
    .local v0, "status":Z
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v1, :cond_2d

    .line 367
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isBluetoothLeCgOn()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AS.AudioServiceExt"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    :cond_2d
    return v0

    .line 363
    .end local v0    # "status":Z
    :cond_2e
    :goto_2e
    const/4 v0, 0x0

    return v0
.end method

.method public isBluetoothLeCgStateOn()Z
    .registers 2

    .line 374
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBluetoothLeCgStateOn()Z

    move-result v0

    return v0
.end method

.method public isBluetoothLeOn()Z
    .registers 2

    .line 353
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_6

    .line 354
    const/4 v0, 0x0

    return v0

    .line 356
    :cond_6
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBluetoothLeOn()Z

    move-result v0

    return v0
.end method

.method public isBluetoothLeTbsDeviceActive()Z
    .registers 4

    .line 380
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v0

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_b

    goto :goto_2e

    .line 383
    :cond_b
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isBluetoothLeTbsDeviceActive()Z

    move-result v0

    .line 384
    .local v0, "status":Z
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v1, :cond_2d

    .line 385
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isBluetoothLeTbsDeviceActive()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AS.AudioServiceExt"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 387
    :cond_2d
    return v0

    .line 381
    .end local v0    # "status":Z
    :cond_2e
    :goto_2e
    const/4 v0, 0x0

    return v0
.end method

.method isInCall()Z
    .registers 2

    .line 513
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mMode:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    move-result v0

    packed-switch v0, :pswitch_data_e

    .line 519
    const/4 v0, 0x0

    return v0

    .line 516
    :pswitch_b
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_e
    .packed-switch 0x2
        :pswitch_b
        :pswitch_b
    .end packed-switch
.end method

.method public isSystemReady()Z
    .registers 3

    .line 686
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v0, :cond_22

    iget-boolean v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mIsSystemReadyStatus:Z

    if-nez v0, :cond_22

    .line 687
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isSystemReady()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mIsSystemReadyStatus:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AS.AudioServiceExt"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 689
    :cond_22
    iget-boolean v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mIsSystemReadyStatus:Z

    return v0
.end method

.method public notifyCgState(Z)V
    .registers 3
    .param p1, "state"    # Z

    .line 844
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0, p1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->notifyCgState(Z)V

    .line 845
    return-void
.end method

.method public onReceiveExt(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 253
    const-string v0, "AS.AudioServiceExt"

    if-eqz p2, :cond_92

    if-nez p1, :cond_8

    goto/16 :goto_92

    .line 257
    :cond_8
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    .line 261
    .local v1, "action":Ljava/lang/String;
    const-string v2, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "onReceiveExt action="

    if-eqz v2, :cond_43

    .line 262
    sget-boolean v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v2, :cond_2e

    .line 263
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 265
    :cond_2e
    const-string v0, "android.bluetooth.adapter.extra.STATE"

    const/4 v2, -0x1

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 266
    .local v0, "state":I
    const/16 v2, 0xa

    if-eq v0, v2, :cond_3d

    const/16 v2, 0xd

    if-ne v0, v2, :cond_91

    .line 268
    :cond_3d
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->disconnectAllBluetoothProfiles()V

    goto :goto_91

    .line 270
    .end local v0    # "state":I
    :cond_43
    const-string v2, "android.bluetooth.action.LE_AUDIO_ACTIVE_DEVICE_CHANGED"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_53

    .line 271
    const-string v2, "com.mediatek.bt.action.AUDIO_STATE_CHANGED"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_91

    .line 273
    :cond_53
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v2

    if-eqz v2, :cond_77

    .line 274
    sget-boolean v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v2, :cond_71

    .line 275
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    :cond_71
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0, p2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->receiveBtEvent(Landroid/content/Intent;)V

    .line 278
    return-void

    .line 280
    :cond_77
    sget-boolean v2, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v2, :cond_91

    .line 281
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onReceiveExt skipped CG intents action="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    :cond_91
    :goto_91
    return-void

    .line 254
    .end local v1    # "action":Ljava/lang/String;
    :cond_92
    :goto_92
    const-string v1, "onReceiveExt returned Intent or context is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    return-void
.end method

.method public onSystemReadyExt()V
    .registers 3

    .line 344
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v0, :cond_b

    .line 345
    const-string v0, "AS.AudioServiceExt"

    const-string v1, "onSystemReadyExt()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    :cond_b
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->onSystemReady()V

    .line 348
    return-void
.end method

.method public preferredCommunicationDevice()Landroid/media/AudioDeviceAttributes;
    .registers 4

    .line 607
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-eqz v0, :cond_2e

    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_2e

    .line 610
    :cond_b
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->preferredCommunicationDevice()Landroid/media/AudioDeviceAttributes;

    move-result-object v0

    .line 611
    .local v0, "device":Landroid/media/AudioDeviceAttributes;
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v1, :cond_2d

    .line 612
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "preferredCommunicationDevice device="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AS.AudioServiceExt"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 614
    :cond_2d
    return-object v0

    .line 608
    .end local v0    # "device":Landroid/media/AudioDeviceAttributes;
    :cond_2e
    :goto_2e
    const/4 v0, 0x0

    return-object v0
.end method

.method resetBluetoothLeCgOfApp()V
    .registers 2

    .line 647
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mBtLeCgOnByApp:Z

    .line 648
    return-void
.end method

.method public restartBleRecord()V
    .registers 3

    .line 833
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v0, :cond_b

    .line 834
    const-string v0, "AS.AudioServiceExt"

    const-string v1, "restartBleRecord"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    :cond_b
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBluetoothLeTbsDeviceActive()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_16

    goto :goto_1c

    .line 839
    :cond_16
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->restartBleRecord()V

    .line 840
    return-void

    .line 837
    :cond_1c
    :goto_1c
    return-void
.end method

.method public restartScoInVoipCall()V
    .registers 2

    .line 734
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_5

    .line 735
    return-void

    .line 737
    :cond_5
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->restartScoInVoipCall()V

    .line 738
    return-void
.end method

.method setBleCallVcSupportsAbsoluteVolume(Z)V
    .registers 5
    .param p1, "support"    # Z

    .line 240
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v0, :cond_1c

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setBleCallVcSupportsAbsoluteVolume() support="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AS.AudioServiceExt"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    :cond_1c
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mleCallVcSupportsAbsoluteVolumeField:Ljava/lang/reflect/Field;

    sget-object v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->sAudioService:Lcom/android/server/audio/AudioService;

    .line 247
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 244
    invoke-static {v0, v1, v2}, Lcom/mediatek/server/audio/ReflectionHelper;->callSetBoolean(Ljava/lang/reflect/Field;Ljava/lang/Object;Ljava/lang/Boolean;)V

    .line 248
    return-void
.end method

.method public setBluetoothLeCgOn(Z)V
    .registers 8
    .param p1, "on"    # Z

    .line 652
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v0

    if-nez v0, :cond_e

    .line 653
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mBtLeCgOnByApp:Z

    .line 654
    return-void

    .line 665
    :cond_e
    invoke-static {}, Landroid/os/UserHandle;->getCallingAppId()I

    move-result v0

    const/16 v1, 0x2710

    if-lt v0, v1, :cond_17

    .line 667
    return-void

    .line 670
    :cond_17
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 671
    .local v0, "uid":I
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    .line 672
    .local v1, "pid":I
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setBluetoothLeCgOn("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 673
    const-string v3, ") from u/pid:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 674
    .local v2, "eventSource":Ljava/lang/String;
    sget-boolean v3, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v3, :cond_70

    .line 675
    iget-object v3, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mContext:Landroid/content/Context;

    .line 676
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v3

    .line 677
    .local v3, "callingApp":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", callingApp="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "AS.AudioServiceExt"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    .end local v3    # "callingApp":Ljava/lang/String;
    :cond_70
    iget-object v3, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v3, p1, v2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->setBluetoothLeCgOn(ZLjava/lang/String;)V

    .line 680
    return-void
.end method

.method public setCommunicationDeviceExt(Landroid/os/IBinder;ILandroid/media/AudioDeviceInfo;Ljava/lang/String;)Z
    .registers 11
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "device"    # Landroid/media/AudioDeviceInfo;
    .param p4, "eventSource"    # Ljava/lang/String;

    .line 702
    const/4 v0, 0x1

    .line 703
    .local v0, "result":Z
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_70

    iget-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v1, :cond_d

    goto :goto_70

    .line 706
    :cond_d
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mContext:Landroid/content/Context;

    .line 707
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v1

    .line 708
    .local v1, "callingApp":Ljava/lang/String;
    const/4 v3, 0x0

    .line 709
    .local v3, "LeCgAudioMode":I
    if-eqz p3, :cond_28

    .line 710
    invoke-virtual {p3}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    const/16 v5, 0x1a

    if-ne v4, v5, :cond_28

    const/4 v2, 0x1

    goto :goto_29

    :cond_28
    nop

    .line 711
    .local v2, "isBLEDevice":Z
    :goto_29
    sget-boolean v4, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v4, :cond_4f

    .line 712
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setCommunicationDevice callingApp="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",isBLEDevice="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "AS.AudioServiceExt"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 715
    :cond_4f
    if-eqz v2, :cond_69

    .line 716
    const-string v4, "com.android.server.telecom"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_64

    .line 717
    const-string v4, "android.uid.system"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_62

    goto :goto_64

    .line 720
    :cond_62
    const/4 v3, 0x0

    goto :goto_65

    .line 718
    :cond_64
    :goto_64
    const/4 v3, 0x3

    .line 722
    :goto_65
    invoke-virtual {p0, p1, p2, v3, p4}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->startBluetoothLeCgInt(Landroid/os/IBinder;IILjava/lang/String;)V

    goto :goto_6f

    .line 723
    :cond_69
    if-nez p3, :cond_6f

    .line 724
    invoke-virtual {p0, p1}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->stopBluetoothLeCg(Landroid/os/IBinder;)Z

    move-result v0

    .line 726
    :cond_6f
    :goto_6f
    return v0

    .line 704
    .end local v1    # "callingApp":Ljava/lang/String;
    .end local v2    # "isBLEDevice":Z
    .end local v3    # "LeCgAudioMode":I
    :cond_70
    :goto_70
    return v2
.end method

.method public setPreferredDeviceForHfpInbandRinging(IIILandroid/os/IBinder;Z)V
    .registers 9
    .param p1, "pid"    # I
    .param p2, "uid"    # I
    .param p3, "mode"    # I
    .param p4, "cb"    # Landroid/os/IBinder;
    .param p5, "enable"    # Z

    .line 765
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBluetoothLeTbsDeviceActive()Z

    move-result v0

    if-nez v0, :cond_3e

    if-eqz p4, :cond_3e

    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_d

    goto :goto_3e

    .line 769
    :cond_d
    const/4 v0, 0x1

    if-ne p3, v0, :cond_3d

    if-eqz p5, :cond_3d

    .line 770
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mContext:Landroid/content/Context;

    .line 771
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 772
    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    .line 773
    .local v0, "callingApp":Ljava/lang/String;
    const-string v1, "com.android.server.telecom"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c

    .line 774
    const-string v1, "android.uid.system"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 775
    :cond_2c
    sget-boolean v1, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v1, :cond_37

    .line 776
    const-string v1, "AS.AudioServiceExt"

    const-string v2, "setPreferredDeviceForHfpInbandRinging, HFP in supported"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 778
    :cond_37
    iget-object v1, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    .line 779
    invoke-virtual {v1}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->postSetScoPreferredDeviceForStrategy()V

    .line 781
    :cond_3c
    return-void

    .line 783
    .end local v0    # "callingApp":Ljava/lang/String;
    :cond_3d
    return-void

    .line 766
    :cond_3e
    :goto_3e
    return-void
.end method

.method public startBluetoothLeCg(IIILandroid/os/IBinder;)V
    .registers 12
    .param p1, "pid"    # I
    .param p2, "uid"    # I
    .param p3, "mode"    # I
    .param p4, "cb"    # Landroid/os/IBinder;

    .line 406
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    const-string v1, ",cb ="

    const-string v2, "startBluetoothLeCg setMode="

    const-string v3, "AS.AudioServiceExt"

    if-eqz v0, :cond_3a

    .line 407
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", pid="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", uid ="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    :cond_3a
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBluetoothLeTbsDeviceActive()Z

    move-result v0

    if-eqz v0, :cond_c4

    if-nez p4, :cond_44

    goto/16 :goto_c4

    .line 413
    :cond_44
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_49

    .line 414
    return-void

    .line 416
    :cond_49
    const/4 v0, 0x3

    const-string v4, "onUpdateAudioModeExt"

    packed-switch p3, :pswitch_data_c6

    .line 448
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    return-void

    .line 440
    :pswitch_66
    const/4 v0, 0x0

    invoke-virtual {p0, p4, p1, v0, v4}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->startBluetoothLeCgInt(Landroid/os/IBinder;IILjava/lang/String;)V

    .line 443
    goto :goto_c3

    .line 435
    :pswitch_6b
    invoke-virtual {p0, p4, p1, v0, v4}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->startBluetoothLeCgInt(Landroid/os/IBinder;IILjava/lang/String;)V

    .line 438
    goto :goto_c3

    .line 418
    :pswitch_6f
    iget-object v5, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v5}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->isInbandRingingEnabled()Z

    move-result v5

    if-eqz v5, :cond_c3

    .line 419
    iget-object v5, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mContext:Landroid/content/Context;

    .line 420
    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 421
    invoke-virtual {v5, p2}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v5

    .line 422
    .local v5, "callingApp":Ljava/lang/String;
    const-string v6, "com.android.server.telecom"

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_91

    .line 423
    const-string v6, "android.uid.system"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_be

    .line 424
    :cond_91
    sget-boolean v6, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v6, :cond_bb

    .line 425
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ",pid="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    :cond_bb
    invoke-virtual {p0, p4, p1, v0, v4}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->startBluetoothLeCgInt(Landroid/os/IBinder;IILjava/lang/String;)V

    .line 432
    .end local v5    # "callingApp":Ljava/lang/String;
    :cond_be
    goto :goto_c3

    .line 445
    :pswitch_bf
    invoke-virtual {p0, p4}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->stopBluetoothLeCg(Landroid/os/IBinder;)Z

    .line 446
    nop

    .line 451
    :cond_c3
    :goto_c3
    return-void

    .line 411
    :cond_c4
    :goto_c4
    return-void

    nop

    :pswitch_data_c6
    .packed-switch 0x0
        :pswitch_bf
        :pswitch_6f
        :pswitch_6b
        :pswitch_66
    .end packed-switch
.end method

.method public startBluetoothLeCg(Landroid/os/IBinder;I)V
    .registers 8
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "targetSdkVersion"    # I

    .line 392
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 393
    .local v0, "uid":I
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    .line 395
    .local v1, "pid":I
    const/16 v2, 0x12

    if-ge p2, v2, :cond_e

    .line 396
    const/4 v2, 0x0

    goto :goto_f

    :cond_e
    const/4 v2, -0x1

    .line 397
    .local v2, "leCgAudioMode":I
    :goto_f
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "startBluetoothLeCg()"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 398
    const-string v4, ") from u/pid:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 399
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 400
    .local v3, "eventSource":Ljava/lang/String;
    const-string v4, "AS.AudioServiceExt"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    invoke-virtual {p0, p1, v1, v2, v3}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->startBluetoothLeCgInt(Landroid/os/IBinder;IILjava/lang/String;)V

    .line 402
    return-void
.end method

.method public startBluetoothLeCgForRecord(Landroid/os/IBinder;II)V
    .registers 6
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "uid"    # I
    .param p3, "sampleRate"    # I

    .line 787
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    if-eqz v0, :cond_30

    .line 788
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startBluetoothLeCgForRecord uid = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sampleRate = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cb = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AS.AudioServiceExt"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 791
    :cond_30
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBluetoothLeTbsDeviceActive()Z

    move-result v0

    if-eqz v0, :cond_4f

    if-nez p1, :cond_39

    goto :goto_4f

    .line 794
    :cond_39
    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_3e

    .line 795
    return-void

    .line 797
    :cond_3e
    const v0, 0xbb80

    const-string v1, "handleRecordingConfigurationChanged"

    if-lt p3, v0, :cond_4a

    .line 798
    const/4 v0, 0x4

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->startBluetoothLeCgInt(Landroid/os/IBinder;IILjava/lang/String;)V

    goto :goto_4e

    .line 801
    :cond_4a
    const/4 v0, 0x5

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->startBluetoothLeCgInt(Landroid/os/IBinder;IILjava/lang/String;)V

    .line 804
    :goto_4e
    return-void

    .line 792
    :cond_4f
    :goto_4f
    return-void
.end method

.method startBluetoothLeCgInt(Landroid/os/IBinder;IILjava/lang/String;)V
    .registers 8
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "pid"    # I
    .param p3, "LeAudioMode"    # I
    .param p4, "eventSource"    # Ljava/lang/String;

    .line 502
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 503
    .local v0, "ident":J
    iget-object v2, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v2, p1, p2, p3, p4}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->startBluetoothLeCgForClient(Landroid/os/IBinder;IILjava/lang/String;)V

    .line 504
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 505
    return-void
.end method

.method public stopBluetoothLeCg(Landroid/os/IBinder;)Z
    .registers 9
    .param p1, "cb"    # Landroid/os/IBinder;

    .line 474
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_b

    goto :goto_46

    .line 477
    :cond_b
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 478
    .local v0, "uid":I
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    .line 479
    .local v1, "pid":I
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "stopBluetoothLeCg()"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 480
    const-string v3, ") from u/pid:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 481
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 482
    .local v2, "eventSource":Ljava/lang/String;
    const-string v3, "AS.AudioServiceExt"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    const/4 v3, 0x0

    .line 484
    .local v3, "status":Z
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    .line 485
    .local v4, "ident":J
    iget-object v6, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v6, p1, v1, v2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->stopBluetoothLeCgForClient(Landroid/os/IBinder;ILjava/lang/String;)Z

    move-result v3

    .line 486
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 487
    return v3

    .line 475
    .end local v0    # "uid":I
    .end local v1    # "pid":I
    .end local v2    # "eventSource":Ljava/lang/String;
    .end local v3    # "status":Z
    .end local v4    # "ident":J
    :cond_46
    :goto_46
    const/4 v0, 0x0

    return v0
.end method

.method public stopBluetoothLeCgForRecord(Landroid/os/IBinder;I)Z
    .registers 7
    .param p1, "cb"    # Landroid/os/IBinder;
    .param p2, "uid"    # I

    .line 808
    sget-boolean v0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->LOGD:Z

    const-string v1, "AS.AudioServiceExt"

    if-eqz v0, :cond_34

    .line 809
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stopBluetoothLeCgForRecord mode = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 810
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getMode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", uid ="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", cb = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 809
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 812
    :cond_34
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_77

    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_40

    goto :goto_77

    .line 815
    :cond_40
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->getMode()I

    move-result v0

    if-eqz v0, :cond_47

    .line 816
    return v2

    .line 818
    :cond_47
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "stopBluetoothLeCgForRecord()"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 819
    const-string v2, ") from u/uid:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 820
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 821
    .local v0, "eventSource":Ljava/lang/String;
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 822
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 823
    .local v1, "ident":J
    iget-object v3, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v3, p1, p2, v0}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->stopBluetoothLeCgForClient(Landroid/os/IBinder;ILjava/lang/String;)Z

    move-result v3

    .line 824
    .local v3, "status":Z
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 825
    return v3

    .line 813
    .end local v0    # "eventSource":Ljava/lang/String;
    .end local v1    # "ident":J
    .end local v3    # "status":Z
    :cond_77
    :goto_77
    return v2
.end method

.method public stopBluetoothLeCgLater(Landroid/os/IBinder;)V
    .registers 9
    .param p1, "cb"    # Landroid/os/IBinder;

    .line 455
    invoke-virtual {p0}, Lcom/mediatek/server/audio/AudioServiceExtImpl;->isBleCgFeatureSupported()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    if-nez v0, :cond_b

    goto :goto_46

    .line 458
    :cond_b
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 459
    .local v0, "uid":I
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    .line 460
    .local v1, "pid":I
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "stopBluetoothLeCgLater()"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 461
    const-string v3, ") from u/pid:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 462
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 463
    .local v2, "eventSource":Ljava/lang/String;
    const-string v3, "AS.AudioServiceExt"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 464
    const/4 v3, 0x0

    .line 465
    .local v3, "status":Z
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    .line 467
    .local v4, "ident":J
    iget-object v6, p0, Lcom/mediatek/server/audio/AudioServiceExtImpl;->mDeviceBrokerExt:Lcom/mediatek/server/audio/AudioDeviceBrokerExt;

    invoke-virtual {v6, p1, v1, v2}, Lcom/mediatek/server/audio/AudioDeviceBrokerExt;->stopBluetoothLeCgForClient(Landroid/os/IBinder;ILjava/lang/String;)Z

    move-result v3

    .line 468
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 469
    return-void

    .line 456
    .end local v0    # "uid":I
    .end local v1    # "pid":I
    .end local v2    # "eventSource":Ljava/lang/String;
    .end local v3    # "status":Z
    .end local v4    # "ident":J
    :cond_46
    :goto_46
    return-void
.end method
