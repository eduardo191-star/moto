.class public Lcom/android/server/wifi/HostapdHal;
.super Ljava/lang/Object;
.source "HostapdHal.java"


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mEventHandler:Landroid/os/Handler;

.field private mIHostapd:Lcom/android/server/wifi/IHostapdHal;

.field private final mLock:Ljava/lang/Object;

.field private mVerboseHalLoggingEnabled:Z

.field private mVerboseLoggingEnabled:Z


# direct methods
.method public constructor <init>(Landroid/net/wifi/WifiContext;Landroid/os/Handler;)V
    .registers 4

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lcom/android/server/wifi/HostapdHal;->mVerboseLoggingEnabled:Z

    .line 45
    iput-boolean v0, p0, Lcom/android/server/wifi/HostapdHal;->mVerboseHalLoggingEnabled:Z

    .line 53
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHal;->mContext:Landroid/net/wifi/WifiContext;

    .line 54
    iput-object p2, p0, Lcom/android/server/wifi/HostapdHal;->mEventHandler:Landroid/os/Handler;

    return-void
.end method

.method private handleNullIHostapd(Ljava/lang/String;)Z
    .registers 3

    .line 313
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Cannot call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mIHostapd is null."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "HostapdHal"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public addAccessPoint(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;ZZLjava/util/List;Ljava/lang/Runnable;)Z
    .registers 10

    .line 167
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 168
    :try_start_3
    const-string v0, "addAccessPoint"

    move-object v2, p0

    .line 169
    iget-object p0, v2, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez p0, :cond_13

    .line 170
    invoke-direct {v2, v0}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v1

    return p0

    :catchall_10
    move-exception v0

    move-object p0, v0

    goto :goto_19

    .line 172
    :cond_13
    invoke-interface/range {p0 .. p6}, Lcom/android/server/wifi/IHostapdHal;->addAccessPoint(Ljava/lang/String;Landroid/net/wifi/SoftApConfiguration;ZZLjava/util/List;Ljava/lang/Runnable;)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 174
    :goto_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_10

    throw p0
.end method

.method protected createIHostapdHalMockable()Lcom/android/server/wifi/IHostapdHal;
    .registers 4

    .line 105
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 107
    :try_start_3
    invoke-static {}, Lcom/android/server/wifi/HostapdHalAidlImp;->serviceDeclared()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 108
    const-string v1, "HostapdHal"

    const-string v2, "Initializing hostapd using AIDL implementation."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    new-instance v1, Lcom/android/server/wifi/HostapdHalAidlImp;

    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mContext:Landroid/net/wifi/WifiContext;

    iget-object p0, p0, Lcom/android/server/wifi/HostapdHal;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, v2, p0}, Lcom/android/server/wifi/HostapdHalAidlImp;-><init>(Landroid/net/wifi/WifiContext;Landroid/os/Handler;)V

    monitor-exit v0

    return-object v1

    :catchall_1b
    move-exception p0

    goto :goto_3f

    .line 111
    :cond_1d
    invoke-static {}, Lcom/android/server/wifi/HostapdHalHidlImp;->serviceDeclared()Z

    move-result v1

    if-eqz v1, :cond_35

    .line 112
    const-string v1, "HostapdHal"

    const-string v2, "Initializing hostapd using HIDL implementation."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    new-instance v1, Lcom/android/server/wifi/HostapdHalHidlImp;

    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mContext:Landroid/net/wifi/WifiContext;

    iget-object p0, p0, Lcom/android/server/wifi/HostapdHal;->mEventHandler:Landroid/os/Handler;

    invoke-direct {v1, v2, p0}, Lcom/android/server/wifi/HostapdHalHidlImp;-><init>(Landroid/net/wifi/WifiContext;Landroid/os/Handler;)V

    monitor-exit v0

    return-object v1

    .line 115
    :cond_35
    const-string p0, "HostapdHal"

    const-string v1, "No HIDL or AIDL service available for hostapd."

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 116
    monitor-exit v0

    return-object p0

    .line 117
    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_1b

    throw p0
.end method

.method public deregisterDeathHandler()Z
    .registers 4

    .line 231
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 232
    :try_start_3
    const-string v1, "deregisterDeathHandler"

    .line 233
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v2, :cond_11

    .line 234
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 236
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/IHostapdHal;->deregisterDeathHandler()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 237
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method protected dump(Ljava/io/PrintWriter;)V
    .registers 8

    .line 318
    const-string v0, "Implementation: "

    const-string v1, "Initialized: "

    const-string v2, "HIDL service declared: "

    const-string v3, "AIDL service declared: "

    iget-object v4, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 319
    :try_start_b
    const-string v5, "Dump of HostapdHal"

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 320
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/android/server/wifi/HostapdHalAidlImp;->serviceDeclared()Z

    move-result v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 321
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/android/server/wifi/HostapdHalHidlImp;->serviceDeclared()Z

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 322
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-eqz v2, :cond_3c

    const/4 v2, 0x1

    goto :goto_3d

    :cond_3c
    const/4 v2, 0x0

    .line 323
    :goto_3d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    if-eqz v2, :cond_67

    .line 325
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 326
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/IHostapdHal;->dump(Ljava/io/PrintWriter;)V

    goto :goto_67

    :catchall_65
    move-exception p0

    goto :goto_69

    .line 328
    :cond_67
    :goto_67
    monitor-exit v4

    return-void

    :goto_69
    monitor-exit v4
    :try_end_6a
    .catchall {:try_start_b .. :try_end_6a} :catchall_65

    throw p0
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 4

    .line 61
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 62
    :try_start_3
    iput-boolean p1, p0, Lcom/android/server/wifi/HostapdHal;->mVerboseLoggingEnabled:Z

    .line 63
    iput-boolean p2, p0, Lcom/android/server/wifi/HostapdHal;->mVerboseHalLoggingEnabled:Z

    .line 64
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-eqz p0, :cond_11

    .line 65
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/IHostapdHal;->enableVerboseLogging(ZZ)V

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_13

    .line 67
    :cond_11
    :goto_11
    monitor-exit v0

    return-void

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_f

    throw p0
