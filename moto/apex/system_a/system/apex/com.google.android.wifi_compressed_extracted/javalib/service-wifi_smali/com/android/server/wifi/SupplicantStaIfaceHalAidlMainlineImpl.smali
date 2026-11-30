.class public Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;
.super Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;
.source "SupplicantStaIfaceHalAidlMainlineImpl.java"


# instance fields
.field private mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

.field private final mIsServiceAvailable:Z

.field private mSupplicantDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;


# direct methods
.method static bridge synthetic -$$Nest$msupplicantServiceDiedHandler(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->supplicantServiceDiedHandler()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Landroid/os/Handler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/WifiInjector;)V
    .registers 19

    const/4 v9, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    .line 53
    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Landroid/os/Handler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/WifiInjector;Z)V

    .line 55
    new-instance p2, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;

    const/4 p3, 0x0

    invoke-direct {p2, p0, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl-IA;)V

    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mSupplicantDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;

    .line 56
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->isServiceAvailableMockable(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIsServiceAvailable:Z

    return-void
.end method

.method private getStableAidlServiceVersion()V
    .registers 5

    .line 215
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 216
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-nez v1, :cond_b

    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_30

    .line 217
    :cond_b
    iget v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mServiceVersion:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_2e

    .line 218
    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->getInterfaceVersion()I

    move-result v1

    iput v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mServiceVersion:I

    .line 219
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v1

    sget-object v2, Lcom/android/server/wifi/WifiSettingsConfigStore;->SUPPLICANT_HAL_AIDL_SERVICE_VERSION:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    iget p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mServiceVersion:I

    .line 221
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 219
    invoke-virtual {v1, v2, p0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 222
    const-string p0, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string v1, "Remote service version was cached"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    :cond_2e
    monitor-exit v0

    return-void

    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_9

    throw p0
.end method

.method public static isServiceAvailable(Landroid/content/Context;)Z
    .registers 2

    .line 147
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f020038

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    .line 150
    invoke-static {}, Landroid/net/wifi/util/BuildProperties;->getInstance()Landroid/net/wifi/util/BuildProperties;

    if-eqz p0, :cond_13

    .line 152
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method private supplicantServiceDiedHandler()V
    .registers 2

    .line 106
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 107
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->clearState()V

    .line 108
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    if-eqz p0, :cond_10

    .line 109
    invoke-interface {p0}, Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;->onDeath()V

    goto :goto_10

    :catchall_e
    move-exception p0

    goto :goto_12

    .line 111
    :cond_10
    :goto_10
    monitor-exit v0

    return-void

    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_e

    throw p0
.end method


# virtual methods
.method protected clearState()V
    .registers 3

    .line 116
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 117
    :try_start_3
    invoke-super {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->clearState()V

    const/4 v1, 0x0

    .line 118
    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    .line 119
    monitor-exit v0

    return-void

    :catchall_b
    move-exception p0

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 281
    const-string v0, "Dump of SupplicantStaIfaceHalAidlMainlineImpl"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 282
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mIMainlineSupplicant: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    if-eqz v1, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 283
    invoke-super {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->dump(Ljava/io/PrintWriter;)V

    return-void
.end method

.method protected getCurrentServiceBinderMockable()Landroid/os/IBinder;
    .registers 2

    .line 61
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 62
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    .line 63
    monitor-exit v0

    return-object p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 65
    :cond_c
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 66
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method protected getNewServiceBinderMockable()Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;
    .registers 1

    .line 71
    const-string p0, "wifi_mainline_supplicant"

    .line 72
    invoke-static {p0}, Lcom/android/server/wifi/mainline_supplicant/ServiceManagerWrapper;->waitForService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p0

    .line 71
    invoke-static {p0}, Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant$Stub;->asInterface(Landroid/os/IBinder;)Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    move-result-object p0

    return-object p0
.end method

.method public initialize()Z
    .registers 4

    .line 124
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 125
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->isInitializationComplete()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 126
    const-string p0, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string v1, "Service is already initialized, skipping initialize method"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    .line 127
    monitor-exit v0

    return p0

    :catchall_13
    move-exception p0

    goto :goto_29

    .line 129
    :cond_15
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_20

    .line 130
    const-string v1, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string v2, "Checking for IMainlineSupplicant service."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :cond_20
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 133
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIsServiceAvailable:Z

    monitor-exit v0

    return p0

    .line 134
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_13

    throw p0
.end method

.method public isInitializationComplete()Z
    .registers 3

    .line 236
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 237
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    if-eqz v1, :cond_f

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-eqz p0, :cond_f

    const/4 p0, 0x1

    goto :goto_10

    :catchall_d
    move-exception p0

    goto :goto_12

    :cond_f
    const/4 p0, 0x0

    :goto_10
    monitor-exit v0

    return p0

    .line 238
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_d

    throw p0
.end method

.method public isInitializationStarted()Z
    .registers 2

    .line 229
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 230
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIsServiceAvailable:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 231
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method protected isServiceAvailableMockable(Landroid/content/Context;)Z
    .registers 2

    .line 139
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->isServiceAvailable(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method protected setCurrentUserIdentity(I)Z
    .registers 6

    .line 243
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 244
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    const/4 v2, 0x0

    if-nez v1, :cond_13

    .line 245
    const-string p0, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string p1, "mIMainlineSupplicant is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    monitor-exit v0

    return v2

    :catchall_11
    move-exception p0

    goto :goto_4d

    :cond_13
    const/4 v1, 0x5

    .line 250
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isServiceVersionAtLeast(I)Z

    move-result v1
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_11

    const/4 v3, 0x1

    if-eqz v1, :cond_34

    .line 252
    :try_start_1b
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->setCurrentUserIdentity(I)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_20} :catch_24
    .catch Landroid/os/ServiceSpecificException; {:try_start_1b .. :try_end_20} :catch_22
    .catchall {:try_start_1b .. :try_end_20} :catchall_11

    .line 253
    :try_start_20
    monitor-exit v0

    return v3

    :catch_22
    move-exception p1

    goto :goto_26

    :catch_24
    move-exception p1

    goto :goto_2d

    .line 258
    :goto_26
    const-string v1, "setCurrentUserIdentity"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 259
    monitor-exit v0

    return v2

    .line 255
    :goto_2d
    const-string v1, "setCurrentUserIdentity"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 256
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_11

    return v2

    .line 263
    :cond_34
    :try_start_34
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    invoke-interface {v1, p1}, Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;->setCurrentUserIdentity(I)V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_34 .. :try_end_39} :catch_3d
    .catch Landroid/os/ServiceSpecificException; {:try_start_34 .. :try_end_39} :catch_3b
    .catchall {:try_start_34 .. :try_end_39} :catchall_11

    .line 264
    :try_start_39
    monitor-exit v0

    return v3

    :catch_3b
    move-exception p1

    goto :goto_3f

    :catch_3d
    move-exception p1

    goto :goto_46

    .line 269
    :goto_3f
    const-string v1, "setCurrentUserIdentity"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 270
    monitor-exit v0

    return v2

    .line 266
    :goto_46
    const-string v1, "setCurrentUserIdentity"

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 267
    monitor-exit v0

    return v2

    .line 272
    :goto_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_39 .. :try_end_4e} :catchall_11

    throw p0
.end method

.method public startDaemon()Z
    .registers 7

    .line 168
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 170
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIsServiceAvailable:Z

    const/4 v2, 0x0

    if-nez v1, :cond_13

    .line 171
    const-string p0, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string v1, "Service cannot be accessed."

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    monitor-exit v0

    return v2

    :catchall_11
    move-exception p0

    goto :goto_85

    .line 174
    :cond_13
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->isInitializationComplete()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_23

    .line 175
    const-string p0, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string v1, "Service is already initialized, skipping startDaemon"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 176
    monitor-exit v0

    return v3

    .line 179
    :cond_23
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->clearState()V

    .line 180
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->getNewServiceBinderMockable()Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    if-nez v1, :cond_37

    .line 182
    const-string p0, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string v1, "Unable to retrieve binder from the ServiceManager"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_3 .. :try_end_36} :catchall_11

    return v2

    .line 187
    :cond_37
    :try_start_37
    invoke-interface {v1}, Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;->getVendorSupplicant()Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    const/4 v4, 0x0

    if-nez v1, :cond_4f

    .line 189
    const-string v1, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string v3, "Unable to obtain ISupplicant binder."

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    iput-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;
    :try_end_49
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_49} :catch_4d
    .catch Landroid/os/ServiceSpecificException; {:try_start_37 .. :try_end_49} :catch_4b
    .catchall {:try_start_37 .. :try_end_49} :catchall_11

    .line 191
    :try_start_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_11

    return v2

    :catch_4b
    move-exception v1

    goto :goto_77

    :catch_4d
    move-exception v1

    goto :goto_7e

    .line 193
    :cond_4f
    :try_start_4f
    const-string v1, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string v5, "Obtained ISupplicant binder."

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->getStableAidlServiceVersion()V

    .line 196
    iput-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    .line 197
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mIMainlineSupplicant:Landroid/system/wifi/mainline_supplicant/IMainlineSupplicant;

    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->mSupplicantDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl$SupplicantDeathRecipient;

    .line 198
    invoke-interface {v1, v4, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 199
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseHalLoggingEnabled:Z

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->setLogLevel(Z)Z

    .line 200
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->registerNonStandardCertCallback()V
    :try_end_6e
    .catch Landroid/os/RemoteException; {:try_start_4f .. :try_end_6e} :catch_4d
    .catch Landroid/os/ServiceSpecificException; {:try_start_4f .. :try_end_6e} :catch_4b
    .catchall {:try_start_4f .. :try_end_6e} :catchall_11

    .line 209
    :try_start_6e
    const-string p0, "SupplicantStaIfaceHalAidlMainlineImpl"

    const-string v1, "Service was started successfully"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    monitor-exit v0

    return v3

    .line 205
    :goto_77
    const-string v3, "startDaemon"

    invoke-virtual {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 206
    monitor-exit v0

    return v2

    .line 202
    :goto_7e
    const-string v3, "startDaemon"

    invoke-virtual {p0, v1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 203
    monitor-exit v0

    return v2

    .line 211
    :goto_85
    monitor-exit v0
    :try_end_86
    .catchall {:try_start_6e .. :try_end_86} :catchall_11

    throw p0
.end method
