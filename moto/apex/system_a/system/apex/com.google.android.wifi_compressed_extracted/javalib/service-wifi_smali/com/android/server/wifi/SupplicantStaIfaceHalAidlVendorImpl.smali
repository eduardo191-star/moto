.class public Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;
.super Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;
.source "SupplicantStaIfaceHalAidlVendorImpl.java"


# static fields
.field private static final HAL_INSTANCE_NAME:Ljava/lang/String;


# instance fields
.field private mServiceDeclared:Z

.field private mSupplicantDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;


# direct methods
.method static bridge synthetic -$$Nest$msupplicantServiceDiedHandler(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->supplicantServiceDiedHandler()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->HAL_INSTANCE_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Landroid/os/Handler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/WifiInjector;)V
    .registers 19

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    .line 47
    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;-><init>(Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Landroid/os/Handler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/WifiInjector;Z)V

    const/4 p1, 0x0

    .line 42
    iput-boolean p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->mServiceDeclared:Z

    .line 49
    new-instance p1, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->mSupplicantDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;

    return-void
.end method

.method private getServiceVersion()V
    .registers 6

    .line 181
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 182
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-nez v1, :cond_b

    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_2e

    .line 183
    :cond_b
    iget v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mServiceVersion:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_2c

    .line 184
    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;->getInterfaceVersion()I

    move-result v1

    .line 185
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v2}, Lcom/android/server/wifi/WifiInjector;->getSettingsConfigStore()Lcom/android/server/wifi/WifiSettingsConfigStore;

    move-result-object v2

    sget-object v3, Lcom/android/server/wifi/WifiSettingsConfigStore;->SUPPLICANT_HAL_AIDL_SERVICE_VERSION:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    .line 187
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 185
    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/WifiSettingsConfigStore;->put(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Object;)V

    .line 188
    iput v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mServiceVersion:I

    .line 189
    const-string p0, "SupplicantStaIfaceHalAidlVendorImpl"

    const-string v1, "Remote service version was cached"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    :cond_2c
    monitor-exit v0

    return-void

    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_9

    throw p0
.end method