.end method

.method public forceClientDisconnect(Ljava/lang/String;Landroid/net/MacAddress;I)Z
    .registers 7

    .line 203
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 204
    :try_start_3
    const-string v1, "forceClientDisconnect"

    .line 205
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v2, :cond_11

    .line 206
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 208
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/IHostapdHal;->forceClientDisconnect(Ljava/lang/String;Landroid/net/MacAddress;I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 209
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public initialize()Z
    .registers 6

    .line 77
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 78
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/HostapdHal;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_11

    .line 79
    const-string v1, "HostapdHal"

    const-string v2, "Initializing Hostapd Service."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_4e

    .line 81
    :cond_11
    :goto_11
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    .line 82
    const-string p0, "HostapdHal"

    const-string v1, "Hostapd HAL has already been initialized."

    invoke-static {p0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    monitor-exit v0

    return v2

    .line 85
    :cond_1f
    invoke-virtual {p0}, Lcom/android/server/wifi/HostapdHal;->createIHostapdHalMockable()Lcom/android/server/wifi/IHostapdHal;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v1, :cond_30

    .line 87
    const-string p0, "HostapdHal"

    const-string v1, "Failed to get Hostapd HAL instance"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    monitor-exit v0

    return v2

    .line 90
    :cond_30
    iget-boolean v3, p0, Lcom/android/server/wifi/HostapdHal;->mVerboseLoggingEnabled:Z

    iget-boolean v4, p0, Lcom/android/server/wifi/HostapdHal;->mVerboseHalLoggingEnabled:Z

    invoke-interface {v1, v3, v4}, Lcom/android/server/wifi/IHostapdHal;->enableVerboseLogging(ZZ)V

    .line 91
    iget-object v1, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    invoke-interface {v1}, Lcom/android/server/wifi/IHostapdHal;->initialize()Z

    move-result v1

    if-nez v1, :cond_4b

    .line 92
    const-string v1, "HostapdHal"

    const-string v3, "Fail to init hostapd, Stopping hostapd startup"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 93
    iput-object v1, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    .line 94
    monitor-exit v0

    return v2

    :cond_4b
    const/4 p0, 0x1

    .line 96
    monitor-exit v0

    return p0

    .line 97
    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_f

    throw p0
.end method

.method public isApInfoCallbackSupported()Z
    .registers 4

    .line 124
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 125
    :try_start_3
    const-string v1, "isApInfoCallbackSupported"

    .line 126
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v2, :cond_11

    .line 127
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 129
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/IHostapdHal;->isApInfoCallbackSupported()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 130
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public isInitializationComplete()Z
    .registers 4

    .line 257
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 258
    :try_start_3
    const-string v1, "isInitializationComplete"

    .line 259
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v2, :cond_11

    .line 260
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 262
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/IHostapdHal;->isInitializationComplete()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 263
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public isInitializationStarted()Z
    .registers 4

    .line 244
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 245
    :try_start_3
    const-string v1, "isInitializationStarted"

    .line 246
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v2, :cond_11

    .line 247
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 249
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/IHostapdHal;->isInitializationStarted()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 250
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public registerApCallback(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$SoftApHalCallback;)Z
    .registers 6

    .line 145
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 146
    :try_start_3
    const-string v1, "registerApCallback"

    .line 147
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v2, :cond_11

    .line 148
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 150
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/IHostapdHal;->registerApCallback(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$SoftApHalCallback;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 151
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public registerDeathHandler(Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;)Z
    .registers 5

    .line 217
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 218
    :try_start_3
    const-string v1, "registerDeathHandler"

    .line 219
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v2, :cond_11

    .line 220
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 222
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/IHostapdHal;->registerDeathHandler(Lcom/android/server/wifi/WifiNative$HostapdDeathEventHandler;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 223
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public removeAccessPoint(Ljava/lang/String;)Z
    .registers 5

    .line 184
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 185
    :try_start_3
    const-string v1, "removeAccessPoint"

    .line 186
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v2, :cond_11

    .line 187
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 189
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/IHostapdHal;->removeAccessPoint(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 190
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public removeLinkFromMultipleLinkBridgedApIface(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 301
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 302
    :try_start_3
    const-string v1, "removeLinkFromMultipleLinkBridgedApIface"

    .line 303
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v2, :cond_10

    .line 304
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    .line 305
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 307
    :cond_10
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/IHostapdHal;->removeLinkFromMultipleLinkBridgedApIface(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method

.method public startDaemon()Z
    .registers 4

    .line 272
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 273
    :try_start_3
    const-string v1, "startDaemon"

    .line 274
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v2, :cond_11

    .line 275
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 277
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/IHostapdHal;->startDaemon()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 278
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public terminate()V
    .registers 4

    .line 285
    iget-object v0, p0, Lcom/android/server/wifi/HostapdHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 286
    :try_start_3
    const-string v1, "terminate"

    .line 287
    iget-object v2, p0, Lcom/android/server/wifi/HostapdHal;->mIHostapd:Lcom/android/server/wifi/IHostapdHal;

    if-nez v2, :cond_10

    .line 288
    invoke-direct {p0, v1}, Lcom/android/server/wifi/HostapdHal;->handleNullIHostapd(Ljava/lang/String;)Z

    .line 289
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 291
    :cond_10
    invoke-interface {v2}, Lcom/android/server/wifi/IHostapdHal;->terminate()V

    .line 292
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method
