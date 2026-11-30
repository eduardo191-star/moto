.class public Lcom/android/server/uwb/jni/NativeUwbManager;
.super Ljava/lang/Object;
.source "NativeUwbManager.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "NativeUwbManager"


# instance fields
.field protected mDeviceListener:Lcom/android/server/uwb/jni/INativeUwbManager$DeviceNotification;

.field private mDispatcherPointer:J

.field public final mNativeLock:Ljava/lang/Object;

.field protected mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

.field private final mUciLogModeStore:Lcom/android/server/uwb/UciLogModeStore;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;

.field private final mUwbMultichipData:Lcom/android/server/uwb/multchip/UwbMultichipData;

.field protected mVendorListener:Lcom/android/server/uwb/jni/INativeUwbManager$VendorNotification;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/UciLogModeStore;Lcom/android/server/uwb/multchip/UwbMultichipData;)V
    .registers 5

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    .line 64
    iput-object p1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 65
    iput-object p2, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mUciLogModeStore:Lcom/android/server/uwb/UciLogModeStore;

    .line 66
    iput-object p3, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mUwbMultichipData:Lcom/android/server/uwb/multchip/UwbMultichipData;

    .line 67
    invoke-virtual {p0}, Lcom/android/server/uwb/jni/NativeUwbManager;->loadLibrary()V

    return-void
.end method

