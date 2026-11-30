.class public Lcom/android/server/wifi/SarManager;
.super Ljava/lang/Object;
.source "SarManager.java"


# static fields
.field public static final STREAM_DEVICES_CHANGED_ACTION:Ljava/lang/String; = "android.media.STREAM_DEVICES_CHANGED_ACTION"


# instance fields
.field private final mAudioManager:Landroid/media/AudioManager;

.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private mIsVoiceStreamCheckEnabled:Z

.field private final mPhoneStateListener:Lcom/android/server/wifi/SarManager$WifiPhoneStateListener;

.field private final mSarInfo:Lcom/android/server/wifi/SarInfo;

.field private mScreenOn:Z

.field private mSupportSarSoftAp:Z

.field private mSupportSarTxPowerLimit:Z

.field private mSupportSarVoiceCall:Z

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method public static synthetic $r8$lambda$rp5JgmRJn4QAZKK2vLMD_AQ9Quk(Lcom/android/server/wifi/SarManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->lambda$handleScreenStateChanged$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$tUDHTqOGWYCtKnw5jK_vnOXJyrg(Lcom/android/server/wifi/SarManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->lambda$checkAudioDevice$1()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmSarInfo(Lcom/android/server/wifi/SarManager;)Lcom/android/server/wifi/SarInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportSarTxPowerLimit(Lcom/android/server/wifi/SarManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarTxPowerLimit:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportSarVoiceCall(Lcom/android/server/wifi/SarManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarVoiceCall:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/SarManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SarManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/SarManager;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SarManager;->handleScreenStateChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misVoiceCallStreamActive(Lcom/android/server/wifi/SarManager;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->isVoiceCallStreamActive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monCellStateChangeEvent(Lcom/android/server/wifi/SarManager;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SarManager;->onCellStateChangeEvent(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSarScenario(Lcom/android/server/wifi/SarManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->updateSarScenario()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/telephony/TelephonyManager;Landroid/os/Looper;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/WifiDeviceStateChangeManager;)V
    .registers 7

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 76
    iput-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mVerboseLoggingEnabled:Z

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mScreenOn:Z

    .line 87
    iput-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mIsVoiceStreamCheckEnabled:Z

    .line 106
    iput-object p1, p0, Lcom/android/server/wifi/SarManager;->mContext:Landroid/content/Context;

    .line 107
    iput-object p2, p0, Lcom/android/server/wifi/SarManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 108
    iput-object p4, p0, Lcom/android/server/wifi/SarManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 109
    const-class p2, Landroid/media/AudioManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/android/server/wifi/SarManager;->mAudioManager:Landroid/media/AudioManager;

    .line 110
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/SarManager;->mHandler:Landroid/os/Handler;

    .line 111
    new-instance p1, Lcom/android/server/wifi/SarManager$WifiPhoneStateListener;

    invoke-direct {p1, p0, p3}, Lcom/android/server/wifi/SarManager$WifiPhoneStateListener;-><init>(Lcom/android/server/wifi/SarManager;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/SarManager;->mPhoneStateListener:Lcom/android/server/wifi/SarManager$WifiPhoneStateListener;

    .line 112
    new-instance p1, Lcom/android/server/wifi/SarInfo;

    invoke-direct {p1}, Lcom/android/server/wifi/SarInfo;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    .line 113
    new-instance p1, Lcom/android/server/wifi/SarManager$1;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/SarManager$1;-><init>(Lcom/android/server/wifi/SarManager;)V

    invoke-virtual {p5, p1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->registerStateChangeCallback(Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;)V

    return-void
.end method

.method private checkAudioDevice()V
    .registers 6

    .line 184
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->isVoiceCallStreamActive()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    .line 189
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->isVoiceCallOnEarpiece()Z

    move-result v2

    .line 191
    iget-boolean v3, p0, Lcom/android/server/wifi/SarManager;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_24

    .line 192
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "EarPiece active = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WifiSarManager"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_24

    :cond_23
    move v2, v1

    .line 199
    :cond_24
    :goto_24
    iget-object v3, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    iget-boolean v4, v3, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    if-eq v2, v4, :cond_2f

    .line 200
    iput-boolean v2, v3, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    .line 201
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->updateSarScenario()V

    .line 205
    :cond_2f
    iget-boolean v2, p0, Lcom/android/server/wifi/SarManager;->mScreenOn:Z

    if-nez v2, :cond_38

    if-nez v0, :cond_38

    .line 207
    iput-boolean v1, p0, Lcom/android/server/wifi/SarManager;->mIsVoiceStreamCheckEnabled:Z

    return-void

    .line 210
    :cond_38
    iget-object v0, p0, Lcom/android/server/wifi/SarManager;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/SarManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/SarManager$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/SarManager;)V

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private handleScreenStateChanged(Z)V
    .registers 4

    .line 138
    iget-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarVoiceCall:Z

    if-nez v0, :cond_5

    goto :goto_36

    .line 142
    :cond_5
    iget-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mScreenOn:Z

    if-ne v0, p1, :cond_a

    goto :goto_36

    .line 146
    :cond_a
    iget-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_21

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleScreenStateChanged: screenOn = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiSarManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    :cond_21
    iput-boolean p1, p0, Lcom/android/server/wifi/SarManager;->mScreenOn:Z

    if-eqz p1, :cond_36

    .line 154
    iget-boolean p1, p0, Lcom/android/server/wifi/SarManager;->mIsVoiceStreamCheckEnabled:Z

    if-nez p1, :cond_36

    .line 155
    iget-object p1, p0, Lcom/android/server/wifi/SarManager;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/wifi/SarManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/SarManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/SarManager;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    .line 159
    iput-boolean p1, p0, Lcom/android/server/wifi/SarManager;->mIsVoiceStreamCheckEnabled:Z

    :cond_36
    :goto_36
    return-void
.end method

.method private isVoiceCallOnEarpiece()Z
    .registers 4

    .line 164
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v1, 0x2

    .line 165
    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 166
    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    .line 167
    iget-object p0, p0, Lcom/android/server/wifi/SarManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->getDevicesForAttributes(Landroid/media/AudioAttributes;)Ljava/util/List;

    move-result-object p0

    .line 168
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_18
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioDeviceAttributes;

    .line 169
    invoke-virtual {v0}, Landroid/media/AudioDeviceAttributes;->getRole()I

    move-result v2

    if-ne v2, v1, :cond_18

    .line 170
    invoke-virtual {v0}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_18

    return v2

    :cond_32
    const/4 p0, 0x0

    return p0
.end method

.method private isVoiceCallStreamActive()Z
    .registers 2

    .line 178
    iget-object p0, p0, Lcom/android/server/wifi/SarManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p0}, Landroid/media/AudioManager;->getMode()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_f

    const/4 v0, 0x2

    if-ne p0, v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$checkAudioDevice$1()V
    .registers 1

    .line 211
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->checkAudioDevice()V

    return-void
.end method

.method private synthetic lambda$handleScreenStateChanged$0()V
    .registers 1

    .line 156
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->checkAudioDevice()V

    return-void
.end method

.method private onCellStateChangeEvent(I)V
    .registers 5

    .line 378
    const-string v0, "WifiSarManager"

    if-eqz p1, :cond_1c

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1d

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1d

    .line 389
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid Cell State: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1c
    const/4 v1, 0x0

    .line 394
    :cond_1d
    iget-object p1, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    iget-boolean v2, p1, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    if-eq v2, v1, :cond_3d

    .line 395
    iput-boolean v1, p1, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    .line 397
    iget-boolean p1, p0, Lcom/android/server/wifi/SarManager;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_3a

    .line 398
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Voice Call = "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    :cond_3a
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->updateSarScenario()V

    :cond_3d
    return-void
.end method

.method private readSarConfigs()V
    .registers 3

    .line 217
    iget-object v0, p0, Lcom/android/server/wifi/SarManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020083

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarTxPowerLimit:Z

    if-nez v0, :cond_17

    const/4 v0, 0x0

    .line 222
    iput-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarVoiceCall:Z

    .line 223
    iput-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarSoftAp:Z

    return-void

    :cond_17
    const/4 v0, 0x1

    .line 228
    iput-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarVoiceCall:Z

    .line 230
    iget-object v0, p0, Lcom/android/server/wifi/SarManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020084

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarSoftAp:Z

    return-void
.end method

.method private registerListeners()V
    .registers 2

    .line 240
    iget-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarVoiceCall:Z

    if-eqz v0, :cond_a

    .line 242
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->registerPhoneStateListener()V

    .line 243
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->registerVoiceStreamListener()V

    :cond_a
    return-void
.end method

.method private registerPhoneStateListener()V
    .registers 3

    .line 303
    const-string v0, "WifiSarManager"

    const-string v1, "Registering for telephony call state changes"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    iget-object v0, p0, Lcom/android/server/wifi/SarManager;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object p0, p0, Lcom/android/server/wifi/SarManager;->mPhoneStateListener:Lcom/android/server/wifi/SarManager$WifiPhoneStateListener;

    const/16 v1, 0x20

    invoke-virtual {v0, p0, v1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    return-void
.end method

.method private registerVoiceStreamListener()V
    .registers 5

    .line 248
    const-string v0, "WifiSarManager"

    const-string v1, "Registering for voice stream status"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 252
    const-string v1, "android.media.STREAM_DEVICES_CHANGED_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 254
    new-instance v1, Lcom/android/server/wifi/SarManager$2;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/SarManager$2;-><init>(Lcom/android/server/wifi/SarManager;)V

    .line 295
    iget-object v2, p0, Lcom/android/server/wifi/SarManager;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    iget-object p0, p0, Lcom/android/server/wifi/SarManager;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1, v0, v3, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private setSarConfigsInInfo()V
    .registers 3

    .line 235
    iget-object v0, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    iget-boolean v1, p0, Lcom/android/server/wifi/SarManager;->mSupportSarVoiceCall:Z

    iput-boolean v1, v0, Lcom/android/server/wifi/SarInfo;->sarVoiceCallSupported:Z

    .line 236
    iget-boolean p0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarSoftAp:Z

    iput-boolean p0, v0, Lcom/android/server/wifi/SarInfo;->sarSapSupported:Z

    return-void
.end method

.method private updateSarScenario()V
    .registers 3

    .line 458
    iget-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarTxPowerLimit:Z

    if-nez v0, :cond_5

    goto :goto_d

    .line 461
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    invoke-virtual {v0}, Lcom/android/server/wifi/SarInfo;->shouldReport()Z

    move-result v0

    if-nez v0, :cond_e

    :goto_d
    return-void

    .line 466
    :cond_e
    iget-object v0, p0, Lcom/android/server/wifi/SarManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    iget-object v1, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->selectTxPowerScenario(Lcom/android/server/wifi/SarInfo;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 467
    iget-object p0, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    invoke-virtual {p0}, Lcom/android/server/wifi/SarInfo;->reportingSuccessful()V

    return-void

    .line 469
    :cond_1e
    const-string p0, "WifiSarManager"

    const-string v0, "Failed in WifiNative.selectTxPowerScenario()"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 416
    const-string v0, "Dump of SarManager"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 417
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isSarSupported: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/SarManager;->mSupportSarTxPowerLimit:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isSarVoiceCallSupported: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/SarManager;->mSupportSarVoiceCall:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 419
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isSarSoftApSupported: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/SarManager;->mSupportSarSoftAp:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 420
    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 421
    iget-object p0, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    if-eqz p0, :cond_4a

    .line 422
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SarInfo;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    :cond_4a
    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 408
    iput-boolean p1, p0, Lcom/android/server/wifi/SarManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public handleBootCompleted()V
    .registers 2

    .line 126
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->readSarConfigs()V

    .line 127
    iget-boolean v0, p0, Lcom/android/server/wifi/SarManager;->mSupportSarTxPowerLimit:Z

    if-eqz v0, :cond_10

    .line 128
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->setSarConfigsInInfo()V

    .line 129
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->registerListeners()V

    .line 130
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->updateSarScenario()V

    :cond_10
    return-void
.end method

.method public setClientWifiState(I)V
    .registers 4

    const/4 v0, 0x1

    if-ne p1, v0, :cond_5

    const/4 v0, 0x0

    goto :goto_8

    :cond_5
    const/4 v1, 0x3

    if-ne p1, v1, :cond_13

    .line 323
    :goto_8
    iget-object p1, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    iget-boolean v1, p1, Lcom/android/server/wifi/SarInfo;->isWifiClientEnabled:Z

    if-eq v1, v0, :cond_13

    .line 324
    iput-boolean v0, p1, Lcom/android/server/wifi/SarInfo;->isWifiClientEnabled:Z

    .line 325
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->updateSarScenario()V

    :cond_13
    return-void
.end method

.method public setSapWifiState(I)V
    .registers 4

    const/16 v0, 0xb

    if-ne p1, v0, :cond_6

    const/4 p1, 0x0

    goto :goto_b

    :cond_6
    const/16 v0, 0xd

    if-ne p1, v0, :cond_16

    const/4 p1, 0x1

    .line 345
    :goto_b
    iget-object v0, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    iget-boolean v1, v0, Lcom/android/server/wifi/SarInfo;->isWifiSapEnabled:Z

    if-eq v1, p1, :cond_16

    .line 346
    iput-boolean p1, v0, Lcom/android/server/wifi/SarInfo;->isWifiSapEnabled:Z

    .line 347
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->updateSarScenario()V

    :cond_16
    return-void
.end method

.method public setScanOnlyWifiState(I)V
    .registers 4

    const/4 v0, 0x1

    if-ne p1, v0, :cond_5

    const/4 v0, 0x0

    goto :goto_8

    :cond_5
    const/4 v1, 0x3

    if-ne p1, v1, :cond_13

    .line 367
    :goto_8
    iget-object p1, p0, Lcom/android/server/wifi/SarManager;->mSarInfo:Lcom/android/server/wifi/SarInfo;

    iget-boolean v1, p1, Lcom/android/server/wifi/SarInfo;->isWifiScanOnlyEnabled:Z

    if-eq v1, v0, :cond_13

    .line 368
    iput-boolean v0, p1, Lcom/android/server/wifi/SarInfo;->isWifiScanOnlyEnabled:Z

    .line 369
    invoke-direct {p0}, Lcom/android/server/wifi/SarManager;->updateSarScenario()V

    :cond_13
    return-void
.end method
