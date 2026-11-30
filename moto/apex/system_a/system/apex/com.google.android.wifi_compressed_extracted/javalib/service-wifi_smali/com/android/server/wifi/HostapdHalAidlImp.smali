.class public Lcom/android/server/wifi/HostapdHalAidlImp;
.super Ljava/lang/Object;
.source "HostapdHalAidlImp.java"

# interfaces
.implements Lcom/android/server/wifi/IHostapdHal;


# static fields
.field private static final HAL_INSTANCE_NAME:Ljava/lang/String;

.field public static final WAIT_FOR_DEATH_TIMEOUT_MS:J = 0x32L


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

.field private final mEventHandler:Landroid/os/Handler;

.field private mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

.field private final mLock:Ljava/lang/Object;

.field private final mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

.field private mServiceDeclared:Z

.field private mServiceVersion:I

.field private mSoftApFailureListeners:Ljava/util/HashMap;

.field private mSoftApHalCallbacks:Ljava/util/HashMap;

.field private mVerboseHalLoggingEnabled:Z

.field private mVerboseLoggingEnabled:Z

.field private mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method static bridge synthetic -$$Nest$fgetmEventHandler(Lcom/android/server/wifi/HostapdHalAidlImp;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mEventHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSoftApFailureListeners(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mSoftApFailureListeners:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSoftApHalCallbacks(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mSoftApHalCallbacks:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWaitForDeathLatch(Lcom/android/server/wifi/HostapdHalAidlImp;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhostapdServiceDiedHandler(Lcom/android/server/wifi/HostapdHalAidlImp;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HostapdHalAidlImp;->hostapdServiceDiedHandler(Landroid/os/IBinder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misServiceVersionAtLeast(Lcom/android/server/wifi/HostapdHalAidlImp;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HostapdHalAidlImp;->isServiceVersionAtLeast(I)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/HostapdHalAidlImp;->HAL_INSTANCE_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Landroid/os/Handler;)V
    .registers 5

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 88
    iput-boolean v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mVerboseLoggingEnabled:Z

    .line 89
    iput-boolean v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mVerboseHalLoggingEnabled:Z

    .line 95
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mSoftApFailureListeners:Ljava/util/HashMap;

    .line 96
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mSoftApHalCallbacks:Ljava/util/HashMap;

    .line 98
    iput-boolean v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mServiceDeclared:Z

    .line 134
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mContext:Landroid/net/wifi/WifiContext;

    .line 135
    iput-object p2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mEventHandler:Landroid/os/Handler;

    .line 136
    invoke-virtual {p1}, Landroid/net/wifi/WifiContext;->getResourceCache()Landroid/net/wifi/util/WifiResourceCache;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    .line 137
    const-string p0, "HostapdHalAidlImp"

    const-string p1, "init HostapdHalAidlImp"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private checkHostapdAndLogFailure(Ljava/lang/String;)Z
    .registers 5

    .line 1168
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1169
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    if-nez p0, :cond_24

    .line 1170
    const-string p0, "HostapdHalAidlImp"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", IHostapd is null"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 1171
    monitor-exit v1

    return p0

    :catchall_22
    move-exception p0

    goto :goto_27

    :cond_24
    const/4 p0, 0x1

    .line 1173
    monitor-exit v1

    return p0

    .line 1174
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_22

    throw p0
.end method

.method private static getEncryptionType(Landroid/net/wifi/SoftApConfiguration;)I
    .registers 4

    .line 621
    invoke-virtual {p0}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1d

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq p0, v1, :cond_1c

    const/4 v1, 0x3

    if-eq p0, v2, :cond_1b

    const/4 v2, 0x4

    if-eq p0, v1, :cond_1a

    const/4 v1, 0x5

    if-eq p0, v2, :cond_19

    if-eq p0, v1, :cond_17

    return v0

    :cond_17
    const/4 p0, 0x6

    return p0

    :cond_19
    return v1

    :cond_1a
    return v2

    :cond_1b
    return v1

    :cond_1c
    return v2

    :cond_1d
    return v0
.end method

.method private static getHalBandMask(I)I
    .registers 3

    .line 652
    invoke-static {p0}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandValid(I)Z

    move-result v0

    if-eqz v0, :cond_29

    const/4 v0, 0x1

    .line 656
    invoke-static {p0, v0}, Lcom/android/server/wifi/util/ApConfigUtil;->containsBand(II)Z

    move-result v0

    const/4 v1, 0x2

    .line 659
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/ApConfigUtil;->containsBand(II)Z

    move-result v1

    if-eqz v1, :cond_14

    or-int/lit8 v0, v0, 0x2

    :cond_14
    const/4 v1, 0x4

    .line 662
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/ApConfigUtil;->containsBand(II)Z

    move-result v1

    if-eqz v1, :cond_1d

    or-int/lit8 v0, v0, 0x4

    :cond_1d
    const/16 v1, 0x8

    .line 665
    invoke-static {p0, v1}, Lcom/android/server/wifi/util/ApConfigUtil;->containsBand(II)Z

    move-result p0

    if-eqz p0, :cond_28

    or-int/lit8 p0, v0, 0x8

    return p0

    :cond_28
    return v0

    .line 653
    :cond_29
    invoke-static {}, Lcom/android/server/wifi/util/Matrix$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return p0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 6

    .line 589
    const-string v0, "IHostapd."

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 590
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalAidlImp;->getServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/wifi/HostapdHalAidlImp;->hostapdServiceDiedHandler(Landroid/os/IBinder;)V

    .line 591
    const-string p0, "HostapdHalAidlImp"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with exception"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 592
    monitor-exit v1

    return-void

    :catchall_24
    move-exception p0

    monitor-exit v1
    :try_end_26
    .catchall {:try_start_5 .. :try_end_26} :catchall_24

    throw p0
.end method

.method private handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 6

    .line 1182
    const-string v0, "IHostapd."

    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 1183
    :try_start_5
    const-string v1, "HostapdHalAidlImp"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed: "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1184
    monitor-exit p0

    return-void

    :catchall_24
    move-exception p1

    monitor-exit p0
    :try_end_26
    .catchall {:try_start_5 .. :try_end_26} :catchall_24

    throw p1
.end method

.method private hostapdServiceDiedHandler(Landroid/os/IBinder;)V
    .registers 4

    .line 372
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 373
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalAidlImp;->getServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v1

    if-eq p1, v1, :cond_14

    .line 374
    const-string p0, "HostapdHalAidlImp"

    const-string p1, "Ignoring stale death recipient notification"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    monitor-exit v0

    return-void

    :catchall_12
    move-exception p0

    goto :goto_20

    :cond_14
    const/4 p1, 0x0

    .line 377
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    .line 378
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

    if-eqz p0, :cond_1e

    .line 379
    invoke-interface {p0}, Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;->onDeath()V

    .line 381
    :cond_1e
    monitor-exit v0

    return-void

    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_12

    throw p0
.end method

.method private isServiceVersionAtLeast(I)Z
    .registers 2

    .line 494
    iget p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mServiceVersion:I

    if-gt p1, p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private prepareAcsChannelFreqRangesMhz(Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;ILandroid/net/wifi/SoftApConfiguration;)V
    .registers 6

    .line 677
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    and-int/lit8 v1, p2, 0x1

    if-eqz v1, :cond_11

    const/4 v1, 0x1

    .line 679
    invoke-direct {p0, v1, p3}, Lcom/android/server/wifi/HostapdHalAidlImp;->toAcsFreqRanges(ILandroid/net/wifi/SoftApConfiguration;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_11
    and-int/lit8 v1, p2, 0x2

    if-eqz v1, :cond_1d

    const/4 v1, 0x2

    .line 682
    invoke-direct {p0, v1, p3}, Lcom/android/server/wifi/HostapdHalAidlImp;->toAcsFreqRanges(ILandroid/net/wifi/SoftApConfiguration;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1d
    const/4 v1, 0x4

    and-int/2addr p2, v1

    if-eqz p2, :cond_28

    .line 685
    invoke-direct {p0, v1, p3}, Lcom/android/server/wifi/HostapdHalAidlImp;->toAcsFreqRanges(ILandroid/net/wifi/SoftApConfiguration;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 688
    :cond_28
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

    .line 687
    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

    iput-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->acsChannelFreqRangesMhz:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

    return-void
.end method

.method private prepareChannelParamsList(Landroid/net/wifi/SoftApConfiguration;)[Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;
    .registers 12

    .line 1128
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_10

    .line 1129
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    goto :goto_11

    :cond_10
    move v0, v1

    .line 1131
    :goto_11
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getSecurityType()I

    move-result v2

    const/4 v3, 0x4

    const/4 v4, 0x0

    if-ne v2, v3, :cond_1c

    const/4 v0, 0x2

    move v2, v1

    goto :goto_1d

    :cond_1c
    move v2, v4

    .line 1136
    :goto_1d
    new-array v3, v0, [Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;

    move v5, v4

    :goto_20
    if-ge v5, v0, :cond_90

    .line 1138
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result v6

    .line 1139
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannel()I

    move-result v7

    .line 1140
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v8

    if-eqz v8, :cond_42

    if-nez v2, :cond_42

    .line 1141
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v6

    .line 1142
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getChannels()Landroid/util/SparseIntArray;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v7

    .line 1144
    :cond_42
    new-instance v8, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;

    invoke-direct {v8}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;-><init>()V

    aput-object v8, v3, v5

    .line 1145
    iput v7, v8, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->channel:I

    .line 1146
    iget-object v9, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v9}, Lcom/android/server/wifi/util/ApConfigUtil;->isAcsSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v9

    if-eqz v9, :cond_57

    if-nez v7, :cond_57

    move v7, v1

    goto :goto_58

    :cond_57
    move v7, v4

    :goto_58
    iput-boolean v7, v8, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->enableAcs:Z

    .line 1148
    aget-object v7, v3, v5

    invoke-static {v6}, Lcom/android/server/wifi/HostapdHalAidlImp;->getHalBandMask(I)I

    move-result v8

    iput v8, v7, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->bandMask:I

    .line 1149
    aget-object v7, v3, v5

    new-array v8, v4, [Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

    iput-object v8, v7, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->acsChannelFreqRangesMhz:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

    .line 1150
    iget-boolean v8, v7, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->enableAcs:Z

    if-eqz v8, :cond_85

    .line 1151
    iget-object v8, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v9, 0x7f020058

    .line 1152
    invoke-virtual {v8, v9}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v8

    xor-int/2addr v8, v1

    iput-boolean v8, v7, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->acsShouldExcludeDfs:Z

    .line 1153
    iget-object v7, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v6, v7, p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isSendFreqRangesNeeded(ILandroid/net/wifi/WifiContext;Landroid/net/wifi/SoftApConfiguration;)Z

    move-result v7

    if-eqz v7, :cond_85

    .line 1154
    aget-object v7, v3, v5

    invoke-direct {p0, v7, v6, p1}, Lcom/android/server/wifi/HostapdHalAidlImp;->prepareAcsChannelFreqRangesMhz(Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;ILandroid/net/wifi/SoftApConfiguration;)V

    .line 1157
    :cond_85
    aget-object v6, v3, v5

    iget-object v6, v6, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;->acsChannelFreqRangesMhz:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

    if-nez v6, :cond_8d

    const/4 p0, 0x0

    return-object p0

    :cond_8d
    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    :cond_90
    return-object v3
.end method

.method private prepareHwModeParams(Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;
    .registers 6

    .line 1096
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;-><init>()V

    const/4 v1, 0x1

    .line 1097
    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211N:Z

    .line 1098
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f02008c

    invoke-virtual {v2, v3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211AC:Z

    .line 1100
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v2}, Lcom/android/server/wifi/util/ApConfigUtil;->isIeee80211axSupported(Landroid/net/wifi/WifiContext;)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211AX:Z

    .line 1102
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isIeee80211axEnabledInternal()Z

    move-result v3

    and-int/2addr v2, v3

    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211AX:Z

    const/4 v2, 0x4

    .line 1103
    iget-object v3, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v2, v3}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandSupported(ILandroid/net/wifi/WifiContext;)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable6GhzBand:Z

    .line 1105
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f02005d

    invoke-virtual {v2, v3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeSingleUserBeamformer:Z

    .line 1107
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f02005c

    invoke-virtual {v2, v3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeSingleUserBeamformee:Z

    .line 1109
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f02005b

    invoke-virtual {v2, v3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeMultiUserBeamformer:Z

    .line 1111
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f02005e

    invoke-virtual {v2, v3}, Landroid/net/wifi/util/WifiResourceCache;->getBoolean(I)Z

    move-result v2

    iput-boolean v2, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enableHeTargetWakeTime:Z

    .line 1114
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 1115
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->isIeee80211beEnabled()Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->enable80211BE:Z

    .line 1117
    invoke-virtual {p1}, Landroid/net/wifi/SoftApConfiguration;->getMaxChannelBandwidth()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/HostapdHalAidlImp;->mapSoftApInfoBandwidthToHal(I)I

    move-result p0

    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->maximumChannelBandwidth:I

    return-object v0

    .line 1119
    :cond_6e
    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;->maximumChannelBandwidth:I

    return-object v0
.end method

.method private prepareIfaceParams(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;ZLjava/util/List;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;
    .registers 6

    .line 1074
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;-><init>()V

    .line 1075
    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->name:Ljava/lang/String;

    .line 1076
    invoke-direct {p0, p2}, Lcom/android/server/wifi/HostapdHalAidlImp;->prepareHwModeParams(Landroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;

    move-result-object p1

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;

    .line 1077
    invoke-direct {p0, p2}, Lcom/android/server/wifi/HostapdHalAidlImp;->prepareChannelParamsList(Landroid/net/wifi/SoftApConfiguration;)[Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;

    move-result-object p1

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->channelParams:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;

    .line 1078
    iput-boolean p3, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->usesMlo:Z

    if-eqz p4, :cond_25

    .line 1081
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    invoke-interface {p4, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->instanceIdentities:[Ljava/lang/String;

    .line 1083
    :cond_25
    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->name:Ljava/lang/String;

    if-eqz p1, :cond_54

    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->hwModeParams:Lcom/android/wifi/x/android/hardware/wifi/hostapd/HwModeParams;

    if-eqz p1, :cond_54

    iget-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->channelParams:[Lcom/android/wifi/x/android/hardware/wifi/hostapd/ChannelParams;

    if-nez p1, :cond_32

    goto :goto_54

    :cond_32
    const/4 p1, 0x2

    .line 1087
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HostapdHalAidlImp;->isServiceVersionAtLeast(I)Z

    move-result p0

    if-eqz p0, :cond_53

    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p0

    if-eqz p0, :cond_53

    .line 1088
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getVendorData()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_53

    .line 1090
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getVendorData()Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/util/HalAidlUtil;->frameworkToHalOuiKeyedDataList(Ljava/util/List;)[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    move-result-object p0

    iput-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    :cond_53
    return-object v0

    :cond_54
    :goto_54
    const/4 p0, 0x0

    return-object p0
.end method

.method private prepareNetworkParams(ZLandroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;
    .registers 12

    .line 1034
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;-><init>()V

    .line 1035
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v1

    .line 1036
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [B

    iput-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->ssid:[B

    const/4 v2, 0x0

    move v3, v2

    .line 1037
    :goto_1b
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_32

    .line 1038
    iget-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->ssid:[B

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Byte;

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    aput-byte v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 1041
    :cond_32
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getVendorElementsInternal()Ljava/util/List;

    move-result-object v1

    .line 1043
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v2

    :goto_3b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/ScanResult$InformationElement;

    .line 1044
    iget-object v5, v5, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v5, v5

    add-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    goto :goto_3b

    .line 1046
    :cond_4e
    new-array v3, v4, [B

    iput-object v3, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->vendorElements:[B

    .line 1048
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v3, v2

    :cond_57
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/ScanResult$InformationElement;

    .line 1049
    iget-object v5, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->vendorElements:[B

    add-int/lit8 v6, v3, 0x1

    iget v7, v4, Landroid/net/wifi/ScanResult$InformationElement;->id:I

    int-to-byte v7, v7

    aput-byte v7, v5, v3

    .line 1050
    iget-object v5, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->vendorElements:[B

    add-int/lit8 v3, v3, 0x2

    iget-object v7, v4, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v7, v7

    int-to-byte v7, v7

    aput-byte v7, v5, v6

    move v5, v2

    .line 1051
    :goto_77
    iget-object v6, v4, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    array-length v6, v6

    if-ge v5, v6, :cond_57

    .line 1052
    iget-object v6, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->vendorElements:[B

    add-int/lit8 v7, v3, 0x1

    iget-object v8, v4, Landroid/net/wifi/ScanResult$InformationElement;->bytes:[B

    aget-byte v8, v8, v5

    aput-byte v8, v6, v3

    add-int/lit8 v5, v5, 0x1

    move v3, v7

    goto :goto_77

    .line 1056
    :cond_8a
    iput-boolean p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->isMetered:Z

    .line 1057
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->isHiddenSsid()Z

    move-result p1

    iput-boolean p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->isHidden:Z

    .line 1058
    invoke-static {p2}, Lcom/android/server/wifi/HostapdHalAidlImp;->getEncryptionType(Landroid/net/wifi/SoftApConfiguration;)I

    move-result p1

    iput p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->encryptionType:I

    .line 1059
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_a3

    .line 1060
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getPassphrase()Ljava/lang/String;

    move-result-object p1

    goto :goto_a5

    :cond_a3
    const-string p1, ""

    :goto_a5
    iput-object p1, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->passphrase:Ljava/lang/String;

    const/4 p1, 0x3

    .line 1061
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HostapdHalAidlImp;->isServiceVersionAtLeast(I)Z

    move-result p0

    if-eqz p0, :cond_ba

    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result p0

    if-eqz p0, :cond_ba

    .line 1062
    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->isClientIsolationEnabled()Z

    move-result p0

    iput-boolean p0, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->isClientIsolationEnabled:Z

    .line 1065
    :cond_ba
    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->ssid:[B

    if-eqz p0, :cond_c4

    iget-object p0, v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;->passphrase:Ljava/lang/String;

    if-nez p0, :cond_c3

    goto :goto_c4

    :cond_c3
    return-object v0

    :cond_c4
    :goto_c4
    const/4 p0, 0x0

    return-object p0
.end method

.method private registerCallback(Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;)Z
    .registers 6

    .line 183
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 184
    :try_start_3
    const-string v1, "registerCallback"

    .line 185
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_10

    .line 186
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v3

    :catchall_e
    move-exception p0

    goto :goto_25

    .line 189
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_15} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_15} :catch_18
    .catchall {:try_start_10 .. :try_end_15} :catchall_e

    const/4 p0, 0x1

    .line 190
    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception p1

    goto :goto_1c

    :catch_1a
    move-exception p1

    goto :goto_20

    .line 194
    :goto_1c
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_23

    .line 192
    :goto_20
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 196
    :goto_23
    monitor-exit v0

    return v3

    .line 197
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_e

    throw p0
.end method

.method public static serviceDeclared()Z
    .registers 1

    .line 483
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 486
    :cond_8
    sget-object v0, Lcom/android/server/wifi/HostapdHalAidlImp;->HAL_INSTANCE_NAME:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/ServiceManager;->isDeclared(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private setDebugParams()Z
    .registers 5

    .line 601
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 603
    :try_start_3
    const-string v1, "setDebugParams"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 604
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_30

    .line 607
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    iget-boolean v3, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mVerboseHalLoggingEnabled:Z

    if-eqz v3, :cond_18

    const/4 v3, 0x2

    goto :goto_19

    :cond_18
    const/4 v3, 0x3

    :goto_19
    invoke-interface {v1, v3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;->setDebugParams(I)V
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_21
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1c} :catch_1f
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    const/4 p0, 0x1

    .line 609
    :try_start_1d
    monitor-exit v0

    return p0

    :catch_1f
    move-exception v1

    goto :goto_23

    :catch_21
    move-exception v1

    goto :goto_29

    .line 613
    :goto_23
    const-string v3, "setDebugParams"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_2e

    .line 611
    :goto_29
    const-string v3, "setDebugParams"

    invoke-direct {p0, v1, v3}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 615
    :goto_2e
    monitor-exit v0

    return v2

    .line 616
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_1d .. :try_end_31} :catchall_e

    throw p0
.end method

.method private toAcsFreqRanges(ILandroid/net/wifi/SoftApConfiguration;)Ljava/util/List;
    .registers 9

    .line 696
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 698
    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isBandValid(I)Z

    move-result v1

    const-string v2, "HostapdHalAidlImp"

    if-eqz v1, :cond_9b

    invoke-static {p1}, Lcom/android/server/wifi/util/ApConfigUtil;->isMultiband(I)Z

    move-result v1

    if-eqz v1, :cond_15

    goto/16 :goto_9b

    :cond_15
    const/4 v1, 0x1

    if-eq p1, v1, :cond_33

    const/4 v3, 0x2

    if-eq p1, v3, :cond_29

    const/4 v3, 0x4

    if-eq p1, v3, :cond_1f

    return-object v0

    .line 714
    :cond_1f
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f080010

    invoke-virtual {p0, v3}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_3c

    .line 710
    :cond_29
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f08000e

    invoke-virtual {p0, v3}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_3c

    .line 706
    :cond_33
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mResourceCache:Landroid/net/wifi/util/WifiResourceCache;

    const v3, 0x7f08000d

    invoke-virtual {p0, v3}, Landroid/net/wifi/util/WifiResourceCache;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 722
    :goto_3c
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_48

    .line 723
    invoke-virtual {p2, p1}, Landroid/net/wifi/SoftApConfiguration;->getAllowedAcsChannels(I)[I

    move-result-object p2

    goto :goto_4a

    :cond_48
    new-array p2, v4, [I

    .line 721
    :goto_4a
    invoke-static {p1, p0, p2}, Lcom/android/server/wifi/util/ApConfigUtil;->collectAllowedAcsChannels(ILjava/lang/String;[I)Ljava/util/List;

    move-result-object p0

    .line 724
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5a

    .line 725
    const-string p0, "Empty list of allowed channels"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 728
    :cond_5a
    invoke-static {p0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 734
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p2, -0x1

    const/4 v2, 0x0

    :goto_63
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_91

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v4, :cond_84

    add-int/lit8 v5, p2, 0x1

    if-ne v3, v5, :cond_7b

    :goto_79
    move p2, v3

    goto :goto_63

    .line 743
    :cond_7b
    invoke-static {p2, p1}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result p2

    iput p2, v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;->endMhz:I

    .line 744
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 749
    :cond_84
    new-instance v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;

    invoke-direct {v2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;-><init>()V

    .line 750
    invoke-static {v3, p1}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result p2

    iput p2, v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;->startMhz:I

    move v4, v1

    goto :goto_79

    .line 756
    :cond_91
    invoke-static {p2, p1}, Lcom/android/server/wifi/util/ApConfigUtil;->convertChannelToFrequency(II)I

    move-result p0

    iput p0, v2, Lcom/android/wifi/x/android/hardware/wifi/hostapd/FrequencyRange;->endMhz:I

    .line 757
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 699
    :cond_9b
    :goto_9b
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Invalid band : "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method


# virtual methods
.method public addAccessPoint(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;ZZLjava/util/List;Ljava/lang/Runnable;)Z
    .registers 12

    .line 238
    const-string v0, "Unrecognized apBand: "

    const-string v1, "addAccessPoint: "

    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 240
    :try_start_7
    const-string v3, "HostapdHalAidlImp"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    const-string v1, "addAccessPoint"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_25

    .line 242
    monitor-exit v2
    :try_end_22
    .catchall {:try_start_7 .. :try_end_22} :catchall_23

    return v3

    :catchall_23
    move-exception p0

    goto :goto_6f

    .line 245
    :cond_25
    :try_start_25
    invoke-direct {p0, p1, p2, p4, p5}, Lcom/android/server/wifi/HostapdHalAidlImp;->prepareIfaceParams(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;ZLjava/util/List;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;

    move-result-object p4

    .line 247
    invoke-direct {p0, p3, p2}, Lcom/android/server/wifi/HostapdHalAidlImp;->prepareNetworkParams(ZLandroid/net/wifi/SoftApConfiguration;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;

    move-result-object p3

    if-eqz p4, :cond_43

    if-nez p3, :cond_32

    goto :goto_43

    .line 252
    :cond_32
    iget-object p5, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    invoke-interface {p5, p4, p3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;->addAccessPoint(Lcom/android/wifi/x/android/hardware/wifi/hostapd/IfaceParams;Lcom/android/wifi/x/android/hardware/wifi/hostapd/NetworkParams;)V

    .line 253
    iget-object p3, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mSoftApFailureListeners:Ljava/util/HashMap;

    invoke-virtual {p3, p1, p6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_25 .. :try_end_3c} :catch_58
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_3c} :catch_41
    .catch Landroid/os/ServiceSpecificException; {:try_start_25 .. :try_end_3c} :catch_3f
    .catchall {:try_start_25 .. :try_end_3c} :catchall_23

    const/4 p0, 0x1

    .line 254
    :try_start_3d
    monitor-exit v2
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_23

    return p0

    :catch_3f
    move-exception p1

    goto :goto_4c

    :catch_41
    move-exception p1

    goto :goto_52

    .line 249
    :cond_43
    :goto_43
    :try_start_43
    const-string p1, "HostapdHalAidlImp"

    const-string p3, "addAccessPoint parameters could not be prepared."

    invoke-static {p1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_43 .. :try_end_4a} :catch_58
    .catch Landroid/os/RemoteException; {:try_start_43 .. :try_end_4a} :catch_41
    .catch Landroid/os/ServiceSpecificException; {:try_start_43 .. :try_end_4a} :catch_3f
    .catchall {:try_start_43 .. :try_end_4a} :catchall_23

    .line 250
    :try_start_4a
    monitor-exit v2

    return v3

    .line 260
    :goto_4c
    const-string p2, "addAccessPoint"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_6d

    .line 258
    :goto_52
    const-string p2, "addAccessPoint"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    goto :goto_6d

    .line 256
    :catch_58
    const-string p0, "HostapdHalAidlImp"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/SoftApConfiguration;->getBand()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    :goto_6d
    monitor-exit v2

    return v3

    .line 263
    :goto_6f
    monitor-exit v2
    :try_end_70
    .catchall {:try_start_4a .. :try_end_70} :catchall_23

    throw p0
.end method

.method public deregisterDeathHandler()Z
    .registers 3

    .line 358
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 359
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

    if-nez v1, :cond_13

    .line 360
    const-string p0, "HostapdHalAidlImp"

    const-string v1, "No Death handler present"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 361
    monitor-exit v0

    return p0

    :catchall_11
    move-exception p0

    goto :goto_19

    :cond_13
    const/4 v1, 0x0

    .line 363
    iput-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

    const/4 p0, 0x1

    .line 364
    monitor-exit v0

    return p0

    .line 365
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_11

    throw p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 1192
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AIDL interface version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mServiceVersion:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 4

    .line 146
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 147
    :try_start_3
    iput-boolean p1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mVerboseLoggingEnabled:Z

    .line 148
    iput-boolean p2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mVerboseHalLoggingEnabled:Z

    .line 149
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalAidlImp;->setDebugParams()Z

    .line 150
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p0

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public forceClientDisconnect(Ljava/lang/String;Landroid/net/MacAddress;I)Z
    .registers 9

    .line 304
    const-string v0, "Unknown disconnect reason code:"

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 307
    :try_start_6
    const-string v3, "forceClientDisconnect"

    invoke-direct {p0, v3}, Lcom/android/server/wifi/HostapdHalAidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v3
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_c} :catch_34
    .catch Landroid/os/ServiceSpecificException; {:try_start_6 .. :try_end_c} :catch_32
    .catchall {:try_start_6 .. :try_end_c} :catchall_10

    if-nez v3, :cond_12

    .line 308
    :try_start_e
    monitor-exit v1
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_10

    return v2

    :catchall_10
    move-exception p0

    goto :goto_4b

    .line 310
    :cond_12
    :try_start_12
    invoke-virtual {p2}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz p3, :cond_37

    if-eq p3, v4, :cond_36

    if-ne p3, v3, :cond_20

    move v3, v4

    goto :goto_37

    .line 323
    :cond_20
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_32
    move-exception p1

    goto :goto_3e

    :catch_34
    move-exception p1

    goto :goto_44

    :cond_36
    const/4 v3, 0x5

    .line 326
    :cond_37
    :goto_37
    iget-object p3, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    invoke-interface {p3, p1, p2, v3}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;->forceClientDisconnect(Ljava/lang/String;[BI)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_3c} :catch_34
    .catch Landroid/os/ServiceSpecificException; {:try_start_12 .. :try_end_3c} :catch_32
    .catchall {:try_start_12 .. :try_end_3c} :catchall_10

    .line 327
    :try_start_3c
    monitor-exit v1

    return v4

    .line 331
    :goto_3e
    const-string p2, "forceClientDisconnect"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_49

    .line 329
    :goto_44
    const-string p2, "forceClientDisconnect"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 333
    :goto_49
    monitor-exit v1

    return v2

    .line 334
    :goto_4b
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_3c .. :try_end_4c} :catchall_10

    throw p0
.end method

.method protected getHostapdMockable()Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;
    .registers 2

    .line 510
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 511
    :try_start_3
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 512
    sget-object v0, Lcom/android/server/wifi/HostapdHalAidlImp;->HAL_INSTANCE_NAME:Ljava/lang/String;

    .line 513
    invoke-static {v0}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 512
    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    move-result-object v0

    monitor-exit p0

    return-object v0

    :catchall_15
    move-exception v0

    goto :goto_1a

    :cond_17
    const/4 v0, 0x0

    .line 515
    monitor-exit p0

    return-object v0

    .line 516
    :goto_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_15

    throw v0
.end method

.method protected getServiceBinderMockable()Landroid/os/IBinder;
    .registers 2

    .line 502
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 503
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    monitor-exit v0

    return-object p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 504
    :cond_c
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 505
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method public initialize()Z
    .registers 4

    .line 168
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 169
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_11

    .line 170
    const-string v1, "HostapdHalAidlImp"

    const-string v2, "Checking if IHostapd service is declared."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_19

    .line 172
    :cond_11
    :goto_11
    invoke-static {}, Lcom/android/server/wifi/HostapdHalAidlImp;->serviceDeclared()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mServiceDeclared:Z

    .line 173
    monitor-exit v0

    return v1

    .line 174
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_f

    throw p0
.end method

.method public isApInfoCallbackSupported()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public isInitializationComplete()Z
    .registers 2

    .line 473
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 474
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 475
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public isInitializationStarted()Z
    .registers 2

    .line 463
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 464
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mServiceDeclared:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 465
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public mapHalChannelBandwidthToSoftApInfo(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_20

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/16 p0, 0xa

    return p0

    :pswitch_8
    const/16 p0, 0x9

    return p0

    :pswitch_b
    const/16 p0, 0x8

    return p0

    :pswitch_e
    const/4 p0, 0x7

    return p0

    :pswitch_10
    const/16 p0, 0xb

    return p0

    :pswitch_13
    const/4 p0, 0x6

    return p0

    :pswitch_15
    const/4 p0, 0x5

    return p0

    :pswitch_17
    const/4 p0, 0x4

    return p0

    :pswitch_19
    const/4 p0, 0x3

    return p0

    :pswitch_1b
    const/4 p0, 0x2

    return p0

    :pswitch_1d
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_20
    .packed-switch 0x2
        :pswitch_1d
        :pswitch_1b
        :pswitch_19
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_10
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public mapHalGenerationToWifiStandard(I)I
    .registers 4

    .line 0
    const/4 p0, 0x1

    if-eqz p1, :cond_1c

    const/4 v0, 0x4

    if-eq p1, p0, :cond_1b

    const/4 p0, 0x2

    const/4 v1, 0x5

    if-eq p1, p0, :cond_1a

    const/4 p0, 0x3

    if-eq p1, p0, :cond_18

    if-eq p1, v0, :cond_16

    if-eq p1, v1, :cond_13

    const/4 p0, 0x0

    return p0

    :cond_13
    const/16 p0, 0x8

    return p0

    :cond_16
    const/4 p0, 0x6

    return p0

    :cond_18
    const/4 p0, 0x7

    return p0

    :cond_1a
    return v1

    :cond_1b
    return v0

    :cond_1c
    return p0
.end method

.method mapHalToFrameworkDeauthenticationReasonCode(I)I
    .registers 4

    const/4 p0, 0x0

    packed-switch p1, :pswitch_data_cc

    packed-switch p1, :pswitch_data_120

    .line 1024
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid DeauthenticationReasonCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "HostapdHalAidlImp"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p0

    :pswitch_1b
    const/16 p0, 0x42

    return p0

    :pswitch_1e
    const/16 p0, 0x41

    return p0

    :pswitch_21
    const/16 p0, 0x40

    return p0

    :pswitch_24
    const/16 p0, 0x3f

    return p0

    :pswitch_27
    const/16 p0, 0x3e

    return p0

    :pswitch_2a
    const/16 p0, 0x3d

    return p0

    :pswitch_2d
    const/16 p0, 0x3c

    return p0

    :pswitch_30
    const/16 p0, 0x3b

    return p0

    :pswitch_33
    const/16 p0, 0x3a

    return p0

    :pswitch_36
    const/16 p0, 0x39

    return p0

    :pswitch_39
    const/16 p0, 0x38

    return p0

    :pswitch_3c
    const/16 p0, 0x37

    return p0

    :pswitch_3f
    const/16 p0, 0x36

    return p0

    :pswitch_42
    const/16 p0, 0x35

    return p0

    :pswitch_45
    const/16 p0, 0x34

    return p0

    :pswitch_48
    const/16 p0, 0x33

    return p0

    :pswitch_4b
    const/16 p0, 0x32

    return p0

    :pswitch_4e
    const/16 p0, 0x31

    return p0

    :pswitch_51
    const/16 p0, 0x30

    return p0

    :pswitch_54
    const/16 p0, 0x2f

    return p0

    :pswitch_57
    const/16 p0, 0x2e

    return p0

    :pswitch_5a
    const/16 p0, 0x2d

    return p0

    :pswitch_5d
    const/16 p0, 0x27

    return p0

    :pswitch_60
    const/16 p0, 0x26

    return p0

    :pswitch_63
    const/16 p0, 0x25

    return p0

    :pswitch_66
    const/16 p0, 0x24

    return p0

    :pswitch_69
    const/16 p0, 0x23

    return p0

    :pswitch_6c
    const/16 p0, 0x22

    return p0

    :pswitch_6f
    const/16 p0, 0x21

    return p0

    :pswitch_72
    const/16 p0, 0x20

    return p0

    :pswitch_75
    const/16 p0, 0x1f

    return p0

    :pswitch_78
    const/16 p0, 0x1e

    return p0

    :pswitch_7b
    const/16 p0, 0x1d

    return p0

    :pswitch_7e
    const/16 p0, 0x1c

    return p0

    :pswitch_81
    const/16 p0, 0x1b

    return p0

    :pswitch_84
    const/16 p0, 0x1a

    return p0

    :pswitch_87
    const/16 p0, 0x19

    return p0

    :pswitch_8a
    const/16 p0, 0x18

    return p0

    :pswitch_8d
    const/16 p0, 0x17

    return p0

    :pswitch_90
    const/16 p0, 0x16

    return p0

    :pswitch_93
    const/16 p0, 0x15

    return p0

    :pswitch_96
    const/16 p0, 0x14

    return p0

    :pswitch_99
    const/16 p0, 0x13

    return p0

    :pswitch_9c
    const/16 p0, 0x12

    return p0

    :pswitch_9f
    const/16 p0, 0x11

    return p0

    :pswitch_a2
    const/16 p0, 0x10

    return p0

    :pswitch_a5
    const/16 p0, 0xf

    return p0

    :pswitch_a8
    const/16 p0, 0xe

    return p0

    :pswitch_ab
    const/16 p0, 0xd

    return p0

    :pswitch_ae
    const/16 p0, 0xc

    return p0

    :pswitch_b1
    const/16 p0, 0xb

    return p0

    :pswitch_b4
    const/16 p0, 0xa

    return p0

    :pswitch_b7
    const/16 p0, 0x9

    return p0

    :pswitch_ba
    const/16 p0, 0x8

    return p0

    :pswitch_bd
    const/4 p0, 0x7

    return p0

    :pswitch_bf
    const/4 p0, 0x6

    return p0

    :pswitch_c1
    const/4 p0, 0x5

    return p0

    :pswitch_c3
    const/4 p0, 0x4

    return p0

    :pswitch_c5
    const/4 p0, 0x3

    return p0

    :pswitch_c7
    const/4 p0, 0x2

    return p0

    :pswitch_c9
    const/4 p0, 0x1

    :pswitch_ca
    return p0

    nop

    :pswitch_data_cc
    .packed-switch 0x0
        :pswitch_ca
        :pswitch_c9
        :pswitch_c7
        :pswitch_c5
        :pswitch_c3
        :pswitch_c1
        :pswitch_bf
        :pswitch_bd
        :pswitch_ba
        :pswitch_b7
        :pswitch_b4
        :pswitch_b1
        :pswitch_ae
        :pswitch_ab
        :pswitch_a8
        :pswitch_a5
        :pswitch_a2
        :pswitch_9f
        :pswitch_9c
        :pswitch_99
        :pswitch_96
        :pswitch_93
        :pswitch_90
        :pswitch_8d
        :pswitch_8a
        :pswitch_87
        :pswitch_84
        :pswitch_81
        :pswitch_7e
        :pswitch_7b
        :pswitch_78
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
    .end packed-switch

    :pswitch_data_120
    .packed-switch 0x2d
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
    .end packed-switch
.end method

.method public mapSoftApInfoBandwidthToHal(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_22

    :pswitch_3
    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/16 p0, 0x8

    return p0

    :pswitch_8
    const/16 p0, 0xc

    return p0

    :pswitch_b
    const/16 p0, 0xb

    return p0

    :pswitch_e
    const/16 p0, 0xa

    return p0

    :pswitch_11
    const/16 p0, 0x9

    return p0

    :pswitch_14
    const/4 p0, 0x7

    return p0

    :pswitch_16
    const/4 p0, 0x6

    return p0

    :pswitch_18
    const/4 p0, 0x5

    return p0

    :pswitch_1a
    const/4 p0, 0x4

    return p0

    :pswitch_1c
    const/4 p0, 0x3

    return p0

    :pswitch_1e
    const/4 p0, 0x2

    return p0

    :pswitch_20
    const/4 p0, 0x1

    return p0

    :pswitch_data_22
    .packed-switch -0x1
        :pswitch_20
        :pswitch_3
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public registerApCallback(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$SoftApHalCallback;)Z
    .registers 5

    .line 214
    const-string v0, "registerApCallback Successful in "

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    if-nez p2, :cond_13

    .line 216
    :try_start_7
    const-string p0, "HostapdHalAidlImp"

    const-string p1, "registerApCallback called with a null callback"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 217
    monitor-exit v1

    return p0

    :catchall_11
    move-exception p0

    goto :goto_2c

    .line 219
    :cond_13
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mSoftApHalCallbacks:Ljava/util/HashMap;

    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    const-string p0, "HostapdHalAidlImp"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    .line 221
    monitor-exit v1

    return p0

    .line 222
    :goto_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_11

    throw p0
.end method

.method public registerDeathHandler(Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;)Z
    .registers 5

    .line 343
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 344
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

    if-eqz v1, :cond_11

    .line 345
    const-string v1, "HostapdHalAidlImp"

    const-string v2, "Death handler already present"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_16

    .line 347
    :cond_11
    :goto_11
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;

    const/4 p0, 0x1

    .line 348
    monitor-exit v0

    return p0

    .line 349
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_f

    throw p0
.end method

.method public removeAccessPoint(Ljava/lang/String;)Z
    .registers 5

    .line 274
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 276
    :try_start_3
    const-string v1, "removeAccessPoint"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 277
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_33

    .line 280
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mSoftApFailureListeners:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mSoftApHalCallbacks:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;->removeAccessPoint(Ljava/lang/String;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1f} :catch_24
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1f} :catch_22
    .catchall {:try_start_10 .. :try_end_1f} :catchall_e

    const/4 p0, 0x1

    .line 283
    :try_start_20
    monitor-exit v0

    return p0

    :catch_22
    move-exception p1

    goto :goto_26

    :catch_24
    move-exception p1

    goto :goto_2c

    .line 287
    :goto_26
    const-string v1, "removeAccessPoint"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_31

    .line 285
    :goto_2c
    const-string v1, "removeAccessPoint"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 289
    :goto_31
    monitor-exit v0

    return v2

    .line 290
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_20 .. :try_end_34} :catchall_e

    throw p0
.end method

.method public removeLinkFromMultipleLinkBridgedApIface(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 1201
    const-string v0, "Remove link: "

    const/4 v1, 0x3

    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->isServiceVersionAtLeast(I)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_48

    .line 1204
    :cond_a
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1206
    :try_start_d
    const-string v2, "removeLinkFromMultipleLinkBridgedApIface"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/HostapdHalAidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_19

    .line 1207
    monitor-exit v1

    return-void

    :catchall_17
    move-exception p0

    goto :goto_49

    .line 1209
    :cond_19
    const-string v2, "HostapdHalAidlImp"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " from AP iface: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catchall {:try_start_d .. :try_end_32} :catchall_17

    .line 1211
    :try_start_32
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    invoke-interface {v0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;->removeLinkFromMultipleLinkBridgedApIface(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_32 .. :try_end_37} :catch_3a
    .catch Landroid/os/ServiceSpecificException; {:try_start_32 .. :try_end_37} :catch_38
    .catchall {:try_start_32 .. :try_end_37} :catchall_17

    goto :goto_47

    :catch_38
    move-exception p1

    goto :goto_3c

    :catch_3a
    move-exception p1

    goto :goto_42

    .line 1215
    :goto_3c
    :try_start_3c
    const-string p2, "removeLinkFromMultipleLinkBridgedApIface"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_47

    .line 1213
    :goto_42
    const-string p2, "removeLinkFromMultipleLinkBridgedApIface"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1217
    :goto_47
    monitor-exit v1

    :goto_48
    return-void

    :goto_49
    monitor-exit v1
    :try_end_4a
    .catchall {:try_start_3c .. :try_end_4a} :catchall_17

    throw p0
.end method

.method public startDaemon()Z
    .registers 6

    .line 526
    const-string v0, "Remote Version: "

    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 528
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalAidlImp;->getHostapdMockable()Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    const/4 v3, 0x0

    if-nez v2, :cond_19

    .line 530
    const-string p0, "HostapdHalAidlImp"

    const-string v0, "Service hostapd wasn\'t found."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    monitor-exit v1

    return v3

    :catchall_17
    move-exception p0

    goto :goto_7e

    .line 533
    :cond_19
    const-string v2, "HostapdHalAidlImp"

    const-string v4, "Obtained IHostApd binder."

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    const-string v2, "HostapdHalAidlImp"

    const-string v4, "Local Version: 3"

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_17

    .line 537
    :try_start_27
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;->getInterfaceVersion()I

    move-result v2

    iput v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mServiceVersion:I

    .line 538
    const-string v2, "HostapdHalAidlImp"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mServiceVersion:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 539
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHalAidlImp;->getServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v0
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_46} :catch_76
    .catchall {:try_start_27 .. :try_end_46} :catchall_17

    if-nez v0, :cond_4a

    .line 540
    :try_start_48
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_17

    return v3

    :cond_4a
    const/4 v2, 0x0

    .line 541
    :try_start_4b
    iput-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    .line 542
    new-instance v4, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;

    invoke-direct {v4, p0, v0}, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdDeathRecipient;-><init>(Lcom/android/server/wifi/HostapdHalAidlImp;Landroid/os/IBinder;)V

    invoke-interface {v0, v4, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 543
    invoke-direct {p0}, Lcom/android/server/wifi/HostapdHalAidlImp;->setDebugParams()Z

    move-result v0
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_4b .. :try_end_59} :catch_76
    .catchall {:try_start_4b .. :try_end_59} :catchall_17

    if-nez v0, :cond_5d

    :try_start_5b
    monitor-exit v1

    return v3

    .line 548
    :cond_5d
    new-instance v0, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;

    invoke-direct {v0, p0, v2}, Lcom/android/server/wifi/HostapdHalAidlImp$HostapdCallback;-><init>(Lcom/android/server/wifi/HostapdHalAidlImp;Lcom/android/server/wifi/HostapdHalAidlImp-IA;)V

    invoke-direct {p0, v0}, Lcom/android/server/wifi/HostapdHalAidlImp;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;)Z

    move-result v0

    if-nez v0, :cond_73

    .line 549
    const-string v0, "HostapdHalAidlImp"

    const-string v4, "Failed to register callback, stopping hostapd AIDL startup"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    iput-object v2, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    .line 551
    monitor-exit v1

    return v3

    :cond_73
    const/4 p0, 0x1

    .line 553
    monitor-exit v1

    return p0

    :catch_76
    move-exception v0

    .line 545
    const-string v2, "startDaemon"

    invoke-direct {p0, v0, v2}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 546
    monitor-exit v1

    return v3

    .line 554
    :goto_7e
    monitor-exit v1
    :try_end_7f
    .catchall {:try_start_5b .. :try_end_7f} :catchall_17

    throw p0
.end method

.method public terminate()V
    .registers 4

    .line 562
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 564
    :try_start_3
    const-string v1, "terminate"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHalAidlImp;->checkHostapdAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    .line 565
    monitor-exit v0

    return-void

    :catchall_d
    move-exception p0

    goto :goto_4f

    .line 567
    :cond_f
    const-string v1, "HostapdHalAidlImp"

    const-string v2, "Terminate HostApd Service."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_d

    .line 569
    :try_start_16
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    .line 570
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mIHostapd:Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapd;->terminate()V
    :try_end_23
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_23} :catch_24
    .catchall {:try_start_16 .. :try_end_23} :catchall_d

    goto :goto_2a

    :catch_24
    move-exception v1

    .line 572
    :try_start_25
    const-string v2, "terminate"

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/HostapdHalAidlImp;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 574
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_d

    .line 578
    :try_start_2b
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalAidlImp;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x32

    invoke-virtual {p0, v1, v2, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    if-nez p0, :cond_3f

    .line 579
    const-string p0, "HostapdHalAidlImp"

    const-string v0, "Timed out waiting for confirmation of hostapd death"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4e

    .line 581
    :cond_3f
    const-string p0, "HostapdHalAidlImp"

    const-string v0, "Got service death confirmation"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_46
    .catch Ljava/lang/InterruptedException; {:try_start_2b .. :try_end_46} :catch_47

    goto :goto_4e

    .line 584
    :catch_47
    const-string p0, "HostapdHalAidlImp"

    const-string v0, "Failed to wait for hostapd death"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4e
    return-void

    .line 574
    :goto_4f
    :try_start_4f
    monitor-exit v0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_d

    throw p0
.end method
