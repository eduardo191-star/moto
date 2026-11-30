.class public Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;
.super Ljava/lang/Object;
.source "SupplicantP2pIfaceHal.java"


# static fields
.field private static sHalVerboseLoggingEnabled:Z = true

.field private static sVerboseLoggingEnabled:Z = true


# instance fields
.field private final mContext:Landroid/net/wifi/WifiContext;

.field private final mLock:Ljava/lang/Object;

.field private final mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

.field private mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pMonitor;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/WifiInjector;)V
    .registers 5

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    .line 61
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    .line 62
    iput-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 63
    iput-object p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 64
    invoke-virtual {p3}, Lcom/android/server/wifi/WifiInjector;->getContext()Landroid/net/wifi/WifiContext;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mContext:Landroid/net/wifi/WifiContext;

    .line 65
    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->createP2pIfaceHalMockable()Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez p1, :cond_25

    .line 67
    const-string p0, "SupplicantP2pIfaceHal"

    const-string p1, "Failed to get internal ISupplicantP2pIfaceHal instance."

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    :cond_25
    return-void
.end method

.method public static enableVerboseLogging(ZZ)V
    .registers 2

    .line 75
    sput-boolean p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->sVerboseLoggingEnabled:Z

    .line 76
    sput-boolean p1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->sHalVerboseLoggingEnabled:Z

    .line 77
    invoke-static {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->enableVerboseLogging(ZZ)V

    .line 78
    invoke-static {p0, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->enableVerboseLogging(ZZ)V

    return-void
.end method

.method private handleNullHal(Ljava/lang/String;)Z
    .registers 3

    .line 1154
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Cannot call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because HAL object is null."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceHal"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public authorizeConnectRequestOnGroupOwner(Landroid/net/wifi/p2p/WifiP2pConfig;Ljava/lang/String;)Z
    .registers 6

    .line 1305
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1306
    :try_start_3
    const-string v1, "connect"

    .line 1307
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1308
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 1309
    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1311
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->authorizeConnectRequestOnGroupOwner(Landroid/net/wifi/p2p/WifiP2pConfig;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1313
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public cancelConnect()Z
    .registers 4

    .line 413
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 414
    :try_start_3
    const-string v1, "cancelConnect"

    .line 415
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 416
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 418
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->cancelConnect()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 419
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public cancelServiceDiscovery(Ljava/lang/String;)Z
    .registers 5

    .line 757
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 758
    :try_start_3
    const-string v1, "cancelServiceDiscovery"

    .line 759
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 760
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 762
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->cancelServiceDiscovery(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 763
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public configureEapolIpAddressAllocationParams(IIII)Z
    .registers 8

    .line 1173
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1174
    :try_start_3
    const-string v1, "configureEapolIpAddressAllocationParams"

    .line 1175
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1176
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1178
    :cond_11
    invoke-interface {v2, p1, p2, p3, p4}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->configureEapolIpAddressAllocationParams(IIII)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1180
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public configureExtListen(ZIILandroid/net/wifi/p2p/WifiP2pExtListenParams;)Z
    .registers 8

    .line 648
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 649
    :try_start_3
    const-string v1, "configureExtListen"

    .line 650
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 651
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 653
    :cond_11
    invoke-interface {v2, p1, p2, p3, p4}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->configureExtListen(ZIILandroid/net/wifi/p2p/WifiP2pExtListenParams;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 655
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public connect(Landroid/net/wifi/p2p/WifiP2pConfig;Z)Ljava/lang/String;
    .registers 6

    .line 391
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 392
    :try_start_3
    const-string v1, "connect"

    .line 393
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 394
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 395
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 397
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->connect(Landroid/net/wifi/p2p/WifiP2pConfig;Z)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 398
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method protected createP2pIfaceHalMockable()Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;
    .registers 4

    .line 128
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 130
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mContext:Landroid/net/wifi/WifiContext;

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlMainlineImpl;->isServiceAvailable(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 131
    const-string v1, "SupplicantP2pIfaceHal"

    const-string v2, "Initializing SupplicantP2pIfaceHal using Mainline AIDL implementation"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    new-instance v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-direct {v1, v2, p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlMainlineImpl;-><init>(Lcom/android/server/wifi/p2p/WifiP2pMonitor;Lcom/android/server/wifi/WifiInjector;)V

    monitor-exit v0

    return-object v1

    :catchall_1d
    move-exception p0

    goto :goto_57

    .line 134
    :cond_1f
    invoke-static {}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->serviceDeclared()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 136
    const-string v1, "SupplicantP2pIfaceHal"

    const-string v2, "Initializing SupplicantP2pIfaceHal using Vendor AIDL implementation."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    new-instance v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlVendorImpl;

    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-direct {v1, v2, p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlVendorImpl;-><init>(Lcom/android/server/wifi/p2p/WifiP2pMonitor;Lcom/android/server/wifi/WifiInjector;)V

    monitor-exit v0

    return-object v1

    .line 139
    :cond_37
    invoke-static {}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;->serviceDeclared()Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 141
    const-string v1, "SupplicantP2pIfaceHal"

    const-string v2, "Initializing SupplicantP2pIfaceHal using HIDL implementation."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    new-instance v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;-><init>(Lcom/android/server/wifi/p2p/WifiP2pMonitor;)V

    monitor-exit v0

    return-object v1

    .line 144
    :cond_4d
    const-string p0, "SupplicantP2pIfaceHal"

    const-string v1, "No HIDL or AIDL service available for SupplicantP2pIfaceHal."

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 145
    monitor-exit v0

    return-object p0

    .line 146
    :goto_57
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_3 .. :try_end_58} :catchall_1d

    throw p0
.end method

.method public deregisterDeathHandler()Z
    .registers 4

    .line 1349
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1350
    :try_start_3
    const-string v1, "deregisterDeathHandler"

    .line 1351
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1352
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1354
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->deregisterDeathHandler()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1355
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public enableWfd(Z)Z
    .registers 5

    .line 859
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 860
    :try_start_3
    const-string v1, "enableWfd"

    .line 861
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 862
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 864
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->enableWfd(Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 865
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public find(I)Z
    .registers 5

    .line 218
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 219
    :try_start_3
    const-string v1, "find"

    .line 220
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 221
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 223
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->find(I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 224
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public find(III)Z
    .registers 7

    .line 249
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 250
    :try_start_3
    const-string v1, "find"

    .line 251
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 252
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 254
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->find(III)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 255
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public findWithParams(Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;I)Z
    .registers 6

    .line 264
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 265
    :try_start_3
    const-string v1, "findWithParams"

    .line 266
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 267
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 269
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->findWithParams(Landroid/net/wifi/p2p/WifiP2pDiscoveryConfig;I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 270
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public flush()Z
    .registers 4

    .line 294
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 295
    :try_start_3
    const-string v1, "flush"

    .line 296
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 297
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 299
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->flush()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 300
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getClientList(I)Ljava/lang/String;
    .registers 5

    .line 1051
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1052
    :try_start_3
    const-string v1, "getClientList"

    .line 1053
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1054
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 1055
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1057
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->getClientList(I)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1058
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getDeviceAddress()Ljava/lang/String;
    .registers 4

    .line 490
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 491
    :try_start_3
    const-string v1, "getDeviceAddress"

    .line 492
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 493
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 494
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 496
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->getDeviceAddress()Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 497
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getDirInfo()Landroid/net/wifi/p2p/WifiP2pDirInfo;
    .registers 4

    .line 1265
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1266
    :try_start_3
    const-string v1, "getDirInfo"

    .line 1267
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1268
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 1269
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1271
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->getDirInfo()Landroid/net/wifi/p2p/WifiP2pDirInfo;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1272
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getGroupCapability(Ljava/lang/String;)I
    .registers 5

    .line 630
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 631
    :try_start_3
    const-string v1, "getGroupCapability"

    .line 632
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 633
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, -0x1

    .line 634
    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 636
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->getGroupCapability(Ljava/lang/String;)I

    move-result p0

    monitor-exit v0

    return p0

    .line 637
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getNfcHandoverRequest()Ljava/lang/String;
    .registers 4

    .line 971
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 972
    :try_start_3
    const-string v1, "getNfcHandoverRequest"

    .line 973
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 974
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 975
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 977
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->getNfcHandoverRequest()Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 978
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getNfcHandoverSelect()Ljava/lang/String;
    .registers 4

    .line 987
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 988
    :try_start_3
    const-string v1, "getNfcHandoverSelect"

    .line 989
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 990
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 991
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 993
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->getNfcHandoverSelect()Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 994
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getSsid(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 508
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 509
    :try_start_3
    const-string v1, "getSsid"

    .line 510
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 511
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 512
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 514
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->getSsid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 515
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public getSupportedFeatures()J
    .registers 3

    .line 1149
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    instance-of v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;

    if-eqz v0, :cond_9

    const-wide/16 v0, 0x0

    return-wide v0

    .line 1150
    :cond_9
    check-cast p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalAidlBase;->getSupportedFeatures()J

    move-result-wide v0

    return-wide v0
.end method

.method public groupAdd(IZZ)Z
    .registers 7

    .line 550
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 551
    :try_start_3
    const-string v1, "groupAdd"

    .line 552
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 553
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 555
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->groupAdd(IZZ)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 556
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public groupAdd(Ljava/lang/String;Ljava/lang/String;IZILjava/lang/String;Z)Z
    .registers 11

    .line 592
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 593
    :try_start_3
    const-string v0, "groupAdd"

    move-object v2, p0

    .line 594
    iget-object p0, v2, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez p0, :cond_13

    .line 595
    invoke-direct {v2, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v1

    return p0

    :catchall_10
    move-exception v0

    move-object p0, v0

    goto :goto_19

    .line 597
    :cond_13
    invoke-interface/range {p0 .. p7}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->groupAdd(Ljava/lang/String;Ljava/lang/String;IZILjava/lang/String;Z)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 599
    :goto_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_10

    throw p0
.end method

.method public groupAdd(ZZ)Z
    .registers 5

    .line 569
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, -0x1

    .line 571
    :try_start_4
    invoke-virtual {p0, v1, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->groupAdd(IZZ)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    .line 572
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public groupRemove(Ljava/lang/String;)Z
    .registers 5

    .line 612
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 613
    :try_start_3
    const-string v1, "groupRemove"

    .line 614
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 615
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 617
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->groupRemove(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 618
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public initialize()Z
    .registers 4

    .line 105
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 106
    :try_start_3
    sget-boolean v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->sVerboseLoggingEnabled:Z

    if-eqz v1, :cond_11

    .line 107
    const-string v1, "SupplicantP2pIfaceHal"

    const-string v2, "Initializing SupplicantP2pIfaceHal."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_36

    .line 109
    :cond_11
    :goto_11
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    const/4 v2, 0x0

    if-nez v1, :cond_1f

    .line 110
    const-string p0, "SupplicantP2pIfaceHal"

    const-string v1, "Internal ISupplicantP2pIfaceHal instance does not exist."

    invoke-static {p0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    monitor-exit v0

    return v2

    .line 113
    :cond_1f
    invoke-interface {v1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->initialize()Z

    move-result v1

    if-nez v1, :cond_2e

    .line 114
    const-string p0, "SupplicantP2pIfaceHal"

    const-string v1, "Failed to init ISupplicantP2pIfaceHal, stopping startup."

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    monitor-exit v0

    return v2

    .line 117
    :cond_2e
    sget-boolean v1, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->sHalVerboseLoggingEnabled:Z

    invoke-virtual {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->setLogLevel(Z)Z

    const/4 p0, 0x1

    .line 118
    monitor-exit v0

    return p0

    .line 119
    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_f

    throw p0
.end method

.method public initiatorReportNfcHandover(Ljava/lang/String;)Z
    .registers 5

    .line 1003
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1004
    :try_start_3
    const-string v1, "initiatorReportNfcHandover"

    .line 1005
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1006
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1008
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->initiatorReportNfcHandover(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1009
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public invite(Landroid/net/wifi/p2p/WifiP2pGroup;Ljava/lang/String;)Z
    .registers 6

    .line 455
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 456
    :try_start_3
    const-string v1, "invite"

    .line 457
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 458
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 460
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->invite(Landroid/net/wifi/p2p/WifiP2pGroup;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 461
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public isInitializationComplete()Z
    .registers 4

    .line 200
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 201
    :try_start_3
    const-string v1, "isInitializationComplete"

    .line 202
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 203
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 205
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->isInitializationComplete()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 206
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public isInitializationStarted()Z
    .registers 4

    .line 186
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 187
    :try_start_3
    const-string v1, "isInitializationStarted"

    .line 188
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 189
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 191
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->isInitializationStarted()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 192
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public loadGroups(Landroid/net/wifi/p2p/WifiP2pGroupList;)Z
    .registers 5

    .line 908
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 909
    :try_start_3
    const-string v1, "loadGroups"

    .line 910
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 911
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 913
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->loadGroups(Landroid/net/wifi/p2p/WifiP2pGroupList;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 914
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public provisionDiscovery(Landroid/net/wifi/p2p/WifiP2pConfig;)Z
    .registers 5

    .line 432
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 433
    :try_start_3
    const-string v1, "provisionDiscovery"

    .line 434
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 435
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 437
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->provisionDiscovery(Landroid/net/wifi/p2p/WifiP2pConfig;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 438
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public registerDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)Z
    .registers 5

    .line 1335
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1336
    :try_start_3
    const-string v1, "registerDeathHandler"

    .line 1337
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1338
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1340
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->registerDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1341
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public reinvoke(ILjava/lang/String;I)Z
    .registers 7

    .line 529
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 530
    :try_start_3
    const-string v1, "reinvoke"

    .line 531
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 532
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 534
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->reinvoke(ILjava/lang/String;I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 535
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public reject(Ljava/lang/String;)Z
    .registers 5

    .line 475
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 476
    :try_start_3
    const-string v1, "reject"

    .line 477
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 478
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 480
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->reject(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 481
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public removeClient(Ljava/lang/String;Z)Z
    .registers 6

    .line 1117
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1118
    :try_start_3
    const-string v1, "removeClient"

    .line 1119
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1120
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1122
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->removeClient(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1123
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public removeNetwork(I)Z
    .registers 5

    .line 892
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 893
    :try_start_3
    const-string v1, "removeNetwork"

    .line 894
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 895
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 897
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->removeNetwork(I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 898
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public requestServiceDiscovery(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 740
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 741
    :try_start_3
    const-string v1, "requestServiceDiscovery"

    .line 742
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 743
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 744
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 746
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->requestServiceDiscovery(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 747
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public responderReportNfcHandover(Ljava/lang/String;)Z
    .registers 5

    .line 1018
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1019
    :try_start_3
    const-string v1, "responderReportNfcHandover"

    .line 1020
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1021
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1023
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->responderReportNfcHandover(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1024
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public saveConfig()Z
    .registers 4

    .line 1067
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1068
    :try_start_3
    const-string v1, "saveConfig"

    .line 1069
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1070
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1072
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->saveConfig()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1073
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public serviceAdd(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z
    .registers 5

    .line 702
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 703
    :try_start_3
    const-string v1, "serviceAdd"

    .line 704
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 705
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 707
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->serviceAdd(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 708
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public serviceFlush()Z
    .registers 4

    .line 310
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 311
    :try_start_3
    const-string v1, "serviceFlush"

    .line 312
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 313
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 315
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->serviceFlush()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 316
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public serviceRemove(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z
    .registers 5

    .line 719
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 720
    :try_start_3
    const-string v1, "serviceRemove"

    .line 721
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 722
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 724
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->serviceRemove(Landroid/net/wifi/p2p/nsd/WifiP2pServiceInfo;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 725
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setClientList(ILjava/lang/String;)Z
    .registers 6

    .line 1035
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1036
    :try_start_3
    const-string v1, "setClientList"

    .line 1037
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1038
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1040
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setClientList(ILjava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1041
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setGroupIdle(Ljava/lang/String;I)Z
    .registers 6

    .line 350
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 351
    :try_start_3
    const-string v1, "setGroupIdle"

    .line 352
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 353
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 355
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setGroupIdle(Ljava/lang/String;I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 356
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setListenChannel(I)Z
    .registers 5

    .line 666
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 667
    :try_start_3
    const-string v1, "setListenChannel"

    .line 668
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 669
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 671
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setListenChannel(I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 672
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setLogLevel(Z)Z
    .registers 5

    .line 88
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 89
    :try_start_3
    const-string v1, "setLogLevel"

    .line 90
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 91
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_1d

    .line 93
    :cond_11
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 94
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiGlobals;->getShowKeyVerboseLoggingModeEnabled()Z

    move-result p0

    .line 93
    invoke-interface {v2, p1, p0}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setLogLevel(ZZ)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 95
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_f

    throw p0
.end method

.method public setMacRandomization(Z)Z
    .registers 5

    .line 1083
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1084
    :try_start_3
    const-string v1, "setMacRandomization"

    .line 1085
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1086
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1088
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setMacRandomization(Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1089
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setMiracastMode(I)Z
    .registers 5

    .line 773
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 774
    :try_start_3
    const-string v1, "setMiracastMode"

    .line 775
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 776
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 778
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setMiracastMode(I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 779
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setOperatingChannel(ILjava/util/List;)Z
    .registers 6

    .line 685
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 686
    :try_start_3
    const-string v1, "setOperatingChannel"

    .line 687
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 688
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 690
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setOperatingChannel(ILjava/util/List;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 691
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setPowerSave(Ljava/lang/String;Z)Z
    .registers 6

    .line 328
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 329
    :try_start_3
    const-string v1, "setPowerSave"

    .line 330
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 331
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 333
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setPowerSave(Ljava/lang/String;Z)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 334
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setSsidPostfix(Ljava/lang/String;)Z
    .registers 5

    .line 367
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 368
    :try_start_3
    const-string v1, "setSsidPostfix"

    .line 369
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 370
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 372
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setSsidPostfix(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 373
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setVendorElements(Ljava/util/Set;)Z
    .registers 5

    .line 1134
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1135
    :try_start_3
    const-string v1, "setVendorElements"

    .line 1136
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1137
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1139
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setVendorElements(Ljava/util/Set;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1140
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setWfdDeviceInfo(Ljava/lang/String;)Z
    .registers 5

    .line 876
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 877
    :try_start_3
    const-string v1, "setWfdDeviceInfo"

    .line 878
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 879
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 881
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setWfdDeviceInfo(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 882
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setWfdR2DeviceInfo(Ljava/lang/String;)Z
    .registers 5

    .line 1100
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1101
    :try_start_3
    const-string v1, "setWfdR2DeviceInfo"

    .line 1102
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1103
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1105
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setWfdR2DeviceInfo(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1106
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setWpsConfigMethods(Ljava/lang/String;)Z
    .registers 5

    .line 956
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 957
    :try_start_3
    const-string v1, "setWpsConfigMethods"

    .line 958
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 959
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 961
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setWpsConfigMethods(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 962
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setWpsDeviceName(Ljava/lang/String;)Z
    .registers 5

    .line 924
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 925
    :try_start_3
    const-string v1, "setWpsDeviceName"

    .line 926
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 927
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 929
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setWpsDeviceName(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 930
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setWpsDeviceType(Ljava/lang/String;)Z
    .registers 5

    .line 940
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 941
    :try_start_3
    const-string v1, "setWpsDeviceType"

    .line 942
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 943
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 945
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setWpsDeviceType(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 946
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public setupIface(Ljava/lang/String;I)Z
    .registers 6

    .line 157
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 158
    :try_start_3
    const-string v1, "setupIface"

    .line 159
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 160
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 162
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->setupIface(Ljava/lang/String;I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 163
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public startUsdBasedServiceAdvertisement(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;I)I
    .registers 7

    .line 1230
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1231
    :try_start_3
    const-string v1, "startUsdBasedServiceAdvertisement"

    .line 1232
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1233
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, -0x1

    .line 1234
    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1236
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->startUsdBasedServiceAdvertisement(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedLocalServiceAdvertisementConfig;I)I

    move-result p0

    monitor-exit v0

    return p0

    .line 1238
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public startUsdBasedServiceDiscovery(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;I)I
    .registers 7

    .line 1192
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1193
    :try_start_3
    const-string v1, "startUsdBasedServiceDiscovery"

    .line 1194
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1195
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, -0x1

    .line 1196
    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1198
    :cond_11
    invoke-interface {v2, p1, p2, p3}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->startUsdBasedServiceDiscovery(Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceConfig;Landroid/net/wifi/p2p/WifiP2pUsdBasedServiceDiscoveryConfig;I)I

    move-result p0

    monitor-exit v0

    return p0

    .line 1200
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public startWpsPbc(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 792
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 793
    :try_start_3
    const-string v1, "startWpsPbc"

    .line 794
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 795
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 797
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->startWpsPbc(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 798
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public startWpsPinDisplay(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 826
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 827
    :try_start_3
    const-string v1, "startWpsPinDisplay"

    .line 828
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 829
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, 0x0

    .line 830
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 832
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->startWpsPinDisplay(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 833
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public startWpsPinKeypad(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 809
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 810
    :try_start_3
    const-string v1, "startWpsPinKeypad"

    .line 811
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 812
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 814
    :cond_11
    invoke-interface {v2, p1, p2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->startWpsPinKeypad(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 815
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public stopFind()Z
    .registers 4

    .line 279
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 280
    :try_start_3
    const-string v1, "stopFind"

    .line 281
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 282
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 284
    :cond_11
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->stopFind()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 285
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public stopUsdBasedServiceAdvertisement(I)V
    .registers 5

    .line 1248
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1249
    :try_start_3
    const-string v1, "stopUsdBasedServiceAdvertisement"

    .line 1250
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_10

    .line 1251
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 1252
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 1254
    :cond_10
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->stopUsdBasedServiceAdvertisement(I)V

    .line 1255
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method

.method public stopUsdBasedServiceDiscovery(I)V
    .registers 5

    .line 1210
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1211
    :try_start_3
    const-string v1, "stopUsdBasedServiceDiscovery"

    .line 1212
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_10

    .line 1213
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 1214
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 1216
    :cond_10
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->stopUsdBasedServiceDiscovery(I)V

    .line 1217
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method

.method public teardownIface(Ljava/lang/String;)Z
    .registers 5

    .line 173
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 174
    :try_start_3
    const-string v1, "teardownIface"

    .line 175
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 176
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 178
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->teardownIface(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 179
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method

.method public terminate()V
    .registers 4

    .line 1320
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1321
    :try_start_3
    const-string v1, "terminate"

    .line 1322
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_10

    .line 1323
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    .line 1324
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_15

    .line 1326
    :cond_10
    invoke-interface {v2}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->terminate()V

    .line 1327
    monitor-exit v0

    return-void

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_e

    throw p0
.end method

.method public validateDirInfo(Landroid/net/wifi/p2p/WifiP2pDirInfo;)I
    .registers 5

    .line 1283
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1284
    :try_start_3
    const-string v1, "validateDirInfo"

    .line 1285
    iget-object v2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;

    if-nez v2, :cond_11

    .line 1286
    invoke-direct {p0, v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHal;->handleNullHal(Ljava/lang/String;)Z

    const/4 p0, -0x1

    .line 1287
    monitor-exit v0

    return p0

    :catchall_f
    move-exception p0

    goto :goto_17

    .line 1289
    :cond_11
    invoke-interface {v2, p1}, Lcom/android/server/wifi/p2p/ISupplicantP2pIfaceHal;->validateDirInfo(Landroid/net/wifi/p2p/WifiP2pDirInfo;)I

    move-result p0

    monitor-exit v0

    return p0

    .line 1290
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_f

    throw p0
.end method
