.class public Lcom/mediatek/server/MtkSystemServerImpl;
.super Lcom/mediatek/server/MtkSystemServer;
.source "MtkSystemServerImpl.java"


# static fields
.field private static BOOT_TIMINGS_TRACE_LOG:Lcom/android/server/utils/TimingsTraceAndSlog; = null

.field private static final HDMI_LOCAL_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.hdmilocalservice.HdmiLocalService"

.field private static final MBRAIN_LOCAL_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.mbrainlocalservice.MBrainLocalService"

.field private static final MTK_ALARM_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.server.MtkAlarmManagerService"

.field private static final MTK_CONNECTIVITY_SUPPLEMENTAL_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.server.MtkConnectivitySupplementalService"

.field private static final MTK_FM_RADIO_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.fmradioservice.FmRadioService"

.field private static final MTK_NETWORK_POLICY_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.networkpolicyservice.NetworkPolicyService"

.field private static final MTK_OMADM_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.omadm.OmadmService"

.field private static final MTK_STORAGE_MANAGER_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.server.MtkStorageManagerService$MtkStorageManagerServiceLifecycle"

.field private static final MTK_VOW_BRIDGE_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.server.vow.VoiceWakeupBridgeService"

.field private static final ONTIM_PICK_UP_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.server.PickAlarmSilenceService"

.field private static final POWER_HAL_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.powerhalservice.PowerHalMgrService"

.field private static final SEARCH_ENGINE_SERVICE_CLASS:Ljava/lang/String; = "com.mediatek.search.SearchEngineManagerService"

.field private static final TAG:Ljava/lang/String; = "MtkSystemServerImpl"


# instance fields
.field private mMTPROF_disable:Z

.field private mSystemContext:Landroid/content/Context;

.field private mSystemServiceManager:Lcom/android/server/SystemServiceManager;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 64
    invoke-direct {p0}, Lcom/mediatek/server/MtkSystemServer;-><init>()V

    .line 71
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/server/MtkSystemServerImpl;->mMTPROF_disable:Z

    return-void
.end method

.method private isTriggerSupport(Landroid/content/Context;)Z
    .registers 7
    .param p1, "mContext"    # Landroid/content/Context;

    .line 429
    const/4 v0, 0x0

    .line 430
    .local v0, "isAlexa":Z
    const-string v1, "audio"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    .line 431
    .local v1, "am":Landroid/media/AudioManager;
    if-nez v1, :cond_12

    .line 432
    const-string v2, "[isTriggerSupport] get audio service is null"

    invoke-static {v2}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 433
    const/4 v2, 0x0

    return v2

    .line 435
    :cond_12
    const-string v2, "MTK_VOW_AMAZON_SUPPORT"

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 436
    .local v2, "AlexaSupport":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[isTriggerSupport] AlexaSupport "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 437
    const-string v3, "MTK_VOW_AMAZON_SUPPORT=true"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 438
    const/4 v0, 0x1

    .line 440
    :cond_37
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[isTriggerSupport] isAlexa "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 441
    return v0
.end method