.method private native nativeControllerMulticastListUpdate(IBB[B[I[BLjava/lang/String;ZZ)Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;
.end method

.method private native nativeCreateLogicalLayer(IB[BBBLjava/lang/String;)Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;
.end method

.method private native nativeDeviceReset(BLjava/lang/String;)B
.end method

.method private native nativeDispatcherDestroy()V
.end method

.method private native nativeDispatcherNew([Ljava/lang/Object;)J
.end method

.method private native nativeDoDeinitialize(Ljava/lang/String;)Z
.end method

.method private native nativeDoInitialize(Ljava/lang/String;)Lcom/android/server/uwb/data/UwbDeviceInfoResponse;
.end method

.method private native nativeGetAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;
.end method

.method private native nativeGetCapsInfo(Ljava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;
.end method

.method private native nativeGetLogicalLinkParams(ILjava/lang/String;)Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;
.end method

.method private native nativeGetPowerStats(Ljava/lang/String;)Lcom/android/server/uwb/info/UwbPowerStats;
.end method

.method private native nativeGetRadarAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;
.end method

.method private native nativeGetSessionCount(Ljava/lang/String;)B
.end method

.method private native nativeGetSessionState(ILjava/lang/String;)B
.end method

.method private native nativeGetSessionToken(ILjava/lang/String;)I
.end method

.method private native nativeGetTimestampResolutionNanos()J
.end method

.method private native nativeInit()Z
.end method

.method private native nativeQueryDataSize(ILjava/lang/String;)S
.end method

.method private native nativeQueryUwbTimestamp(Ljava/lang/String;)J
.end method

.method private native nativeRangingStart(ILjava/lang/String;)B
.end method

.method private native nativeRangingStop(ILjava/lang/String;)B
.end method

.method private native nativeSendData(IB[BS[BLjava/lang/String;)B
.end method

.method private native nativeSendRawVendorCmd(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbVendorUciResponse;
.end method

.method private native nativeSessionDataTransferPhaseConfig(IBBB[B[B[BLjava/lang/String;)B
.end method

.method private native nativeSessionDeInit(ILjava/lang/String;)B
.end method

.method private native nativeSessionInit(IBLjava/lang/String;)B
.end method

.method private native nativeSessionUpdateDtTagRangingRounds(II[BLjava/lang/String;)Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;
.end method

.method private native nativeSetAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;
.end method

.method private native nativeSetCountryCode([BLjava/lang/String;)B
.end method

.method private native nativeSetHybridSessionControleeConfigurations(II[BLjava/lang/String;)B
.end method

.method private native nativeSetHybridSessionControllerConfigurations(II[BLjava/lang/String;)B
.end method

.method private native nativeSetLogMode(Ljava/lang/String;)Z
.end method

.method private native nativeSetRadarAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;
.end method

.method private native nativeSetRfTestAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;
.end method

.method private native nativeStopRfTest(Ljava/lang/String;)B
.end method

.method private native nativeTestLoopback([BLjava/lang/String;)B
.end method

.method private native nativeTestPerRx([BLjava/lang/String;)B
.end method

.method private native nativeTestPeriodicTx([BLjava/lang/String;)B
.end method

.method private native nativeTestRx(Ljava/lang/String;)B
.end method

.method private native nativeTestSrRx(Ljava/lang/String;)B
.end method

.method private native nativeTestSsTwr(Ljava/lang/String;)B
.end method


# virtual methods
.method public closeLogicalLink(ILjava/lang/String;)I
    .registers 4

    .line 815
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 816
    :try_start_3
    invoke-virtual {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeCloseLogicalLink(ILjava/lang/String;)I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 817
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public controllerMulticastListUpdate(III[B[I[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;
    .registers 19

    .line 573
    iget-object v10, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v10

    int-to-byte v2, p2

    int-to-byte v3, p3

    .line 574
    :try_start_5
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 576
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->isMulticastListNtfV2Supported()Z

    move-result v8

    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 577
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->isMulticastListRspV2Supported()Z

    move-result v9

    move-object v0, p0

    move v1, p1

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    .line 574
    invoke-direct/range {v0 .. v9}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeControllerMulticastListUpdate(IBB[B[I[BLjava/lang/String;ZZ)Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;

    move-result-object v0

    monitor-exit v10

    return-object v0

    :catchall_20
    move-exception v0

    .line 578
    monitor-exit v10
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_20

    throw v0
.end method

.method public createLogicalLink(IB[BBBLjava/lang/String;)Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;
    .registers 9

    .line 800
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 801
    :try_start_3
    invoke-direct/range {p0 .. p6}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeCreateLogicalLayer(IB[BBBLjava/lang/String;)Lcom/android/server/uwb/data/UwbLogicalLinkCreateResponse;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :catchall_9
    move-exception v0

    move-object p0, v0

    .line 803
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_9

    throw p0
.end method

.method public deInitSession(ILjava/lang/String;)B
    .registers 4

    .line 301
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 302
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSessionDeInit(ILjava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 303
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public deviceReset(BLjava/lang/String;)B
    .registers 4

    .line 314
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 315
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeDeviceReset(BLjava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 316
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public doDeinitialize()Z
    .registers 4

    .line 246
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 247
    :try_start_3
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mUwbMultichipData:Lcom/android/server/uwb/multchip/UwbMultichipData;

    invoke-virtual {v1}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipIds()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 248
    invoke-direct {p0, v2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeDoDeinitialize(Ljava/lang/String;)Z

    goto :goto_d

    :catchall_1d
    move-exception p0

    goto :goto_29

    .line 251
    :cond_1f
    invoke-direct {p0}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeDispatcherDestroy()V

    const-wide/16 v1, 0x0

    .line 252
    iput-wide v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mDispatcherPointer:J

    .line 253
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_1d

    throw p0
.end method

.method public doInitialize()Ljava/util/Map;
    .registers 7

    .line 224
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 225
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 226
    :try_start_8
    iget-object v2, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mUwbMultichipData:Lcom/android/server/uwb/multchip/UwbMultichipData;

    invoke-virtual {v2}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipIds()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeDispatcherNew([Ljava/lang/Object;)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mDispatcherPointer:J

    .line 227
    iget-object v2, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mUwbMultichipData:Lcom/android/server/uwb/multchip/UwbMultichipData;

    invoke-virtual {v2}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipIds()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_42

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 228
    invoke-direct {p0, v3}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeDoInitialize(Ljava/lang/String;)Lcom/android/server/uwb/data/UwbDeviceInfoResponse;

    move-result-object v4

    if-eqz v4, :cond_3f

    .line 229
    iget v5, v4, Lcom/android/server/uwb/data/UwbDeviceInfoResponse;->mStatusCode:I

    if-eqz v5, :cond_39

    goto :goto_3f

    .line 233
    :cond_39
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    :catchall_3d
    move-exception p0

    goto :goto_4d

    :cond_3f
    :goto_3f
    const/4 p0, 0x0

    .line 231
    monitor-exit v1

    return-object p0

    .line 235
    :cond_42
    iget-object v2, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mUciLogModeStore:Lcom/android/server/uwb/UciLogModeStore;

    invoke-virtual {v2}, Lcom/android/server/uwb/UciLogModeStore;->getMode()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSetLogMode(Ljava/lang/String;)Z

    .line 236
    monitor-exit v1

    return-object v0

    :goto_4d
    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_8 .. :try_end_4e} :catchall_3d

    throw p0
.end method

.method public getAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;
    .registers 8

    .line 536
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 537
    :try_start_3
    invoke-direct/range {p0 .. p5}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeGetAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :catchall_9
    move-exception v0

    move-object p0, v0

    .line 539
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_9

    throw p0
.end method

.method public getCapsInfo(Ljava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;
    .registers 3

    .line 549
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 550
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeGetCapsInfo(Ljava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_9
    move-exception p0

    .line 551
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public getLogicalLinkCreationParams(ILjava/lang/String;)Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;
    .registers 4

    .line 704
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 705
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeGetLogicalLinkParams(ILjava/lang/String;)Lcom/android/server/uwb/data/UwbLogicalLinkGetParamsResponse;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_9
    move-exception p0

    .line 706
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public getPowerStats(Ljava/lang/String;)Lcom/android/server/uwb/info/UwbPowerStats;
    .registers 3

    .line 272
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 273
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeGetPowerStats(Ljava/lang/String;)Lcom/android/server/uwb/info/UwbPowerStats;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_9
    move-exception p0

    .line 274
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public getRadarAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;
    .registers 8

    .line 519
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 520
    :try_start_3
    invoke-direct/range {p0 .. p5}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeGetRadarAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbTlvData;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :catchall_9
    move-exception v0

    move-object p0, v0

    .line 522
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_9

    throw p0
.end method

.method public getSessionCount(Ljava/lang/String;)B
    .registers 3

    .line 326
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 327
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeGetSessionCount(Ljava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 328
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public getSessionState(ILjava/lang/String;)B
    .registers 4

    .line 339
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 340
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeGetSessionState(ILjava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 341
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public getSessionToken(ILjava/lang/String;)I
    .registers 4

    .line 747
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 748
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeGetSessionToken(ILjava/lang/String;)I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 749
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public getTimestampResolutionNanos()J
    .registers 3

    .line 0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public initSession(IBLjava/lang/String;)B
    .registers 5

    .line 288
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 289
    :try_start_3
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSessionInit(IBLjava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 290
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method protected loadLibrary()V
    .registers 2

    .line 71
    const-string v0, "uwb_uci_jni_rust"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 72
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 73
    :try_start_8
    invoke-direct {p0}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeInit()Z

    .line 74
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public native nativeCloseLogicalLink(ILjava/lang/String;)I
.end method

.method public onControleeRoleChanged(JI)V
    .registers 4

    .line 675
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onControleeRoleChanged(JI)V

    return-void
.end method

.method public onCoreGenericErrorNotificationReceived(ILjava/lang/String;)V
    .registers 6

    .line 101
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onCoreGenericErrorNotificationReceived("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mDeviceListener:Lcom/android/server/uwb/jni/INativeUwbManager$DeviceNotification;

    invoke-interface {p0, p1, p2}, Lcom/android/server/uwb/jni/INativeUwbManager$DeviceNotification;->onCoreGenericErrorNotificationReceived(ILjava/lang/String;)V

    return-void
.end method

.method public onDataReceived(JIIJ[B[B)V
    .registers 11

    .line 625
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    const-string v1, "onDataReceived "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 626
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface/range {p0 .. p8}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onDataReceived(JIIJ[B[B)V

    return-void
.end method

.method public onDataSendStatus(JIJI)V
    .registers 9

    .line 645
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    const-string v1, "onDataSendStatus "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 646
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface/range {p0 .. p6}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onDataSendStatus(JIJI)V

    return-void
.end method

.method public onDataTransferPhaseConfigNotificationReceived(JI)V
    .registers 6

    .line 666
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    const-string v1, "onDataTransferPhaseConfigNotificationReceived "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 667
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onDataTransferPhaseConfigNotificationReceived(JI)V

    return-void
.end method

.method public onDeviceStatusNotificationReceived(ILjava/lang/String;)V
    .registers 6

    .line 93
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDeviceStatusNotificationReceived("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mDeviceListener:Lcom/android/server/uwb/jni/INativeUwbManager$DeviceNotification;

    invoke-interface {p0, p1, p2}, Lcom/android/server/uwb/jni/INativeUwbManager$DeviceNotification;->onDeviceStatusNotificationReceived(ILjava/lang/String;)V

    return-void
.end method

.method public onLogicalLinkClosed(JI)V
    .registers 4

    .line 203
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onLogicalLinkClosed(JI)V

    return-void
.end method

.method public onLogicalLinkCreateNotification(JIII)V
    .registers 9

    .line 192
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onLogicalLinkCreateNotification connectId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " status: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " maxSduSizeLen:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " maxSduSizeValue:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface/range {p0 .. p5}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onLogicalLinkCreateNotification(JIII)V

    return-void
.end method

.method public onLoopbackDataNotificationReceived(Lcom/android/server/uwb/rftest/UwbTestLoopbackResult;)V
    .registers 5

    .line 159
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onLoopbackDataNotificationReceived : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onRfTestNotificationReceived(Lcom/android/server/uwb/rftest/RfNotificationEvent;)V

    return-void
.end method

.method public onMulticastListUpdateNotificationReceived(Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;)V
    .registers 5

    .line 118
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onMulticastListUpdateNotificationReceived : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onMulticastListUpdateNotificationReceived(Lcom/android/server/uwb/data/UwbMulticastListUpdateStatus;)V

    return-void
.end method

.method public onPerRxDataNotificationReceived(Lcom/android/server/uwb/rftest/UwbTestPerRxResult;)V
    .registers 5

    .line 151
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onPerRxDataNotificationReceived : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onRfTestNotificationReceived(Lcom/android/server/uwb/rftest/RfNotificationEvent;)V

    return-void
.end method

.method public onPeriodicTxDataNotificationReceived(Lcom/android/server/uwb/rftest/UwbTestPeriodicTxResult;)V
    .registers 5

    .line 143
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onPeriodicTxDataNotificationReceived : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onRfTestNotificationReceived(Lcom/android/server/uwb/rftest/RfNotificationEvent;)V

    return-void
.end method

.method public onRadarDataMessageReceived(Lcom/android/server/uwb/data/UwbRadarData;)V
    .registers 5

    .line 126
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onRadarDataMessageReceived : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onRadarDataMessageReceived(Lcom/android/server/uwb/data/UwbRadarData;)V

    return-void
.end method

.method public onRangeDataNotificationReceived(Lcom/android/server/uwb/data/UwbRangingData;)V
    .registers 5

    .line 112
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onRangeDataNotificationReceived : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onRangeDataNotificationReceived(Lcom/android/server/uwb/data/UwbRangingData;)V

    return-void
.end method

.method public onRemoteLogicalLinkRequested(JJI[BII)V
    .registers 9

    .line 211
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface/range {p0 .. p8}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onRemoteLogicalLinkRequested(JJI[BII)V

    return-void
.end method

.method public onRxDataNotificationReceived(Lcom/android/server/uwb/rftest/UwbTestRxResult;)V
    .registers 5

    .line 167
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onRxDataNotificationReceived : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onRfTestNotificationReceived(Lcom/android/server/uwb/rftest/RfNotificationEvent;)V

    return-void
.end method

.method public onSessionStatusNotificationReceived(JIII)V
    .registers 9

    .line 106
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSessionStatusNotificationReceived("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface/range {p0 .. p5}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onSessionStatusNotificationReceived(JIII)V

    return-void
.end method

.method public onSrRxDataNotificationReceived(Lcom/android/server/uwb/rftest/UwbTestSrRxResult;)V
    .registers 5

    .line 175
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSrRxDataNotificationReceived : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onRfTestNotificationReceived(Lcom/android/server/uwb/rftest/RfNotificationEvent;)V

    return-void
.end method

.method public onSsTwrDataNotificationReceived(Lcom/android/server/uwb/rftest/UwbTestSsTwrResult;)V
    .registers 5

    .line 183
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onSsTwrDataNotificationReceived : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    invoke-interface {p0, p1}, Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;->onRfTestNotificationReceived(Lcom/android/server/uwb/rftest/RfNotificationEvent;)V

    return-void
.end method

.method public onVendorUciNotificationReceived(II[B)V
    .registers 7

    .line 134
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onVendorUciNotificationReceived: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    invoke-static {p3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 134
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    iget-object p0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mVendorListener:Lcom/android/server/uwb/jni/INativeUwbManager$VendorNotification;

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/uwb/jni/INativeUwbManager$VendorNotification;->onVendorUciNotificationReceived(II[B)V

    return-void
.end method

.method public queryMaxDataSizeBytes(ILjava/lang/String;)I
    .registers 4

    .line 723
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 724
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeQueryDataSize(ILjava/lang/String;)S

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 725
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public queryUwbsTimestamp(Ljava/lang/String;)J
    .registers 3

    .line 734
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 735
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeQueryUwbTimestamp(Ljava/lang/String;)J

    move-result-wide p0

    monitor-exit v0

    return-wide p0

    :catchall_9
    move-exception p0

    .line 736
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public sendData(IB[BS[BLjava/lang/String;)B
    .registers 9

    .line 635
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 636
    :try_start_3
    invoke-direct/range {p0 .. p6}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSendData(IB[BS[BLjava/lang/String;)B

    move-result p0

    monitor-exit v1

    return p0

    :catchall_9
    move-exception v0

    move-object p0, v0

    .line 637
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_9

    throw p0
.end method

.method public sendRawVendorCmd(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbVendorUciResponse;
    .registers 8

    .line 615
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 616
    :try_start_3
    invoke-direct/range {p0 .. p5}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSendRawVendorCmd(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbVendorUciResponse;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :catchall_9
    move-exception v0

    move-object p0, v0

    .line 617
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_9

    throw p0
.end method

.method public sessionUpdateDtTagRangingRounds(II[BLjava/lang/String;)Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;
    .registers 6

    .line 689
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 690
    :try_start_3
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSessionUpdateDtTagRangingRounds(II[BLjava/lang/String;)Lcom/android/server/uwb/data/DtTagUpdateRangingRoundsStatus;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_9
    move-exception p0

    .line 692
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public setAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;
    .registers 8

    .line 381
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 382
    :try_start_3
    invoke-direct/range {p0 .. p5}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSetAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :catchall_9
    move-exception v0

    move-object p0, v0

    .line 384
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_9

    throw p0
.end method

.method public setCountryCode([B)B
    .registers 5

    .line 587
    sget-object v0, Lcom/android/server/uwb/jni/NativeUwbManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1}, Ljava/lang/String;-><init>([B)V

    const-string v2, "setCountryCode: "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 590
    :try_start_13
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mUwbMultichipData:Lcom/android/server/uwb/multchip/UwbMultichipData;

    invoke-virtual {v1}, Lcom/android/server/uwb/multchip/UwbMultichipData;->getChipIds()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 591
    invoke-direct {p0, p1, v2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSetCountryCode([BLjava/lang/String;)B

    move-result v2

    if-eqz v2, :cond_1d

    .line 593
    monitor-exit v0

    return v2

    :catchall_31
    move-exception p0

    goto :goto_36

    :cond_33
    const/4 p0, 0x0

    .line 596
    monitor-exit v0

    return p0

    .line 597
    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_13 .. :try_end_37} :catchall_31

    throw p0
.end method

.method public setDataTransferPhaseConfig(IBBB[B[B[BLjava/lang/String;)B
    .registers 11

    .line 655
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 656
    :try_start_3
    invoke-direct/range {p0 .. p8}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSessionDataTransferPhaseConfig(IBBB[B[B[BLjava/lang/String;)B

    move-result p0

    monitor-exit v1

    return p0

    :catchall_9
    move-exception v0

    move-object p0, v0

    .line 658
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_9

    throw p0
.end method

.method public setDeviceListener(Lcom/android/server/uwb/jni/INativeUwbManager$DeviceNotification;)V
    .registers 2

    .line 78
    iput-object p1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mDeviceListener:Lcom/android/server/uwb/jni/INativeUwbManager$DeviceNotification;

    return-void
.end method

.method public setHybridSessionControleeConfiguration(II[BLjava/lang/String;)B
    .registers 6

    .line 781
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 782
    :try_start_3
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSetHybridSessionControleeConfigurations(II[BLjava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 784
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public setHybridSessionControllerConfiguration(II[BLjava/lang/String;)B
    .registers 6

    .line 764
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 765
    :try_start_3
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSetHybridSessionControllerConfigurations(II[BLjava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 767
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public setLogMode(Ljava/lang/String;)Z
    .registers 3

    .line 607
    iget-object p1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter p1

    .line 608
    :try_start_3
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mUciLogModeStore:Lcom/android/server/uwb/UciLogModeStore;

    invoke-virtual {v0}, Lcom/android/server/uwb/UciLogModeStore;->getMode()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSetLogMode(Ljava/lang/String;)Z

    move-result p0

    monitor-exit p1

    return p0

    :catchall_f
    move-exception p0

    .line 609
    monitor-exit p1
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public setRadarAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;
    .registers 8

    .line 502
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 503
    :try_start_3
    invoke-direct/range {p0 .. p5}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSetRadarAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :catchall_9
    move-exception v0

    move-object p0, v0

    .line 505
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_9

    throw p0
.end method

.method public setRfTestAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;
    .registers 8

    .line 398
    iget-object v1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 399
    :try_start_3
    invoke-direct/range {p0 .. p5}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeSetRfTestAppConfigurations(III[BLjava/lang/String;)Lcom/android/server/uwb/data/UwbConfigStatusData;

    move-result-object p0

    monitor-exit v1

    return-object p0

    :catchall_9
    move-exception v0

    move-object p0, v0

    .line 401
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_9

    throw p0
.end method

.method public setSessionListener(Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;)V
    .registers 2

    .line 82
    iput-object p1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mSessionListener:Lcom/android/server/uwb/jni/INativeUwbManager$SessionNotification;

    return-void
.end method

.method public setVendorListener(Lcom/android/server/uwb/jni/INativeUwbManager$VendorNotification;)V
    .registers 2

    .line 86
    iput-object p1, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mVendorListener:Lcom/android/server/uwb/jni/INativeUwbManager$VendorNotification;

    return-void
.end method

.method public startRanging(ILjava/lang/String;)B
    .registers 4

    .line 352
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 353
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeRangingStart(ILjava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 354
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public stopRanging(ILjava/lang/String;)B
    .registers 4

    .line 365
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 366
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeRangingStop(ILjava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 367
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public stopRfTest(Ljava/lang/String;)B
    .registers 3

    .line 486
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 487
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeStopRfTest(Ljava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 488
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public testLoopback([BLjava/lang/String;)B
    .registers 4

    .line 438
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 439
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeTestLoopback([BLjava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 440
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public testPerRx([BLjava/lang/String;)B
    .registers 4

    .line 425
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 426
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeTestPerRx([BLjava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 427
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public testPeriodicTx([BLjava/lang/String;)B
    .registers 4

    .line 412
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 413
    :try_start_3
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeTestPeriodicTx([BLjava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 414
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public testRx(Ljava/lang/String;)B
    .registers 3

    .line 450
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 451
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeTestRx(Ljava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 452
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public testSrRx(Ljava/lang/String;)B
    .registers 3

    .line 462
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 463
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeTestSrRx(Ljava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 464
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public testSsTwr(Ljava/lang/String;)B
    .registers 3

    .line 474
    iget-object v0, p0, Lcom/android/server/uwb/jni/NativeUwbManager;->mNativeLock:Ljava/lang/Object;

    monitor-enter v0

    .line 475
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/uwb/jni/NativeUwbManager;->nativeTestSsTwr(Ljava/lang/String;)B

    move-result p0

    monitor-exit v0

    return p0

    :catchall_9
    move-exception p0

    .line 476
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method
