.class public Lcom/android/server/wifi/WifiVoipDetector;
.super Ljava/lang/Object;
.source "WifiVoipDetector.java"


# instance fields
.field private mAudioManager:Landroid/media/AudioManager;

.field private mAudioModeListener:Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;

.field private mConnectedWifiIfaceMap:Ljava/util/Map;

.field private final mContext:Landroid/content/Context;

.field private mCurrentMode:I

.field private final mHandler:Landroid/os/Handler;

.field private final mHandlerExecutor:Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

.field private mIsMonitoring:Z

.field private mIsOTTCallOn:Z

.field private mIsVoWifiOn:Z

.field private mIsWifiConnected:Z

.field private final mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private mVerboseLoggingEnabled:Z

.field private mWifiCallingStateListener:Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;

.field private final mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsOTTCallOn(Lcom/android/server/wifi/WifiVoipDetector;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsOTTCallOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsVoWifiOn(Lcom/android/server/wifi/WifiVoipDetector;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsVoWifiOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLocalLog(Lcom/android/server/wifi/WifiVoipDetector;)Lcom/android/wifi/x/android/util/LocalLog;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiVoipDetector;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsOTTCallOn(Lcom/android/server/wifi/WifiVoipDetector;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsOTTCallOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsVoWifiOn(Lcom/android/server/wifi/WifiVoipDetector;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsVoWifiOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mexecuteWifiVoIPOptimization(Lcom/android/server/wifi/WifiVoipDetector;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiVoipDetector;->executeWifiVoIPOptimization()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiCarrierInfoManager;)V
    .registers 6

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 65
    iput v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mCurrentMode:I

    .line 66
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsMonitoring:Z

    .line 67
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsWifiConnected:Z

    .line 68
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsOTTCallOn:Z

    .line 69
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsVoWifiOn:Z

    .line 70
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mVerboseLoggingEnabled:Z

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mConnectedWifiIfaceMap:Ljava/util/Map;

    .line 77
    iput-object p1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mContext:Landroid/content/Context;

    .line 78
    iput-object p2, p0, Lcom/android/server/wifi/WifiVoipDetector;->mHandler:Landroid/os/Handler;

    .line 79
    new-instance p1, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    invoke-direct {p1, p2}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mHandlerExecutor:Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    .line 80
    iput-object p3, p0, Lcom/android/server/wifi/WifiVoipDetector;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 81
    iput-object p4, p0, Lcom/android/server/wifi/WifiVoipDetector;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    .line 82
    new-instance p1, Lcom/android/wifi/x/android/util/LocalLog;

    const/16 p2, 0x20

    invoke-direct {p1, p2}, Lcom/android/wifi/x/android/util/LocalLog;-><init>(I)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    return-void
.end method

.method private executeWifiVoIPOptimization()V
    .registers 4

    .line 176
    invoke-direct {p0}, Lcom/android/server/wifi/WifiVoipDetector;->isWifiVoipOn()Z

    move-result v0

    .line 178
    iget v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mCurrentMode:I

    if-eq v1, v0, :cond_51

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Update voip over wifi to new mode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 180
    iget-object v2, p0, Lcom/android/server/wifi/WifiVoipDetector;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/WifiNative;->setVoipMode(I)Z

    move-result v2

    if-nez v2, :cond_36

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to set Voip Mode to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " (maybe not supported?)"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_43

    .line 183
    :cond_36
    iput v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mCurrentMode:I

    .line 184
    iget-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiMetrics()Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget v2, p0, Lcom/android/server/wifi/WifiVoipDetector;->mCurrentMode:I

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiMetrics;->setVoipMode(I)V

    .line 186
    :goto_43
    iget-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 187
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_51

    .line 188
    const-string p0, "WifiVoipDetector"

    invoke-static {p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_51
    return-void
.end method

.method private isWifiVoipOn()Z
    .registers 2

    .line 172
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsWifiConnected:Z

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsOTTCallOn:Z

    if-nez v0, :cond_c

    :cond_8
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsVoWifiOn:Z

    if-eqz p0, :cond_e

    :cond_c
    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private startMonitoring()V
    .registers 5

    .line 194
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsMonitoring:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 197
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsMonitoring:Z

    .line 198
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mAudioManager:Landroid/media/AudioManager;

    if-nez v1, :cond_18

    .line 199
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mContext:Landroid/content/Context;

    const-class v2, Landroid/media/AudioManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    iput-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mAudioManager:Landroid/media/AudioManager;

    .line 201
    :cond_18
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-nez v1, :cond_24

    .line 202
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->makeTelephonyManager()Landroid/telephony/TelephonyManager;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 204
    :cond_24
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mWifiCallingStateListener:Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;

    if-nez v1, :cond_2f

    .line 205
    new-instance v1, Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;-><init>(Lcom/android/server/wifi/WifiVoipDetector;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mWifiCallingStateListener:Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;

    .line 207
    :cond_2f
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mAudioModeListener:Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;

    if-nez v1, :cond_3a

    .line 208
    new-instance v1, Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;-><init>(Lcom/android/server/wifi/WifiVoipDetector;)V

    iput-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mAudioModeListener:Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;

    .line 210
    :cond_3a
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v1, :cond_4f

    .line 211
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mWifiCarrierInfoManager:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isWifiCallingAvailable()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsVoWifiOn:Z

    .line 212
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lcom/android/server/wifi/WifiVoipDetector;->mHandlerExecutor:Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    iget-object v3, p0, Lcom/android/server/wifi/WifiVoipDetector;->mWifiCallingStateListener:Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;

    invoke-virtual {v1, v2, v3}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 215
    :cond_4f
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v1, :cond_6a

    .line 216
    invoke-virtual {v1}, Landroid/media/AudioManager;->getMode()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_5f

    const/4 v2, 0x6

    if-ne v1, v2, :cond_5e

    goto :goto_5f

    :cond_5e
    const/4 v0, 0x0

    .line 217
    :cond_5f
    :goto_5f
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsOTTCallOn:Z

    .line 219
    iget-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mHandlerExecutor:Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    iget-object v2, p0, Lcom/android/server/wifi/WifiVoipDetector;->mAudioModeListener:Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;

    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->addOnModeChangedListener(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$OnModeChangedListener;)V

    .line 221
    :cond_6a
    invoke-direct {p0}, Lcom/android/server/wifi/WifiVoipDetector;->executeWifiVoIPOptimization()V

    return-void
.end method

.method private stopMonitoring()V
    .registers 4

    .line 225
    iget-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsMonitoring:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 228
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsMonitoring:Z

    .line 229
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mAudioModeListener:Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;

    if-eqz v1, :cond_11

    .line 230
    iget-object v2, p0, Lcom/android/server/wifi/WifiVoipDetector;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v2, v1}, Landroid/media/AudioManager;->removeOnModeChangedListener(Landroid/media/AudioManager$OnModeChangedListener;)V

    .line 232
    :cond_11
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mWifiCallingStateListener:Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;

    if-eqz v1, :cond_1d

    .line 233
    iget-object v2, p0, Lcom/android/server/wifi/WifiVoipDetector;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    const/4 v1, 0x0

    .line 234
    iput-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mWifiCallingStateListener:Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;

    .line 236
    :cond_1d
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsOTTCallOn:Z

    .line 237
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsVoWifiOn:Z

    .line 238
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsWifiConnected:Z

    .line 239
    invoke-direct {p0}, Lcom/android/server/wifi/WifiVoipDetector;->executeWifiVoIPOptimization()V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 246
    const-string v0, "Dump of WifiVoipDetector:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 247
    iget-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mLocalLog:Lcom/android/wifi/x/android/util/LocalLog;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/util/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 248
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIsMonitoring = "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsMonitoring:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 249
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIsOTTCallOn = "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsOTTCallOn:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 250
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIsVoWifiOn = "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsVoWifiOn:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 251
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIsWifiConnected = "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsWifiConnected:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 252
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mCurrentMode = "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mCurrentMode:I

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 89
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public notifyWifiConnected(ZZLjava/lang/String;)V
    .registers 5

    .line 147
    iget-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mConnectedWifiIfaceMap:Ljava/util/Map;

    if-eqz p1, :cond_11

    .line 142
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_30

    const/4 p1, 0x1

    .line 144
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsWifiConnected:Z

    goto :goto_30

    .line 147
    :cond_11
    invoke-interface {v0, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    .line 148
    iget-object p3, p0, Lcom/android/server/wifi/WifiVoipDetector;->mConnectedWifiIfaceMap:Ljava/util/Map;

    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result p3

    const/4 v0, 0x0

    if-lez p3, :cond_2e

    if-eqz p1, :cond_30

    .line 149
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_30

    if-eqz p2, :cond_2d

    .line 152
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsWifiConnected:Z

    goto :goto_30

    :cond_2d
    return-void

    .line 161
    :cond_2e
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsWifiConnected:Z

    .line 164
    :cond_30
    :goto_30
    iget-boolean p1, p0, Lcom/android/server/wifi/WifiVoipDetector;->mIsWifiConnected:Z

    if-eqz p1, :cond_38

    .line 165
    invoke-direct {p0}, Lcom/android/server/wifi/WifiVoipDetector;->startMonitoring()V

    return-void

    .line 167
    :cond_38
    invoke-direct {p0}, Lcom/android/server/wifi/WifiVoipDetector;->stopMonitoring()V

    return-void
.end method