.method private isVowPDKSupported(Landroid/content/Context;)Z
    .registers 9
    .param p1, "mContext"    # Landroid/content/Context;

    .line 449
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 450
    .local v0, "am":Landroid/media/AudioManager;
    const/4 v1, 0x0

    if-nez v0, :cond_11

    .line 451
    const-string v2, "[isVowPDKSupported] get audio service is null"

    invoke-static {v2}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 452
    return v1

    .line 454
    :cond_11
    const/4 v2, 0x0

    .line 455
    .local v2, "size":I
    const-string v3, "MTK_VOW_MAX_PDK_NUMBER"

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "="

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 456
    .local v3, "result":[Ljava/lang/String;
    const/4 v4, 0x1

    if-eqz v3, :cond_2b

    array-length v5, v3

    const/4 v6, 0x2

    if-lt v5, v6, :cond_2b

    .line 457
    aget-object v5, v3, v4

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 459
    :cond_2b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[isVowPDKSupported] DSP Engine Size "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 460
    if-lez v2, :cond_44

    move v1, v4

    :cond_44
    return v1
.end method

.method private isWakeupSupport(Landroid/content/Context;)Z
    .registers 7
    .param p1, "context"    # Landroid/content/Context;

    .line 410
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 411
    .local v0, "am":Landroid/media/AudioManager;
    const/4 v1, 0x0

    if-nez v0, :cond_11

    .line 412
    const-string v2, "isWakeupSupport get audio service is null"

    invoke-static {v2}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 413
    return v1

    .line 415
    :cond_11
    const-string v2, "MTK_VOW_SUPPORT"

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 416
    .local v2, "state":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[isWakeupSupport] "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 417
    if-eqz v2, :cond_36

    .line 418
    const-string v1, "MTK_VOW_SUPPORT=true"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 420
    :cond_36
    return v1
.end method

.method private reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 6
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "e"    # Ljava/lang/Throwable;

    .line 359
    const-string v0, "***********************************************"

    const-string v1, "MtkSystemServerImpl"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BOOT FAILURE "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 361
    return-void
.end method

.method private startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    .registers 6
    .param p1, "className"    # Ljava/lang/String;

    .line 334
    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_4} :catch_c

    .line 341
    .local v0, "serviceClass":Ljava/lang/Class;, "Ljava/lang/Class<Lcom/android/server/SystemService;>;"
    nop

    .line 342
    iget-object v1, p0, Lcom/mediatek/server/MtkSystemServerImpl;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    invoke-virtual {v1, v0}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    move-result-object v1

    return-object v1

    .line 335
    .end local v0    # "serviceClass":Ljava/lang/Class;, "Ljava/lang/Class<Lcom/android/server/SystemService;>;"
    :catch_c
    move-exception v0

    .line 336
    .local v0, "ex":Ljava/lang/ClassNotFoundException;
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to create service "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": service class not found, usually indicates that the caller should have called PackageManager.hasSystemFeature() to check whether the feature is available on this device before trying to start the services that implement it"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private static traceBeginAndSlog(Ljava/lang/String;)V
    .registers 2
    .param p0, "name"    # Ljava/lang/String;

    .line 346
    const-string v0, "MtkSystemServerImpl"

    invoke-static {v0, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    return-void
.end method

.method private static traceEnd()V
    .registers 0

    .line 356
    return-void
.end method


# virtual methods
.method public addBootEvent(Ljava/lang/String;)V
    .registers 9
    .param p1, "bootevent"    # Ljava/lang/String;

    .line 365
    const-string v0, "Failure close /proc/bootprof entry"

    const-string v1, "BOOTPROF"

    iget-boolean v2, p0, Lcom/mediatek/server/MtkSystemServerImpl;->mMTPROF_disable:Z

    if-eqz v2, :cond_9

    .line 366
    return-void

    .line 369
    :cond_9
    sget-object v2, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    const-string v3, "cutf_cvm"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 370
    return-void

    .line 374
    :cond_14
    invoke-static {}, Landroid/os/StrictMode;->getThreadPolicy()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v2

    .line 375
    .local v2, "oldPolicy":Landroid/os/StrictMode$ThreadPolicy;
    const-string v3, "AP_Init"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_30

    .line 376
    new-instance v4, Landroid/os/StrictMode$ThreadPolicy$Builder;

    invoke-direct {v4, v2}, Landroid/os/StrictMode$ThreadPolicy$Builder;-><init>(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 377
    invoke-virtual {v4}, Landroid/os/StrictMode$ThreadPolicy$Builder;->permitDiskWrites()Landroid/os/StrictMode$ThreadPolicy$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/os/StrictMode$ThreadPolicy$Builder;->build()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v4

    .line 376
    invoke-static {v4}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 380
    :cond_30
    const/4 v4, 0x0

    .line 382
    .local v4, "fbp":Ljava/io/FileOutputStream;
    :try_start_31
    new-instance v5, Ljava/io/FileOutputStream;

    const-string v6, "/proc/bootprof"

    invoke-direct {v5, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    move-object v4, v5

    .line 383
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/FileOutputStream;->write([B)V

    .line 384
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->flush()V
    :try_end_43
    .catch Ljava/io/FileNotFoundException; {:try_start_31 .. :try_end_43} :catch_5c
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_43} :catch_4f
    .catchall {:try_start_31 .. :try_end_43} :catchall_4d

    .line 390
    nop

    .line 392
    :try_start_44
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_48

    .line 395
    :goto_47
    goto :goto_69

    .line 393
    :catch_48
    move-exception v5

    .line 394
    .local v5, "e":Ljava/io/IOException;
    invoke-static {v1, v0, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v5    # "e":Ljava/io/IOException;
    goto :goto_47

    .line 390
    :catchall_4d
    move-exception v3

    goto :goto_73

    .line 387
    :catch_4f
    move-exception v5

    .line 388
    .restart local v5    # "e":Ljava/io/IOException;
    :try_start_50
    const-string v6, "Failure open /proc/bootprof entry"

    invoke-static {v1, v6, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_55
    .catchall {:try_start_50 .. :try_end_55} :catchall_4d

    .line 390
    nop

    .end local v5    # "e":Ljava/io/IOException;
    if-eqz v4, :cond_69

    .line 392
    :try_start_58
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_5b
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5b} :catch_48

    goto :goto_47

    .line 385
    :catch_5c
    move-exception v5

    .line 386
    .local v5, "e":Ljava/io/FileNotFoundException;
    :try_start_5d
    const-string v6, "Failure open /proc/bootprof, not found!"

    invoke-static {v1, v6, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_62
    .catchall {:try_start_5d .. :try_end_62} :catchall_4d

    .line 390
    nop

    .end local v5    # "e":Ljava/io/FileNotFoundException;
    if-eqz v4, :cond_69

    .line 392
    :try_start_65
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_68} :catch_48

    goto :goto_47

    .line 399
    :cond_69
    :goto_69
    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_72

    .line 400
    invoke-static {v2}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 402
    :cond_72
    return-void

    .line 390
    :goto_73
    if-eqz v4, :cond_7d

    .line 392
    :try_start_75
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_78
    .catch Ljava/io/IOException; {:try_start_75 .. :try_end_78} :catch_79

    .line 395
    goto :goto_7d

    .line 393
    :catch_79
    move-exception v5

    .line 394
    .local v5, "e":Ljava/io/IOException;
    invoke-static {v1, v0, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 397
    .end local v5    # "e":Ljava/io/IOException;
    :cond_7d
    :goto_7d
    throw v3
.end method

.method public setPrameters(Lcom/android/server/utils/TimingsTraceAndSlog;Lcom/android/server/SystemServiceManager;Landroid/content/Context;)V
    .registers 4
    .param p1, "btt"    # Lcom/android/server/utils/TimingsTraceAndSlog;
    .param p2, "ssm"    # Lcom/android/server/SystemServiceManager;
    .param p3, "context"    # Landroid/content/Context;

    .line 111
    sput-object p1, Lcom/mediatek/server/MtkSystemServerImpl;->BOOT_TIMINGS_TRACE_LOG:Lcom/android/server/utils/TimingsTraceAndSlog;

    .line 112
    iput-object p2, p0, Lcom/mediatek/server/MtkSystemServerImpl;->mSystemServiceManager:Lcom/android/server/SystemServiceManager;

    .line 113
    iput-object p3, p0, Lcom/mediatek/server/MtkSystemServerImpl;->mSystemContext:Landroid/content/Context;

    .line 114
    return-void
.end method

.method public startMtkAlarmManagerService()Z
    .registers 4

    .line 296
    const-string v0, "startMtkAlarmManagerService"

    invoke-static {v0}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 298
    :try_start_5
    const-string v0, "com.mediatek.server.MtkAlarmManagerService"

    invoke-direct {p0, v0}, Lcom/mediatek/server/MtkSystemServerImpl;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_10

    .line 302
    nop

    .line 303
    invoke-static {}, Lcom/mediatek/server/MtkSystemServerImpl;->traceEnd()V

    .line 304
    const/4 v0, 0x1

    return v0

    .line 299
    :catchall_10
    move-exception v0

    .line 300
    .local v0, "e":Ljava/lang/Throwable;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception while starting MtkAlarmManagerService"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MtkSystemServerImpl"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    const/4 v1, 0x0

    return v1
.end method

.method public startMtkBootstrapServices()V
    .registers 3

    .line 125
    const-string v0, "MtkSystemServerImpl"

    const-string v1, "startMtkBootstrapServices"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    return-void
.end method

.method public startMtkCoreServices()V
    .registers 3

    .line 133
    const-string v0, "MtkSystemServerImpl"

    const-string v1, "startMtkCoreServices "

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    return-void
.end method

.method public startMtkOtherServices()V
    .registers 13

    .line 142
    const-string v0, "com.mediatek.mbrainlocalservice.MBrainLocalService"

    const-string v1, "com.mediatek.server.MtkConnectivitySupplementalService"

    iget-object v2, p0, Lcom/mediatek/server/MtkSystemServerImpl;->mSystemContext:Landroid/content/Context;

    .line 143
    .local v2, "context":Landroid/content/Context;
    const-string v3, "startOtherMtkService "

    const-string v4, "MtkSystemServerImpl"

    invoke-static {v4, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    const-string v3, "config.disable_searchmanager"

    const/4 v5, 0x0

    invoke-static {v3, v5}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 146
    .local v3, "disableSearchManager":Z
    const-string v6, "config.disable_noncore"

    invoke-static {v6, v5}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    .line 149
    .local v6, "disableNonCoreServices":Z
    const-string v7, "ro.vendor.mtk_tb_hdmi"

    invoke-static {v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, ""

    invoke-virtual {v8, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x1

    xor-int/2addr v7, v8

    .line 154
    .local v7, "enableHdmiServices":Z
    if-nez v6, :cond_57

    if-nez v3, :cond_57

    .line 155
    const-string v9, "StartSearchEngineManagerService"

    invoke-static {v9}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 157
    :try_start_31
    const-string v9, "search_engine_service"

    new-instance v10, Lcom/mediatek/search/SearchEngineManagerService;

    invoke-direct {v10, v2}, Lcom/mediatek/search/SearchEngineManagerService;-><init>(Landroid/content/Context;)V

    invoke-static {v9, v10}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_3b
    .catchall {:try_start_31 .. :try_end_3b} :catchall_3c

    .line 161
    goto :goto_57

    .line 159
    :catchall_3c
    move-exception v9

    .line 160
    .local v9, "e":Ljava/lang/Throwable;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "StartSearchEngineManagerService "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v10}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    .end local v9    # "e":Ljava/lang/Throwable;
    :cond_57
    :goto_57
    :try_start_57
    const-string v9, "com.mediatek.fmradio.FmRadioPackageManager"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    if-eqz v9, :cond_73

    .line 178
    const-string v9, "addService FmRadioService"

    invoke-static {v9}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_64} :catch_74

    .line 180
    :try_start_64
    const-string v9, "com.mediatek.fmradioservice.FmRadioService"

    invoke-direct {p0, v9}, Lcom/mediatek/server/MtkSystemServerImpl;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_69
    .catchall {:try_start_64 .. :try_end_69} :catchall_6a

    .line 183
    goto :goto_70

    .line 181
    :catchall_6a
    move-exception v9

    .line 182
    .restart local v9    # "e":Ljava/lang/Throwable;
    :try_start_6b
    const-string v10, "starting FmRadioService"

    invoke-direct {p0, v10, v9}, Lcom/mediatek/server/MtkSystemServerImpl;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 184
    .end local v9    # "e":Ljava/lang/Throwable;
    :goto_70
    invoke-static {}, Lcom/mediatek/server/MtkSystemServerImpl;->traceEnd()V
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_73} :catch_74

    .line 189
    :cond_73
    goto :goto_7a

    .line 187
    :catch_74
    move-exception v9

    .line 188
    .local v9, "e":Ljava/lang/Exception;
    const-string v10, "com.mediatek.fmradio.FmRadioPackageManager not found "

    invoke-static {v4, v10}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    .end local v9    # "e":Ljava/lang/Exception;
    :goto_7a
    if-eqz v7, :cond_90

    .line 194
    const-string v9, "StartHdmiLocalService"

    invoke-static {v9}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 196
    :try_start_81
    const-string v9, "com.mediatek.hdmilocalservice.HdmiLocalService"

    invoke-direct {p0, v9}, Lcom/mediatek/server/MtkSystemServerImpl;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_86
    .catchall {:try_start_81 .. :try_end_86} :catchall_87

    .line 199
    goto :goto_8d

    .line 197
    :catchall_87
    move-exception v9

    .line 198
    .local v9, "e":Ljava/lang/Throwable;
    const-string v10, "starting HdmiLocalService"

    invoke-direct {p0, v10, v9}, Lcom/mediatek/server/MtkSystemServerImpl;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 200
    .end local v9    # "e":Ljava/lang/Throwable;
    :goto_8d
    invoke-static {}, Lcom/mediatek/server/MtkSystemServerImpl;->traceEnd()V

    .line 204
    :cond_90
    const-string v9, "StartPowerHalMgrService"

    invoke-static {v9}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 206
    :try_start_95
    const-string v9, "com.mediatek.powerhalservice.PowerHalMgrService"

    invoke-direct {p0, v9}, Lcom/mediatek/server/MtkSystemServerImpl;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_9a
    .catchall {:try_start_95 .. :try_end_9a} :catchall_9b

    .line 209
    goto :goto_a1

    .line 207
    :catchall_9b
    move-exception v9

    .line 208
    .restart local v9    # "e":Ljava/lang/Throwable;
    const-string v10, "starting PowerHalMgrService"

    invoke-direct {p0, v10, v9}, Lcom/mediatek/server/MtkSystemServerImpl;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 210
    .end local v9    # "e":Ljava/lang/Throwable;
    :goto_a1
    invoke-static {}, Lcom/mediatek/server/MtkSystemServerImpl;->traceEnd()V

    .line 215
    const-string v9, "JXNPS: StartNetworkPolicyService"

    invoke-static {v9}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 217
    :try_start_a9
    const-string v10, "com.mediatek.networkpolicyservice.NetworkPolicyService"

    invoke-direct {p0, v10}, Lcom/mediatek/server/MtkSystemServerImpl;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_ae
    .catchall {:try_start_a9 .. :try_end_ae} :catchall_af

    .line 220
    goto :goto_b3

    .line 218
    :catchall_af
    move-exception v10

    .line 219
    .local v10, "e":Ljava/lang/Throwable;
    invoke-direct {p0, v9, v10}, Lcom/mediatek/server/MtkSystemServerImpl;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 221
    .end local v10    # "e":Ljava/lang/Throwable;
    :goto_b3
    invoke-static {}, Lcom/mediatek/server/MtkSystemServerImpl;->traceEnd()V

    .line 225
    const-string v9, "PickAlarmSilenceService"

    invoke-static {v9}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 227
    :try_start_bb
    const-string v9, "start PickAlarmSilenceService Service"

    invoke-static {v4, v9}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    const-string v9, "com.mediatek.server.PickAlarmSilenceService"

    invoke-direct {p0, v9}, Lcom/mediatek/server/MtkSystemServerImpl;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_c5
    .catch Ljava/lang/Exception; {:try_start_bb .. :try_end_c5} :catch_c6

    .line 231
    goto :goto_dd

    .line 229
    :catch_c6
    move-exception v9

    .line 230
    .local v9, "e":Ljava/lang/Exception;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "PickAlarmSilenceService Service Exception:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v10}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    .end local v9    # "e":Ljava/lang/Exception;
    :goto_dd
    invoke-static {}, Lcom/mediatek/server/MtkSystemServerImpl;->traceEnd()V

    .line 237
    iget-object v9, p0, Lcom/mediatek/server/MtkSystemServerImpl;->mSystemContext:Landroid/content/Context;

    invoke-direct {p0, v9}, Lcom/mediatek/server/MtkSystemServerImpl;->isWakeupSupport(Landroid/content/Context;)Z

    move-result v9

    if-eqz v9, :cond_fa

    iget-object v9, p0, Lcom/mediatek/server/MtkSystemServerImpl;->mSystemContext:Landroid/content/Context;

    .line 238
    invoke-direct {p0, v9}, Lcom/mediatek/server/MtkSystemServerImpl;->isTriggerSupport(Landroid/content/Context;)Z

    move-result v9

    if-nez v9, :cond_f8

    iget-object v9, p0, Lcom/mediatek/server/MtkSystemServerImpl;->mSystemContext:Landroid/content/Context;

    invoke-direct {p0, v9}, Lcom/mediatek/server/MtkSystemServerImpl;->isVowPDKSupported(Landroid/content/Context;)Z

    move-result v9

    if-eqz v9, :cond_fa

    :cond_f8
    move v5, v8

    goto :goto_fb

    :cond_fa
    nop

    .line 240
    .local v5, "isValidVowConfig":Z
    :goto_fb
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V_W_B_S isValidVowConfig "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 241
    if-eqz v5, :cond_128

    .line 242
    const-string v8, "addService VoiceWakeupBridgeService"

    invoke-static {v8}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 244
    :try_start_118
    const-string v8, "com.mediatek.server.vow.VoiceWakeupBridgeService"

    invoke-direct {p0, v8}, Lcom/mediatek/server/MtkSystemServerImpl;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_11d
    .catchall {:try_start_118 .. :try_end_11d} :catchall_11e

    .line 247
    goto :goto_124

    .line 245
    :catchall_11e
    move-exception v8

    .line 246
    .local v8, "e":Ljava/lang/Throwable;
    const-string v9, "starting VoiceWakeupBridgeService"

    invoke-direct {p0, v9, v8}, Lcom/mediatek/server/MtkSystemServerImpl;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 248
    .end local v8    # "e":Ljava/lang/Throwable;
    :goto_124
    invoke-static {}, Lcom/mediatek/server/MtkSystemServerImpl;->traceEnd()V

    goto :goto_12d

    .line 250
    :cond_128
    const-string v8, "not addService VoiceWakeupBridgeService"

    invoke-static {v8}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 256
    :goto_12d
    :try_start_12d
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    if-eqz v8, :cond_146

    .line 257
    const-string v8, "StartConnectivitySupplementalService"

    invoke-static {v8}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V
    :try_end_138
    .catch Ljava/lang/Exception; {:try_start_12d .. :try_end_138} :catch_14c

    .line 259
    :try_start_138
    invoke-direct {p0, v1}, Lcom/mediatek/server/MtkSystemServerImpl;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_13b
    .catchall {:try_start_138 .. :try_end_13b} :catchall_13c

    .line 262
    goto :goto_142

    .line 260
    :catchall_13c
    move-exception v1

    .line 261
    .local v1, "e":Ljava/lang/Throwable;
    :try_start_13d
    const-string v8, "Failed to start ConnectivitySupplementalService"

    invoke-direct {p0, v8, v1}, Lcom/mediatek/server/MtkSystemServerImpl;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 263
    .end local v1    # "e":Ljava/lang/Throwable;
    :goto_142
    invoke-static {}, Lcom/mediatek/server/MtkSystemServerImpl;->traceEnd()V

    goto :goto_14b

    .line 265
    :cond_146
    const-string v1, "com.mediatek.server.MtkConnectivitySupplementalServiceis null"

    invoke-static {v4, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_14b
    .catch Ljava/lang/Exception; {:try_start_13d .. :try_end_14b} :catch_14c

    .line 269
    :goto_14b
    goto :goto_152

    .line 267
    :catch_14c
    move-exception v1

    .line 268
    .local v1, "e":Ljava/lang/Exception;
    const-string v8, "com.mediatek.server.MtkConnectivitySupplementalServicenot found"

    invoke-static {v4, v8}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_152
    :try_start_152
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_16b

    .line 273
    const-string v1, "StartMBrainLocalService"

    invoke-static {v1}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V
    :try_end_15d
    .catch Ljava/lang/Exception; {:try_start_152 .. :try_end_15d} :catch_171

    .line 275
    :try_start_15d
    invoke-direct {p0, v0}, Lcom/mediatek/server/MtkSystemServerImpl;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_160
    .catchall {:try_start_15d .. :try_end_160} :catchall_161

    .line 278
    goto :goto_167

    .line 276
    :catchall_161
    move-exception v0

    .line 277
    .local v0, "e":Ljava/lang/Throwable;
    :try_start_162
    const-string v1, "Failed to start MBrainLocalService"

    invoke-direct {p0, v1, v0}, Lcom/mediatek/server/MtkSystemServerImpl;->reportWtf(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 279
    .end local v0    # "e":Ljava/lang/Throwable;
    :goto_167
    invoke-static {}, Lcom/mediatek/server/MtkSystemServerImpl;->traceEnd()V

    goto :goto_170

    .line 281
    :cond_16b
    const-string v0, "com.mediatek.mbrainlocalservice.MBrainLocalServiceis null"

    invoke-static {v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_170
    .catch Ljava/lang/Exception; {:try_start_162 .. :try_end_170} :catch_171

    .line 285
    :goto_170
    goto :goto_177

    .line 283
    :catch_171
    move-exception v0

    .line 284
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "com.mediatek.mbrainlocalservice.MBrainLocalServicenot found"

    invoke-static {v4, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_177
    return-void
.end method

.method public startMtkStorageManagerService()Z
    .registers 7

    .line 313
    nop

    .line 314
    const-string v0, "ro.vendor.mtk_privacy_protection_lock"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 316
    .local v0, "mIsPrivacyProtectionLockSupport":Z
    const/4 v1, 0x0

    const-string v2, "MtkSystemServerImpl"

    if-nez v0, :cond_18

    .line 317
    const-string v3, "PPL not supported, retruning, will start AOSP StorageManagerService"

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    return v1

    .line 320
    :cond_18
    const-string v3, "StartMtkStorageManagerService"

    invoke-static {v3}, Lcom/mediatek/server/MtkSystemServerImpl;->traceBeginAndSlog(Ljava/lang/String;)V

    .line 322
    :try_start_1d
    const-string v3, "com.mediatek.server.MtkStorageManagerService$MtkStorageManagerServiceLifecycle"

    invoke-direct {p0, v3}, Lcom/mediatek/server/MtkSystemServerImpl;->startService(Ljava/lang/String;)Lcom/android/server/SystemService;
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_28

    .line 326
    nop

    .line 327
    invoke-static {}, Lcom/mediatek/server/MtkSystemServerImpl;->traceEnd()V

    .line 328
    const/4 v1, 0x1

    return v1

    .line 323
    :catchall_28
    move-exception v3

    .line 324
    .local v3, "e":Ljava/lang/Throwable;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Exception while starting MtkStorageManagerService"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    return v1
.end method