.method public static serviceDeclared()Z
    .registers 1

    .line 117
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 120
    :cond_8
    sget-object v0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->HAL_INSTANCE_NAME:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/ServiceManager;->isDeclared(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private supplicantServiceDiedHandler()V
    .registers 2

    .line 91
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 92
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->clearState()V

    .line 93
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    if-eqz p0, :cond_10

    .line 94
    invoke-interface {p0}, Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;->onDeath()V

    goto :goto_10

    :catchall_e
    move-exception p0

    goto :goto_12

    .line 96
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
.method public dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 214
    const-string v0, "Dump of SupplicantStaIfaceHalAidlVendorImpl"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 215
    const-string v0, "Local Version: 4"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 216
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Service Version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mServiceVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 217
    invoke-super {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->dump(Ljava/io/PrintWriter;)V

    return-void
.end method

.method protected getCurrentServiceBinderMockable()Landroid/os/IBinder;
    .registers 2

    .line 54
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 55
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-nez p0, :cond_c

    const/4 p0, 0x0

    .line 56
    monitor-exit v0

    return-object p0

    :catchall_a
    move-exception p0

    goto :goto_12

    .line 58
    :cond_c
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 59
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_a

    throw p0
.end method

.method protected getSupplicantMockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;
    .registers 6

    .line 165
    const-string v0, "Unable to get ISupplicant service, "

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter p0

    const/4 v1, 0x0

    .line 167
    :try_start_6
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 168
    sget-object v2, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->HAL_INSTANCE_NAME:Ljava/lang/String;

    .line 169
    invoke-static {v2}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 168
    invoke-static {v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    move-result-object v0
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_16} :catch_1a
    .catchall {:try_start_6 .. :try_end_16} :catchall_18

    :try_start_16
    monitor-exit p0

    return-object v0

    :catchall_18
    move-exception v0

    goto :goto_31

    :catch_1a
    move-exception v2

    goto :goto_1e

    .line 171
    :cond_1c
    monitor-exit p0

    return-object v1

    .line 174
    :goto_1e
    const-string v3, "SupplicantStaIfaceHalAidlVendorImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    monitor-exit p0

    return-object v1

    .line 177
    :goto_31
    monitor-exit p0
    :try_end_32
    .catchall {:try_start_16 .. :try_end_32} :catchall_18

    throw v0
.end method

.method public initialize()Z
    .registers 4

    .line 101
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 102
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    if-eqz v1, :cond_13

    .line 103
    const-string p0, "SupplicantStaIfaceHalAidlVendorImpl"

    const-string v1, "Service is already initialized, skipping initialize method"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    .line 104
    monitor-exit v0

    return p0

    :catchall_11
    move-exception p0

    goto :goto_2b

    .line 106
    :cond_13
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_1e

    .line 107
    const-string v1, "SupplicantStaIfaceHalAidlVendorImpl"

    const-string v2, "Checking for ISupplicant service."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    :cond_1e
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 110
    invoke-static {}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->serviceDeclared()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->mServiceDeclared:Z

    .line 111
    monitor-exit v0

    return v1

    .line 112
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_11

    throw p0
.end method

.method public isInitializationComplete()Z
    .registers 2

    .line 203
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 204
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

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

    .line 205
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public isInitializationStarted()Z
    .registers 2

    .line 196
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 197
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->mServiceDeclared:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 198
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public startDaemon()Z
    .registers 7

    .line 125
    const-string v0, "Remote Version: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 127
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    const/4 v3, 0x1

    if-eqz v2, :cond_15

    .line 128
    const-string p0, "SupplicantStaIfaceHalAidlVendorImpl"

    const-string v0, "Service is already initialized, skipping startDaemon"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    monitor-exit v1

    return v3

    :catchall_13
    move-exception p0

    goto :goto_70

    .line 132
    :cond_15
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->clearState()V

    .line 133
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->getSupplicantMockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicant;

    const/4 v4, 0x0

    if-nez v2, :cond_2a

    .line 135
    const-string p0, "SupplicantStaIfaceHalAidlVendorImpl"

    const-string v0, "Unable to obtain ISupplicant binder."

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    monitor-exit v1

    return v4

    .line 138
    :cond_2a
    const-string v2, "SupplicantStaIfaceHalAidlVendorImpl"

    const-string v5, "Obtained ISupplicant binder."

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    const-string v2, "SupplicantStaIfaceHalAidlVendorImpl"

    const-string v5, "Local Version: 4"

    invoke-static {v2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catchall {:try_start_5 .. :try_end_38} :catchall_13

    .line 142
    :try_start_38
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->getServiceVersion()V

    .line 143
    const-string v2, "SupplicantStaIfaceHalAidlVendorImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mServiceVersion:I

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->getCurrentServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v0
    :try_end_52
    .catch Landroid/os/RemoteException; {:try_start_38 .. :try_end_52} :catch_68
    .catchall {:try_start_38 .. :try_end_52} :catchall_13

    if-nez v0, :cond_56

    .line 146
    :try_start_54
    monitor-exit v1
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_13

    return v4

    :cond_56
    const/4 v2, 0x0

    .line 148
    :try_start_57
    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    .line 149
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl;->mSupplicantDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlVendorImpl$SupplicantDeathRecipient;

    invoke-interface {v0, v2, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 150
    iget-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->mVerboseHalLoggingEnabled:Z

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->setLogLevel(Z)Z

    .line 151
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->registerNonStandardCertCallback()V
    :try_end_66
    .catch Landroid/os/RemoteException; {:try_start_57 .. :try_end_66} :catch_68
    .catchall {:try_start_57 .. :try_end_66} :catchall_13

    .line 152
    :try_start_66
    monitor-exit v1

    return v3

    :catch_68
    move-exception v0

    .line 154
    const-string v2, "startDaemon"

    invoke-virtual {p0, v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 155
    monitor-exit v1

    return v4

    .line 157
    :goto_70
    monitor-exit v1
    :try_end_71
    .catchall {:try_start_66 .. :try_end_71} :catchall_13

    throw p0
.end method
